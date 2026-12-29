using System;
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Text;
using System.Threading;
using System.Reflection;

class S583Test
{
    static int pass = 0;
    static int fail = 0;

    static void Check(string name, bool ok)
    {
        if (ok) { pass++; Console.WriteLine("PASS " + name); }
        else { fail++; Console.WriteLine("FAIL " + name); }
    }

    static void TestMath()
    {
        Check("math.sin0", Math.Abs(Math.Sin(0.0)) < 1e-12);
        Check("math.cos0", Math.Cos(0.0) == 1.0);
        Check("math.sin_halfpi", Math.Abs(Math.Sin(Math.PI / 2.0) - 1.0) < 1e-12);
        Check("math.cos_pi", Math.Abs(Math.Cos(Math.PI) + 1.0) < 1e-12);
        Check("math.tan_q", Math.Abs(Math.Tan(Math.PI / 4.0) - 1.0) < 1e-12);
        Check("math.sqrt2", Math.Abs(Math.Sqrt(2.0) - 1.4142135623730951) < 1e-12);
        Check("math.pow", Math.Abs(Math.Pow(2.0, 10.0) - 1024.0) < 1e-9);
        Check("math.exp1", Math.Abs(Math.Exp(1.0) - 2.718281828459045) < 1e-12);
        Check("math.loge", Math.Abs(Math.Log(Math.E) - 1.0) < 1e-12);
        Check("math.log10", Math.Abs(Math.Log10(1000.0) - 3.0) < 1e-12);
        Check("math.floor", Math.Floor(1.9) == 1.0 && Math.Floor(-1.1) == -2.0);
        Check("math.ceil", Math.Ceiling(1.1) == 2.0 && Math.Ceiling(-1.9) == -1.0);
        Check("math.atan2", Math.Abs(Math.Atan2(1.0, 1.0) - Math.PI / 4.0) < 1e-12);
        Check("math.asin", Math.Abs(Math.Asin(0.5) - Math.PI / 6.0) < 1e-12);
        Check("math.acos", Math.Abs(Math.Acos(0.5) - Math.PI / 3.0) < 1e-12);
        Check("math.sinh", Math.Abs(Math.Sinh(1.0) - 1.1752011936438014) < 1e-12);
        Check("math.cosh", Math.Abs(Math.Cosh(1.0) - 1.5430806348152437) < 1e-12);
        Check("math.tanh", Math.Abs(Math.Tanh(1.0) - 0.7615941559557649) < 1e-12);
        Check("math.abs", Math.Abs(-3.5) == 3.5);
        double x = 0.7;
        Check("math.identity", Math.Abs(Math.Sin(x) * Math.Sin(x) + Math.Cos(x) * Math.Cos(x) - 1.0) < 1e-12);
    }

    static void TestCollections()
    {
        List<int> l = new List<int>();
        for (int i = 0; i < 5; i++) l.Add(i * i);
        int s = 0;
        foreach (int v in l) s += v;
        Check("list", l.Count == 5 && s == 30);
        Dictionary<string, int> d = new Dictionary<string, int>();
        d["a"] = 1; d["b"] = 2;
        Check("dict", d.Count == 2 && d["b"] == 2 && d.ContainsKey("a"));
        ArrayList al = new ArrayList();
        al.Add("x"); al.Add("y");
        Check("arraylist", al.Count == 2 && (string)al[1] == "y");
        Hashtable ht = new Hashtable();
        ht["k"] = 42;
        Check("hashtable", ht.Contains("k") && (int)ht["k"] == 42);
    }

    static void TestStrings()
    {
        string s = "Hello S583";
        Check("str.len", s.Length == 10);
        Check("str.sub", s.Substring(6) == "S583");
        Check("str.up", s.ToUpper() == "HELLO S583");
        Check("str.index", s.IndexOf("S5") == 6);
        Check("str.split", s.Split(' ').Length == 2);
        Check("str.replace", s.Replace("S583", "CLR") == "Hello CLR");
        StringBuilder sb = new StringBuilder();
        sb.Append("ab"); sb.Append(12); sb.Append('c');
        Check("sb", sb.ToString() == "ab12c");
        Check("str.fmt", String.Format("{0}-{1}", 7, "z") == "7-z");
    }

    static void TestExceptions()
    {
        int fc = 0;
        int r = 0;
        try
        {
            try { throw new InvalidOperationException("boom"); }
            finally { fc++; }
        }
        catch (InvalidOperationException e) { r = e.Message == "boom" ? 1 : 2; }
        Check("exc", fc == 1 && r == 1);
    }

    class Box { public int v; public Box(int x) { v = x; } }

    static void TestOop()
    {
        Box b = new Box(9);
        Check("oop", b.v == 9);
        int[] arr = new int[4];
        for (int i = 0; i < arr.Length; i++) arr[i] = i + 1;
        int sum = 0;
        foreach (int v in arr) sum += v;
        Check("array", arr.Length == 4 && sum == 10);
        Check("enum", (int)DayOfWeek.Friday == 5);
        object o = 123;
        Check("boxing", ((int)o) == 123);
    }

    static void TestReflection()
    {
        Type t = typeof(Box);
        Check("refl.type", t.Name == "Box");
        Box b = new Box(5);
        FieldInfo fi = t.GetField("v");
        Check("refl.field", fi != null && (int)fi.GetValue(b) == 5);
        MethodInfo mi = typeof(string).GetMethod("ToUpper", Type.EmptyTypes);
        Check("refl.method", mi != null && (string)mi.Invoke("abc", null) == "ABC");
    }

    static void TestIO()
    {
        string path = "/mnt/tmp/s583_io.txt";
        File.WriteAllText(path, "line1\nline2\n");
        string back = File.ReadAllText(path);
        Check("io.file", back == "line1\nline2\n");
        string[] lines = File.ReadAllLines(path);
        Check("io.lines", lines.Length == 2 && lines[1] == "line2");
        MemoryStream ms = new MemoryStream();
        byte[] data = { 1, 2, 3, 4 };
        ms.Write(data, 0, data.Length);
        Check("io.memstream", ms.Length == 4);
    }

    static volatile int tcount = 0;
    static void Worker()
    {
        for (int i = 0; i < 100; i++)
        {
            lock (typeof(S583Test)) { tcount++; }
        }
    }

    static void TestThreads()
    {
        tcount = 0;
        Thread t1 = new Thread(new ThreadStart(Worker));
        Thread t2 = new Thread(new ThreadStart(Worker));
        t1.Start(); t2.Start();
        t1.Join(); t2.Join();
        Check("thread.count", tcount == 200);
    }

    static void TestDateTime()
    {
        DateTime now = DateTime.Now;
        Check("dt.year", now.Year >= 2020);
        DateTime d = new DateTime(2026, 12, 30, 1, 2, 3);
        Check("dt.ctor", d.Year == 2026 && d.Month == 12 && d.Day == 30);
        TimeSpan ts = new TimeSpan(1, 0, 0);
        Check("dt.span", ts.TotalSeconds == 3600.0);
    }

    static void TestGc()
    {
        int sum = 0;
        for (int i = 0; i < 50; i++)
        {
            byte[] b = new byte[4096];
            b[0] = (byte)i;
            sum += b[0];
        }
        GC.Collect();
        Check("gc", sum == (49 * 50 / 2));
    }

    delegate int DelegateAdd(int a, int b);
    static int AddImpl(int a, int b) { return a + b; }

    static void TestDelegate()
    {
        DelegateAdd d = new DelegateAdd(AddImpl);
        Check("delegate", d(2, 3) == 5);
    }

    static void Main()
    {
        Console.WriteLine("S583TEST start");
        TestMath();
        TestCollections();
        TestStrings();
        TestExceptions();
        TestOop();
        TestReflection();
        TestIO();
        TestThreads();
        TestDateTime();
        TestGc();
        TestDelegate();
        Console.WriteLine("S583TEST done pass=" + pass + " fail=" + fail);
    }
}
