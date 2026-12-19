package Box2D.Collision
{
   import Box2D.Common.*;
   import Box2D.Common.Math.*;
   
   public class b2PairManager
   {
      
      public var m_broadPhase:b2BroadPhase;
      
      public var m_callback:b2PairCallback;
      
      public var m_pairs:Array;
      
      public var m_freePair:uint;
      
      public var m_pairCount:int;
      
      public var m_pairBuffer:Array;
      
      public var m_pairBufferCount:int;
      
      public var m_hashTable:Array;
      
      public function b2PairManager()
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         var _loc1_:* = 0;
         while(true)
         {
            if(_loc2_ || Boolean(this))
            {
               super();
               if(!(_loc3_ && Boolean(this)))
               {
                  this.m_hashTable = new Array(b2Pair.b2_tableCapacity);
                  if(!_loc2_)
                  {
                     break;
                  }
               }
            }
            _loc1_ = 0;
            break;
         }
         loop0:
         while(true)
         {
            while(true)
            {
               loop10:
               while(true)
               {
                  loop13:
                  while(true)
                  {
                     §§push(_loc1_);
                     §§push(b2Pair.b2_tableCapacity);
                     if(_loc2_ || Boolean(_loc3_))
                     {
                        loop14:
                        while(true)
                        {
                           if(§§pop() >= §§pop())
                           {
                              loop15:
                              while(true)
                              {
                                 loop16:
                                 while(true)
                                 {
                                    loop17:
                                    while(true)
                                    {
                                       if(_loc2_ || Boolean(_loc1_))
                                       {
                                          this.m_pairs = new Array(b2Settings.b2_maxPairs);
                                          if(!_loc3_)
                                          {
                                             §§push(0);
                                             if(!(_loc3_ && Boolean(_loc3_)))
                                             {
                                                _loc1_ = uint(§§pop());
                                                loop1:
                                                while(true)
                                                {
                                                   while(true)
                                                   {
                                                      §§push(_loc1_);
                                                      if(_loc2_ || Boolean(this))
                                                      {
                                                         §§push(b2Settings.b2_maxPairs);
                                                         if(!(_loc2_ || Boolean(_loc1_)))
                                                         {
                                                            break loop16;
                                                         }
                                                         if(§§pop() >= §§pop())
                                                         {
                                                            this.m_pairBuffer = new Array(b2Settings.b2_maxPairs);
                                                            §§push(0);
                                                            if(!(_loc3_ && Boolean(_loc1_)))
                                                            {
                                                               _loc1_ = uint(§§pop());
                                                               if(!_loc3_)
                                                               {
                                                                  addr015e:
                                                                  break loop17;
                                                               }
                                                               break loop15;
                                                            }
                                                            break loop10;
                                                         }
                                                         while(true)
                                                         {
                                                            §§push(this.m_pairs);
                                                            §§push(_loc1_);
                                                            if(!_loc3_)
                                                            {
                                                               §§pop()[§§pop()] = new b2Pair();
                                                               if(_loc3_ && Boolean(_loc1_))
                                                               {
                                                                  break loop14;
                                                               }
                                                               §§push(_loc1_);
                                                               if(_loc2_)
                                                               {
                                                                  §§push(§§pop() + 1);
                                                                  if(_loc2_)
                                                                  {
                                                                     §§push(uint(§§pop()));
                                                                     if(_loc3_)
                                                                     {
                                                                        break loop1;
                                                                     }
                                                                     _loc1_ = §§pop();
                                                                     continue loop1;
                                                                  }
                                                                  §§goto(addr0269);
                                                               }
                                                               §§goto(addr01c9);
                                                            }
                                                            §§goto(addr022d);
                                                         }
                                                         §§goto(addr025d);
                                                      }
                                                      else
                                                      {
                                                         §§push(§§pop() + 1);
                                                         if(_loc2_ || _loc2_)
                                                         {
                                                            §§push(uint(§§pop()));
                                                            if(!(_loc3_ && Boolean(_loc3_)))
                                                            {
                                                               _loc1_ = §§pop();
                                                               break loop17;
                                                            }
                                                            §§goto(addr026c);
                                                         }
                                                      }
                                                      §§goto(addr0269);
                                                   }
                                                   §§goto(addr026b);
                                                }
                                                break loop0;
                                             }
                                             break loop10;
                                          }
                                          break loop13;
                                       }
                                       §§goto(addr015e);
                                    }
                                    while(true)
                                    {
                                       §§push(_loc1_);
                                       break loop0;
                                       _loc1_ = §§pop();
                                    }
                                    §§goto(addr015e);
                                 }
                                 if(§§pop() >= §§pop())
                                 {
                                    §§push(0);
                                    break loop10;
                                 }
                                 §§push(this.m_pairBuffer);
                                 if(!(_loc3_ && Boolean(_loc3_)))
                                 {
                                    §§push(_loc1_);
                                 }
                                 else
                                 {
                                    §§goto(addr0202);
                                 }
                              }
                              §§goto(addr0234);
                           }
                           else
                           {
                              §§push(this.m_hashTable);
                              §§push(_loc1_);
                              if(_loc2_ || Boolean(_loc3_))
                              {
                                 §§pop()[§§pop()] = b2Pair.b2_nullPair;
                                 §§push(_loc1_);
                                 if(!_loc2_)
                                 {
                                    break loop0;
                                 }
                                 §§push(§§pop() + 1);
                                 if(_loc2_ || Boolean(_loc1_))
                                 {
                                    _loc1_ = uint(§§pop());
                                    if(!(_loc3_ && Boolean(this)))
                                    {
                                       continue loop0;
                                    }
                                    continue loop7;
                                 }
                                 §§goto(addr0269);
                              }
                           }
                           §§pop()[§§pop()] = new b2BufferedPair();
                           if(_loc3_ && Boolean(_loc3_))
                           {
                              break loop15;
                           }
                           continue loop7;
                        }
                        §§goto(addr0253);
                     }
                     break loop16;
                  }
                  §§goto(addr021b);
               }
               addr01c9:
               _loc1_ = uint(§§pop());
               if(_loc3_)
               {
                  break loop7;
               }
               §§goto(addr026b);
            }
            addr0271:
            if(§§pop() >= §§pop())
            {
               break loop6;
            }
            §§push(this.m_pairs);
            if(!(_loc3_ && _loc2_))
            {
               §§pop()[_loc1_].proxyId1 = b2Pair.b2_nullProxy;
               loop11:
               while(true)
               {
                  while(true)
                  {
                     §§push(this.m_pairs);
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        addr0202:
                        §§pop()[_loc1_].proxyId2 = b2Pair.b2_nullProxy;
                        if(!(_loc3_ && _loc2_))
                        {
                           addr021b:
                           §§push(this.m_pairs);
                           §§push(_loc1_);
                           if(_loc3_ && Boolean(_loc3_))
                           {
                              break;
                           }
                           §§pop()[§§pop()].userData = null;
                           §§push(this.m_pairs);
                           if(_loc3_)
                           {
                              break loop5;
                           }
                           §§pop()[_loc1_].status = 0;
                           if(_loc3_ && Boolean(_loc3_))
                           {
                              break loop11;
                           }
                        }
                        addr0253:
                        §§push(this.m_pairs);
                        if(_loc3_)
                        {
                           break loop5;
                        }
                     }
                     §§push(_loc1_);
                     break;
                  }
                  addr025d:
                  §§pop()[§§pop()].next = _loc1_ + 1;
                  _loc1_++;
                  while(true)
                  {
                     addr026c:
                     §§goto(addr0271);
                     _loc1_ = uint(§§pop());
                  }
                  break loop10;
                  addr026b:
               }
               this.m_pairCount = 0;
               break loop7;
            }
            break loop5;
         }
         §§push(b2Settings.b2_maxPairs);
         if(_loc2_ || Boolean(this))
         {
            break loop16;
         }
         break loop9;
      }
      
      public static function Hash(param1:uint, param2:uint) : uint
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         §§push(param2);
         if(_loc4_ || Boolean(param1))
         {
            §§push(§§pop() << 16);
            if(_loc4_)
            {
               §§push(§§pop() & 0xFFFF0000);
               if(_loc4_)
               {
                  §§push(§§pop() | param1);
               }
            }
            §§push(uint(§§pop()));
         }
         var _loc3_:* = §§pop();
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  loop3:
                  while(true)
                  {
                     loop4:
                     while(true)
                     {
                        loop5:
                        while(true)
                        {
                           loop6:
                           while(true)
                           {
                              loop7:
                              while(true)
                              {
                                 loop8:
                                 while(true)
                                 {
                                    §§push(_loc3_);
                                    if(_loc4_ || Boolean(b2PairManager))
                                    {
                                       loop9:
                                       while(true)
                                       {
                                          loop10:
                                          while(true)
                                          {
                                             loop11:
                                             while(true)
                                             {
                                                §§push(~§§pop());
                                                if(!(_loc5_ && Boolean(_loc3_)))
                                                {
                                                   §§push(_loc3_ << 15);
                                                   if(!(_loc5_ && Boolean(_loc3_)))
                                                   {
                                                      §§push(§§pop() & 0xFFFF8000);
                                                   }
                                                   §§push(§§pop() + §§pop());
                                                   if(_loc4_)
                                                   {
                                                      _loc3_ = uint(§§pop());
                                                      if(!(_loc5_ && Boolean(b2PairManager)))
                                                      {
                                                         §§push(_loc3_);
                                                         if(!(_loc5_ && Boolean(param1)))
                                                         {
                                                            loop12:
                                                            while(true)
                                                            {
                                                               while(true)
                                                               {
                                                                  §§push(_loc3_);
                                                                  if(!_loc5_)
                                                                  {
                                                                     §§push(12);
                                                                     if(!(_loc4_ || Boolean(_loc3_)))
                                                                     {
                                                                        break loop3;
                                                                     }
                                                                     §§push(§§pop() >> §§pop());
                                                                     §§push(1048575);
                                                                     if(!(_loc4_ || Boolean(_loc3_)))
                                                                     {
                                                                        break loop2;
                                                                     }
                                                                     §§push(§§pop() & §§pop());
                                                                     if(!(_loc4_ || Boolean(b2PairManager)))
                                                                     {
                                                                        break;
                                                                     }
                                                                     §§push(§§pop() ^ §§pop());
                                                                     if(_loc5_ && Boolean(b2PairManager))
                                                                     {
                                                                        break loop1;
                                                                     }
                                                                     _loc3_ = uint(§§pop());
                                                                     if(!(_loc4_ || Boolean(param1)))
                                                                     {
                                                                        break loop10;
                                                                     }
                                                                     §§push(_loc3_);
                                                                     if(!_loc4_)
                                                                     {
                                                                        break loop0;
                                                                     }
                                                                     §§push(_loc3_);
                                                                     if(!_loc5_)
                                                                     {
                                                                        §§push(2);
                                                                        if(!_loc4_)
                                                                        {
                                                                           break loop12;
                                                                        }
                                                                        §§push(§§pop() + (§§pop() << §§pop() & 0xFFFFFFFC));
                                                                        if(!_loc4_)
                                                                        {
                                                                           break loop9;
                                                                        }
                                                                        §§push(uint(§§pop()));
                                                                        if(!(_loc4_ || Boolean(b2PairManager)))
                                                                        {
                                                                           break loop0;
                                                                        }
                                                                        _loc3_ = §§pop();
                                                                        §§push(_loc3_);
                                                                        if(_loc5_ && Boolean(param2))
                                                                        {
                                                                           break loop11;
                                                                        }
                                                                        §§push(_loc3_);
                                                                        if(!(_loc4_ || Boolean(_loc3_)))
                                                                        {
                                                                           break loop8;
                                                                        }
                                                                     }
                                                                  }
                                                                  §§push(4);
                                                                  if(!_loc5_)
                                                                  {
                                                                     break loop12;
                                                                  }
                                                                  break loop3;
                                                               }
                                                               §§push(268435455);
                                                               if(!_loc4_)
                                                               {
                                                                  break loop2;
                                                               }
                                                               §§push(§§pop() ^ §§pop() & §§pop());
                                                               if(_loc5_ && Boolean(_loc3_))
                                                               {
                                                                  break loop1;
                                                               }
                                                            }
                                                            §§push(§§pop() >> §§pop());
                                                            break loop13;
                                                         }
                                                         break loop4;
                                                      }
                                                      break loop5;
                                                   }
                                                   break loop9;
                                                }
                                                _loc3_ = uint(§§pop());
                                                break loop10;
                                             }
                                          }
                                          §§push(_loc3_);
                                          if(!(_loc5_ && Boolean(param1)))
                                          {
                                             §§push(2057);
                                             if(_loc4_)
                                             {
                                                §§push(§§pop() * §§pop());
                                                break;
                                             }
                                             break loop6;
                                          }
                                          break loop7;
                                       }
                                    }
                                    _loc3_ = §§pop();
                                    §§push(_loc3_);
                                    if(_loc4_ || Boolean(param2))
                                    {
                                       break loop4;
                                    }
                                    break loop7;
                                 }
                                 §§goto(addr0190);
                              }
                              §§goto(addr01ab);
                           }
                           §§goto(addr01a1);
                        }
                        §§goto(addr01aa);
                     }
                     addr0190:
                     §§push(_loc3_);
                     §§push(16);
                     break;
                  }
                  §§push(§§pop() >> §§pop());
                  §§push(65535);
                  break;
               }
               addr01a1:
               §§push(§§pop() ^ §§pop() & §§pop());
               break;
            }
            §§push(uint(§§pop()));
            if(!_loc5_)
            {
               break;
            }
            §§goto(addr01ab);
         }
         _loc3_ = §§pop();
         addr01ab:
         return _loc3_;
         addr01aa:
      }
      
      public static function Equals(param1:b2Pair, param2:uint, param3:uint) : Boolean
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  if(_loc4_ || Boolean(param1))
                  {
                     §§push(param1.proxyId1);
                     if(_loc5_)
                     {
                        break;
                     }
                     §§push(param2);
                     if(_loc5_ && Boolean(param2))
                     {
                        break loop1;
                     }
                     §§push(§§pop() == §§pop());
                     if(!_loc5_)
                     {
                        var _temp_3:* = §§pop();
                        §§push(_temp_3);
                        if(!_temp_3)
                        {
                           break loop0;
                        }
                        if(_loc5_ && Boolean(param3))
                        {
                           break loop0;
                        }
                     }
                     §§pop();
                  }
                  §§push(param1.proxyId2);
                  break;
               }
               §§push(param3);
               break;
            }
            return §§pop() == §§pop();
         }
         return §§pop();
      }
      
      public static function EqualsPair(param1:b2BufferedPair, param2:b2BufferedPair) : Boolean
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  if(!_loc3_)
                  {
                     §§push(param1.proxyId1);
                     if(_loc3_)
                     {
                        break;
                     }
                     §§push(param2.proxyId1);
                     if(!(_loc4_ || _loc3_))
                     {
                        break loop1;
                     }
                     §§push(§§pop() == §§pop());
                     if(_loc3_)
                     {
                        break loop0;
                     }
                     var _temp_3:* = §§pop();
                     §§push(_temp_3);
                     if(!_temp_3)
                     {
                        break loop0;
                     }
                     if(!_loc4_)
                     {
                        break loop0;
                     }
                     §§pop();
                  }
                  §§push(param1.proxyId2);
                  break;
               }
               §§push(param2.proxyId2);
               break;
            }
            return §§pop() == §§pop();
         }
         return §§pop();
      }
      
      public function Initialize(param1:b2BroadPhase, param2:b2PairCallback) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(!_loc3_)
         {
            this.m_broadPhase = param1;
            if(_loc4_ || Boolean(param2))
            {
               this.m_callback = param2;
            }
         }
      }
      
      public function AddBufferedPair(param1:int, param2:int) : void
      {
         §§push(false);
         var _loc7_:Boolean = true;
         var _loc8_:* = §§pop();
         var _loc3_:b2BufferedPair = null;
         loop0:
         while(true)
         {
            var _loc4_:b2Pair = this.AddPair(param1,param2);
            §§push(_loc4_.IsBuffered());
            if(!(_loc8_ && Boolean(_loc3_)))
            {
               while(true)
               {
                  if(§§pop() == false)
                  {
                     if(!_loc7_)
                     {
                        break loop0;
                     }
                     _loc4_.SetBuffered();
                     if(!_loc7_)
                     {
                        break;
                     }
                     _loc3_ = this.m_pairBuffer[this.m_pairBufferCount];
                     while(true)
                     {
                        if(!_loc8_)
                        {
                           _loc3_.proxyId1 = _loc4_.proxyId1;
                           if(_loc7_)
                           {
                              _loc3_.proxyId2 = _loc4_.proxyId2;
                              if(_loc8_)
                              {
                                 break;
                              }
                           }
                        }
                        var _loc5_:b2PairManager = this;
                        §§push(_loc5_.m_pairBufferCount);
                        if(!_loc8_)
                        {
                           §§push(§§pop() + 1);
                        }
                        var _loc6_:* = §§pop();
                        if(!_loc8_)
                        {
                           _loc5_.m_pairBufferCount = _loc6_;
                        }
                        break;
                     }
                  }
                  _loc4_.ClearRemoved();
                  if(!_loc8_)
                  {
                     break;
                  }
                  break loop0;
               }
            }
            if(§§pop())
            {
               if(!_loc8_)
               {
                  break;
               }
            }
            §§goto(addr00dd);
         }
         this.ValidateBuffer();
         addr00dd:
      }
      
      public function RemoveBufferedPair(param1:int, param2:int) : void
      {
         var _temp_1:* = true;
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = _temp_1;
         var _loc3_:b2BufferedPair = null;
         var _loc4_:b2Pair = this.Find(param1,param2);
         if(_loc4_ == null)
         {
            return;
         }
         while(true)
         {
            §§push(_loc4_.IsBuffered());
            if(!_loc7_)
            {
               if(§§pop() == false)
               {
                  _loc4_.SetBuffered();
                  if(!_loc8_)
                  {
                     break;
                  }
                  _loc3_ = this.m_pairBuffer[this.m_pairBufferCount];
                  while(true)
                  {
                     if(_loc8_ || Boolean(this))
                     {
                        _loc3_.proxyId1 = _loc4_.proxyId1;
                        if(!(_loc8_ || Boolean(this)))
                        {
                           break;
                        }
                     }
                     _loc3_.proxyId2 = _loc4_.proxyId2;
                     if(_loc8_ || Boolean(param2))
                     {
                        var _loc5_:b2PairManager = this;
                        §§push(_loc5_.m_pairBufferCount);
                        if(!(_loc7_ && Boolean(_loc3_)))
                        {
                           §§push(§§pop() + 1);
                        }
                        var _loc6_:* = §§pop();
                        if(_loc8_ || Boolean(this))
                        {
                           _loc5_.m_pairBufferCount = _loc6_;
                        }
                     }
                     break;
                  }
               }
               _loc4_.SetRemoved();
               §§push(b2BroadPhase.s_validate);
            }
            if(§§pop())
            {
               break;
            }
            §§goto(addr00f4);
         }
         this.ValidateBuffer();
         addr00f4:
      }
      
      public function Commit() : void
      {
         §§push(false);
         var _loc8_:Boolean = true;
         var _loc9_:* = §§pop();
         var _loc1_:b2BufferedPair = null;
         var _loc2_:* = 0;
         var _loc5_:b2Pair = null;
         var _loc6_:b2Proxy = null;
         var _loc7_:b2Proxy = null;
         var _loc3_:int = 0;
         var _loc4_:Array = this.m_broadPhase.m_proxyPool;
         if(!(_loc9_ && Boolean(_loc1_)))
         {
            _loc2_ = 0;
         }
         loop0:
         while(true)
         {
            §§push(_loc2_);
            if(_loc8_ || Boolean(_loc2_))
            {
               loop2:
               while(true)
               {
                  while(true)
                  {
                     §§push(this.m_pairBufferCount);
                     if(!_loc9_)
                     {
                        while(true)
                        {
                           if(§§pop() >= §§pop())
                           {
                              if(!_loc8_)
                              {
                                 break loop2;
                              }
                              §§push(0);
                              if(!(_loc9_ && Boolean(_loc2_)))
                              {
                                 break loop0;
                              }
                              addr0211:
                              if(§§pop() >= _loc3_)
                              {
                                 break;
                              }
                              §§push(this.m_pairBuffer);
                           }
                           else
                           {
                              §§push(this.m_pairBuffer);
                              if(!_loc9_)
                              {
                                 §§push(_loc2_);
                                 if(_loc9_ && Boolean(this))
                                 {
                                    addr01de:
                                    _loc1_ = §§pop()[§§pop()];
                                    if(!(_loc9_ && Boolean(_loc1_)))
                                    {
                                       this.RemovePair(_loc1_.proxyId1,_loc1_.proxyId2);
                                       if(!(_loc9_ && Boolean(this)))
                                       {
                                          _loc2_++;
                                       }
                                    }
                                    while(true)
                                    {
                                       §§goto(addr0211);
                                    }
                                    break loop0;
                                    addr0210:
                                 }
                                 _loc1_ = §§pop()[§§pop()];
                                 _loc5_ = this.Find(_loc1_.proxyId1,_loc1_.proxyId2);
                                 _loc5_.ClearBuffered();
                                 _loc6_ = _loc4_[_loc5_.proxyId1];
                                 _loc7_ = _loc4_[_loc5_.proxyId2];
                                 loop5:
                                 while(true)
                                 {
                                    if(!(_loc9_ && Boolean(this)))
                                    {
                                       while(true)
                                       {
                                          §§push(_loc5_.IsRemoved());
                                          if(_loc8_ || Boolean(_loc3_))
                                          {
                                             if(§§pop())
                                             {
                                                §§push(_loc5_.IsFinal());
                                                if(_loc8_ || Boolean(_loc1_))
                                                {
                                                   addr00df:
                                                   §§push(true);
                                                   if(!(_loc8_ || Boolean(_loc3_)))
                                                   {
                                                      break;
                                                   }
                                                   if(§§pop() == §§pop())
                                                   {
                                                      this.m_callback.PairRemoved(_loc6_.userData,_loc7_.userData,_loc5_.userData);
                                                   }
                                                   _loc1_ = this.m_pairBuffer[_loc3_];
                                                   if(_loc8_ || Boolean(_loc1_))
                                                   {
                                                      _loc1_.proxyId1 = _loc5_.proxyId1;
                                                      if(_loc8_)
                                                      {
                                                         _loc1_.proxyId2 = _loc5_.proxyId2;
                                                         if(_loc8_ || Boolean(this))
                                                         {
                                                            _loc3_++;
                                                            if(!_loc9_)
                                                            {
                                                               break loop5;
                                                            }
                                                         }
                                                      }
                                                   }
                                                   continue loop0;
                                                }
                                             }
                                             else
                                             {
                                                §§push(_loc5_.IsFinal());
                                             }
                                             §§push(false);
                                             break;
                                          }
                                          §§goto(addr00df);
                                       }
                                       if(§§pop() != §§pop())
                                       {
                                          break;
                                       }
                                       _loc5_.userData = this.m_callback.PairAdded(_loc6_.userData,_loc7_.userData);
                                       if(_loc9_)
                                       {
                                          break;
                                       }
                                    }
                                    _loc5_.SetFinal();
                                    break;
                                 }
                                 _loc2_++;
                                 continue loop0;
                              }
                           }
                           §§goto(addr01de);
                        }
                        if(_loc9_)
                        {
                           break;
                        }
                        this.m_pairBufferCount = 0;
                        if(!(_loc9_ && Boolean(_loc2_)))
                        {
                           break loop2;
                        }
                        §§goto(addr025c);
                        §§push(_loc2_);
                     }
                     §§goto(addr0212);
                  }
                  addr0257:
                  this.ValidateTable();
                  §§goto(addr025c);
               }
               if(b2BroadPhase.s_validate)
               {
                  if(_loc8_ || Boolean(_loc2_))
                  {
                     break loop3;
                  }
               }
               §§goto(addr025c);
            }
            break;
         }
         _loc2_ = §§pop();
         while(true)
         {
            if(_loc8_ || Boolean(this))
            {
               §§goto(addr0210);
            }
            §§goto(addr0257);
         }
         addr025c:
      }
      
      private function AddPair(param1:uint, param2:uint) : b2Pair
      {
         var _temp_1:* = true;
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = _temp_1;
         var _loc6_:* = 0;
         while(true)
         {
            if(!(_loc9_ && Boolean(param2)))
            {
               if(param1 <= param2)
               {
                  break;
               }
               if(_loc9_ && Boolean(_loc3_))
               {
                  break;
               }
            }
            §§push(uint(param1));
            if(!_loc9_)
            {
               _loc6_ = §§pop();
               if(_loc9_)
               {
                  break;
               }
               §§push(param2);
               if(_loc10_)
               {
                  §§push(uint(§§pop()));
                  if(!(_loc9_ && Boolean(param1)))
                  {
                     param1 = §§pop();
                     if(_loc10_)
                     {
                        param2 = _loc6_;
                     }
                     break;
                  }
               }
            }
            §§goto(addr0077);
         }
         addr0077:
         var _loc3_:uint = uint(§§pop() & b2Pair.b2_tableMask);
         var _loc4_:b2Pair = _loc4_ = this.FindHash(param1,param2,_loc3_);
         if(_loc4_ != null)
         {
            if(!(_loc9_ && Boolean(_loc3_)))
            {
               return _loc4_;
            }
         }
         §§push(this.m_freePair);
         if(_loc10_ || Boolean(_loc3_))
         {
            §§push(uint(§§pop()));
         }
         var _loc5_:* = §§pop();
         _loc4_ = this.m_pairs[_loc5_];
         this.m_freePair = _loc4_.next;
         _loc4_.proxyId1 = param1;
         _loc4_.proxyId2 = param2;
         _loc4_.status = 0;
         _loc4_.userData = null;
         while(true)
         {
            if(_loc10_ || Boolean(_loc3_))
            {
               _loc4_.next = this.m_hashTable[_loc3_];
               if(_loc10_)
               {
                  this.m_hashTable[_loc3_] = _loc5_;
                  if(!(_loc10_ || Boolean(param1)))
                  {
                     break;
                  }
               }
            }
            var _loc7_:b2PairManager = this;
            §§push(_loc7_.m_pairCount);
            if(!_loc9_)
            {
               §§push(§§pop() + 1);
            }
            var _loc8_:* = §§pop();
            if(!_loc9_)
            {
               _loc7_.m_pairCount = _loc8_;
            }
            break;
         }
         return _loc4_;
      }
      
      private function RemovePair(param1:uint, param2:uint) : *
      {
         var _temp_1:* = true;
         var _loc12_:Boolean = false;
         var _loc13_:Boolean = _temp_1;
         var _loc3_:b2Pair = null;
         var _loc7_:uint = 0;
         var _loc8_:* = 0;
         var _loc9_:* = undefined;
         loop2:
         while(true)
         {
            if(!(_loc12_ && Boolean(this)))
            {
               if(param1 > param2)
               {
                  if(!_loc12_)
                  {
                     _loc7_ = param1;
                     while(true)
                     {
                        if(!(_loc12_ && Boolean(param2)))
                        {
                           §§push(param2);
                           if(_loc12_ && Boolean(_loc3_))
                           {
                              break loop2;
                           }
                           param1 = §§pop();
                           if(!_loc13_)
                           {
                              break;
                           }
                        }
                        param2 = _loc7_;
                        break;
                     }
                  }
               }
            }
            §§push(Hash(param1,param2));
            break;
         }
         var _loc4_:uint = uint(§§pop() & b2Pair.b2_tableMask);
         var _loc5_:* = uint(this.m_hashTable[_loc4_]);
         var _loc6_:b2Pair = null;
         loop0:
         while(true)
         {
            §§push(_loc5_);
            loop1:
            while(true)
            {
               if(§§pop() == b2Pair.b2_nullPair)
               {
                  break loop0;
               }
               while(true)
               {
                  if(Equals(this.m_pairs[_loc5_],param1,param2))
                  {
                     if(!(_loc13_ || Boolean(param2)))
                     {
                        break loop0;
                     }
                     §§push(_loc5_);
                     if(!(_loc13_ || Boolean(this)))
                     {
                        continue loop1;
                     }
                     §§push(uint(§§pop()));
                     if(!(_loc13_ || Boolean(_loc3_)))
                     {
                        continue loop1;
                     }
                     _loc8_ = §§pop();
                     if(_loc12_)
                     {
                        break loop0;
                     }
                     §§push(this.m_pairs);
                     if(_loc13_ || Boolean(param2))
                     {
                        §§push(_loc5_);
                        if(_loc12_ && Boolean(this))
                        {
                           break;
                        }
                        _loc3_ = §§pop()[§§pop()];
                        while(true)
                        {
                           if(_loc13_)
                           {
                              if(!_loc6_)
                              {
                                 §§push(this.m_hashTable);
                                 if(!(_loc12_ && Boolean(_loc3_)))
                                 {
                                    §§push(_loc4_);
                                    if(_loc13_)
                                    {
                                       §§pop()[§§pop()] = _loc3_.next;
                                       break;
                                    }
                                    _loc3_ = §§pop()[§§pop()];
                                    _loc9_ = _loc3_.userData;
                                    loop6:
                                    while(true)
                                    {
                                       while(true)
                                       {
                                          if(!_loc12_)
                                          {
                                             _loc3_.next = this.m_freePair;
                                             if(!_loc13_)
                                             {
                                                break;
                                             }
                                             _loc3_.proxyId1 = b2Pair.b2_nullProxy;
                                             if(!_loc13_)
                                             {
                                                break loop6;
                                             }
                                             _loc3_.proxyId2 = b2Pair.b2_nullProxy;
                                             if(_loc13_)
                                             {
                                                _loc3_.userData = null;
                                                _loc3_.status = 0;
                                             }
                                          }
                                          this.m_freePair = _loc8_;
                                          if(_loc13_ || Boolean(param2))
                                          {
                                             break;
                                          }
                                          break loop6;
                                       }
                                       var _loc10_:b2PairManager = this;
                                       §§push(_loc10_.m_pairCount);
                                       if(_loc13_)
                                       {
                                          §§push(§§pop() - 1);
                                       }
                                       var _loc11_:* = §§pop();
                                       if(_loc13_)
                                       {
                                          _loc10_.m_pairCount = _loc11_;
                                       }
                                       break;
                                    }
                                    return _loc9_;
                                 }
                                 addr016f:
                                 §§push(_loc8_);
                                 continue loop6;
                              }
                              if(!(_loc12_ && Boolean(_loc3_)))
                              {
                                 _loc6_.next = _loc3_.next;
                                 if(_loc12_ && Boolean(param2))
                                 {
                                    break;
                                 }
                              }
                           }
                           break;
                        }
                        §§goto(addr016f);
                     }
                  }
                  else
                  {
                     §§push(this.m_pairs);
                  }
                  §§push(_loc5_);
                  break;
               }
               _loc6_ = §§pop()[§§pop()];
               §§push(_loc6_.next);
               if(!_loc12_)
               {
                  §§push(uint(§§pop()));
               }
               _loc5_ = §§pop();
               break;
            }
         }
         return null;
      }
      
      private function Find(param1:uint, param2:uint) : b2Pair
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc4_:uint = 0;
         while(true)
         {
            if(_loc6_ || Boolean(param1))
            {
               if(param1 > param2)
               {
                  if(!_loc5_)
                  {
                     _loc4_ = param1;
                     if(_loc6_ || Boolean(param1))
                     {
                        §§push(uint(param2));
                        if(_loc5_)
                        {
                           break;
                        }
                        param1 = §§pop();
                        if(_loc6_)
                        {
                           §§push(_loc4_);
                           if(!(_loc6_ || Boolean(param1)))
                           {
                              break;
                           }
                           param2 = §§pop();
                        }
                     }
                  }
               }
            }
            §§push(Hash(param1,param2));
            break;
         }
         var _loc3_:uint = uint(§§pop() & b2Pair.b2_tableMask);
         return this.FindHash(param1,param2,_loc3_);
      }
      
      private function FindHash(param1:uint, param2:uint, param3:uint) : b2Pair
      {
         var _temp_1:* = true;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = _temp_1;
         var _loc4_:b2Pair = null;
         var _loc5_:* = uint(this.m_hashTable[param3]);
         _loc4_ = this.m_pairs[_loc5_];
         loop0:
         while(true)
         {
            loop2:
            while(true)
            {
               §§push(_loc5_);
               if(_loc7_ || Boolean(param2))
               {
                  §§push(b2Pair.b2_nullPair);
                  if(!_loc7_)
                  {
                     break;
                  }
                  §§push(§§pop() == §§pop());
                  if(!_loc6_)
                  {
                     §§push(!§§pop());
                     if(!_loc6_)
                     {
                        var _temp_3:* = §§pop();
                        §§push(_temp_3);
                        §§push(_temp_3);
                        if(!(_loc6_ && Boolean(param2)))
                        {
                           if(§§pop())
                           {
                              if(!(_loc6_ && Boolean(param2)))
                              {
                                 §§pop();
                                 if(_loc7_)
                                 {
                                    while(true)
                                    {
                                       §§push(Equals(_loc4_,param1,param2));
                                       if(_loc7_)
                                       {
                                          addr00d7:
                                          addr00d8:
                                          §§push(§§pop() == false);
                                       }
                                       addr00d9:
                                       if(!§§pop())
                                       {
                                          break;
                                       }
                                       §§push(_loc4_.next);
                                       if(_loc7_ || Boolean(param1))
                                       {
                                          §§push(uint(§§pop()));
                                          if(_loc6_)
                                          {
                                             addr00ed:
                                             §§push(b2Pair.b2_nullPair);
                                             break loop2;
                                          }
                                       }
                                       _loc5_ = §§pop();
                                       if(_loc7_)
                                       {
                                          continue loop0;
                                       }
                                    }
                                    if(_loc7_ || Boolean(this))
                                    {
                                       break loop0;
                                    }
                                    §§goto(addr0110);
                                 }
                                 break loop0;
                              }
                              §§goto(addr00d7);
                           }
                           §§goto(addr00d9);
                        }
                        §§goto(addr00d8);
                     }
                  }
                  §§goto(addr00d9);
               }
               §§goto(addr00ed);
            }
            if(§§pop() == §§pop())
            {
               if(!(_loc6_ && Boolean(param2)))
               {
                  addr0110:
                  return null;
               }
            }
            return _loc4_;
            _loc4_ = this.m_pairs[_loc5_];
         }
         §§goto(addr00ed);
         §§push(_loc5_);
      }
      
      private function ValidateBuffer() : void
      {
      }
      
      private function ValidateTable() : void
      {
      }
   }
}

