<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="qlNhanVien.aspx.cs" Inherits="lab04.qlNhanVien" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
        }
        .auto-style3 {
            width: 378px;
        }
        .auto-style4 {
            width: 116px;
        }
        .auto-style5 {
            height: 26px;
            text-align: center;
        }
        .auto-style6 {
            height: 29px;
        }
        .auto-style7 {
            width: 378px;
            height: 29px;
        }
        .auto-style8 {
            width: 116px;
            height: 29px;
        }
        .auto-style9 {
            font-size: large;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div width: 900px; margin: 0 auto >
            <asp:SqlDataSource ID="dsNhanVien" runat="server" ConnectionString="<%$ ConnectionStrings:QLNhanVienConnectionString2 %>" SelectCommand="SELECT * FROM [NhanVien]" DeleteCommand="DELETE FROM [NhanVien] WHERE [MaNV] = @MaNV" InsertCommand="INSERT INTO [NhanVien] ([MaNV], [HoTen], [NgaySinh], [GioiTinh], [DiaChi], [DienThoai], [Email], [MaPhong]) VALUES (@MaNV, @HoTen, @NgaySinh, @GioiTinh, @DiaChi, @DienThoai, @Email, @MaPhong)" UpdateCommand="UPDATE [NhanVien] SET [HoTen] = @HoTen, [NgaySinh] = @NgaySinh, [GioiTinh] = @GioiTinh, [DiaChi] = @DiaChi, [DienThoai] = @DienThoai, [Email] = @Email, [MaPhong] = @MaPhong WHERE [MaNV] = @MaNV">
                <DeleteParameters>
                    <asp:Parameter Name="MaNV" Type="String" />
                </DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="MaNV" Type="String" />
                    <asp:Parameter Name="HoTen" Type="String" />
                    <asp:Parameter DbType="Date" Name="NgaySinh" />
                    <asp:Parameter Name="GioiTinh" Type="String" />
                    <asp:Parameter Name="DiaChi" Type="String" />
                    <asp:Parameter Name="DienThoai" Type="String" />
                    <asp:Parameter Name="Email" Type="String" />
                    <asp:Parameter Name="MaPhong" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="HoTen" Type="String" />
                    <asp:Parameter DbType="Date" Name="NgaySinh" />
                    <asp:Parameter Name="GioiTinh" Type="String" />
                    <asp:Parameter Name="DiaChi" Type="String" />
                    <asp:Parameter Name="DienThoai" Type="String" />
                    <asp:Parameter Name="Email" Type="String" />
                    <asp:Parameter Name="MaPhong" Type="String" />
                    <asp:Parameter Name="MaNV" Type="String" />
                </UpdateParameters>
            </asp:SqlDataSource>
            <asp:SqlDataSource ID="dsPhongBan" runat="server" ConnectionString="<%$ ConnectionStrings:QLNhanVienConnectionString %>" DeleteCommand="DELETE FROM [PhongBan] WHERE [MaPhong] = @MaPhong" InsertCommand="INSERT INTO [PhongBan] ([MaPhong], [TenPhong]) VALUES (@MaPhong, @TenPhong)" SelectCommand="SELECT * FROM [PhongBan]" UpdateCommand="UPDATE [PhongBan] SET [TenPhong] = @TenPhong WHERE [MaPhong] = @MaPhong">
                <DeleteParameters>
                    <asp:Parameter Name="MaPhong" Type="String" />
                </DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="MaPhong" Type="String" />
                    <asp:Parameter Name="TenPhong" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="TenPhong" Type="String" />
                    <asp:Parameter Name="MaPhong" Type="String" />
                </UpdateParameters>
            </asp:SqlDataSource>
            <asp:SqlDataSource ID="dsNVPB" runat="server" ConnectionString="<%$ ConnectionStrings:QLNhanVienConnectionString %>" SelectCommand="SELECT * FROM [NhanVien] WHERE ([MaNV] = @MaNV)">
                <SelectParameters>
                    <asp:ControlParameter ControlID="txtMaNV" Name="MaNV" PropertyName="Text" Type="String" />
                </SelectParameters>
            </asp:SqlDataSource>
            <br />
            <div margin-bottom: 20px>                
                     
                <table align="center" class="auto-style1" style="border: 1px solid Black" cellspacing="0" cellpadding="6">
                    <tr>
                        <td class="auto-style9" colspan="4" style="border-bottom-style: solid; border-bottom-width: 1px; border-bottom-color: Black"><strong>THÊM NHÂN VIÊN MỚI</strong></td>
                    </tr>
                    <tr>
                        <td class="auto-style2">Mã nhân viên:</td>
                        <td class="auto-style3">
                            <asp:TextBox ID="txtMaNV" runat="server"></asp:TextBox>
                        </td>
                        <td class="auto-style4">Địa chỉ:</td>
                        <td>
                            <asp:TextBox ID="txtDiaChi" runat="server"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style6">Họ tên:</td>
                        <td class="auto-style7">
                            <asp:TextBox ID="txtHoTen" runat="server"></asp:TextBox>
                        </td>
                        <td class="auto-style8">Điện thoại:</td>
                        <td class="auto-style6">
                            <asp:TextBox ID="txtSDT" runat="server"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style2">Ngày sinh</td>
                        <td class="auto-style3">
                            <asp:TextBox ID="txtNgaySinh" runat="server" TextMode="Date"></asp:TextBox>
                        </td>
                        <td class="auto-style4">Email:</td>
                        <td>
                            <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style2">Giới tính</td>
                        <td class="auto-style3">
                            <asp:RadioButtonList ID="rdGT" runat="server">
                                <asp:ListItem Selected="True">Nam</asp:ListItem>
                                <asp:ListItem>Nữ</asp:ListItem>
                            </asp:RadioButtonList>
                        </td>
                        <td class="auto-style4">Phòng ban:</td>
                        <td>
                            <asp:DropDownList ID="ddlPhongBan" runat="server" DataSourceID="dsPhongBan" DataTextField="TenPhong" DataValueField="MaPhong">
                            </asp:DropDownList>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style5" colspan="4">
                            <asp:Button ID="btnThem" runat="server" Text="Thêm" OnClick="btnThem_Click" />
                            <asp:Button ID="btnLamMoi" runat="server" Text="Làm mới" OnClick="btnLamMoi_Click" />
                        </td>
                    </tr>
                </table>
                     
            </div>
            <br />
            <div>

                <asp:GridView ID="gvNhanVien" runat="server" AllowPaging="True" AutoGenerateColumns="False" DataKeyNames="MaNV" DataSourceID="dsNhanVien" PageSize="5">
                    <Columns>
                        <asp:BoundField DataField="MaNV" HeaderText="Mã NV" ReadOnly="True" />
                        <asp:BoundField DataField="HoTen" HeaderText="Họ tên" >
                        <ControlStyle Width="120px" />
                        </asp:BoundField>
                        <asp:TemplateField HeaderText="Ngày sinh">
                            <EditItemTemplate>
                                <asp:TextBox ID="TextBox1" TextMode="Date" runat="server" Text='<%# Bind("NgaySinh", "{0:yyyy-MM-dd}") %>'></asp:TextBox>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="Label1" runat="server" Text='<%# Bind("NgaySinh", "{0:dd/MM/yyyy}") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Giới tính">
                            <EditItemTemplate>
                                <asp:DropDownList ID="ddlEditGioiTinh" runat="server"
                                    SelectedValue='<%# Bind("GioiTinh") %>'>
                                    <asp:ListItem Value="Nam">Nam</asp:ListItem>
                                    <asp:ListItem Value="Nữ">Nữ</asp:ListItem>
                                </asp:DropDownList>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="Label2" runat="server" Text='<%# Bind("GioiTinh") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="DiaChi" HeaderText="Địa chỉ" />
                        <asp:BoundField DataField="DienThoai" HeaderText="Điện thoại" />
                        <asp:BoundField DataField="Email" HeaderText="Email" />
                        <asp:TemplateField HeaderText="Mã PB">
                            <EditItemTemplate>
                                <asp:DropDownList ID="ddlEditMaPhong" runat="server" DataSourceID="dsPhongBan" DataTextField="TenPhong" DataValueField="MaPhong" SelectedValue='<%# Bind("MaPhong") %>'></asp:DropDownList>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="Label3" runat="server" Text='<%# Bind("MaPhong") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:CommandField DeleteText="Xoá" EditText="Sửa" HeaderText="Thao tác" UpdateText="Lưu"
                            CancelText="Hủy" ShowDeleteButton="True" ShowEditButton="True" ShowHeader="True" />
                    </Columns>
                </asp:GridView>

            </div>
        </div>
    </form>
</body>
</html>
