using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Serialization;
using System.IO;
using System.Xml;

public partial class add : System.Web.UI.Page
{
    private static string fileName = "GoodGumsXML.xml";
    string file = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, fileName);

    //const string FILENAME = @"C:\Users\fluff\source\repos\20223558_CSE2ICX_Assessment_3\GoodGumsXML.xml";
    protected void Page_Load(object sender, EventArgs e)
    {
        if(!IsPostBack)
        {
            Session["purchaseCollection"] = new PurchaseCollection();
        }
    }


    //submit button to write data to XML file
    protected void btnAddSubmit_Click(object sender, EventArgs e)
    {
        int count = 0;
        int id = 0;

        string fullName = txtFullName.Text;
        string emailAddress, productName;
        double unitPrice;
        int quantity;

        if(txtEmail.Text == "")
        {
            emailAddress = "";
        }
        else
        {
            emailAddress = txtEmail.Text;
        }


        productName = ddlProduct.SelectedValue;
        unitPrice = Double.Parse(txtUnitPrice.Text);
        quantity = Int32.Parse(txtQuantity.Text);

        //create new object for purchase
        Purchase purchase = new Purchase(id, fullName, emailAddress, productName, unitPrice, quantity);
        PurchaseCollection purchaseCollection = (PurchaseCollection)Session["purchaseCollection"];
        purchaseCollection.purchases.Add(purchase);

        //generate new id for each purchase
        foreach (Purchase p in purchaseCollection.purchases)
        {
            count++;
            p.id = count;
            
        }


        Session["purchaseCollection"] = purchaseCollection;

        //exception handling to avoid error - new file will still be created if there is no file already found
        try
        {
            //xml object to access the attributes and objects
            XmlSerializer xmlSerializer = new XmlSerializer(typeof(PurchaseCollection));
            StreamWriter streamWriter = new StreamWriter(file);

            //serialize method to write data to the file
            xmlSerializer.Serialize(streamWriter, purchaseCollection);
            lblResponse.Text = "Saved record with " + purchaseCollection.purchases.Count + " orders." + Environment.NewLine;
            streamWriter.Close();
        }
        catch(FileNotFoundException)
        {
            lblResponse.Text = "Error: file not found.";
        }
    }

 
    /* attempt to auto increment id - not used
    private int getCurrentNodeID()
    {

        XmlDocument doc = new XmlDocument();
        doc.Load(Server.MapPath("GoodGumsXML.xml"));

        int nNodeID = 1;
        
        XmlNodeList nodes = doc.SelectNodes("//Purchases/purchase/id");


        return nNodeID;
    }

    //attempt 2 to generate next id - not used
    private int GenerateNextId()
    {
        XmlDocument doc = new XmlDocument();
        var maxID = doc.SelectNodes("//Purchases/purchase/id");
    }*/


    //not used
    /*protected void btnSaveOrder_Click(object sender, EventArgs e)
    {
        PurchaseCollection purchaseCollection = (PurchaseCollection)Session["purchaseCollection"];
        
        //xml object to access the attributes and objects
        XmlSerializer xmlSerializer = new XmlSerializer(typeof(Purchase));
        StreamWriter streamWriter = new StreamWriter(FILENAME);

        //serialize method to write data to the file
        xmlSerializer.Serialize(streamWriter, purchaseCollection);
        lblResponse.Text = "Saved record with " + purchaseCollection.purchases.Count + " orders." + Environment.NewLine;
        streamWriter.Close();
    }*/
}