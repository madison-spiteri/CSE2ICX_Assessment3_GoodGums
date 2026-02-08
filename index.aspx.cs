using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using System.Xml.Serialization;


public partial class index : System.Web.UI.Page
{

    //private static string fileName = "GoodGumsXML.xml";
    //string file = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, fileName);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            Session["purchaseCollection"] = new PurchaseCollection();
            
            //exception handling in case there is no GoodGumsXML file added yet
            try
            {
                BindDataToGridView();
            }
            catch (FileNotFoundException)
            {
                largeOrders.Text = "Error: file not found.";
            }
            
            
        }
    }

    //grid view method
    public void BindDataToGridView()
    {
        int lrg = 0;
        // readTheData method moved to Methods class, code updated to call from Methods class
        /* PurchaseCollection purchaseCollection = (PurchaseCollection)Session["purchaseCollection"];
         List<Purchase> purchaseList = readTheData();
         GridViewOrders.DataSource = purchaseList;
         GridViewOrders.DataBind();*/

        PurchaseCollection purchaseCollection = new PurchaseCollection();
        Purchase purchases = new Purchase();
        Methods method = new Methods();
        List<Purchase> purchaseList = method.readTheData();

        GridViewOrders.DataSource = purchaseList;
        GridViewOrders.DataBind();
        
        foreach(Purchase p in purchaseList)
        {
                if(p.quantity >= 10)
                {
                    lrg++;
                }
        }
        largeOrders.Text += lrg.ToString();
        
    }
        //get number of large orders and assign to large orders label - not used
        /*for (int i = 0; i <= purchaseList.Count; i++)
        {
            if (purchaseCollection.purchases.quantity >= 10)
            {
                lrg++;
                
            }
        }
        largeOrders.Text += lrg.ToString();
        
         foreach (Purchase p in purchaseCollection.purchases)
            {
            count++;
            p.id = count;
            
            //check if added order has quantity larger than 10 and count orders if so
            if(p.quantity >= 10)
            {
                lrg++;
            }
        hiddenField.Text = lrg.ToString();
        }*/

    /*
    protected void largeOrder()
    {
        int count = 0;
        int lrg = 0;

        int id = 0;
        string fullName;
        string emailAddress;
        string productName;
        double unitPrice;
        int quantity;


        //create new object for purchase
        Purchase purchase = new Purchase(id, fullName, emailAddress, productName, unitPrice, quantity);
        PurchaseCollection purchaseCollection = (PurchaseCollection)Session["purchaseCollection"];
        purchaseCollection.purchases.Add(purchase);

        //generate new id for each purchase
        foreach (Purchase p in purchaseCollection.purchases)
        {
            if (p.quantity >= 10)
            {
                lrg++;

            }
            largeOrders.Text = lrg.ToString();
        }
    }*/
}