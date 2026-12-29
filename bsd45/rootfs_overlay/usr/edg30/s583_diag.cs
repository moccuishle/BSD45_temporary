using System;
using System.IO;
using System.Reflection;
using System.Text;

class D
{
    static object S1;

    static void Main()
    {
        Console.WriteLine("D8 start");
        S1 = new object();
        object local = S1;
        object fbE = EncoderFallback.ExceptionFallback;
        object fbD = DecoderFallback.ExceptionFallback;
        object utf8 = Encoding.UTF8;
        Console.WriteLine("pre eq=" + object.ReferenceEquals(fbE, EncoderFallback.ExceptionFallback));
        Console.WriteLine("pre s1=" + S1.GetHashCode());
        Console.WriteLine("pre fbE=" + fbE.GetHashCode());
        Console.WriteLine("pre fbD=" + fbD.GetHashCode());
        Console.WriteLine("pre utf8=" + utf8.GetHashCode());
        GC.Collect();
        Console.WriteLine("post eq=" + object.ReferenceEquals(fbE, EncoderFallback.ExceptionFallback));
        object f2 = EncoderFallback.ExceptionFallback;
        Console.WriteLine("post eq2=" + object.ReferenceEquals(fbE, f2));
        Console.WriteLine("post s1 type=" + S1.GetType().FullName);
        Console.WriteLine("post local type=" + local.GetType().FullName);
        Console.WriteLine("post fbE type=" + fbE.GetType().FullName);
        Console.WriteLine("post f2 type=" + f2.GetType().FullName);
        Console.WriteLine("post f2 hash=" + f2.GetHashCode());
        Console.WriteLine("post utf8 type=" + utf8.GetType().FullName);
        Console.WriteLine("post utf8 hash=" + utf8.GetHashCode());
        Console.WriteLine("D8 done");
    }
}
