import { Button } from "@/components/ui/button";
import Link from "next/link";

export default function Home() {
  return (
    <div className="min-h-screen bg-gradient-to-b from-blue-50 to-white">
      {/* Header */}
      <header className="bg-white shadow-sm">
        <div className="container mx-auto px-4 py-4 flex justify-between items-center">
          <div className="flex items-center space-x-2">
            <div className="w-10 h-10 bg-blue-600 rounded-full"></div>
            <span className="text-xl font-bold text-blue-900">Portugal Solidário</span>
          </div>
          <nav>
            <ul className="flex space-x-6">
              <li><Link href="#" className="text-gray-600 hover:text-blue-600">Início</Link></li>
              <li><Link href="#" className="text-gray-600 hover:text-blue-600">Oportunidades</Link></li>
              <li><Link href="#" className="text-gray-600 hover:text-blue-600">Sobre</Link></li>
              <li><Link href="#" className="text-gray-600 hover:text-blue-600">Contactos</Link></li>
            </ul>
          </nav>
          <div className="flex space-x-3">
            <Button variant="outline" asChild>
              <Link href="/login">Entrar</Link>
            </Button>
            <Button asChild>
              <Link href="/register">Registar</Link>
            </Button>
          </div>
        </div>
      </header>

      {/* Hero Section */}
      <section className="py-16 md:py-24">
        <div className="container mx-auto px-4 text-center">
          <h1 className="text-4xl md:text-6xl font-bold text-gray-900 mb-6">
            Junte-se à comunidade nacional de <span className="text-blue-600">voluntariado</span>
          </h1>
          <p className="text-xl text-gray-600 max-w-3xl mx-auto mb-10">
            Portugal Solidário é a plataforma central da Fundação INATEL para o voluntariado em Portugal. Conectamos voluntários, organizações e instituições num ecossistema colaborativo e eficiente.
          </p>
          <div className="flex flex-col sm:flex-row justify-center gap-4">
            <Button size="lg" className="px-8 py-6 text-lg" asChild>
              <Link href="/opportunities">Ver Oportunidades</Link>
            </Button>
            <Button size="lg" variant="outline" className="px-8 py-6 text-lg" asChild>
              <Link href="/register-volunteer">Ser Voluntário</Link>
            </Button>
          </div>
        </div>
      </section>

      {/* Programs Section */}
      <section className="py-16 bg-blue-50">
        <div className="container mx-auto px-4">
          <h2 className="text-3xl font-bold text-center text-gray-900 mb-12">Nossos Programas</h2>
          <div className="grid grid-cols-1 md:grid-cols-2 gap-8 max-w-5xl mx-auto">
            {/* VOLUNTÁRIO FLEX */}
            <div className="bg-white p-8 rounded-xl shadow-md border border-blue-100">
              <div className="flex items-center mb-4">
                <div className="w-12 h-12 bg-blue-100 rounded-full flex items-center justify-center mr-4">
                  <span className="text-blue-600 font-bold">VF</span>
                </div>
                <h3 className="text-2xl font-bold text-gray-900">VOLUNTÁRIO FLEX</h3>
              </div>
              <p className="text-gray-600 mb-4">
                Programa dedicado aos 5.2 milhões de trabalhadores ativos em Portugal, permitindo ações de voluntariado flexíveis adaptadas à sua disponibilidade.
              </p>
              <ul className="list-disc pl-5 text-gray-600 space-y-2 mb-6">
                <li>Ações de curta duração (30 minutos a 2 horas)</li>
                <li>Horários adaptados a profissionais (fins de semana, fins de dia)</li>
                <li>Voluntariado corporativo em parceria com empresas</li>
              </ul>
              <Button variant="outline" className="w-full" asChild>
                <Link href="/programs/voluntario-flex">Saiba Mais</Link>
              </Button>
            </div>

            {/* +PRÓXIMO */}
            <div className="bg-white p-8 rounded-xl shadow-md border border-green-100">
              <div className="flex items-center mb-4">
                <div className="w-12 h-12 bg-green-100 rounded-full flex items-center justify-center mr-4">
                  <span className="text-green-600 font-bold">+P</span>
                </div>
                <h3 className="text-2xl font-bold text-gray-900">+PRÓXIMO</h3>
              </div>
              <p className="text-gray-600 mb-4">
                Programa dedicado aos cerca de 2 milhões de reformados em Portugal, promovendo proximidade com as comunidades locais.
              </p>
              <ul className="list-disc pl-5 text-gray-600 space-y-2 mb-6">
                <li>Voluntariado de proximidade e intergeracional</li>
                <li>Mentoria e transmissão de conhecimento</li>
                <li>Atividades desportivas e sociais para seniores</li>
              </ul>
              <Button variant="outline" className="w-full" asChild>
                <Link href="/programs/mais-proximo">Saiba Mais</Link>
              </Button>
            </div>
          </div>
        </div>
      </section>

      {/* Stats Section */}
      <section className="py-16">
        <div className="container mx-auto px-4">
          <h2 className="text-3xl font-bold text-center text-gray-900 mb-12">Impacto Nacional</h2>
          <div className="grid grid-cols-1 md:grid-cols-3 gap-8 max-w-5xl mx-auto">
            <div className="text-center p-6 bg-blue-50 rounded-xl">
              <div className="text-4xl font-bold text-blue-600 mb-2">25.000+</div>
              <div className="text-gray-600">Voluntários Ativos</div>
            </div>
            <div className="text-center p-6 bg-green-50 rounded-xl">
              <div className="text-4xl font-bold text-green-600 mb-2">800+</div>
              <div className="text-gray-600">Organizações Parceiras</div>
            </div>
            <div className="text-center p-6 bg-purple-50 rounded-xl">
              <div className="text-4xl font-bold text-purple-600 mb-2">200.000+</div>
              <div className="text-gray-600">Horas Voluntárias</div>
            </div>
          </div>
        </div>
      </section>

      {/* Call to Action */}
      <section className="py-16 bg-blue-900 text-white">
        <div className="container mx-auto px-4 text-center">
          <h2 className="text-3xl font-bold mb-6">Pronto para fazer a diferença?</h2>
          <p className="text-xl mb-8 max-w-2xl mx-auto">
            Junte-se à maior comunidade de voluntariado em Portugal e contribua para um país mais solidário.
          </p>
          <div className="flex flex-col sm:flex-row justify-center gap-4">
            <Button size="lg" className="px-8 py-6 text-lg bg-white text-blue-900 hover:bg-blue-50" asChild>
              <Link href="/register-volunteer">Ser Voluntário</Link>
            </Button>
            <Button size="lg" variant="secondary" className="px-8 py-6 text-lg" asChild>
              <Link href="/register-organization">Ser Organização</Link>
            </Button>
          </div>
        </div>
      </section>

      {/* Footer */}
      <footer className="bg-gray-900 text-white py-12">
        <div className="container mx-auto px-4">
          <div className="grid grid-cols-1 md:grid-cols-4 gap-8">
            <div>
              <h4 className="font-bold text-lg mb-4">Portugal Solidário</h4>
              <p className="text-gray-400">
                A plataforma nacional de voluntariado operada pela Fundação INATEL.
              </p>
            </div>
            <div>
              <h4 className="font-bold text-lg mb-4">Links Rápidos</h4>
              <ul className="space-y-2 text-gray-400">
                <li><Link href="/opportunities" className="hover:text-white">Oportunidades</Link></li>
                <li><Link href="/programs" className="hover:text-white">Programas</Link></li>
                <li><Link href="/reports" className="hover:text-white">Relatórios</Link></li>
                <li><Link href="/about" className="hover:text-white">Sobre</Link></li>
              </ul>
            </div>
            <div>
              <h4 className="font-bold text-lg mb-4">Para Voluntários</h4>
              <ul className="space-y-2 text-gray-400">
                <li><Link href="/register-volunteer" className="hover:text-white">Registo</Link></li>
                <li><Link href="/profile" className="hover:text-white">Perfil</Link></li>
                <li><Link href="/card" className="hover:text-white">Cartão Voluntário</Link></li>
                <li><Link href="/training" className="hover:text-white">Formação</Link></li>
              </ul>
            </div>
            <div>
              <h4 className="font-bold text-lg mb-4">Para Organizações</h4>
              <ul className="space-y-2 text-gray-400">
                <li><Link href="/register-organization" className="hover:text-white">Registo</Link></li>
                <li><Link href="/dashboard" className="hover:text-white">Dashboard</Link></li>
                <li><Link href="/certification" className="hover:text-white">Certificação</Link></li>
                <li><Link href="/post-opportunity" className="hover:text-white">Publicar Oportunidade</Link></li>
              </ul>
            </div>
          </div>
          <div className="border-t border-gray-800 mt-8 pt-8 text-center text-gray-400">
            <p>© {new Date().getFullYear()} Fundação INATEL - Todos os direitos reservados</p>
          </div>
        </div>
      </footer>
    </div>
  );
}
