<script src="https://cdnjs.cloudflare.com/ajax/libs/pdf.js/2.16.105/pdf.min.js"></script>

<div class="registro-container">
    <h2>Registrar Nuevo Documento</h2>

    <div class="form-group">
        <label>Asunto:</label>
        <asp:TextBox ID="txtAsunto" runat="server" CssClass="form-control"></asp:TextBox>
    </div>

    <div class="form-group">
        <label>Descripción:</label>
        <asp:TextBox ID="txtDescripcion" runat="server" TextMode="MultiLine" CssClass="form-control"></asp:TextBox>
    </div>

    <div class="form-group">
        <label>Tipo de Documento:</label>
        <asp:DropDownList ID="CbxTipoDocumento" runat="server" CssClass="form-control"></asp:DropDownList> 
    </div>

    <div class="form-group">
        <label>Área Destino:</label>
        <asp:DropDownList ID="CbxAreaDestino" runat="server" CssClass="form-control"></asp:DropDownList>
    </div>

    <div id="drop-zone" style="border: 2px dashed #007bff; padding: 20px; text-align: center; cursor: pointer; margin-bottom:15px;">
        <p>Arrastre el archivo PDF aquí o haga clic para seleccionar</p>
        <asp:FileUpload ID="fileUploadPdf" runat="server" CssClass="file-upload" accept="application/pdf" style="display:none;" />
    </div>

    <div id="pdf-preview-container" style="display: none; border: 1px solid #ccc; text-align: center; overflow: auto; max-height: 500px;">
        <canvas id="pdf-canvas"></canvas>
    </div>

    <asp:Button ID="btnRegistrar" runat="server" Text="Registrar Documento" CssClass="btn-primary" OnClick="btnRegistrar_Click" />
    <br />
    <asp:Label ID="lblMensaje" runat="server" Font-Bold="true"></asp:Label>
</div>

<script src="../Recursos/JS/jsRegistroDocumentos.js"></script>