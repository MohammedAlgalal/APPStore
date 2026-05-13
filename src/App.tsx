/**
 * @license
 * SPDX-License-Identifier: Apache-2.0
 */

import { ShoppingBag, Heart, Star, LayoutGrid, List as ListIcon, Search, Moon, Sun, ArrowLeft, RefreshCw, Trash2, Plus, ShoppingCart, ChevronRight, Database } from 'lucide-react';
import { motion, AnimatePresence } from 'motion/react';
import { useState, useEffect } from 'react';

export default function App() {
  const [activeTab, setActiveTab] = useState('home');
  const [isDarkMode] = useState(true);
  const [selectedProduct, setSelectedProduct] = useState<any>(null);
  const [cartItems, setCartItems] = useState<any[]>([]);
  const [isLoggedIn, setIsLoggedIn] = useState(false);

  const mockProducts = [
    { id: 1, title: 'Elite Macbook Pro', price: 2499, category: 'Laptops', rating: 4.9, img: '💻' },
    { id: 2, title: 'iPhone 15 Pro Max', price: 1199, category: 'Phones', rating: 4.8, img: '📱' },
    { id: 3, title: 'Sony WH-1000XM5', price: 399, category: 'Audio', rating: 4.7, img: '🎧' },
    { id: 4, title: 'Apple Watch Ultra', price: 799, category: 'Wearables', rating: 4.9, img: '⌚' },
  ];

  const handleProductClick = (product: any) => {
    setSelectedProduct(product);
    setActiveTab('details');
  };

  const addToCart = (product: any) => {
    setCartItems(prev => [...prev, product]);
  };

  const removeFromCart = (id: number) => {
    setCartItems(prev => prev.filter(item => item.id !== id));
  };

  const totalPrice = cartItems.reduce((acc, item) => acc + item.price, 0);

  return (
    <div className={`min-h-screen ${isDarkMode ? 'bg-[#050505]' : 'bg-slate-100'} flex items-center justify-center p-4 font-sans text-white transition-colors duration-500`}>
      <div className="max-w-6xl w-full bg-[#0a0a0a] rounded-[3rem] overflow-hidden shadow-[0_0_150px_rgba(187,134,252,0.15)] border border-white/5 flex flex-col lg:flex-row">
        
        {/* Mobile Device Mockup */}
        <div className="lg:w-2/5 p-12 bg-black/60 flex items-center justify-center border-b lg:border-b-0 lg:border-r border-white/5">
           <div className="w-[320px] h-[680px] bg-black rounded-[4rem] border-[14px] border-[#111] relative shadow-2xl overflow-hidden flex flex-col ring-1 ring-white/10">
              
              {/* Dynamic Island */}
              <div className="absolute top-0 left-1/2 -translate-x-1/2 w-32 h-8 bg-black rounded-b-3xl z-50 flex items-center justify-center gap-1.5">
                <div className="w-2 h-2 bg-blue-500/20 rounded-full"></div>
              </div>

              {/* Status Bar */}
              <div className="h-12 w-full pt-6 flex justify-between px-10 text-[12px] font-black opacity-90">
                <span>9:41</span>
                <div className="flex gap-2 items-center">
                  <RefreshCw size={12} className="text-[#03DAC6]" />
                  <div className="w-6 h-3 bg-white rounded-[2px]"></div>
                </div>
              </div>

              {/* Mock App Content */}
              <AnimatePresence mode="wait">
                {!isLoggedIn && (
                  <motion.div 
                    initial={{ opacity: 0 }}
                    animate={{ opacity: 1 }}
                    exit={{ opacity: 0, scale: 0.9 }}
                    key="auth"
                    className="flex-1 bg-gradient-to-b from-[#1a1a1a] to-black flex flex-col items-center justify-center p-10 text-center"
                  >
                    <div className="w-20 h-20 bg-purple-500/10 rounded-2xl border border-purple-500/30 flex items-center justify-center mb-8">
                       <Database size={32} className="text-purple-500" />
                    </div>
                    <h2 className="text-xl font-black mb-10 tracking-tight italic">JOIN THE ELITE</h2>
                    <div className="w-full space-y-4">
                      <div className="h-12 bg-white/5 rounded-xl border border-white/10"></div>
                      <div className="h-12 bg-white/5 rounded-xl border border-white/10"></div>
                      <motion.button 
                        whileHover={{ scale: 1.02 }}
                        onClick={() => { setIsLoggedIn(true); setActiveTab('home'); }}
                        className="w-full bg-[#BB86FC] py-4 rounded-xl text-black font-black text-sm"
                      >
                         SIGN IN NOW
                      </motion.button>
                    </div>
                  </motion.div>
                )}

                {isLoggedIn && activeTab === 'home' && (
                  <motion.div 
                    initial={{ opacity: 0 }}
                    animate={{ opacity: 1 }}
                    exit={{ opacity: 0, x: -50 }}
                    key="home"
                    className="flex-1 bg-[#0a0a0a] flex flex-col items-center justify-center p-8 text-center"
                  >
                    <motion.div 
                      initial={{ scale: 0.8, rotate: -10 }}
                      animate={{ scale: 1, rotate: 0 }}
                      className="w-32 h-32 bg-gradient-to-br from-[#BB86FC] to-[#6200EE] rounded-[2.5rem] flex items-center justify-center shadow-[0_20px_50px_rgba(187,134,252,0.3)] mb-10"
                    >
                      <ShoppingBag size={56} className="text-white" />
                    </motion.div>
                    
                    <h1 className="text-4xl font-black tracking-tighter mb-2 italic">SMART STORE</h1>
                    <p className="text-[#BB86FC] text-[10px] font-black tracking-[0.3em] mb-14 uppercase">Elite Selection 2026</p>
                    
                    <div className="w-full space-y-4">
                      <motion.button 
                        whileHover={{ y: -2 }}
                        whileTap={{ scale: 0.98 }}
                        onClick={() => setActiveTab('list')}
                        className="w-full bg-[#BB86FC] text-black py-4.5 rounded-2xl font-black text-sm shadow-xl flex items-center justify-center gap-2"
                      >
                         START EXPLORING <ChevronRight size={18} />
                      </motion.button>
                      <button className="w-full bg-white/5 border border-white/10 text-white py-4.5 rounded-2xl font-black text-sm uppercase tracking-widest">
                        My Wishlist
                      </button>
                    </div>

                    <div className="mt-16 flex gap-12 border-t border-white/5 pt-8 w-full justify-center">
                      <div className="text-center">
                        <div className="text-xl font-black">950+</div>
                        <div className="text-[9px] text-slate-500 font-black uppercase tracking-wider">Premium Items</div>
                      </div>
                      <div className="text-center">
                        <div className="text-xl font-black text-[#03DAC6]">4.98</div>
                        <div className="text-[9px] text-slate-500 font-black uppercase tracking-wider">Top Rated</div>
                      </div>
                    </div>
                  </motion.div>
                )}

                {activeTab === 'list' && (
                  <motion.div 
                    initial={{ opacity: 0, x: 50 }}
                    animate={{ opacity: 1, x: 0 }}
                    exit={{ opacity: 0, x: -50 }}
                    key="list"
                    className="flex-1 bg-[#0a0a0a] flex flex-col pt-4"
                  >
                    <div className="px-8 flex justify-between items-center mb-6">
                      <button onClick={() => setActiveTab('home')} className="w-10 h-10 bg-white/5 rounded-xl flex items-center justify-center"><ArrowLeft size={20}/></button>
                      <h3 className="font-black text-xs tracking-[0.2em]">ELITE GEAR</h3>
                      <button onClick={() => setActiveTab('cart')} className="relative w-10 h-10 bg-white/5 rounded-xl flex items-center justify-center text-[#03DAC6]">
                        <ShoppingCart size={20}/>
                        {cartItems.length > 0 && <span className="absolute -top-1 -right-1 bg-red-500 text-white text-[8px] w-4 h-4 rounded-full flex items-center justify-center font-black">{cartItems.length}</span>}
                      </button>
                    </div>

                    <div className="px-8 mb-6">
                      <div className="bg-white/5 rounded-2xl p-4 flex items-center gap-3 border border-white/5 shadow-inner">
                        <Search size={18} className="text-slate-500" />
                        <span className="text-slate-500 text-sm font-bold italic">Search luxury store...</span>
                      </div>
                    </div>

                    <div className="flex-1 overflow-y-auto px-8 pb-32">
                      <div className="grid grid-cols-2 gap-5">
                        {mockProducts.map((p) => (
                          <motion.div 
                            key={p.id}
                            whileTap={{ scale: 0.95 }}
                            onClick={() => handleProductClick(p)}
                            className="bg-[#111] rounded-[2rem] p-4 border border-white/5 shadow-2xl relative"
                          >
                            <div className="aspect-square bg-gradient-to-br from-white/5 to-white/10 rounded-2xl mb-4 flex items-center justify-center text-4xl shadow-inner">
                              {p.img}
                            </div>
                            <div className="text-[#BB86FC] text-[8px] font-black tracking-widest mb-1 uppercase">{p.category}</div>
                            <div className="font-black text-[13px] mb-3 leading-tight line-clamp-1">{p.title}</div>
                            <div className="flex justify-between items-center">
                              <span className="font-black text-md">${p.price}</span>
                              <div className="w-8 h-8 bg-[#BB86FC]/10 rounded-xl flex items-center justify-center text-[#BB86FC]"><Plus size={16}/></div>
                            </div>
                          </motion.div>
                        ))}
                      </div>
                    </div>
                  </motion.div>
                )}

                {activeTab === 'details' && selectedProduct && (
                  <motion.div 
                   initial={{ opacity: 0, y: 100 }}
                   animate={{ opacity: 1, y: 0 }}
                   exit={{ opacity: 0, y: 100 }}
                   key="details"
                   className="flex-1 bg-[#0a0a0a] flex flex-col"
                  >
                    <div className="h-[340px] bg-gradient-to-b from-white/10 to-transparent relative">
                      <div className="absolute top-6 left-8 right-8 flex justify-between z-10">
                        <button onClick={() => setActiveTab('list')} className="w-10 h-10 bg-black/50 backdrop-blur-md rounded-xl flex items-center justify-center"><ArrowLeft size={20}/></button>
                        <button className="w-10 h-10 bg-black/50 backdrop-blur-md rounded-xl flex items-center justify-center text-red-500"><Heart size={20}/></button>
                      </div>
                      <div className="w-full h-full flex items-center justify-center text-9xl">
                        {selectedProduct.img}
                      </div>
                    </div>
                    <div className="flex-1 bg-[#0a0a0a] rounded-t-[3rem] -mt-12 p-8 shadow-[0_-20px_50px_rgba(0,0,0,0.5)] border-t border-white/10">
                       <h2 className="text-2xl font-black mb-2">{selectedProduct.title}</h2>
                       <div className="flex gap-4 mb-6">
                         <span className="bg-[#BB86FC]/10 text-[#BB86FC] px-3 py-1 rounded-full text-[10px] font-black uppercase tracking-wider">{selectedProduct.category}</span>
                         <div className="flex items-center gap-1 text-amber-400 font-black text-xs">
                           <Star size={12} fill="currentColor" /> {selectedProduct.rating}
                         </div>
                       </div>
                       <p className="text-slate-400 text-sm font-medium leading-relaxed mb-8">
                         Premium high-end performance device with cutting edge technology and elite craftsmanship. Pure power in your hands.
                       </p>
                       
                       <div className="mt-auto pt-4 flex gap-4">
                         <div className="flex-1">
                            <div className="text-slate-500 text-[10px] font-black uppercase mb-1">Elite Price</div>
                            <div className="text-2xl font-black">${selectedProduct.price}</div>
                         </div>
                         <button 
                          onClick={() => addToCart(selectedProduct)}
                          className="flex-[2] bg-[#BB86FC] text-black rounded-2xl font-black text-sm flex items-center justify-center gap-2 shadow-xl shadow-[#BB86FC]/20"
                         >
                           ADD TO CART <ShoppingCart size={18} />
                         </button>
                       </div>
                    </div>
                  </motion.div>
                )}

                {activeTab === 'cart' && (
                  <motion.div 
                    initial={{ opacity: 0, scale: 0.9 }}
                    animate={{ opacity: 1, scale: 1 }}
                    key="cart"
                    className="flex-1 bg-[#0a0a0a] flex flex-col p-8"
                  >
                    <div className="flex justify-between items-center mb-10">
                      <button onClick={() => setActiveTab('list')} className="w-10 h-10 bg-white/5 rounded-xl flex items-center justify-center"><ArrowLeft size={20}/></button>
                      <h3 className="font-black text-xs tracking-widest">YOUR BAG</h3>
                      <button onClick={() => setCartItems([])} className="text-red-500 font-black text-[10px] tracking-widest uppercase">Clear</button>
                    </div>

                    {cartItems.length === 0 ? (
                      <div className="flex-1 flex flex-col items-center justify-center text-center">
                        <div className="w-24 h-24 bg-white/5 rounded-full flex items-center justify-center mb-6">
                          <ShoppingCart size={40} className="text-slate-700" />
                        </div>
                        <h4 className="font-black text-lg mb-2">Bag is Empty</h4>
                        <p className="text-slate-500 text-xs mb-8">Go find some elite gear!</p>
                        <button onClick={() => setActiveTab('list')} className="text-[#BB86FC] font-black text-sm">Return to Shop</button>
                      </div>
                    ) : (
                      <div className="flex-1 flex flex-col">
                        <div className="space-y-4 overflow-y-auto max-h-[300px] mb-4 pr-2">
                           {cartItems.map((item, idx) => (
                             <div key={idx} className="bg-[#111] p-4 rounded-3xl border border-white/5 flex gap-4 items-center">
                               <div className="w-14 h-14 bg-white/5 rounded-2xl flex items-center justify-center text-2xl">{item.img}</div>
                               <div className="flex-1">
                                 <div className="font-black text-[13px]">{item.title}</div>
                                 <div className="text-[#BB86FC] font-black text-xs">${item.price}</div>
                               </div>
                               <button onClick={() => removeFromCart(item.id)} className="text-red-500/50 hover:text-red-500 transition-colors">
                                 <Trash2 size={16} />
                               </button>
                             </div>
                           ))}
                        </div>
                        
                        <div className="mt-auto bg-white/5 p-6 rounded-[2.5rem] border border-white/10">
                           <div className="flex justify-between mb-2 opacity-60">
                             <span className="text-xs font-bold">Subtotal</span>
                             <span className="text-xs font-black">${totalPrice}</span>
                           </div>
                           <div className="flex justify-between mb-6">
                             <span className="text-lg font-black">Total</span>
                             <span className="text-lg font-black text-[#BB86FC]">${totalPrice}</span>
                           </div>
                           <button className="w-full bg-[#03DAC6] text-black py-4.5 rounded-2xl font-black text-sm shadow-xl shadow-[#03DAC6]/20">
                             SECURE CHECKOUT
                           </button>
                        </div>
                      </div>
                    )}
                  </motion.div>
                )}
                {isLoggedIn && activeTab === 'profile' && (
                  <motion.div 
                    initial={{ opacity: 0, y: 50 }}
                    animate={{ opacity: 1, y: 0 }}
                    key="profile"
                    className="flex-1 bg-[#0a0a0a] p-8 flex flex-col items-center"
                  >
                    <div className="w-24 h-24 rounded-full border-2 border-[#BB86FC] p-1 mb-6">
                      <div className="w-full h-full bg-slate-800 rounded-full flex items-center justify-center text-3xl">👤</div>
                    </div>
                    <h3 className="text-xl font-black mb-1">Alex Elite</h3>
                    <p className="text-slate-500 text-[10px] uppercase font-black tracking-widest mb-10">Premium Member</p>
                    
                    <div className="w-full space-y-3">
                      {[
                        { icon: <Plus size={16}/>, title: 'Order History' },
                        { icon: <Heart size={16}/>, title: 'My Wishlist' },
                        { icon: <Database size={16}/>, title: 'Payment Methods' },
                      ].map((item, i) => (
                        <div key={i} className="flex items-center gap-4 p-4 bg-white/5 rounded-2xl border border-white/5">
                           <div className="text-[#BB86FC]">{item.icon}</div>
                           <span className="text-xs font-bold">{item.title}</span>
                           <ChevronRight size={14} className="ml-auto text-slate-700" />
                        </div>
                      ))}
                    </div>
                    
                    <motion.button 
                      onClick={() => setIsLoggedIn(false)}
                      className="mt-auto text-red-500 font-black text-xs uppercase tracking-widest"
                    >
                      Logout Session
                    </motion.button>
                  </motion.div>
                )}
              </AnimatePresence>

              {/* Navigation Bar */}
              <div className="h-20 bg-[#0a0a0a]/90 backdrop-blur-3xl border-t border-white/5 flex justify-around items-center px-6">
                <button onClick={() => setActiveTab('home')} className={activeTab === 'home' ? 'text-[#BB86FC]' : 'text-slate-700'}><LayoutGrid size={24} /></button>
                <button onClick={() => setActiveTab('list')} className={activeTab === 'list' ? 'text-[#BB86FC]' : 'text-slate-700'}><ShoppingBag size={24} /></button>
                <button className="text-slate-700" onClick={() => setActiveTab('profile')}><Heart size={24} /></button>
                <button onClick={() => setActiveTab('cart')} className={activeTab === 'cart' ? 'text-[#BB86FC]' : 'text-slate-700'}><ShoppingCart size={24} /></button>
              </div>

              {/* Home Indicator */}
              <div className="h-1.5 w-28 bg-white/10 rounded-full mx-auto mb-2 mt-1"></div>
           </div>
        </div>

        {/* Desktop Presentation Area */}
        <div className="lg:w-3/5 p-16 lg:p-24 flex flex-col justify-center">
          <motion.div 
            initial={{ opacity: 0, y: 10 }}
            animate={{ opacity: 1, y: 0 }}
            className="inline-flex items-center gap-3 bg-white/5 text-[#BB86FC] px-5 py-2 rounded-full text-[10px] font-black tracking-[0.4em] mb-10 border border-white/10"
          >
            <span className="flex h-2 w-2 rounded-full bg-[#BB86FC] animate-pulse"></span>
            ELITE PROJECT UI/UX
          </motion.div>
          
          <h2 className="text-6xl font-black mb-10 italic tracking-tighter leading-[0.9] uppercase text-white">
            EXPLORE THE <br/>
            <span className="text-white/20">LIVE MOCKUP</span>
          </h2>
          
          <p className="text-slate-400 mb-12 text-xl font-medium leading-relaxed max-w-xl">
             لقد صممت لك محاكي كامل هنا لتعيش تجربة التطبيق. يمكنك الآن الضغط على المنتجات في هاتف المحاكاة على اليسار، استعراض التفاصيل، وإضافتها إلى سلة التسوق.
          </p>
          
          <div className="grid grid-cols-1 md:grid-cols-2 gap-8 mb-12">
            {[
              { label: 'Interactive Browse', desc: 'Click devices to see details' },
              { label: 'Real Cart Logic', desc: 'Add/Remove items dynamically' },
              { label: 'Saved Wishlist', desc: 'Pre-configured for SQLite storage' },
              { label: 'Elite Dark Mode', desc: 'Perfect Dark UI implementation' }
            ].map((f, i) => (
              <div key={i} className="flex gap-5 items-start">
                <div className="w-12 h-12 rounded-2xl bg-white/5 flex items-center justify-center text-[#BB86FC] shrink-0 border border-white/10">
                  <Plus size={24} />
                </div>
                <div>
                  <div className="font-black text-sm text-white uppercase tracking-wider">{f.label}</div>
                  <div className="text-xs text-slate-500 mt-1 font-bold">{f.desc}</div>
                </div>
              </div>
            ))}
          </div>

          <div className="flex flex-wrap gap-4">
             <div className="bg-[#BB86FC] text-black px-8 py-5 rounded-3xl font-black text-sm flex items-center gap-3 shadow-2xl">
                <Database size={20} />
                PROJECT FULLY LINKED IN LIB/
             </div>
             <div className="bg-white/5 border border-white/10 text-white px-8 py-5 rounded-3xl font-black text-sm">
                Material 3 & Provider 6
             </div>
          </div>
        </div>
      </div>
    </div>
  );
}
