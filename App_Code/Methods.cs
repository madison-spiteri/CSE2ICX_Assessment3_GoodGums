using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Xml.Serialization;
using System.IO;

/// <summary>
/// Summary description for Methods
/// </summary>
public class Methods
{
    public Methods()
    {  
    }


    private static string fileName = "GoodGumsXML.xml";
    string file = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, fileName);

    public double calculateGST(double exTotal)
        {
            double gst = 10.0;
            double incTotal = (exTotal / gst) + exTotal;
            return incTotal;
        }

    //deserialize
    public List<Purchase> readTheData()
    {
        PurchaseCollection purchaseCollection;
        XmlSerializer xmlSerializer = new XmlSerializer(typeof(PurchaseCollection));
        FileStream fileStream = new FileStream(file, FileMode.Open);
        purchaseCollection = (PurchaseCollection)xmlSerializer.Deserialize(fileStream);
        fileStream.Close();
        return purchaseCollection.purchases;
    }

    /*
    public int lrgOrders(int lrgOrder)
    {
        PurchaseCollection purchaseCollection = new PurchaseCollection();
        foreach (Purchase p in purchaseCollection.purchases)
        {
            if (p.quantity >= 10)
            {
                lrgOrder++;
            }
        }
        return lrgOrder;
    }
    */



}