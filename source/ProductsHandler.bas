B4J=true
Group=Handlers
ModulesStructureVersion=1
Type=Class
Version=10.3
@EndOfDesignText@
' Index Handler class
' Version 6.00
Sub Class_Globals
	Private DB As MiniORM
	Private App As EndsMeet
	Private Method As String
	Private Request As ServletRequest
	Private Response As ServletResponse
End Sub

Public Sub Initialize
	App = Main.App
	DB.Initialize(Main.DBType, Null)
End Sub

Sub Handle (req As ServletRequest, resp As ServletResponse)
	Request = req
	Response = resp
	Method = req.Method
	Log($"${Request.Method}: ${Request.RequestURI}"$)
	Dim path As String = req.RequestURI
	If path = "/" Then
		RenderPage
	Else If path = "/hx/products/table" Then
		HandleTable
	Else If path = "/hx/products/search" Then
		HandleSearch
	Else If path = "/hx/products/add" Then
		HandleAddModal
	Else If path.StartsWith("/hx/products/edit/") Then
		HandleEditModal
	Else If path.StartsWith("/hx/products/delete/") Then
		HandleDeleteModal
	Else
		HandleProducts
	End If
End Sub

Sub Div As MiniHtml
	Return CreateTag("div")
End Sub

Sub Anchor As MiniHtml
	Return CreateTag("a")
End Sub

Sub Button As MiniHtml
	Return CreateTag("button")
End Sub

Sub Icon As MiniHtml
	Return CreateTag("i")
End Sub

Sub Span As MiniHtml
	Return CreateTag("span")
End Sub

Sub Label As MiniHtml
	Return CreateTag("label")
End Sub

Sub Input As MiniHtml
	Return CreateTag("input")
End Sub

Sub Option As MiniHtml
	Return CreateTag("option")
End Sub

Sub Dropdown As MiniHtml
	Return CreateTag("select")
End Sub

Sub Form As MiniHtml
	Return CreateTag("form")
End Sub

Private Sub H5 As MiniHtml
	Return CreateTag("h5")
End Sub

Private Sub Th As MiniHtml
	Return CreateTag("th")
End Sub

Private Sub Tr As MiniHtml
	Return CreateTag("tr")
End Sub

Private Sub Td As MiniHtml
	Return CreateTag("td")
End Sub

Private Sub Li As MiniHtml
	Return CreateTag("li")
End Sub

Sub CreateTag (Name As String) As MiniHtml
	Dim tag1 As MiniHtml
	tag1.Initialize(Name)
	Return tag1
End Sub

Private Sub RenderPage
	Dim main1 As MainView
	main1.Initialize
	main1.LoadContent(ContentContainer)
	main1.LoadSubContent(GitHubLink)
	main1.LoadModal(ModalContainer)
	main1.LoadToast(ToastContainer)

	Dim page1 As MiniHtml = main1.Render
	Dim ulist1 As MiniHtml = FindUListTag(page1)
	
	Dim list0 As MiniHtml = Li.cls("nav-item d-block d-lg-block").up(ulist1)
	Dim anchor0 As MiniHtml = Anchor.attr("href", "/help").up(list0)
	anchor0.cls("nav-link")
	anchor0.add(Icon.cls("bi bi-gear mr-2").attr("title", "API"))
	anchor0.text("API")
	
	Dim list1 As MiniHtml = Li.cls("nav-item d-block d-lg-block").up(ulist1)
	Dim anchor1 As MiniHtml = Anchor.attr("href", "/categories").up(list1)
	anchor1.cls("nav-link")
	anchor1.text("Categories")

	' Sample for adding additional menu link
	'Dim list2 As MiniHtml = Li.cls("nav-item d-block d-lg-block").up(ulist1)
	'Dim anchor2 As MiniHtml = Anchor.href("/users").up(list1)
	'anchor2.cls("nav-link")
	'anchor2.text("Users")

	Dim doc As MiniHtml
	doc.Initialize("")
	doc.Write("<!DOCTYPE html>")
	doc.Write(page1.build)
	App.WriteHtml2(Response, doc.ToString, App.ctx)
End Sub

' Retrieve ulist tag from DOM
Private Sub FindUListTag (dom As MiniHtml) As MiniHtml
	Dim body1 As MiniHtml = dom.Child(1)
	Dim nav1 As MiniHtml = body1.Child(1)
	Dim container1 As MiniHtml = nav1.Child(0)
	Dim navbar1 As MiniHtml = container1.Child(3)
	Dim ulist1 As MiniHtml = navbar1.Child(0)
	Return ulist1
End Sub

Private Sub ContentContainer As MiniHtml
	Dim content1 As MiniHtml = Div.cls("row mt-3")
	Dim col12 As MiniHtml = Div.cls("col-md-12").up(content1)
	Dim form1 As MiniHtml = Form.cls("form mb-3").up(col12)
	Dim row1 As MiniHtml = Div.cls("row").up(form1)
	Dim col1 As MiniHtml = Div.cls("col-md-6 col-lg-6").up(row1)

	Dim input_group1 As MiniHtml = col1.add(Div.cls("input-group mb-3"))
	input_group1.add(Label.attr("for", "keyword").cls("input-group-text mt-2").text("Search"))
	input_group1.add(Input.attr("type", "text").cls("form-control col-md-6 mt-2").attr("id", "keyword").attr("name", "keyword"))

	Dim searchBtn As MiniHtml = input_group1.add(Button.cls("btn btn-danger btn-md pl-3 pr-3 ml-3 mt-2").text("Submit"))
	searchBtn.attr("hx-post", "/hx/products/search")
	searchBtn.attr("hx-target", "#products-container")
	searchBtn.attr("hx-swap", "innerHTML")

	Dim col2 As MiniHtml = Div.cls("col-md-6 col-lg-6").up(row1)
	Dim div2 As MiniHtml = Div.cls("float-end mt-2").up(col2)

	'Dim anchor1 As MiniHtml = Anchor.up(div2)
	'anchor1.hrefOf("$SERVER_URL$/categories")
	'anchor1.cls("btn btn-primary me-2")
	'anchor1.add(Icon.cls("bi bi-list me-2"))
	'anchor1.text("Show Category")

	Dim button2 As MiniHtml = Button.up(div2)
	button2.cls("btn btn-success ml-2")
	button2.attr("hx-get", "/hx/products/add")
	button2.attr("hx-target", "#modal-content")
	button2.attr("hx-trigger", "click")
	button2.attr("data-bs-toggle", "modal")
	button2.attr("data-bs-target", "#modal-container")
	button2.add(Icon.cls("bi bi-plus-lg me-2"))
	button2.text("Add Product")

	Dim container1 As MiniHtml = Div.up(col12)
	container1.attr("id", "products-container")
	container1.attr("hx-get", "/hx/products/table")
	container1.attr("hx-trigger", "load")
	container1.text("Loading...")
	
	Return content1
End Sub

Private Sub GitHubLink As MiniHtml
	Dim div1 As MiniHtml = Div.cls("text-center mb-3")
	Dim anchor1 As MiniHtml = Anchor.up(div1)
	anchor1.attr("href", "https://github.com/pyhoon/pakai-server-b4j")
	anchor1.cls("text-primary mr-1")
	anchor1.attr("aria-label", "github").attr("title", "GitHub").attr("target", "_blank")
	Dim svg1 As MiniHtml = CreateTag("svg").up(anchor1)
	svg1.attr("aria-hidden", "true")
	svg1.attr("width", "24").attr("height", "24")
	svg1.attr("version", "1.1")
	svg1.attr("viewBox", "0 0 16 16")
	Dim path1 As MiniHtml = CreateTag("path").up(svg1)
	path1.attr("fill-rule", "evenodd")
	path1.attr("d", "M8 0C3.58 0 0 3.58 0 8c0 3.54 2.29 6.53 5.47 7.59.4.07.55-.17.55-.38 0-.19-.01-.82-.01-1.49-2.01.37-2.53-.49-2.69-.94-.09-.23-.48-.94-.82-1.13-.28-.15-.68-.52-.01-.53.63-.01 1.08.58 1.23.82.72 1.21 1.87.87 2.33.66.07-.52.28-.87.51-1.07-1.78-.2-3.64-.89-3.64-3.95 0-.87.31-1.59.82-2.15-.08-.2-.36-1.02.08-2.12 0 0 .67-.21 2.2.82.64-.18 1.32-.27 2-.27.68 0 1.36.09 2 .27 1.53-1.04 2.2-.82 2.2-.82.44 1.1.16 1.92.08 2.12.51.56.82 1.27.82 2.15 0 3.07-1.87 3.75-3.65 3.95.29.25.54.73.54 1.48 0 1.07-.01 1.93-.01 2.2 0 .21.15.46.55.38A8.013 8.013 0 0 0 16 8c0-4.42-3.58-8-8-8z")
	Dim anchor2 As MiniHtml = Anchor.up(div1)
	anchor2.attr("href", "https://github.com/pyhoon/pakai-server-b4j")
	anchor2.sty("text-decoration: none")
	anchor2.attr("target", "_blank")
	Span.sty("vertical-align: middle").text("GitHub").up(anchor2)
	Return div1
End Sub

Private Sub ModalContainer As MiniHtml
	Dim modal1 As MiniHtml = Div.attr("id", "modal-container")
	modal1.cls("modal fade")
	modal1.attr("tabindex", "-1")
	modal1.attr("aria-hidden", "true")
	Dim modalDialog As MiniHtml = Div.up(modal1).cls("modal-dialog modal-dialog-centered")
	Div.up(modalDialog).cls("modal-content").attr("id", "modal-content")
	Return modal1
End Sub

Private Sub ToastContainer As MiniHtml
	Dim div1 As MiniHtml = Div.cls("position-fixed end-0 p-3")
	div1.sty("z-index: 2000")
	div1.sty("bottom: 0%")
	Dim toast1 As MiniHtml = Div.attr("id", "toast-container").up(div1)
	toast1.cls("toast align-items-center text-bg-success border-0")
	toast1.attr("role", "alert")
	Dim div2 As MiniHtml = Div.cls("d-flex").up(toast1)
	Dim div3 As MiniHtml = Div.cls("toast-body").attr("id", "toast-body").up(div2)
	div3.text("Operation successful!")
	Dim button1 As MiniHtml = Button.attr("type", "button").up(div2)
	button1.cls("btn-close btn-close-white me-2 m-auto")
	button1.attr("data-bs-dismiss", "toast")
	Return div1
End Sub

' Return table HTML
Private Sub HandleTable
	App.WriteHtml(Response, CreateProductsTable.build)
End Sub

' Search product using keyword
Private Sub HandleSearch
	Dim table1 As MiniHtml = CreateTag("table").cls("table table-bordered table-hover rounded small")
	Dim thead1 As MiniHtml = CreateTag("thead").up(table1).cls("table-light")
	thead1.add(Th.sty("text-align: right; width: 50px").text("#"))
	thead1.add(Th.text("Code"))
	thead1.add(Th.text("Name"))
	thead1.add(Th.text("Category"))
	thead1.add(Th.sty("text-align: right").text("Price"))
	thead1.add(Th.sty("text-align: center; width: 120px").text("Actions"))
	Dim tbody1 As MiniHtml = table1.add(CreateTag("body"))

	DB.SQL = Main.DBOpen
	DB.Table = "tbl_products p"
	DB.Columns = Array("p.id id", "p.category_id catid", "c.category_name category", "p.product_code code", "p.product_name AS name", "p.product_price price")
	DB.Join = DB.CreateJoin("tbl_categories c", "p.category_id = c.id", "")
	Dim keyword As String = Request.GetParameter("keyword")
	If keyword <> "" Then
		DB.Where = Array("p.product_code LIKE ? Or UPPER(p.product_name) LIKE ? Or UPPER(c.category_name) LIKE ?")
		DB.Parameters = Array("%" & keyword & "%", "%" & keyword.ToUpperCase & "%", "%" & keyword.ToUpperCase & "%")
	End If
	DB.OrderBy = CreateMap("p.id": "")
	DB.Query
	For Each row As Map In DB.Results
		Dim id As Int = row.Get("id")
		Dim code As String = row.Get("code")
		Dim name As String = row.Get("name")
		Dim price As Double = row.Get("price")
		Dim category As String = row.Get("category")

		Dim tr1 As MiniHtml = Tr.up(tbody1)
		tr1.add(Td.cls("align-middle").sty("text-align: right").text(id))
		tr1.add(Td.cls("align-middle").text(code))
		tr1.add(Td.cls("align-middle").text(name))
		tr1.add(Td.cls("align-middle").text(category))
		tr1.add(Td.cls("align-middle").sty("text-align: right").text(NumberFormat2(price, 1, 2, 2, True)))
		Dim td1 As MiniHtml = tr1.add(Td.cls("align-middle text-center px-1 py-1"))

		Dim anchor1 As MiniHtml = Anchor.cls("edit text-primary mx-2").up(td1)
		anchor1.attr("hx-get", $"/hx/products/edit/${id}"$)
		anchor1.attr("hx-target", "#modal-content")
		anchor1.attr("hx-trigger", "click")
		anchor1.attr("data-bs-toggle", "modal")
		anchor1.attr("data-bs-target", "#modal-container")
		anchor1.add(Icon.cls("bi bi-pencil"))
		anchor1.attr("title", "Edit")
		
		Dim anchor2 As MiniHtml = Anchor.cls("delete text-danger mx-2").up(td1)
		anchor2.attr("hx-get", $"/hx/products/delete/${id}"$)
		anchor2.attr("hx-target", "#modal-content")
		anchor2.attr("hx-trigger", "click")
		anchor2.attr("data-bs-toggle", "modal")
		anchor2.attr("data-bs-target", "#modal-container")
		anchor2.add(Icon.cls("bi bi-trash3"))
		anchor2.attr("title", "Delete")
	Next
	DB.Close
	App.WriteHtml(Response, table1.build)
End Sub

' Add modal
Private Sub HandleAddModal
	Dim form1 As MiniHtml = Form
	form1.attr("hx-post", "/hx/products")
	form1.attr("hx-target", "#modal-messages")
	form1.attr("hx-swap", "innerHTML")

	Dim modalHeader As MiniHtml = Div.cls("modal-header").up(form1)
	modalHeader.add(H5.cls("modal-title").text("Add Product"))
	modalHeader.add(Button.attr("type", "button").cls("btn-close").attr("data-bs-dismiss", "modal"))
	
	Dim modalBody As MiniHtml = Div.cls("modal-body").up(form1)
	Div.attr("id", "modal-messages").up(modalBody)
	
	Dim group1 As MiniHtml = Div.cls("form-group").up(modalBody)
	Label.attr("for", "category1").text("Category ").up(group1).add(Span.cls("text-danger").text("*"))
	
	Dim select1 As MiniHtml = CreateCategoriesDropdown(-1)
	select1.attr("id", "category1")
	select1.attr("name", "category")
	select1.up(group1)

	Dim group2 As MiniHtml = Div.cls("form-group").up(modalBody)
	group2.add(Label.text("Code ")).add(Span.cls("text-danger").text("*"))
	group2.add(Input.attr("type", "text").attr("name", "code").cls("form-control").attr3("required"))

	Dim group3 As MiniHtml = Div.cls("form-group").up(modalBody)
	group3.add(Label.text("Name ")).add(Span.cls("text-danger").text("*"))
	group3.add(Input.attr("type", "text").attr("name", "name").cls("form-control").attr3("required"))

	Dim group4 As MiniHtml = Div.cls("form-group").up(modalBody)
	group4.add(Label.text("Price "))
	group4.add(Input.attr("type", "text").attr("name", "price").cls("form-control"))

	Dim modalFooter As MiniHtml = Div.cls("modal-footer").up(form1)
	modalFooter.add(Button.attr("type", "submit").cls("btn btn-success px-3").text("Create"))
	modalFooter.add(Input.attr("type", "button").cls("btn btn-secondary px-3").attr("data-bs-dismiss", "modal").attr("value", "Cancel"))
	App.WriteHtml(Response, form1.build)
End Sub

' Edit modal
Private Sub HandleEditModal
	Dim id As String = Request.RequestURI.SubString("/hx/products/edit/".Length)
	Dim form1 As MiniHtml = Form
	form1.attr("hx-put", $"/hx/products"$)
	form1.attr("hx-target", "#modal-messages")
	form1.attr("hx-swap", "innerHTML")
		
	DB.SQL = Main.DBOpen
	DB.Table = "tbl_products"
	DB.Columns = Array("category_id category", "product_code code", "product_name name", "product_price price")
	DB.WhereParam("id = ?", id)
	DB.Query
	If DB.Found Then
		Dim row As Map = DB.First
		Dim code As String = row.Get("code")
		Dim name As String = row.Get("name")
		Dim price As Double = row.Get("price")
		Dim category_id As Int = row.Get("category")

		Dim modalHeader As MiniHtml = Div.cls("modal-header").up(form1)
		H5.cls("modal-title").text("Edit Product").up(modalHeader)
		Button.attr("type", "button").cls("btn-close").attr("data-bs-dismiss", "modal").up(modalHeader)
		
		Dim modalBody As MiniHtml = Div.cls("modal-body").up(form1)
		Div.attr("id", "modal-messages").up(modalBody)
		Input.attr("type", "hidden").up(modalBody).attr("name", "id").attr("value", id)
		
		Dim group1 As MiniHtml = Div.cls("form-group").up(modalBody)
		Label.attr("for", "category2").text("Category ").up(group1).add(Span.cls("text-danger")).text("*")
		
		Dim select1 As MiniHtml = CreateCategoriesDropdown(category_id)
		select1.attr("id", "category2")
		select1.attr("name", "category")
		select1.up(group1)
		
		Dim group2 As MiniHtml = Div.cls("form-group").up(modalBody)
		group2.add(Label.text("Code ")).add(Span.cls("text-danger").text("*"))
		group2.add(Input.attr("type", "text").cls("form-control").attr("name", "code").attr("value", code))

		Dim group3 As MiniHtml = Div.cls("form-group").up(modalBody)
		group3.add(Label.text("Name ")).add(Span.cls("text-danger").text("*"))
		group3.add(Input.attr("type", "text").cls("form-control").attr("name", "name").attr("value", name).attr3("required"))

		Dim group4 As MiniHtml = Div.cls("form-group").up(modalBody)
		group4.add(Label.text("Price "))
		group4.add(Input.attr("type", "text").cls("form-control").attr("name", "price").attr("value", NumberFormat2(price, 1, 2, 2, False)))
		
		Dim modalFooter As MiniHtml = Div.cls("modal-footer").up(form1)
		modalFooter.add(Button.cls("btn btn-primary px-3").text("Update"))
		modalFooter.add(Input.attr("type", "button").cls("btn btn-secondary px-3").attr("data-bs-dismiss", "modal").attr("value", "Cancel"))
	End If
	DB.Close
	App.WriteHtml(Response, form1.build)
End Sub

Private Sub CreateCategoriesDropdown (selected As Int) As MiniHtml
	Dim select1 As MiniHtml = Dropdown.cls("form-select")
	select1.attr3("required")
	'select1.attr("hx-get", "/hx/categories/list")
	Dim option1 As MiniHtml = Option.up(select1)
	option1.attr("value", "")
	option1.text("Select Category")
	option1.attr3(IIf(selected < 1, "selected", ""))
	option1.attr3("disabled")

	DB.SQL = Main.DBOpen
	DB.Table = "tbl_categories"
	DB.Columns = Array("id", "category_name AS name")
	DB.Query
	For Each row As Map In DB.Results
		Dim catid As Int = row.Get("id")
		Dim catname As String = row.Get("name")
		If catid = selected Then
			Option.up(select1).attr("value", catid).text(catname).attr3("selected")
		Else
			Option.up(select1).attr("value", catid).text(catname)
		End If
	Next
	DB.Close
	Return select1
End Sub

' Delete modal
Private Sub HandleDeleteModal
	Dim id As String = Request.RequestURI.SubString("/hx/products/delete/".Length)
	Dim form1 As MiniHtml = Form
	form1.attr("hx-delete", $"/hx/products"$)
	form1.attr("hx-target", "#modal-messages")
	form1.attr("hx-swap", "innerHTML")
		
	DB.SQL = Main.DBOpen
	DB.Table = "tbl_products"
	DB.Columns = Array("id", "product_code AS code", "product_name AS name")
	DB.WhereParam("id = ?", id)
	DB.Query
	If DB.Found Then
		Dim row As Map = DB.First
		Dim code As String = row.Get("code")
		Dim name As String = row.Get("name")

		Dim modalHeader As MiniHtml = Div.cls("modal-header").up(form1)
		H5.cls("modal-title").text("Delete Product").up(modalHeader)
		Button.attr("type", "button").cls("btn-close").attr("data-bs-dismiss", "modal").up(modalHeader)
		
		Dim modalBody As MiniHtml = Div.cls("modal-body").up(form1)
		Div.attr("id", "modal-messages").up(modalBody)
		Input.attr("type", "hidden").attr("name", "id").attr("value", id).up(modalBody)
		CreateTag("p").text($"Delete (${code}) ${name}?"$).up(modalBody)
		
		Dim modalFooter As MiniHtml = Div.cls("modal-footer").up(form1)
		Button.cls("btn btn-danger px-3").text("Delete").up(modalFooter)
		Input.attr("type", "button").cls("btn btn-secondary px-3").attr("data-bs-dismiss", "modal").attr("value", "Cancel").up(modalFooter)
	End If
	DB.Close
	App.WriteHtml(Response, form1.build)
End Sub

' Handle CRUD operations
Private Sub HandleProducts
	Select Method
		Case "POST"
			' Create
			Dim code As String = Request.GetParameter("code")
			Dim name As String = Request.GetParameter("name")
			Dim tempprice As String = Request.GetParameter("price")
			Dim price As Double = IIf(tempprice.Trim = "", 0, tempprice)
			Dim category As Int = Request.GetParameter("category")

			If code = "" Or code.Trim.Length < 2 Then
				ShowAlert("Product Code must be at least 2 characters long.", "warning")
				Return
			End If
			
			' Check conflict
			Try
				DB.SQL = Main.DBOpen
				DB.Table = "tbl_products"
				DB.Where = Array("product_code = ?")
				DB.Parameters = Array(code)
				DB.Query
				If DB.Found Then
					ShowAlert("Product Code already exists!", "warning")
					DB.Close
					Return
				End If
			Catch
				Log(LastException)
				ShowAlert($"Database error: ${LastException.Message}"$, "danger")
			End Try
			' Insert new row
			Try
				DB.Reset
				DB.Columns = Array("category_id", "product_code", "product_name", "product_price", "created_date")
				DB.Parameters = Array(category, code, name, price, Main.CurrentDateTime)
				DB.Save
				ShowToast("Product", "created", "Product created successfully!", "success")
			Catch
				ShowAlert($"Database error: ${LastException.Message}"$, "danger")
			End Try
			DB.Close
		Case "PUT"
			' Update
			Dim id As Int = Request.GetParameter("id")
			Dim code As String = Request.GetParameter("code")
			Dim name As String = Request.GetParameter("name")
			Dim price As Double = Request.GetParameter("price")
			Dim category As Int = Request.GetParameter("category")
			
			If code = "" Or code.Trim.Length < 2 Then
				ShowAlert("Product Code must be at least 2 characters long.", "warning")
				Return
			End If
			
			DB.SQL = Main.DBOpen
			DB.Table = "tbl_products"
			DB.Find(id)
			If DB.Found = False Then
				ShowAlert("Product not found!", "warning")
				DB.Close
				Return
			End If

			DB.Reset
			DB.Where = Array("product_code = ?", "id <> ?")
			DB.Parameters = Array(code, id)
			DB.Query
			If DB.Found Then
				ShowAlert("Product Code already exists!", "warning")
				DB.Close
				Return
			End If
			
			' Update row
			Try
				DB.Reset
				DB.Columns = Array("category_id", "product_code", "product_name", "product_price", "modified_date")
				DB.Parameters = Array(category, code, name, price, Main.CurrentDateTime)
				DB.Id = id
				DB.Save
				ShowToast("Product", "updated", "Product updated successfully!", "info")
			Catch
				ShowAlert($"Database error: ${LastException.Message}"$, "danger")
			End Try
			DB.Close
		Case "DELETE"
			' Delete
			Dim id As Int = Request.GetParameter("id")
			
			DB.SQL = Main.DBOpen
			DB.Table = "tbl_products"
			DB.Find(id)
			If DB.Found = False Then
				ShowAlert("Product not found!", "warning")
				DB.Close
				Return
			End If

			' Delete row
			Try
				DB.Table = "tbl_products"
				DB.Id = id
				DB.Delete
				ShowToast("Product", "deleted", "Product deleted successfully!", "danger")
			Catch
				ShowAlert($"Database error: ${LastException.Message}"$, "danger")
			End Try
			DB.Close
	End Select
End Sub

Private Sub CreateProductsTable As MiniHtml
	Dim table1 As MiniHtml = CreateTag("table").cls("table table-bordered table-hover rounded small")
	Dim thead1 As MiniHtml = CreateTag("thead").up(table1)
	thead1.cls("table-light")
	thead1.add(Th.sty("text-align: right; width: 50px").text("#"))
	thead1.add(Th.text("Code"))
	thead1.add(Th.text("Name"))
	thead1.add(Th.text("Category"))
	thead1.add(Th.sty("text-align: right").text("Price"))
	thead1.add(Th.sty("text-align: center; width: 120px").text("Actions"))
	Dim tbody1 As MiniHtml = CreateTag("tbody").up(table1)

	DB.SQL = Main.DBOpen
	DB.Table = "tbl_products p"
	DB.Columns = Array("p.id id", "p.category_id catid", "c.category_name category", "p.product_code code", "p.product_name name", "p.product_price price")
	DB.Join = DB.CreateJoin("tbl_categories c", "p.category_id = c.id", "")
	DB.OrderBy = CreateMap("p.id": "")
	DB.Query
	For Each row As Map In DB.Results
		Dim tr1 As MiniHtml = CreateProductsRow(row)
		tr1.up(tbody1)
	Next
	DB.Close
	Return table1
End Sub

Private Sub CreateProductsRow (data As Map) As MiniHtml
	Dim id As Int = data.Get("id")
	Dim code As String = data.Get("code")
	Dim name As String = data.Get("name")
	Dim price As Double = data.Get("price")
	Dim category As String = data.Get("category")

	Dim tr1 As MiniHtml = Tr
	tr1.add(Td.cls("align-middle").sty("text-align: right").text(id))
	tr1.add(Td.cls("align-middle").text(code))
	tr1.add(Td.cls("align-middle").text(name))
	tr1.add(Td.cls("align-middle").text(category))
	tr1.add(Td.cls("align-middle").sty("text-align: right").text(NumberFormat2(price, 1, 2, 2, True)))
	Dim td6 As MiniHtml = Td.cls("align-middle text-center px-1 py-1").up(tr1)

	Dim anchor1 As MiniHtml = Anchor.cls("edit text-primary mx-2").up(td6)
	anchor1.attr("hx-get", $"/hx/products/edit/${id}"$)
	anchor1.attr("hx-target", "#modal-content")
	anchor1.attr("hx-trigger", "click")
	anchor1.attr("data-bs-toggle", "modal")
	anchor1.attr("data-bs-target", "#modal-container")
	anchor1.add(Icon.cls("bi bi-pencil"))
	anchor1.attr("title", "Edit")

	Dim anchor2 As MiniHtml = Anchor.cls("delete text-danger mx-2").up(td6)
	anchor2.attr("hx-get", $"/hx/products/delete/${id}"$)
	anchor2.attr("hx-target", "#modal-content")
	anchor2.attr("hx-trigger", "click")
	anchor2.attr("data-bs-toggle", "modal")
	anchor2.attr("data-bs-target", "#modal-container")
	anchor2.add(Icon.cls("bi bi-trash3"))
	anchor2.attr("title", "Delete")

	Return tr1
End Sub

Private Sub ShowAlert (message As String, status As String)
	Dim div1 As MiniHtml = Div.cls("alert alert-" & status).text(message)
	App.WriteHtml(Response, div1.build)
End Sub

Private Sub ShowToast (entity As String, action As String, message As String, status As String)
	Dim div1 As MiniHtml = Div.attr("id", "products-container")
	div1.attr("hx-swap-oob", "true")
	div1.add(CreateProductsTable)

	Dim script1 As MiniJs
	script1.Initialize
	script1.AddCustomEventDispatch("entity:changed", _
	CreateMap( _
	"entity": entity, _
	"action": action, _
	"message": message, _
	"status": status))

	App.WriteHtml(Response, div1.build & CRLF & script1.Generate)
End Sub