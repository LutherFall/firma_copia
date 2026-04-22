<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frmBandeja.aspx.cs" Inherits="pjtFirmaDigital.Formularios.Bandeja.frmBandeja" %>
<%@ Register Src="~/Formularios/Compartidos/ucHeader.ascx" TagPrefix="uc" TagName="Header" %>
<%@ Register Src="~/Formularios/Compartidos/ucSidebar.ascx" TagPrefix="uc" TagName="Sidebar" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Bandeja de Trabajo - ZOFRATACNA</title>
    <!-- Referenciando CSS estructurados -->
    <link href="../../Recursos/CSS/styHeader.css" rel="stylesheet" />
    <link href="../../Recursos/CSS/stySidebar.css" rel="stylesheet" />
    <link href="../../Recursos/CSS/styBandejaGeneral.css" rel="stylesheet" />
    
    <script src="../../Recursos/JS/jsBandeja.js" defer="defer"></script>
</head>
<body>
    <form id="form1" runat="server">
        <div class="bandeja-layout">
            <!-- HEADER -->
            <uc:Header runat="server" id="ucHeader" />

            <div class="body-container">
                <!-- SIDEBAR -->
                <uc:Sidebar runat="server" id="ucSidebar" />

                <main class="main-content">
                    
                    <div class="page-header">
                        <div class="page-title-group">
                            <h1 class="page-title">Bandeja de Trabajo</h1>
                            <span class="page-subtitle">Gestión y seguimiento de documentos institucionales.</span>
                        </div>
                        <a href="<%= ResolveUrl("~/Formularios/RegistroDocumentos/frmRegistroDocumentos.aspx") %>" class="btn-primary" style="text-decoration: none;">
                            <div class="btn-icon-placeholder"></div>
                            Nuevo Documento
                        </a>
                    </div>

                    <div class="tabs-container">
                        <button type="button" class="tab-btn active">Pendientes de Revisión</button>
                        <button type="button" class="tab-btn">Pendientes de Firma</button>
                        <button type="button" class="tab-btn">Observados</button>
                        <button type="button" class="tab-btn">Completados</button>
                    </div>

                    <div class="data-table-card">
                        <div class="table-controls">
                            <!-- Buscador -->
                            <div class="search-container">
                                <div class="search-input-wrapper">
                                    <div class="search-icon">
                                        <svg width="15" height="15" viewBox="0 0 15 15" fill="none" xmlns="http://www.w3.org/2000/svg">
                                        <path d="M13.8333 15L8.58333 9.75C8.16667 10.0833 7.6875 10.3472 7.14583 10.5417C6.60417 10.7361 6.02778 10.8333 5.41667 10.8333C3.90278 10.8333 2.62153 10.309 1.57292 9.26042C0.524305 8.21181 0 6.93056 0 5.41667C0 3.90278 0.524305 2.62153 1.57292 1.57292C2.62153 0.524305 3.90278 0 5.41667 0C6.93056 0 8.21181 0.524305 9.26042 1.57292C10.309 2.62153 10.8333 3.90278 10.8333 5.41667C10.8333 6.02778 10.7361 6.60417 10.5417 7.14583C10.3472 7.6875 10.0833 8.16667 9.75 8.58333L15 13.8333L13.8333 15ZM5.41667 9.16667C6.45833 9.16667 7.34375 8.80208 8.07292 8.07292C8.80208 7.34375 9.16667 6.45833 9.16667 5.41667C9.16667 4.375 8.80208 3.48958 8.07292 2.76042C7.34375 2.03125 6.45833 1.66667 5.41667 1.66667C4.375 1.66667 3.48958 2.03125 2.76042 2.76042C2.03125 3.48958 1.66667 4.375 1.66667 5.41667C1.66667 6.45833 2.03125 7.34375 2.76042 8.07292C3.48958 8.80208 4.375 9.16667 5.41667 9.16667Z" fill="#74777F"/>
                                        </svg>
                                    </div>
                                    <input type="text" class="search-input" placeholder="Buscar documento..." />
                                </div>
                            </div>

                            <div class="action-buttons">
                                <button type="button" class="btn-icon">
                                    <div class="icon-placeholder-svg">
                                        <svg width="18" height="12" viewBox="0 0 18 12" fill="none" xmlns="http://www.w3.org/2000/svg">
                                        <path d="M7 12V10H11V12H7ZM3 7V5H15V7H3ZM0 2V0H18V2H0Z" fill="#44474E"/>
                                        </svg>
                                    </div>
                                </button>
                                <button type="button" class="btn-icon">
                                    <div class="icon-placeholder-svg">
                                        <svg width="16" height="16" viewBox="0 0 16 16" fill="none" xmlns="http://www.w3.org/2000/svg">
                                        <path d="M8 12L3 7L4.4 5.55L7 8.15V0H9V8.15L11.6 5.55L13 7L8 12V12M2 16C1.45 16 0.979167 15.8042 0.5875 15.4125C0.195833 15.0208 0 14.55 0 14V11H2V14V14V14H14V14V14V11H16V14C16 14.55 15.8042 15.0208 15.4125 15.4125C15.0208 15.8042 14.55 16 14 16H2V16" fill="#44474E"/>
                                        </svg>
                                    </div>
                                </button>
                            </div>
                        </div>

                        <!-- Estructura de Tabla Grid/Mock según Figma -->
                        <asp:GridView ID="gvDocumentos" runat="server" AutoGenerateColumns="False" CssClass="grid-documentos" EmptyDataText="No hay documentos para mostrar en este momento." ShowHeaderWhenEmpty="True">
                            <HeaderStyle CssClass="grid-header" />
                            <RowStyle CssClass="grid-row" />
                            <EmptyDataRowStyle CssClass="grid-empty-row" />
                            <Columns>
                                <asp:TemplateField HeaderText="NOMBRE">
                                    <ItemStyle CssClass="col-nombre" />
                                    <HeaderStyle CssClass="col-nombre" />
                                    <ItemTemplate>
                                        <span class="text-title"><%# Eval("NombreDocumento") %></span><br />
                                        <span class="text-subtitle"><%# Eval("Referencia") %></span>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:BoundField DataField="TipoDocumento" HeaderText="TIPO" ItemStyle-CssClass="col-tipo" HeaderStyle-CssClass="col-tipo" />
                                <asp:BoundField DataField="Area" HeaderText="ÁREA" ItemStyle-CssClass="col-area" HeaderStyle-CssClass="col-area" />
                                <asp:BoundField DataField="Fecha" HeaderText="FECHA" ItemStyle-CssClass="col-fecha" HeaderStyle-CssClass="col-fecha" />

                                <asp:TemplateField HeaderText="ESTADO">
                                    <ItemStyle CssClass="col-estado" />
                                    <HeaderStyle CssClass="col-estado" />
                                    <ItemTemplate>
                                        <div class='<%# Eval("CssEstado") %>'>
                                            <div class="dot"></div>
                                            <span class="text"><%# Eval("Estado") %></span>
                                        </div>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="PLAZO">
                                    <ItemStyle CssClass="col-plazo" />
                                    <HeaderStyle CssClass="col-plazo" />
                                    <ItemTemplate>
                                        <span class="text-danger"><%# Eval("Plazo") %></span>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="ACCION">
                                    <ItemStyle CssClass="col-accion" />
                                    <HeaderStyle CssClass="col-accion" />
                                    <ItemTemplate>
                                        <button type="button" class="btn-icon">
                                            <svg width="18" height="13" viewBox="0 0 18 13" fill="none" xmlns="http://www.w3.org/2000/svg">
                                                <rect width="18" height="12.5" fill="#002147"/>
                                            </svg>
                                        </button>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                        
                        <!-- Paginación -->
                        <div class="table-pagination">
                            <span class="pagination-info">Mostrando 1-3 de 24 documentos</span>
                            <div class="pagination-controls">
                                <button type="button" class="btn-page disabled" title="Prev">
                                    <svg width="8" height="12" viewBox="0 0 8 12" fill="none" xmlns="http://www.w3.org/2000/svg">
                                    <path d="M6 12L0 6L6 0L7.4 1.4L2.8 6L7.4 10.6L6 12Z" fill="#44474E"/>
                                    </svg>
                                </button>
                                <button type="button" class="btn-page active" title="1">1</button>
                                <button type="button" class="btn-page" title="2">2</button>
                                <button type="button" class="btn-page" title="3">3</button>
                                <button type="button" class="btn-page" title="Next">
                                    <svg width="8" height="12" viewBox="0 0 8 12" fill="none" xmlns="http://www.w3.org/2000/svg">
                                    <path d="M4.6 6L0 1.4L1.4 0L7.4 6L1.4 12L0 10.6L4.6 6Z" fill="#44474E"/>
                                    </svg>
                                </button>
                            </div>
                        </div>

                    </div>

                </main>
            </div>
        </div>
    </form>
</body>
</html>
