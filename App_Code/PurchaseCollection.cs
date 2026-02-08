using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Xml.Serialization;
using System.IO;

/// <summary>
/// Summary description for PurchaseCollection
/// </summary>
/// 


public class PurchaseCollection
{


    static string file = HttpContext.Current.Server.MapPath("GoodGumsXML.xml");

    public List<Purchase> purchases { get; set; }
    
    public PurchaseCollection()
    {
        purchases = new List<Purchase>();
    }


    public PurchaseCollection(List<Purchase> purchase)
    {
        this.purchases = purchase;
    }

} 
