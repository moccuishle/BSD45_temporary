using System;

class Diag
{
    static int pass = 0;
    static void Check(string name, bool ok)
    {
        if (ok) { pass++; Console.WriteLine("OK:" + name); }
        else { Console.WriteLine("NO:" + name); }
    }

    static void Main()
    {
        Console.WriteLine("DIAG start");
        double c = 1.5;
        double k = 0.25;
        double d = c + k;
        double e = 1.5 + 0.25;
        double f = 1.0 + 2.0;
        double g = 0.5 + 0.5;

        Check("c==1.5", c == 1.5);
        Check("k==0.25", k == 0.25);
        Check("d==1.75", d == 1.75);
        Check("e==1.75", e == 1.75);
        Check("f==3.0", f == 3.0);
        Check("g==1.0", g == 1.0);
        Check("g-0.5", (g - 0.5) == 0.5);
        Check("c*2", (c * 2.0) == 3.0);
        Check("c/0.5", (c / 0.5) == 3.0);

        long bits_d = BitConverter.DoubleToInt64Bits(d);
        Check("bits_d", bits_d == 0x3FFC000000000000L);
        Check("bits_c", BitConverter.DoubleToInt64Bits(c) == 0x3FF8000000000000L);
        Check("bits_k", BitConverter.DoubleToInt64Bits(k) == 0x3FD0000000000000L);
        Check("bits_g", BitConverter.DoubleToInt64Bits(g) == 0x3FF0000000000000L);

        Console.WriteLine("d=" + d);
        Check("dstr", ("" + d) == "1.75");
        Check("cstr", ("" + c) == "1.5");
        Check("istr", (7).ToString() == "7");
        Check("istr64", (1234567890123L).ToString() == "1234567890123");

        double a = Math.Abs(-3.5);
        double s = Math.Sin(0.0);
        double sq = Math.Sqrt(2.0);
        Check("abs", a == 3.5);
        Check("sin0", s == 0.0);
        Check("sqrt2", Math.Abs(sq * sq - 2.0) < 1e-12);
        Check("atan2", Math.Abs(Math.Atan2(1.0, 1.0) - Math.PI / 4.0) < 1e-12);
        Check("pow", Math.Abs(Math.Pow(2.0, 10.0) - 1024.0) < 1e-9);
        Console.WriteLine("sq=" + sq);

        Console.WriteLine("DIAG done pass=" + pass);
    }
}
