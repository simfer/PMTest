const cds = require('@sap/cds');

module.exports = async (srv) => 
{        
    // Using CDS API      
    const ZGWDEMO = await cds.connect.to("ZGWDEMO"); 
      srv.on('READ', 'ProductCollection', req => ZGWDEMO.run(req.query)); 
}