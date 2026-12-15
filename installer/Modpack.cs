// Small helpers for install.ps1 (compiled by PowerShell's Add-Type; C# 5, .NET Framework 4).
using System;
using System.IO;
using System.IO.Compression;
using System.Security.Cryptography;
using System.Text;
using System.Collections.Generic;

public static class Modpack
{
    static string Hash(HashAlgorithm h, string path)
    {
        using (h)
        using (var f = new FileStream(path, FileMode.Open, FileAccess.Read, FileShare.Read, 1 << 22))
        {
            byte[] d = h.ComputeHash(f);
            var sb = new StringBuilder();
            foreach (byte b in d) sb.Append(b.ToString("x2"));
            return sb.ToString();
        }
    }
    public static string Sha1(string path) { return Hash(SHA1.Create(), path); }
    public static string Sha256(string path) { return Hash(SHA256.Create(), path); }

    // Recipe: the output is a list of pieces, each either a copy from one of the source files
    // (kind 1: source index, offset, length) or bytes from the zlib-packed literal block (kind 0: length).
    public static void Build(string outPath, string[] sources, int[] kind, int[] src, long[] off, long[] len, string literalZlibB64)
    {
        byte[] z = Convert.FromBase64String(literalZlibB64);
        byte[] lit;
        using (var ms = new MemoryStream(z, 2, z.Length - 2))
        using (var ds = new DeflateStream(ms, CompressionMode.Decompress))
        using (var o = new MemoryStream()) { ds.CopyTo(o); lit = o.ToArray(); }
        var fs = new FileStream[sources.Length];
        try
        {
            for (int i = 0; i < sources.Length; i++)
                fs[i] = new FileStream(sources[i], FileMode.Open, FileAccess.Read, FileShare.Read, 1 << 20);
            using (var w = new FileStream(outPath, FileMode.Create, FileAccess.Write, FileShare.None, 1 << 20))
            {
                long lp = 0; byte[] buf = new byte[1 << 20];
                for (int k = 0; k < kind.Length; k++)
                {
                    if (kind[k] == 0) { w.Write(lit, (int)lp, (int)len[k]); lp += len[k]; continue; }
                    var s = fs[src[k]]; s.Position = off[k]; long n = len[k];
                    while (n > 0)
                    {
                        int r = s.Read(buf, 0, (int)Math.Min(buf.Length, n));
                        if (r <= 0) throw new IOException("A source file is shorter than expected: " + sources[src[k]]);
                        w.Write(buf, 0, r); n -= r;
                    }
                }
            }
        }
        finally { foreach (var f in fs) if (f != null) f.Dispose(); }
    }

    // Text patch: lines are split after each \n, bytes kept 1:1 (Latin-1). ops = (start, end, new lines), applied last to first.
    static readonly Encoding L1 = Encoding.GetEncoding(28591);
    public static List<string> Lines(string path)
    {
        string t = L1.GetString(File.ReadAllBytes(path));
        var res = new List<string>(); int s = 0;
        for (int i = 0; i < t.Length; i++) if (t[i] == '\n') { res.Add(t.Substring(s, i + 1 - s)); s = i + 1; }
        if (s < t.Length) res.Add(t.Substring(s));
        return res;
    }
    public static void WriteLines(string path, List<string> lines)
    {
        File.WriteAllBytes(path, L1.GetBytes(string.Concat(lines)));
    }
    public static void WriteText(string path, string text) { File.WriteAllBytes(path, L1.GetBytes(text)); }
}
