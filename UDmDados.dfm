object dmDados: TdmDados
  OnCreate = DataModuleCreate
  Height = 504
  Width = 640
  object FDConnection1: TFDConnection
    Params.Strings = (
      'User_Name=postgres'
      'Password=senha'
      'Server=localhost'
      'Port=5433'
      'DriverID=PG')
    Connected = True
    Left = 56
    Top = 320
  end
  object FDPhysPgDriverLink1: TFDPhysPgDriverLink
    VendorLib = 'C:\Program Files\PostgreSQL\18\bin\libpq.dll'
    Left = 56
    Top = 432
  end
  object FDGUIxWaitCursor1: TFDGUIxWaitCursor
    Provider = 'Forms'
    Left = 56
    Top = 376
  end
  object qryClientes: TFDQuery
    Active = True
    Connection = FDConnection1
    SQL.Strings = (
      'SELECT * FROM cliente ORDER BY nome')
    Left = 24
    Top = 16
  end
  object dsClientes: TDataSource
    DataSet = qryClientes
    Left = 24
    Top = 72
  end
  object qryPedidos: TFDQuery
    IndexFieldNames = 'id_cliente'
    MasterSource = dsClientes
    Connection = FDConnection1
    SQL.Strings = (
      'SELECT '
      '    p.id, '
      '    p.id_cliente, '
      '    c.nome AS nome_cliente, '
      
        '    CAST(p.descricao AS VARCHAR(255)) AS descricao, -- O segredo' +
        ' est'#225' aqui!'
      '    p.valor_total, '
      '    p.data_pedido'
      'FROM pedido p'
      'INNER JOIN cliente c ON (c.id = p.id_cliente)'
      'ORDER BY p.id DESC')
    Left = 104
    Top = 16
  end
  object dsPedidos: TDataSource
    DataSet = qryPedidos
    Left = 104
    Top = 72
  end
  object qryProdutos: TFDQuery
    Active = True
    MasterSource = dsClientes
    MasterFields = 'id'
    Connection = FDConnection1
    SQL.Strings = (
      'SELECT * FROM produto ORDER BY nome')
    Left = 176
    Top = 16
  end
  object dsProdutos: TDataSource
    DataSet = qryProdutos
    Left = 176
    Top = 72
  end
end
