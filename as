import React, { useState } from 'react';
import { CONTACTS } from '../constants';
import { Icon } from './Icon';

export const Contact: React.FC = () => {
  const [formState, setFormState] = useState({ name: '', phone: '', message: '' });
  const [isSubmitting, setIsSubmitting] = useState(false);
  const [submitted, setSubmitted] = useState(false);

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault();
    setIsSubmitting(true);
    // Simulate API call
    setTimeout(() => {
      setIsSubmitting(false);
      setSubmitted(true);
      setFormState({ name: '', phone: '', message: '' });
    }, 1500);
  };

  return (
    <section id="contact" className="relative py-24 bg-stone-900 text-white overflow-hidden">
        {/* Background texture and gradient */}
        <div className="absolute inset-0 bg-gradient-to-br from-stone-900 via-agro-900/20 to-stone-900 z-0"></div>
        <div className="absolute inset-0 opacity-10 pointer-events-none z-0" 
             style={{ 
                 backgroundImage: "radial-gradient(#ffffff 1px, transparent 1px)",
                 backgroundSize: "30px 30px"
             }}>
        </div>
        
        {/* Decorative elements */}
        <div className="absolute -top-24 -right-24 w-96 h-96 bg-agro-500 rounded-full mix-blend-overlay filter blur-3xl opacity-10"></div>
        <div className="absolute -bottom-24 -left-24 w-96 h-96 bg-yellow-600 rounded-full mix-blend-overlay filter blur-3xl opacity-10"></div>

      <div className="container mx-auto px-6 relative z-10">
        <div className="grid grid-cols-1 lg:grid-cols-2 gap-16 items-center">
          
          {/* Contact Info */}
          <div>
            <span className="text-agro-400 font-bold uppercase tracking-wider text-sm mb-2 block">Контакты</span>
            <h2 className="text-4xl md:text-5xl font-serif font-bold mb-6">Свяжитесь с нами</h2>
            <p className="text-stone-300 mb-10 text-lg leading-relaxed">
              Готовы сделать заказ или нужна консультация зоотехника? 
              <br/>Оставьте заявку, и мы перезвоним в течение 15 минут.
            </p>

            <div className="space-y-8 bg-white/5 p-8 rounded-3xl border border-white/10 backdrop-blur-sm">
              <div className="flex items-start group">
                <div className="w-12 h-12 bg-agro-700/50 group-hover:bg-agro-600 rounded-xl flex items-center justify-center shrink-0 mr-6 transition-colors border border-agro-600/30">
                    <Icon name="phone" className="w-6 h-6 text-white" />
                </div>
                <div>
                  <h4 className="text-sm font-bold text-agro-200 mb-1 uppercase tracking-wide">Телефон</h4>
                  <a href={`tel:${CONTACTS.phone}`} className="text-2xl text-white hover:text-agro-300 transition-colors font-serif block">
                    {CONTACTS.phone}
                  </a>
                  <p className="text-stone-400 text-sm mt-1">{CONTACTS.workingHours}</p>
                </div>
              </div>

              <div className="flex items-start group">
                <div className="w-12 h-12 bg-agro-700/50 group-hover:bg-agro-600 rounded-xl flex items-center justify-center shrink-0 mr-6 transition-colors border border-agro-600/30">
                   <svg className="w-6 h-6 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path strokeLinecap="round" strokeLinejoin="round" strokeWidth="2" d="M3 8l7.89 5.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z"></path></svg>
                </div>
                <div>
                  <h4 className="text-sm font-bold text-agro-200 mb-1 uppercase tracking-wide">Email</h4>
                  <a href={`mailto:${CONTACTS.email}`} className="text-lg text-white hover:text-agro-300 transition-colors">
                    {CONTACTS.email}
                  </a>
                </div>
              </div>

              <div className="flex items-start group">
                <div className="w-12 h-12 bg-agro-700/50 group-hover:bg-agro-600 rounded-xl flex items-center justify-center shrink-0 mr-6 transition-colors border border-agro-600/30">
                   <svg className="w-6 h-6 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path strokeLinecap="round" strokeLinejoin="round" strokeWidth="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z"></path><path strokeLinecap="round" strokeLinejoin="round" strokeWidth="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z"></path></svg>
                </div>
                <div>
                  <h4 className="text-sm font-bold text-agro-200 mb-1 uppercase tracking-wide">Адрес производства</h4>
                  <p className="text-stone-300">
                    {CONTACTS.address}
                  </p>
                </div>
              </div>
            </div>
          </div>

          {/* Form */}
          <div className="bg-white rounded-3xl p-8 lg:p-10 text-stone-800 shadow-2xl relative">
            <div className="absolute top-0 right-0 w-24 h-24 bg-agro-100 rounded-bl-full rounded-tr-3xl -z-10"></div>

            {submitted ? (
              <div className="h-full flex flex-col items-center justify-center text-center py-10 animate-fade-in-up">
                <div className="w-20 h-20 bg-green-100 rounded-full flex items-center justify-center mb-6">
                  <Icon name="check" className="w-10 h-10 text-green-600" />
                </div>
                <h3 className="text-2xl font-bold mb-2">Заявка принята!</h3>
                <p className="text-stone-500">Менеджер свяжется с вами в ближайшее время.</p>
                <button onClick={() => setSubmitted(false)} className="mt-8 text-agro-600 underline hover:text-agro-800 font-semibold">
                    Отправить еще одну
                </button>
              </div>
            ) : (
              <form onSubmit={handleSubmit} className="space-y-6">
                <h3 className="text-2xl font-bold mb-6 text-stone-900">Оставить заявку</h3>
                
                <div>
                  <label htmlFor="name" className="block text-sm font-medium text-stone-700 mb-2">Ваше имя</label>
                  <input
                    type="text"
                    id="name"
                    required
                    value={formState.name}
                    onChange={(e) => setFormState({...formState, name: e.target.value})}
                    className="w-full px-4 py-3 rounded-xl border border-stone-200 focus:border-agro-500 focus:ring-2 focus:ring-agro-200 outline-none transition-all bg-stone-50 hover:bg-white"
                    placeholder="Иван Иванович"
                  />
                </div>

                <div>
                  <label htmlFor="phone" className="block text-sm font-medium text-stone-700 mb-2">Номер телефона</label>
                  <input
                    type="tel"
                    id="phone"
                    required
                    value={formState.phone}
                    onChange={(e) => setFormState({...formState, phone: e.target.value})}
                    className="w-full px-4 py-3 rounded-xl border border-stone-200 focus:border-agro-500 focus:ring-2 focus:ring-agro-200 outline-none transition-all bg-stone-50 hover:bg-white"
                    placeholder="+7 (___) ___-__-__"
                  />
                </div>

                <div>
                  <label htmlFor="message" className="block text-sm font-medium text-stone-700 mb-2">Комментарий</label>
                  <textarea
                    id="message"
                    rows={4}
                    value={formState.message}
                    onChange={(e) => setFormState({...formState, message: e.target.value})}
                    className="w-full px-4 py-3 rounded-xl border border-stone-200 focus:border-agro-500 focus:ring-2 focus:ring-agro-200 outline-none transition-all bg-stone-50 hover:bg-white resize-none"
                    placeholder="Какой корм и объем вас интересует?"
                  ></textarea>
                </div>

                <button
                  type="submit"
                  disabled={isSubmitting}
                  className={`w-full py-4 rounded-xl text-white font-bold text-lg shadow-lg transition-all transform hover:-translate-y-1 active:translate-y-0 ${
                    isSubmitting ? 'bg-stone-400 cursor-not-allowed' : 'bg-agro-600 hover:bg-agro-700 hover:shadow-agro-600/30'
                  }`}
                >
                  {isSubmitting ? 'Отправка...' : 'Отправить заявку'}
                </button>
                
                <p className="text-xs text-stone-400 text-center">
                    Нажимая кнопку, вы соглашаетесь с политикой обработки персональных данных.
                </p>
              </form>
            )}
          </div>
        </div>
      </div>
    </section>
  );
};
