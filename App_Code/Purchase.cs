using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.IO;

/// <summary>
/// Summary description for Purchase
/// </summary>
public class Purchase
{

    //accessors for customer order object
    public int id { get; set; }
    public string fullName { get; set; }
    public string emailAddress { get; set; }
    public string productName { get; set; }
    public double unitPrice { get; set; }
    public int quantity { get; set; }


    //constructor
    public Purchase(int id, string fullName, string emailAddress, string productName, double unitPrice, int quantity)
    {
        this.id = id;
        this.fullName = fullName;
        this.emailAddress = emailAddress;
        this.productName = productName;
        this.unitPrice = unitPrice;
        this.quantity = quantity;
    
    }

    //default constructor
    public Purchase()
    {
        this.id = 0;
        this.fullName = "";
        this.emailAddress = "";
        this.productName = "";
        this.unitPrice = 0.0;
        this.quantity = 0;
    }
}