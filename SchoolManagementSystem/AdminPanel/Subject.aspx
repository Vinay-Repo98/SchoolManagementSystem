<%@ Page Title="" Language="C#" MasterPageFile="~/AdminPanel/AdminMaster.Master" AutoEventWireup="true" CodeBehind="Subject.aspx.cs" Inherits="SchoolManagementSystem.AdminPanel.Subject" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="background-image:url('/Image/bg4.jpg'); width:100%; height:100vh; background-repeat:no-repeat; background-size:cover; background-attachment:fixed;">
        <div class="container p-md-4 p-sm-4">
            <div>
                <asp:Label ID="lblMsg" runat="server"></asp:Label>
            </div>

            <h2 class="text-center">Classwise Subject Page</h2>

            <div class="row mb-3 mr-lg-5 ml-lg-5 mt-md-5">
                <div class="col-md-6">
                    <asp:Label ID="lblClassName" runat="server" Text="Select Class" Font-Bold="true" Font-Size="Large"></asp:Label>
                    <asp:DropDownList ID="ddlClassName" runat="server" AutoPostBack="true" CssClass="form-control" AppendDataBoundItems="true" OnSelectedIndexChanged="ddlClassName_SelectedIndexChanged" ToolTip="Please Select">
                        <asp:ListItem Text="Please Select" Value="0"></asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvClassFees" runat="server" ErrorMessage="Annual Class Fees is Required!!!" ControlToValidate="ddlClassName" Display="Dynamic" ForeColor="Red" InitialValue="0" SetFocusOnError="True"></asp:RequiredFieldValidator>
                </div>

                <div class="col-md-6">
                    <asp:Label ID="lblClassSubject" runat="server" Text="Subject" Font-Bold="true" Font-Size="Large"></asp:Label>
                    <asp:TextBox ID="txtClassSubject" runat="server" CssClass="form-control" placeholder="Enter Subject Name" required MaxLength="15"></asp:TextBox>
                </div>
            </div>

            <div class="row mb-3 mr-lg-5 ml-lg-5">
                <div class="col-md-3 col-md-offset-2 mb-3">
                    <asp:Button ID="btnClass" runat="server" Text="Add Subject" Enabled="false" CssClass="btn btn-primary btn-block" BackColor="#5558C9" OnClick="btnClass_Click" />
                </div>
            </div>

            <div class="row mb-3 mr-lg-5 ml-lg-5">
                <div class="col-md-8">
                    <asp:GridView ID="gvClassSubject" runat="server" CssClass="table table-hover table-bordered" AllowPaging="True" PageSize="5" AutoGenerateColumns="False"
                        DataKeyNames="SUBJECT_ID" EmptyDataText="No Records Found!!!" OnPageIndexChanging="gvClassSubject_PageIndexChanging" OnRowCancelingEdit="gvClassSubject_RowCancelingEdit" 
                        OnRowEditing="gvClassSubject_RowEditing" OnRowUpdating="gvClassSubject_RowUpdating" >
                        <Columns>
                            <asp:BoundField DataField="SR.NO" HeaderText="SR.NO" ReadOnly="True">
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:BoundField>

                            <asp:TemplateField HeaderText="CLASS NAME">
                                <EditItemTemplate>
                                    <asp:DropDownList ID="ddlEditClassName" runat="server" CssClass="form-control" DataSourceID="SDSSubjects" DataTextField="CLASS_NAME" DataValueField="CLASS_ID" SelectedValue='<%# Eval("CLASS_ID") %>'>
                                    </asp:DropDownList>
                                    <asp:SqlDataSource ID="SDSSubjects" runat="server" ConnectionString="<%$ ConnectionStrings:SchoolMS %>" SelectCommand="Select * From [ADD_CLASS_TABLE]"></asp:SqlDataSource>
                                </EditItemTemplate>
                                <ItemTemplate>
                                    <asp:Label ID="lblEditClassName" runat="server" Text='<%# Eval("CLASS_NAME") %>'></asp:Label>
                                </ItemTemplate>
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="SUBJECT NAME">
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtEditSubject" runat="server" CssClass="form-control" MaxLength="15" Text='<%# Eval("SUBJECT_NAME") %>'></asp:TextBox>
                                </EditItemTemplate>
                                <ItemTemplate>
                                    <asp:Label ID="lblEditSubject" runat="server" Text='<%# Eval("SUBJECT_NAME") %>'></asp:Label>
                                </ItemTemplate>
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:TemplateField>

                            <asp:CommandField CausesValidation="False" HeaderText="ACTION" ShowEditButton="True">
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:CommandField>
                        </Columns>

                        <HeaderStyle BackColor="#5558C9" ForeColor="White"/>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
