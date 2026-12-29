using System;

class M
{
    static void Main()
    {
        Console.WriteLine("S1");
        object[] a = new object[2];
        Console.WriteLine("S2");
        a[0] = 7;
        Console.WriteLine("S3");
        a[1] = "z";
        Console.WriteLine("S4");
        Console.WriteLine("join=" + a[0] + "-" + a[1]);
        Console.WriteLine("S5");
        string s = String.Format(null, "{0}-{1}", a);
        Console.WriteLine("S6 " + s);
        Console.WriteLine("S7");
        string t = String.Format("{0}-{1}", 7, "z");
        Console.WriteLine("S8 " + t);
        Console.WriteLine("SDone");
    }
}
