using System;
using System.IO;
using System.Runtime.InteropServices;
class D
{
    [DllImport("kernel32.dll", CharSet = CharSet.Unicode, SetLastError = true)]
    static extern IntPtr CreateFileW(string path, uint access, uint share, IntPtr sec, uint disp, uint flags, IntPtr tmpl);

    static void Try(string p)
    {
        IntPtr h = CreateFileW(p, 0x40000000, 0, IntPtr.Zero, 2, 0x80, IntPtr.Zero);
        int err = Marshal.GetLastWin32Error();
        Console.WriteLine("p=" + p + " h=" + h + " err=" + err);
    }
    static void Main()
    {
        Try("/mnt/tmp/diag_flat_test.txt");
        Directory.CreateDirectory("/mnt/tmp/diag_dir3");
        Try("/mnt/tmp/diag_dir3/a.txt");
        Try("/mnt/tmp/diag_dir3/b.txt");
        Console.WriteLine("exists dir=" + Directory.Exists("/mnt/tmp/diag_dir3"));
        Console.WriteLine("done");
    }
}
