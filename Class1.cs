using System;
using System.Collections.Generic;
using System.Text;
public abstract class  Orang
{
    {
    public string Nama { get; set; }
    protected Orang(string n)
    {
        if (string.IsNullOrWhiteSpace(n))
        {
            throw new ArgumentException("Nama tidak boleh kosong.");
        }
        Nama = n.Trim();
    }
    Public abstract string Info();

    }
}