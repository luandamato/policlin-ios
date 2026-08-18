import Foundation

struct MedicalGuideFilterResponse: Codable, BaseResponseProtocol {
    var msgInterna: String?
    var msgExterna: String?
    var codAcao: Int?

    var plano: Plano?
    var cidade: Cidade?
    var especialidadeServico: EspecialidadeServico?
    var classeProfissional: ClasseProfissional?
    var tipoServico: TipoServico?
    var tipoEstabelecimento: TipoEstabelecimento?
    var qualificacao: Qualificacao?
}

struct Cidade: Codable, BaseResponseProtocol {
    var msgInterna: String?
    var msgExterna: String?
    var codAcao: Int?

    var lista: [CidadeLista]?
}

struct CidadeLista: Codable {
    var codigo_Cidade: String?
    var descricao_Cidade: String?

    enum CodingKeys: String, CodingKey {
        case codigo_Cidade
        case descricao_Cidade
    }
}

struct ClasseProfissional: Codable, BaseResponseProtocol {
    var msgInterna: String?
    var msgExterna: String?
    var codAcao: Int?

    var lista: [ClasseProfissionalLista]?
}

struct ClasseProfissionalLista: Codable {
    var Codigo_ClasseProfissional: String?
    var Descricao_ClasseProfissional: String?

    enum CodingKeys: String, CodingKey {
        case Codigo_ClasseProfissional
        case Descricao_ClasseProfissional
    }
}

struct EspecialidadeServico: Codable, BaseResponseProtocol {
    var msgInterna: String?
    var msgExterna: String?
    var codAcao: Int?

    var lista: [EspecialidadeServicoLista]?
}

struct EspecialidadeServicoLista: Codable {
    var Codigo_Especialidade_Servicos: String?
    var Descricao_Especialidade_Servicos: String?
    var Tipo_Especialidade_Servicos: String?

    enum CodingKeys: String, CodingKey {
        case Codigo_Especialidade_Servicos
        case Descricao_Especialidade_Servicos
        case Tipo_Especialidade_Servicos
    }
}

struct Plano: Codable, BaseResponseProtocol {
    var msgInterna: String?
    var msgExterna: String?
    var codAcao: Int?

    var lista: [PlanoLista]?
}

struct PlanoLista: Codable {
    var Codigo_Guia: String?
    var Codigo_Plano: String?
    var Descricao_Plano: String?

    enum CodingKeys: String, CodingKey {
        case Codigo_Guia
        case Codigo_Plano
        case Descricao_Plano
    }
}

struct Qualificacao: Codable, BaseResponseProtocol {
    var msgInterna: String?
    var msgExterna: String?
    var codAcao: Int?

    var lista: [QualificacaoLista]?
}

struct QualificacaoLista: Codable {
    var imgQualificacao: String?
    var desc: String?
    var cod: String?

    // Controle interno do app.
    // Não faz parte do JSON.
    var isSelected = false

    enum CodingKeys: String, CodingKey {
        case imgQualificacao
        case desc
        case cod
    }
}

struct TipoEstabelecimento: Codable, BaseResponseProtocol {
    var msgInterna: String?
    var msgExterna: String?
    var codAcao: Int?

    var lista: [TipoEstabelecimentoLista]?
}

struct TipoEstabelecimentoLista: Codable {
    var Codigo_TipoEstabelecimento: String?
    var Descricao_TipoEstabelecimento: String?

    enum CodingKeys: String, CodingKey {
        case Codigo_TipoEstabelecimento
        case Descricao_TipoEstabelecimento
    }
}

struct TipoServico: Codable, BaseResponseProtocol {
    var msgInterna: String?
    var msgExterna: String?
    var codAcao: Int?

    var lista: [TipoServicoLista]?
}

struct TipoServicoLista: Codable {
    var Codigo_TipoServico: String?
    var Descricao_TipoServico: String?

    enum CodingKeys: String, CodingKey {
        case Codigo_TipoServico
        case Descricao_TipoServico
    }
}
