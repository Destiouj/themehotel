package Box2D.Collision
{
   import Box2D.Common.*;
   import Box2D.Common.Math.*;
   
   public class b2BroadPhase
   {
      
      public static var s_validate:Boolean = false;
      
      public static const b2_invalid:uint = 65535;
      
      public static const b2_nullEdge:uint = 65535;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      if(!_loc1_)
      {
         s_validate = false;
         if(_loc2_ || _loc1_)
         {
            b2_invalid = b2Settings.USHRT_MAX;
            if(_loc2_)
            {
               b2_nullEdge = b2Settings.USHRT_MAX;
            }
         }
      }
      
      public var m_pairManager:b2PairManager;
      
      public var m_proxyPool:Array;
      
      public var m_freeProxy:uint;
      
      public var m_bounds:Array;
      
      public var m_queryResults:Array;
      
      public var m_queryResultCount:int;
      
      public var m_worldAABB:b2AABB;
      
      public var m_quantizationFactor:b2Vec2;
      
      public var m_proxyCount:int;
      
      public var m_timeStamp:uint;
      
      public function b2BroadPhase(param1:b2AABB, param2:b2PairCallback)
      {
         §§push(false);
         var _loc8_:Boolean = true;
         var _loc9_:* = §§pop();
         var _loc3_:* = 0;
         var _loc5_:* = NaN;
         var _loc6_:b2Proxy = null;
         var _loc7_:* = 0;
         if(_loc8_ || Boolean(param1))
         {
            this.m_pairManager = new b2PairManager();
            this.m_proxyPool = new Array(b2Settings.b2_maxPairs);
            this.m_bounds = new Array(2 * b2Settings.b2_maxProxies);
            this.m_queryResults = new Array(b2Settings.b2_maxProxies);
         }
         this.m_quantizationFactor = new b2Vec2();
         super();
         this.m_pairManager.Initialize(this,param2);
         if(_loc8_)
         {
            this.m_worldAABB = param1;
            this.m_proxyCount = 0;
         }
         _loc3_ = 0;
         loop0:
         while(true)
         {
            §§push(_loc3_);
            if(!_loc9_)
            {
               §§push(b2Settings.b2_maxProxies);
               if(_loc8_ || Boolean(_loc3_))
               {
                  loop6:
                  while(true)
                  {
                     if(§§pop() >= §§pop())
                     {
                        if(!_loc9_)
                        {
                           this.m_bounds = new Array(2);
                           §§push(0);
                           if(!_loc9_)
                           {
                              _loc3_ = §§pop();
                              while(true)
                              {
                                 §§push(_loc3_);
                                 loop2:
                                 while(true)
                                 {
                                    §§push(2);
                                    loop3:
                                    while(true)
                                    {
                                       if(§§pop() >= §§pop())
                                       {
                                          break loop6;
                                       }
                                       §§push(this.m_bounds);
                                       if(!(_loc9_ && Boolean(this)))
                                       {
                                          addr010e:
                                          §§push(_loc3_);
                                          if(_loc8_ || Boolean(_loc3_))
                                          {
                                             break loop0;
                                          }
                                          addr015c:
                                          §§pop()[§§pop()][_loc7_] = new b2Bound();
                                          _loc7_++;
                                          if(!(_loc9_ && Boolean(this)))
                                          {
                                             while(true)
                                             {
                                                §§push(_loc7_);
                                                if(_loc9_ && Boolean(_loc3_))
                                                {
                                                   continue loop2;
                                                }
                                                §§push(2);
                                                if(!_loc8_)
                                                {
                                                   continue loop3;
                                                }
                                                if(§§pop() >= §§pop() * b2Settings.b2_maxProxies)
                                                {
                                                   break loop3;
                                                }
                                                §§push(this.m_bounds);
                                             }
                                             break loop6;
                                             addr0177:
                                          }
                                          break loop2;
                                       }
                                       §§goto(addr015c);
                                       §§push(_loc3_);
                                    }
                                    addr0199:
                                    _loc3_++;
                                    if(!(_loc9_ && Boolean(param1)))
                                    {
                                       break;
                                    }
                                    break loop6;
                                 }
                              }
                              break;
                              addr01b5:
                           }
                           addr0142:
                           _loc7_ = §§pop();
                           if(_loc8_ || Boolean(_loc3_))
                           {
                              §§goto(addr0177);
                           }
                           §§goto(addr01b5);
                        }
                        §§goto(addr0177);
                     }
                     else
                     {
                        §§push(this.m_queryResults);
                        if(!_loc9_)
                        {
                           §§push(_loc3_);
                           if(_loc9_)
                           {
                              break loop0;
                           }
                           §§pop()[§§pop()] = 0;
                           if(_loc9_ && Boolean(param1))
                           {
                              break;
                           }
                           continue loop0;
                        }
                     }
                     §§goto(addr010e);
                  }
                  while(true)
                  {
                     §§push(param1.upperBound.x);
                     if(!(_loc9_ && Boolean(param1)))
                     {
                        §§push(§§pop() - param1.lowerBound.x);
                        if(_loc9_)
                        {
                           break;
                        }
                     }
                     §§push(Number(§§pop()));
                     break;
                  }
                  var _loc4_:* = §§pop();
                  if(!_loc9_)
                  {
                     while(true)
                     {
                        §§push(param1.upperBound.y);
                        if(_loc8_ || Boolean(this))
                        {
                           §§push(§§pop() - param1.lowerBound.y);
                           if(!(_loc8_ || Boolean(param2)))
                           {
                              break;
                           }
                        }
                        §§push(Number(§§pop()));
                        break;
                     }
                     _loc5_ = §§pop();
                     loop9:
                     while(true)
                     {
                        loop10:
                        while(true)
                        {
                           loop11:
                           while(true)
                           {
                              loop13:
                              while(true)
                              {
                                 while(true)
                                 {
                                    if(_loc8_)
                                    {
                                       §§push(this.m_quantizationFactor);
                                       if(!_loc8_)
                                       {
                                          break;
                                       }
                                       §§push(b2Settings.USHRT_MAX);
                                       if(!(_loc8_ || Boolean(this)))
                                       {
                                          break loop13;
                                       }
                                       §§push(_loc4_);
                                       if(!(_loc8_ || Boolean(param2)))
                                       {
                                          break loop11;
                                       }
                                       §§push(§§pop() / §§pop());
                                       if(!(_loc8_ || Boolean(_loc3_)))
                                       {
                                          break loop10;
                                       }
                                       §§pop().x = §§pop();
                                       if(_loc9_ && Boolean(this))
                                       {
                                          break loop9;
                                       }
                                    }
                                    §§push(this.m_quantizationFactor);
                                    break;
                                 }
                                 §§push(b2Settings.USHRT_MAX);
                                 break;
                              }
                              §§push(_loc5_);
                              break;
                           }
                           §§push(§§pop() / §§pop());
                           break;
                        }
                        §§pop().y = §§pop();
                        loop12:
                        while(true)
                        {
                           if(!(_loc9_ && Boolean(_loc3_)))
                           {
                              §§push(0);
                              if(_loc9_)
                              {
                                 break;
                              }
                              _loc3_ = §§pop();
                              if(_loc9_)
                              {
                                 break loop9;
                              }
                           }
                           addr028d:
                           while(true)
                           {
                              §§push(_loc3_);
                              break loop12;
                           }
                           §§goto(addr028d);
                           addr02e0:
                        }
                        if(§§pop() >= b2Settings.b2_maxProxies - 1)
                        {
                           break;
                        }
                        _loc6_ = new b2Proxy();
                        this.m_proxyPool[_loc3_] = _loc6_;
                        if(_loc8_)
                        {
                           _loc6_.SetNext(_loc3_ + 1);
                           if(!_loc9_)
                           {
                              _loc6_.timeStamp = 0;
                              if(_loc8_)
                              {
                                 _loc6_.overlapCount = b2_invalid;
                                 if(_loc8_)
                                 {
                                    _loc6_.userData = null;
                                 }
                              }
                              _loc3_++;
                           }
                        }
                        §§goto(addr02e0);
                     }
                  }
                  break loop9;
               }
               §§goto(addr018f);
            }
            §§goto(addr0187);
            _loc3_++;
         }
         §§pop()[§§pop()] = new Array(2 * b2Settings.b2_maxProxies);
         if(!_loc9_)
         {
            §§push(0);
            if(!(_loc9_ && Boolean(this)))
            {
               §§goto(addr0142);
            }
            §§goto(addr0187);
         }
         §§goto(addr0199);
      }
      
      public static function BinarySearch(param1:Array, param2:int, param3:uint) : uint
      {
         §§push(false);
         var _loc8_:Boolean = true;
         var _loc9_:* = §§pop();
         var _loc6_:* = 0;
         var _loc7_:b2Bound = null;
         var _loc4_:* = 0;
         §§push(param2);
         if(_loc8_)
         {
            §§push(int(§§pop() - 1));
         }
         var _loc5_:* = §§pop();
         loop0:
         while(true)
         {
            §§push(_loc4_);
            loop1:
            do
            {
               §§push(_loc5_);
               do
               {
                  if(§§pop() > §§pop())
                  {
                     break loop0;
                  }
                  §§push(_loc4_);
                  if(_loc9_ && Boolean(param2))
                  {
                     break loop1;
                  }
                  §§push(_loc5_);
               }
               while(_loc9_);
               §§push(§§pop() + §§pop());
               if(!_loc9_)
               {
                  §§push(§§pop() / 2);
               }
               §§push(int(§§pop()));
            }
            while(!_loc8_);
            _loc6_ = §§pop();
            if(_loc9_)
            {
               break;
            }
            loop3:
            while(true)
            {
               loop4:
               while(true)
               {
                  loop5:
                  while(true)
                  {
                     while(true)
                     {
                        _loc7_ = param1[_loc6_];
                        §§push(_loc7_.value);
                        if(_loc8_ || Boolean(param1))
                        {
                           §§push(param3);
                           if(!_loc8_)
                           {
                              break;
                           }
                           if(§§pop() > §§pop())
                           {
                              if(!(_loc9_ && Boolean(param2)))
                              {
                                 §§push(_loc6_);
                                 if(!_loc8_)
                                 {
                                    break loop4;
                                 }
                                 §§push(§§pop() - 1);
                                 if(_loc8_ || Boolean(param1))
                                 {
                                    §§push(int(§§pop()));
                                    if(!_loc8_)
                                    {
                                       break loop5;
                                    }
                                    _loc5_ = §§pop();
                                    if(_loc9_)
                                    {
                                       break loop3;
                                    }
                                    addr00ca:
                                    break loop3;
                                 }
                                 §§goto(addr00f1);
                              }
                              §§goto(addr00ca);
                           }
                           else
                           {
                              §§push(_loc7_.value);
                           }
                        }
                        §§push(param3);
                        break;
                     }
                     if(§§pop() < §§pop())
                     {
                        if(!(_loc9_ && Boolean(param2)))
                        {
                           §§push(_loc6_);
                           if(!_loc9_)
                           {
                              break;
                           }
                           break loop4;
                        }
                        break loop3;
                     }
                     return uint(_loc6_);
                  }
                  addr00f1:
                  §§push(int(§§pop() + 1));
                  break;
               }
               _loc4_ = §§pop();
               if(!(_loc9_ && Boolean(param1)))
               {
                  break;
               }
               break;
            }
         }
         return uint(_loc4_);
      }
      
      public function InRange(param1:b2AABB) : Boolean
      {
         var _temp_1:* = true;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = _temp_1;
         var _loc2_:* = NaN;
         var _loc3_:* = NaN;
         var _loc4_:* = NaN;
         var _loc5_:* = NaN;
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
                     loop7:
                     while(true)
                     {
                        loop8:
                        while(true)
                        {
                           loop9:
                           while(true)
                           {
                              §§push(param1.lowerBound);
                              if(!(_loc6_ && Boolean(this)))
                              {
                                 loop10:
                                 while(true)
                                 {
                                    loop11:
                                    while(true)
                                    {
                                       loop12:
                                       while(true)
                                       {
                                          loop13:
                                          while(true)
                                          {
                                             §§push(§§pop().x);
                                             if(!(_loc6_ && Boolean(_loc3_)))
                                             {
                                                §§push(Number(§§pop()));
                                                if(_loc6_)
                                                {
                                                   break loop7;
                                                }
                                                _loc2_ = §§pop();
                                                if(!_loc7_)
                                                {
                                                   break loop0;
                                                }
                                                §§push(param1.lowerBound);
                                                if(_loc6_ && Boolean(_loc3_))
                                                {
                                                   break loop12;
                                                }
                                                §§push(§§pop().y);
                                                if(!(_loc7_ || Boolean(_loc2_)))
                                                {
                                                   break loop3;
                                                }
                                                _loc3_ = Number(§§pop());
                                                if(!(_loc7_ || Boolean(_loc3_)))
                                                {
                                                   break loop11;
                                                }
                                                while(true)
                                                {
                                                   §§push(_loc2_);
                                                   §§push(this.m_worldAABB);
                                                   if(!(_loc6_ && Boolean(_loc2_)))
                                                   {
                                                      §§push(§§pop().upperBound);
                                                      if(!(_loc7_ || Boolean(param1)))
                                                      {
                                                         break;
                                                      }
                                                      §§push(§§pop().x);
                                                      if(_loc6_ && Boolean(_loc3_))
                                                      {
                                                         break loop9;
                                                      }
                                                      §§push(§§pop() - §§pop());
                                                      if(!_loc7_)
                                                      {
                                                         break loop13;
                                                      }
                                                      _loc2_ = Number(§§pop());
                                                      if(!_loc7_)
                                                      {
                                                         break loop8;
                                                      }
                                                      §§push(_loc3_);
                                                      §§push(this.m_worldAABB);
                                                   }
                                                   §§push(§§pop().upperBound);
                                                   if(!(_loc6_ && Boolean(_loc2_)))
                                                   {
                                                      break;
                                                   }
                                                   break loop2;
                                                }
                                                §§push(§§pop().y);
                                                if(_loc6_)
                                                {
                                                   break loop1;
                                                }
                                                §§push(§§pop() - §§pop());
                                                if(!(_loc7_ || Boolean(this)))
                                                {
                                                   break loop10;
                                                }
                                                §§push(Number(§§pop()));
                                             }
                                             _loc3_ = §§pop();
                                             if(_loc6_ && Boolean(this))
                                             {
                                                break loop0;
                                             }
                                             §§push(this.m_worldAABB);
                                             if(!(_loc6_ && Boolean(param1)))
                                             {
                                                §§push(§§pop().lowerBound);
                                                if(!_loc6_)
                                                {
                                                   §§push(§§pop().x);
                                                   break;
                                                }
                                                break loop12;
                                             }
                                             §§goto(addr012d);
                                          }
                                          §§push(Number(§§pop()));
                                          break loop10;
                                       }
                                    }
                                    addr012d:
                                    §§push(this.m_worldAABB.lowerBound);
                                    break loop12;
                                 }
                                 _loc4_ = §§pop();
                                 break loop11;
                              }
                              break loop12;
                           }
                           §§goto(addr01aa);
                        }
                        §§goto(addr01c2);
                     }
                     §§goto(addr01b9);
                  }
                  _loc2_ = §§pop();
                  break loop0;
               }
               loop4:
               while(true)
               {
                  loop5:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(§§pop().x);
                        if(!(_loc6_ && Boolean(_loc2_)))
                        {
                           §§push(§§pop() - §§pop());
                           if(!(_loc7_ || Boolean(this)))
                           {
                              break;
                           }
                           §§push(Number(§§pop()));
                           if(!(_loc7_ || Boolean(_loc3_)))
                           {
                              break loop5;
                           }
                           _loc4_ = §§pop();
                           §§push(_loc5_);
                           if(!(_loc7_ || Boolean(_loc3_)))
                           {
                              break loop4;
                           }
                           §§push(param1.upperBound.y);
                           if(!(_loc7_ || Boolean(_loc3_)))
                           {
                              break loop1;
                           }
                        }
                        addr01aa:
                        §§push(§§pop() - §§pop());
                        if(_loc7_ || Boolean(_loc2_))
                        {
                           break;
                        }
                        break loop3;
                     }
                     addr01b9:
                     §§push(Number(§§pop()));
                     if(!_loc6_)
                     {
                        break loop4;
                     }
                     §§goto(addr01cb);
                  }
                  §§goto(addr01e2);
               }
               _loc5_ = §§pop();
               addr01cb:
               addr01c2:
               §§push(b2Math.b2Max(_loc2_,_loc4_));
               break loop3;
            }
            return §§pop() < §§pop();
         }
         addr01e2:
         _loc3_ = b2Math.b2Max(_loc3_,_loc5_);
         §§push(b2Math.b2Max(_loc2_,_loc3_));
         §§push(0);
         break loop1;
      }
      
      public function GetProxy(param1:int) : b2Proxy
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:b2Proxy = this.m_proxyPool[param1];
         if(!_loc3_)
         {
            loop0:
            while(true)
            {
               §§push(param1 == b2Pair.b2_nullProxy);
               if(!(_loc3_ && _loc3_))
               {
                  var _temp_3:* = §§pop();
                  while(true)
                  {
                     §§push(_temp_3);
                     §§push(_temp_3);
                     if(_loc4_ || Boolean(_loc2_))
                     {
                        if(§§pop())
                        {
                           break;
                        }
                        if(!_loc3_)
                        {
                           §§pop();
                           if(_loc3_ && Boolean(_loc2_))
                           {
                              break loop0;
                           }
                           §§push(_loc2_.IsValid());
                           if(_loc3_ && Boolean(param1))
                           {
                              break;
                           }
                        }
                        §§push(false);
                     }
                     §§push(§§pop() == §§pop());
                     break;
                  }
               }
               if(§§pop())
               {
                  if(_loc4_)
                  {
                     break;
                  }
               }
               return _loc2_;
            }
         }
         return null;
      }
      
      public function CreateProxy(param1:b2AABB, param2:*) : uint
      {
         §§push(false);
         var _loc26_:Boolean = true;
         var _loc27_:* = §§pop();
         var _loc3_:* = 0;
         var _loc4_:b2Proxy = null;
         var _loc11_:Array = null;
         var _loc12_:* = 0;
         var _loc13_:* = 0;
         var _loc14_:Array = null;
         var _loc15_:Array = null;
         var _loc16_:Array = null;
         var _loc17_:* = 0;
         var _loc18_:* = 0;
         var _loc19_:b2Bound = null;
         var _loc20_:b2Bound = null;
         var _loc21_:b2Bound = null;
         var _loc22_:int = 0;
         var _loc23_:b2Proxy = null;
         §§push(this.m_freeProxy);
         if(_loc26_)
         {
            §§push(uint(§§pop()));
         }
         var _loc5_:* = §§pop();
         _loc4_ = this.m_proxyPool[_loc5_];
         while(true)
         {
            if(!_loc27_)
            {
               this.m_freeProxy = _loc4_.GetNext();
               if(!(_loc26_ || Boolean(this)))
               {
                  break;
               }
            }
            _loc4_.overlapCount = 0;
            if(_loc26_ || Boolean(this))
            {
               break;
            }
            §§goto(addr00af);
         }
         _loc4_.userData = param2;
         addr00af:
         var _loc6_:uint = 2 * this.m_proxyCount;
         var _loc7_:Array = new Array();
         var _loc8_:Array = new Array();
         if(!(_loc27_ && Boolean(this)))
         {
            this.ComputeBounds(_loc7_,_loc8_,param1);
         }
         var _loc9_:int = 0;
         loop0:
         while(true)
         {
            §§push(_loc9_);
            if(_loc27_)
            {
               break;
            }
            if(§§pop() >= 2)
            {
               if(!(_loc27_ && Boolean(param1)))
               {
                  var _loc24_:* = this;
                  §§push(_loc24_.m_proxyCount);
                  if(!(_loc27_ && Boolean(_loc3_)))
                  {
                     §§push(§§pop() + 1);
                  }
                  var _loc25_:* = §§pop();
                  if(_loc26_ || Boolean(param2))
                  {
                     _loc24_.m_proxyCount = _loc25_;
                  }
               }
               §§push(0);
               break;
            }
            _loc11_ = this.m_bounds[_loc9_];
            _loc14_ = [_loc12_];
            _loc15_ = [_loc13_];
            while(true)
            {
               while(true)
               {
                  if(!_loc27_)
                  {
                     this.Query(_loc14_,_loc15_,_loc7_[_loc9_],_loc8_[_loc9_],_loc11_,_loc6_,_loc9_);
                     if(!(_loc27_ && Boolean(this)))
                     {
                        §§push(uint(_loc14_[0]));
                        if(!(_loc26_ || Boolean(param1)))
                        {
                           break;
                        }
                        _loc12_ = §§pop();
                        if(_loc27_)
                        {
                           continue loop12;
                        }
                     }
                  }
                  §§push(uint(_loc15_[0]));
                  break;
               }
               _loc13_ = §§pop();
               continue loop12;
            }
            _loc16_ = new Array();
            loop11:
            while(true)
            {
               loop12:
               while(true)
               {
                  while(true)
                  {
                     §§push(_loc6_);
                     if(!_loc27_)
                     {
                        §§push(§§pop() - _loc13_);
                        if(!_loc26_)
                        {
                           break;
                        }
                        §§push(int(§§pop()));
                        if(_loc27_)
                        {
                           break loop12;
                        }
                        _loc18_ = §§pop();
                        if(!(_loc27_ && Boolean(param1)))
                        {
                           _loc17_ = 0;
                           if(_loc26_)
                           {
                              while(true)
                              {
                                 §§push(_loc17_);
                                 §§push(_loc18_);
                                 if(_loc27_)
                                 {
                                    break loop11;
                                 }
                                 if(§§pop() < §§pop())
                                 {
                                    _loc16_[_loc17_] = new b2Bound();
                                    _loc19_ = _loc16_[_loc17_];
                                    _loc20_ = _loc11_[int(_loc13_ + _loc17_)];
                                    if(_loc26_)
                                    {
                                       _loc19_.value = _loc20_.value;
                                       if(_loc26_ || Boolean(param1))
                                       {
                                          _loc19_.proxyId = _loc20_.proxyId;
                                          if(_loc27_)
                                          {
                                             continue;
                                          }
                                       }
                                       _loc19_.stabbingCount = _loc20_.stabbingCount;
                                       if(_loc26_)
                                       {
                                          _loc17_++;
                                       }
                                    }
                                    continue;
                                 }
                                 _loc18_ = int(_loc16_.length);
                              }
                              break loop11;
                           }
                        }
                        §§push(_loc13_);
                     }
                     §§push(§§pop() + 2);
                     break;
                  }
                  _loc22_ = §§pop();
                  §§push(0);
                  if(!_loc26_)
                  {
                     break;
                  }
                  _loc17_ = §§pop();
                  §§goto(addr0289);
               }
               §§push(_loc18_);
               break;
            }
            if(§§pop() < §§pop())
            {
               _loc20_ = _loc16_[_loc17_];
               _loc19_ = _loc11_[int(_loc22_ + _loc17_)];
               _loc19_.value = _loc20_.value;
               if(_loc26_ || Boolean(this))
               {
                  _loc19_.proxyId = _loc20_.proxyId;
                  if(_loc26_)
                  {
                     _loc19_.stabbingCount = _loc20_.stabbingCount;
                     if(!(_loc27_ && Boolean(param2)))
                     {
                        addr0287:
                        _loc17_++;
                     }
                     while(true)
                     {
                        §§push(_loc17_);
                        break loop12;
                     }
                     break;
                     addr0289:
                  }
                  §§goto(addr0287);
               }
               §§goto(addr0289);
            }
            _loc16_ = new Array();
            loop13:
            while(true)
            {
               loop14:
               while(true)
               {
                  while(true)
                  {
                     if(_loc26_)
                     {
                        §§push(_loc13_);
                        if(!_loc26_)
                        {
                           break;
                        }
                        §§push(§§pop() - _loc12_);
                        if(!_loc26_)
                        {
                           break loop14;
                        }
                        _loc18_ = int(§§pop());
                        §§push(0);
                        if(_loc27_)
                        {
                           break loop13;
                        }
                        _loc17_ = §§pop();
                     }
                     break loop16;
                  }
                  §§goto(addr040b);
               }
               _loc22_ = §§pop();
               _loc17_ = 0;
               if(!_loc27_)
               {
                  §§goto(addr03e3);
               }
               §§goto(addr040d);
            }
            addr0338:
            §§push(_loc18_);
            if(_loc26_)
            {
               if(§§pop() < §§pop())
               {
                  _loc16_[_loc17_] = new b2Bound();
                  while(true)
                  {
                     if(!(_loc27_ && Boolean(param2)))
                     {
                        _loc19_ = _loc16_[_loc17_];
                        _loc20_ = _loc11_[int(_loc12_ + _loc17_)];
                        loop16:
                        while(true)
                        {
                           while(true)
                           {
                              if(!_loc27_)
                              {
                                 _loc19_.value = _loc20_.value;
                                 if(!_loc26_)
                                 {
                                    break;
                                 }
                                 _loc19_.proxyId = _loc20_.proxyId;
                                 if(_loc27_ && Boolean(param1))
                                 {
                                    break loop16;
                                 }
                              }
                              _loc19_.stabbingCount = _loc20_.stabbingCount;
                              if(_loc26_)
                              {
                                 break;
                              }
                              break loop16;
                           }
                           _loc17_++;
                           break;
                        }
                        while(true)
                        {
                           §§goto(addr0338);
                        }
                        break loop0;
                     }
                     addr040b:
                     addr03f9:
                     §§push(_loc13_);
                     if(!(_loc27_ && Boolean(_loc3_)))
                     {
                        addr040a:
                        §§push(uint(§§pop() + 1));
                     }
                     _loc13_ = §§pop();
                     break;
                  }
                  addr040d:
                  _loc19_ = _loc11_[_loc12_];
                  _loc20_ = _loc11_[_loc13_];
                  if(!_loc27_)
                  {
                     _loc19_.value = _loc7_[_loc9_];
                     if(!(_loc27_ && Boolean(this)))
                     {
                        _loc19_.proxyId = _loc5_;
                        while(true)
                        {
                           if(_loc26_ || Boolean(param1))
                           {
                              _loc20_.value = _loc8_[_loc9_];
                              if(_loc27_ && Boolean(param2))
                              {
                                 break;
                              }
                           }
                           _loc20_.proxyId = _loc5_;
                           break;
                        }
                     }
                  }
                  _loc21_ = _loc11_[int(_loc12_ - 1)];
                  if(_loc26_)
                  {
                     loop19:
                     while(true)
                     {
                        loop20:
                        while(true)
                        {
                           while(true)
                           {
                              §§push(_loc19_);
                              if(!(_loc27_ && Boolean(param2)))
                              {
                                 §§push(_loc12_);
                                 if(_loc27_ && Boolean(this))
                                 {
                                    break;
                                 }
                                 if(§§pop() != 0)
                                 {
                                    §§push(_loc21_.stabbingCount);
                                    if(_loc26_)
                                    {
                                       break loop19;
                                    }
                                    break loop20;
                                 }
                              }
                              §§push(0);
                              if(_loc26_ || Boolean(_loc3_))
                              {
                                 break;
                              }
                              break loop19;
                           }
                           break;
                        }
                        §§pop().stabbingCount = §§pop();
                     }
                     §§push(uint(§§pop()));
                     break loop20;
                  }
                  _loc21_ = _loc11_[int(_loc13_ - 1)];
                  if(_loc27_ && Boolean(this))
                  {
                     continue;
                  }
                  _loc20_.stabbingCount = _loc21_.stabbingCount;
                  loop22:
                  while(true)
                  {
                     while(true)
                     {
                        if(!_loc27_)
                        {
                           §§push(_loc12_);
                           if(_loc27_ && Boolean(_loc3_))
                           {
                              break;
                           }
                           §§push(uint(§§pop()));
                           if(!(_loc26_ || Boolean(param2)))
                           {
                              break loop22;
                           }
                           _loc3_ = §§pop();
                        }
                        §§goto(addr055f);
                     }
                     _loc3_ = §§pop();
                     §§goto(addr062e);
                  }
                  addr0566:
                  §§push(_loc13_);
                  if(!_loc27_)
                  {
                     if(§§pop() < §§pop())
                     {
                        _loc24_ = _loc21_ = _loc11_[_loc3_];
                        _loc25_ = _loc24_.stabbingCount + 1;
                        if(_loc26_ || Boolean(param1))
                        {
                           _loc24_.stabbingCount = _loc25_;
                        }
                        if(_loc26_)
                        {
                           §§push(_loc3_);
                           if(_loc26_)
                           {
                              §§push(uint(§§pop() + 1));
                           }
                           _loc3_ = §§pop();
                        }
                        while(true)
                        {
                           §§push(_loc3_);
                           if(_loc26_)
                           {
                              §§goto(addr0566);
                           }
                           addr062f:
                           if(§§pop() >= _loc6_ + 2)
                           {
                              continue loop0;
                           }
                           _loc19_ = _loc11_[_loc3_];
                           _loc23_ = this.m_proxyPool[_loc19_.proxyId];
                           if(_loc26_)
                           {
                              if(_loc19_.IsLower())
                              {
                                 if(!(_loc27_ && Boolean(param1)))
                                 {
                                    addr0611:
                                    §§push(_loc23_.lowerBounds);
                                    if(!(_loc27_ && Boolean(param2)))
                                    {
                                       §§push(_loc9_);
                                       if(!(_loc27_ && Boolean(param1)))
                                       {
                                          §§push(_loc3_);
                                          if(_loc26_)
                                          {
                                             §§pop()[§§pop()] = §§pop();
                                             if(_loc26_ || Boolean(this))
                                             {
                                             }
                                             addr061c:
                                             §§push(_loc3_);
                                             if(_loc26_ || Boolean(this))
                                             {
                                                §§push(uint(§§pop() + 1));
                                             }
                                             _loc3_ = §§pop();
                                             while(true)
                                             {
                                                §§goto(addr062f);
                                             }
                                             break;
                                             addr062e:
                                          }
                                          addr0614:
                                          §§pop()[§§pop()] = §§pop();
                                          if(_loc26_)
                                          {
                                             §§goto(addr061c);
                                          }
                                          §§goto(addr062e);
                                       }
                                       addr0613:
                                       §§goto(addr0614);
                                       §§push(_loc3_);
                                    }
                                    §§goto(addr0613);
                                    §§push(_loc9_);
                                 }
                                 §§goto(addr061c);
                              }
                              §§goto(addr0611);
                              §§push(_loc23_.upperBounds);
                           }
                           §§goto(addr062e);
                        }
                        break;
                        addr055f:
                     }
                     §§push(_loc12_);
                     if(!(_loc27_ && Boolean(_loc3_)))
                     {
                        §§push(uint(§§pop()));
                        if(_loc26_ || Boolean(param2))
                        {
                           break loop23;
                        }
                     }
                  }
                  §§goto(addr062f);
               }
               _loc18_ = int(_loc16_.length);
               if(!(_loc27_ && Boolean(_loc3_)))
               {
                  while(true)
                  {
                     §§push(_loc12_);
                     if(!(_loc27_ && Boolean(_loc3_)))
                     {
                        while(true)
                        {
                           §§push(§§pop() + 1);
                           if(_loc26_ || Boolean(param1))
                           {
                              break loop14;
                           }
                           §§goto(addr040a);
                        }
                     }
                     §§goto(addr040b);
                  }
               }
               §§goto(addr040d);
            }
            addr03e7:
            if(§§pop() < §§pop())
            {
               _loc20_ = _loc16_[_loc17_];
               _loc19_ = _loc11_[int(_loc22_ + _loc17_)];
               _loc19_.value = _loc20_.value;
               if(!_loc27_)
               {
                  _loc19_.proxyId = _loc20_.proxyId;
                  while(true)
                  {
                     if(!_loc27_)
                     {
                        _loc19_.stabbingCount = _loc20_.stabbingCount;
                        if(!_loc27_)
                        {
                           addr03e1:
                           _loc17_++;
                        }
                        while(true)
                        {
                           §§goto(addr03e7);
                        }
                        break loop0;
                        addr03e3:
                     }
                  }
                  addr03eb:
                  if(!(_loc27_ && Boolean(_loc3_)))
                  {
                     §§goto(addr03f9);
                  }
                  §§goto(addr040d);
               }
               §§goto(addr03e1);
            }
            §§goto(addr03eb);
            _loc9_++;
         }
         var _loc10_:* = §§pop();
         while(true)
         {
            if(_loc10_ >= this.m_queryResultCount)
            {
               §§push(this.m_pairManager);
               break;
            }
            §§push(this.m_pairManager);
            if(!(_loc26_ || Boolean(param1)))
            {
               break;
            }
            §§pop().AddBufferedPair(_loc5_,this.m_queryResults[_loc10_]);
            _loc10_++;
            if(!(_loc26_ || Boolean(_loc3_)))
            {
               §§goto(addr06ed);
            }
         }
         §§pop().Commit();
         if(_loc26_ || Boolean(this))
         {
            addr06ed:
            this.m_queryResultCount = 0;
            this.IncrementTimeStamp();
            §§goto(addr06f8);
         }
         addr06f8:
         return _loc5_;
      }
      
      public function DestroyProxy(param1:uint) : void
      {
         var _temp_1:* = true;
         var _loc22_:Boolean = false;
         var _loc23_:Boolean = _temp_1;
         var _loc2_:b2Bound = null;
         var _loc3_:b2Bound = null;
         var _loc8_:Array = null;
         var _loc9_:* = 0;
         var _loc10_:* = 0;
         var _loc11_:uint = 0;
         var _loc12_:uint = 0;
         var _loc13_:Array = null;
         var _loc14_:int = 0;
         var _loc15_:int = 0;
         var _loc16_:int = 0;
         var _loc17_:uint = 0;
         var _loc18_:int = 0;
         var _loc19_:b2Proxy = null;
         var _loc4_:b2Proxy = this.m_proxyPool[param1];
         §§push(2);
         if(_loc23_ || Boolean(this))
         {
            §§push(int(§§pop() * this.m_proxyCount));
         }
         var _loc5_:* = §§pop();
         var _loc6_:int = 0;
         while(true)
         {
            §§push(_loc6_);
            if(_loc23_ || Boolean(this))
            {
               if(§§pop() >= 2)
               {
                  §§push(0);
                  break;
               }
               _loc8_ = this.m_bounds[_loc6_];
               if(!(_loc22_ && Boolean(_loc3_)))
               {
                  loop8:
                  while(true)
                  {
                     loop9:
                     while(true)
                     {
                        while(true)
                        {
                           §§push(_loc4_.lowerBounds);
                           if(!(_loc22_ && Boolean(_loc2_)))
                           {
                              §§push(_loc6_);
                              if(!(_loc23_ || Boolean(_loc3_)))
                              {
                                 break;
                              }
                              §§push(uint(§§pop()[§§pop()]));
                              if(_loc22_ && Boolean(_loc2_))
                              {
                                 break loop9;
                              }
                              _loc9_ = §§pop();
                              if(!_loc23_)
                              {
                                 break loop8;
                              }
                              §§push(_loc4_.upperBounds);
                           }
                           §§push(_loc6_);
                           break;
                        }
                        §§push(uint(§§pop()[§§pop()]));
                        break;
                     }
                     _loc10_ = §§pop();
                     break;
                  }
               }
               break loop8;
            }
            break;
         }
         var _loc7_:* = §§pop();
         while(true)
         {
            if(_loc7_ >= this.m_queryResultCount)
            {
               if(!_loc22_)
               {
                  §§push(this.m_pairManager);
                  break;
               }
            }
            else
            {
               §§push(this.m_pairManager);
               if(_loc22_ && Boolean(param1))
               {
                  break;
               }
               §§pop().RemoveBufferedPair(param1,this.m_queryResults[_loc7_]);
               if(_loc23_)
               {
                  _loc7_++;
                  if(_loc23_)
                  {
                     continue;
                  }
                  addr060e:
                  this.IncrementTimeStamp();
                  §§push(_loc22_ && Boolean(param1));
                  continue loop15;
               }
               §§push(_loc4_.lowerBounds);
               if(_loc22_)
               {
                  break loop14;
               }
               §§push(0);
               if(!_loc23_)
               {
                  break loop15;
               }
               §§push(b2_invalid);
               if(!_loc23_)
               {
                  break loop12;
               }
               §§pop()[§§pop()] = §§pop();
               §§push(_loc4_.lowerBounds);
               if(_loc22_)
               {
                  break loop14;
               }
               §§push(1);
               if(!_loc23_)
               {
                  break loop13;
               }
               §§push(b2_invalid);
               if(_loc22_)
               {
                  break loop12;
               }
               §§pop()[§§pop()] = §§pop();
               if(_loc22_)
               {
                  break loop11;
               }
            }
            §§push(_loc4_.upperBounds);
            if(!(_loc22_ && Boolean(this)))
            {
               §§push(0);
               if(_loc23_)
               {
                  break loop13;
               }
               break loop15;
            }
            break loop14;
         }
         §§pop().Commit();
         this.m_queryResultCount = 0;
         if(_loc22_ && Boolean(_loc2_))
         {
            this.m_freeProxy = param1;
            break loop11;
         }
         §§goto(addr060e);
      }
      
      public function MoveProxy(param1:uint, param2:b2AABB) : void
      {
         §§push(false);
         var _loc27_:Boolean = true;
         var _loc28_:* = §§pop();
         var _loc3_:Array = null;
         var _loc4_:* = 0;
         var _loc5_:* = 0;
         var _loc6_:* = 0;
         var _loc7_:b2Bound = null;
         var _loc8_:b2Bound = null;
         var _loc9_:b2Bound = null;
         var _loc10_:* = 0;
         var _loc11_:b2Proxy = null;
         var _loc16_:Array = null;
         var _loc17_:* = 0;
         var _loc18_:* = 0;
         var _loc19_:* = 0;
         var _loc20_:uint = 0;
         var _loc21_:int = 0;
         var _loc22_:* = 0;
         var _loc23_:* = 0;
         var _loc24_:b2Proxy = null;
         loop6:
         while(true)
         {
            loop7:
            while(true)
            {
               loop8:
               while(true)
               {
                  if(_loc27_ || Boolean(_loc3_))
                  {
                     §§push(param1);
                     if(!(_loc28_ && Boolean(param2)))
                     {
                        loop50:
                        while(true)
                        {
                           while(true)
                           {
                              §§push(§§pop() == b2Pair.b2_nullProxy);
                              if(!_loc28_)
                              {
                                 var _temp_117:* = §§pop();
                                 §§push(_temp_117);
                                 §§push(_temp_117);
                                 if(!(_loc27_ || Boolean(this)))
                                 {
                                    break;
                                 }
                                 if(!§§pop())
                                 {
                                    if(!_loc28_)
                                    {
                                       §§pop();
                                       if(_loc28_)
                                       {
                                          break loop6;
                                       }
                                       §§push(b2Settings.b2_maxProxies);
                                       if(!_loc27_)
                                       {
                                          break loop8;
                                       }
                                       §§push(§§pop() <= param1);
                                       if(!(_loc27_ || Boolean(param2)))
                                       {
                                          break loop50;
                                       }
                                    }
                                 }
                              }
                              if(!§§pop())
                              {
                                 §§push(param2.IsValid());
                                 break loop50;
                              }
                              if(_loc27_)
                              {
                                 return;
                              }
                           }
                           if(§§pop() == §§pop())
                           {
                              if(_loc27_)
                              {
                                 break loop6;
                              }
                           }
                        }
                        §§push(false);
                        break loop51;
                     }
                     break loop7;
                  }
                  §§push(2);
                  break;
               }
               §§push(uint(§§pop() * this.m_proxyCount));
               break;
            }
            var _loc12_:* = §§pop();
            var _loc13_:b2Proxy = this.m_proxyPool[param1];
            var _loc14_:b2BoundValues = new b2BoundValues();
            if(!(_loc28_ && Boolean(this)))
            {
               this.ComputeBounds(_loc14_.lowerValues,_loc14_.upperValues,param2);
            }
            var _loc15_:b2BoundValues = new b2BoundValues();
            if(_loc27_)
            {
               _loc5_ = 0;
            }
            loop0:
            while(true)
            {
               §§push(_loc5_);
               if(!(_loc28_ && Boolean(param1)))
               {
                  while(true)
                  {
                     §§push(2);
                     if(!_loc28_)
                     {
                        if(§§pop() >= §§pop())
                        {
                           if(!(_loc27_ || Boolean(_loc3_)))
                           {
                              break;
                           }
                           §§push(0);
                           if(!_loc28_)
                           {
                              break loop0;
                           }
                           addr0d69:
                           addr0d6b:
                           if(§§pop() >= 2)
                           {
                              break;
                           }
                           §§push(this.m_bounds);
                        }
                        else
                        {
                           §§push(this.m_bounds);
                           if(!_loc28_)
                           {
                              §§push(_loc5_);
                              if(_loc27_)
                              {
                                 _loc7_ = §§pop()[§§pop()][_loc13_.lowerBounds[_loc5_]];
                                 loop10:
                                 while(true)
                                 {
                                    while(true)
                                    {
                                       if(_loc27_)
                                       {
                                          §§push(_loc15_.lowerValues);
                                          if(!_loc27_)
                                          {
                                             break;
                                          }
                                          §§push(_loc5_);
                                          if(_loc28_ && Boolean(this))
                                          {
                                             break loop10;
                                          }
                                          §§pop()[§§pop()] = _loc7_.value;
                                       }
                                       §§push(this.m_bounds);
                                       break;
                                    }
                                    §§push(_loc5_);
                                    break;
                                 }
                                 _loc7_ = §§pop()[§§pop()][_loc13_.upperBounds[_loc5_]];
                                 if(_loc27_)
                                 {
                                    _loc15_.upperValues[_loc5_] = _loc7_.value;
                                    if(!(_loc27_ || Boolean(param1)))
                                    {
                                       continue loop0;
                                    }
                                 }
                                 §§push(_loc5_);
                                 if(_loc27_ || Boolean(this))
                                 {
                                    §§push(uint(§§pop() + 1));
                                 }
                                 _loc5_ = §§pop();
                                 continue loop0;
                              }
                              addr0236:
                              _loc16_ = §§pop()[§§pop()];
                              if(_loc27_)
                              {
                                 §§push(_loc13_.lowerBounds);
                                 if(!_loc28_)
                                 {
                                    §§push(_loc5_);
                                    if(!(_loc28_ && Boolean(this)))
                                    {
                                       §§push(uint(§§pop()[§§pop()]));
                                       if(!(_loc28_ && Boolean(this)))
                                       {
                                          _loc17_ = §§pop();
                                          if(_loc27_)
                                          {
                                             §§push(_loc13_.upperBounds);
                                             if(_loc27_)
                                             {
                                                addr0281:
                                                §§push(_loc5_);
                                                if(_loc27_)
                                                {
                                                   §§push(uint(§§pop()[§§pop()]));
                                                   if(_loc27_)
                                                   {
                                                      _loc18_ = §§pop();
                                                      if(!_loc28_)
                                                      {
                                                         §§push(_loc14_.lowerValues);
                                                         if(_loc27_ || Boolean(param2))
                                                         {
                                                            §§push(_loc5_);
                                                            if(!(_loc28_ && Boolean(_loc3_)))
                                                            {
                                                               addr02bd:
                                                               §§push(uint(§§pop()[§§pop()]));
                                                               if(!(_loc28_ && Boolean(param1)))
                                                               {
                                                                  _loc19_ = §§pop();
                                                                  if(_loc27_ || Boolean(_loc3_))
                                                                  {
                                                                     addr02e8:
                                                                     _loc20_ = uint(_loc14_.upperValues[_loc5_]);
                                                                     addr02e5:
                                                                     addr02e3:
                                                                     addr02de:
                                                                  }
                                                                  addr02ea:
                                                                  _loc7_ = _loc16_[_loc17_];
                                                                  if(!(_loc28_ && Boolean(this)))
                                                                  {
                                                                     _loc21_ = _loc19_ - _loc7_.value;
                                                                     if(!(_loc28_ && Boolean(_loc3_)))
                                                                     {
                                                                        _loc7_.value = _loc19_;
                                                                     }
                                                                  }
                                                                  _loc7_ = _loc16_[_loc18_];
                                                                  if(_loc27_)
                                                                  {
                                                                     §§push(_loc20_ - _loc7_.value);
                                                                     if(!(_loc28_ && Boolean(_loc3_)))
                                                                     {
                                                                        §§push(int(§§pop()));
                                                                        if(_loc27_)
                                                                        {
                                                                           _loc22_ = §§pop();
                                                                           _loc7_.value = _loc20_;
                                                                           if(!_loc28_)
                                                                           {
                                                                              §§push(_loc21_);
                                                                              if(!_loc28_)
                                                                              {
                                                                                 §§push(0);
                                                                                 if(!(_loc28_ && Boolean(this)))
                                                                                 {
                                                                                    if(§§pop() < §§pop())
                                                                                    {
                                                                                       if(!_loc28_)
                                                                                       {
                                                                                          §§push(_loc17_);
                                                                                          if(_loc27_)
                                                                                          {
                                                                                             _loc6_ = uint(§§pop());
                                                                                             if(_loc27_ || Boolean(param2))
                                                                                             {
                                                                                                addr0399:
                                                                                                loop2:
                                                                                                while(true)
                                                                                                {
                                                                                                   loop12:
                                                                                                   while(true)
                                                                                                   {
                                                                                                      §§push(_loc6_);
                                                                                                      §§push(0);
                                                                                                      if(!_loc28_)
                                                                                                      {
                                                                                                         var _temp_94:* = §§pop() > §§pop();
                                                                                                         §§push(_temp_94);
                                                                                                         §§push(_temp_94);
                                                                                                         if(!(_loc27_ || Boolean(_loc3_)))
                                                                                                         {
                                                                                                            break loop2;
                                                                                                         }
                                                                                                         loop41:
                                                                                                         while(true)
                                                                                                         {
                                                                                                            while(true)
                                                                                                            {
                                                                                                               if(§§pop())
                                                                                                               {
                                                                                                                  if(!(_loc28_ && Boolean(this)))
                                                                                                                  {
                                                                                                                     §§pop();
                                                                                                                     §§push(_loc19_);
                                                                                                                     §§push((_loc16_[int(_loc6_ - 1)] as b2Bound).value);
                                                                                                                     if(!(_loc27_ || Boolean(_loc3_)))
                                                                                                                     {
                                                                                                                        break loop41;
                                                                                                                     }
                                                                                                                     §§push(§§pop() < §§pop());
                                                                                                                  }
                                                                                                                  else
                                                                                                                  {
                                                                                                                     §§goto(addr0aa6);
                                                                                                                  }
                                                                                                               }
                                                                                                               if(!§§pop())
                                                                                                               {
                                                                                                                  addr05d7:
                                                                                                                  §§push(_loc22_);
                                                                                                                  if(_loc28_)
                                                                                                                  {
                                                                                                                     break loop24;
                                                                                                                  }
                                                                                                                  §§push(0);
                                                                                                                  if(!(_loc27_ || Boolean(param2)))
                                                                                                                  {
                                                                                                                     continue loop25;
                                                                                                                  }
                                                                                                                  while(true)
                                                                                                                  {
                                                                                                                     if(§§pop() > §§pop())
                                                                                                                     {
                                                                                                                        §§push(uint(_loc18_));
                                                                                                                        if(!_loc28_)
                                                                                                                        {
                                                                                                                           _loc6_ = §§pop();
                                                                                                                           §§goto(addr080b);
                                                                                                                        }
                                                                                                                        else
                                                                                                                        {
                                                                                                                           §§goto(addr0d63);
                                                                                                                        }
                                                                                                                     }
                                                                                                                     §§goto(addr0860);
                                                                                                                  }
                                                                                                                  §§goto(addr0602);
                                                                                                               }
                                                                                                               else
                                                                                                               {
                                                                                                                  _loc7_ = _loc16_[_loc6_];
                                                                                                                  _loc8_ = _loc16_[int(_loc6_ - 1)];
                                                                                                                  §§push(_loc8_.proxyId);
                                                                                                                  if(_loc27_)
                                                                                                                  {
                                                                                                                     §§push(uint(§§pop()));
                                                                                                                  }
                                                                                                                  _loc23_ = §§pop();
                                                                                                                  _loc24_ = this.m_proxyPool[_loc8_.proxyId];
                                                                                                                  while(true)
                                                                                                                  {
                                                                                                                     if(!_loc28_)
                                                                                                                     {
                                                                                                                        var _loc25_:b2Bound = _loc8_;
                                                                                                                        var _loc26_:Number = _loc25_.stabbingCount + 1;
                                                                                                                        if(_loc27_)
                                                                                                                        {
                                                                                                                           _loc25_.stabbingCount = _loc26_;
                                                                                                                        }
                                                                                                                        if(_loc28_)
                                                                                                                        {
                                                                                                                           break;
                                                                                                                        }
                                                                                                                     }
                                                                                                                     §§push(_loc8_.IsUpper());
                                                                                                                     if(_loc27_ || Boolean(param2))
                                                                                                                     {
                                                                                                                        if(§§pop() != true)
                                                                                                                        {
                                                                                                                           addr04c2:
                                                                                                                           _loc3_ = _loc24_.lowerBounds;
                                                                                                                           while(true)
                                                                                                                           {
                                                                                                                              if(!_loc28_)
                                                                                                                              {
                                                                                                                                 while(true)
                                                                                                                                 {
                                                                                                                                    §§push(int(_loc3_[_loc5_]));
                                                                                                                                    if(_loc27_ || Boolean(param1))
                                                                                                                                    {
                                                                                                                                       _loc4_ = §§pop();
                                                                                                                                       §§push(_loc4_);
                                                                                                                                       if(_loc28_ && Boolean(_loc3_))
                                                                                                                                       {
                                                                                                                                          break;
                                                                                                                                       }
                                                                                                                                    }
                                                                                                                                    §§push(§§pop() + 1);
                                                                                                                                    break;
                                                                                                                                 }
                                                                                                                                 _loc4_ = §§pop();
                                                                                                                                 if(!_loc27_)
                                                                                                                                 {
                                                                                                                                    break;
                                                                                                                                 }
                                                                                                                                 _loc3_[_loc5_] = _loc4_;
                                                                                                                                 if(_loc28_)
                                                                                                                                 {
                                                                                                                                    break;
                                                                                                                                 }
                                                                                                                              }
                                                                                                                              _loc25_ = _loc7_;
                                                                                                                              _loc26_ = _loc25_.stabbingCount - 1;
                                                                                                                              if(_loc27_)
                                                                                                                              {
                                                                                                                                 _loc25_.stabbingCount = _loc26_;
                                                                                                                              }
                                                                                                                              break;
                                                                                                                           }
                                                                                                                           addr0520:
                                                                                                                           _loc3_ = _loc13_.lowerBounds;
                                                                                                                           if(_loc27_)
                                                                                                                           {
                                                                                                                              while(true)
                                                                                                                              {
                                                                                                                                 §§push(int(_loc3_[_loc5_]));
                                                                                                                                 if(!_loc28_)
                                                                                                                                 {
                                                                                                                                    _loc4_ = §§pop();
                                                                                                                                    §§push(_loc4_);
                                                                                                                                    if(_loc28_ && Boolean(this))
                                                                                                                                    {
                                                                                                                                       break;
                                                                                                                                    }
                                                                                                                                 }
                                                                                                                                 §§push(§§pop() - 1);
                                                                                                                                 break;
                                                                                                                              }
                                                                                                                              _loc4_ = §§pop();
                                                                                                                              if(!(_loc28_ && Boolean(_loc3_)))
                                                                                                                              {
                                                                                                                                 _loc3_[_loc5_] = _loc4_;
                                                                                                                                 if(!_loc27_)
                                                                                                                                 {
                                                                                                                                    continue loop12;
                                                                                                                                 }
                                                                                                                                 _loc7_.Swap(_loc8_);
                                                                                                                                 if(_loc28_)
                                                                                                                                 {
                                                                                                                                    continue loop12;
                                                                                                                                 }
                                                                                                                              }
                                                                                                                           }
                                                                                                                           §§push(_loc6_);
                                                                                                                           if(!_loc28_)
                                                                                                                           {
                                                                                                                              §§push(uint(§§pop() - 1));
                                                                                                                           }
                                                                                                                           _loc6_ = §§pop();
                                                                                                                           continue loop12;
                                                                                                                        }
                                                                                                                        if(_loc28_)
                                                                                                                        {
                                                                                                                           break;
                                                                                                                        }
                                                                                                                        §§push(this.TestOverlap(_loc14_,_loc24_));
                                                                                                                     }
                                                                                                                     if(§§pop())
                                                                                                                     {
                                                                                                                        if(!_loc28_)
                                                                                                                        {
                                                                                                                           this.m_pairManager.AddBufferedPair(param1,_loc23_);
                                                                                                                        }
                                                                                                                     }
                                                                                                                     break;
                                                                                                                  }
                                                                                                                  §§push(_loc24_.upperBounds);
                                                                                                                  if(_loc27_)
                                                                                                                  {
                                                                                                                     _loc3_ = §§pop();
                                                                                                                     while(true)
                                                                                                                     {
                                                                                                                        if(_loc27_ || Boolean(_loc3_))
                                                                                                                        {
                                                                                                                           while(true)
                                                                                                                           {
                                                                                                                              §§push(int(_loc3_[_loc5_]));
                                                                                                                              if(_loc27_)
                                                                                                                              {
                                                                                                                                 _loc4_ = §§pop();
                                                                                                                                 §§push(_loc4_);
                                                                                                                                 if(_loc28_ && Boolean(param1))
                                                                                                                                 {
                                                                                                                                    break;
                                                                                                                                 }
                                                                                                                              }
                                                                                                                              §§push(§§pop() + 1);
                                                                                                                              break;
                                                                                                                           }
                                                                                                                           _loc4_ = §§pop();
                                                                                                                           if(!(_loc27_ || Boolean(this)))
                                                                                                                           {
                                                                                                                              break;
                                                                                                                           }
                                                                                                                        }
                                                                                                                        _loc3_[_loc5_] = _loc4_;
                                                                                                                        if(_loc27_ || Boolean(this))
                                                                                                                        {
                                                                                                                           _loc25_ = _loc7_;
                                                                                                                           _loc26_ = _loc25_.stabbingCount + 1;
                                                                                                                           if(!(_loc28_ && Boolean(this)))
                                                                                                                           {
                                                                                                                              _loc25_.stabbingCount = _loc26_;
                                                                                                                           }
                                                                                                                        }
                                                                                                                        break;
                                                                                                                     }
                                                                                                                  }
                                                                                                                  else
                                                                                                                  {
                                                                                                                     §§goto(addr04c2);
                                                                                                                  }
                                                                                                                  §§goto(addr0520);
                                                                                                               }
                                                                                                            }
                                                                                                            §§goto(addr0aa7);
                                                                                                         }
                                                                                                         §§goto(addr0d4b);
                                                                                                      }
                                                                                                      §§goto(addr0d22);
                                                                                                   }
                                                                                                   §§goto(addr0399);
                                                                                                }
                                                                                                addr0824:
                                                                                                if(§§pop())
                                                                                                {
                                                                                                   §§pop();
                                                                                                   addr0829:
                                                                                                   §§push((_loc16_[int(_loc6_ + 1)] as b2Bound).value);
                                                                                                   §§push(_loc20_);
                                                                                                   if(!(_loc28_ && Boolean(this)))
                                                                                                   {
                                                                                                      addr084e:
                                                                                                      if(§§pop() > §§pop())
                                                                                                      {
                                                                                                         if(_loc27_ || Boolean(_loc3_))
                                                                                                         {
                                                                                                            addr0860:
                                                                                                            §§push(_loc21_);
                                                                                                            if(!(_loc27_ || Boolean(this)))
                                                                                                            {
                                                                                                               break loop24;
                                                                                                            }
                                                                                                            addr0870:
                                                                                                            §§push(0);
                                                                                                            if(_loc27_ || Boolean(_loc3_))
                                                                                                            {
                                                                                                               addr0880:
                                                                                                               if(§§pop() > §§pop())
                                                                                                               {
                                                                                                                  if(_loc27_ || Boolean(param1))
                                                                                                                  {
                                                                                                                     addr0892:
                                                                                                                     _loc6_ = uint(_loc17_);
                                                                                                                     while(true)
                                                                                                                     {
                                                                                                                        §§push(_loc6_);
                                                                                                                        §§push(_loc12_);
                                                                                                                        if(_loc28_)
                                                                                                                        {
                                                                                                                           addr0a92:
                                                                                                                           break loop25;
                                                                                                                        }
                                                                                                                        addr0a92:
                                                                                                                        var _temp_24:* = §§pop() < §§pop() - 1;
                                                                                                                        loop13:
                                                                                                                        while(true)
                                                                                                                        {
                                                                                                                           while(true)
                                                                                                                           {
                                                                                                                              §§push(_temp_24);
                                                                                                                              §§push(_temp_24);
                                                                                                                              if(_loc27_ || Boolean(param2))
                                                                                                                              {
                                                                                                                                 addr0aa2:
                                                                                                                                 if(§§pop())
                                                                                                                                 {
                                                                                                                                    addr0aa6:
                                                                                                                                    §§pop();
                                                                                                                                    addr0aa7:
                                                                                                                                    §§push((_loc16_[int(_loc6_ + 1)] as b2Bound).value);
                                                                                                                                    §§push(_loc19_);
                                                                                                                                    if(!(_loc28_ && Boolean(this)))
                                                                                                                                    {
                                                                                                                                       addr0acb:
                                                                                                                                       addr0acc:
                                                                                                                                       if(§§pop() <= §§pop())
                                                                                                                                       {
                                                                                                                                          break loop13;
                                                                                                                                       }
                                                                                                                                       addr0ad0:
                                                                                                                                       addr0ad2:
                                                                                                                                       while(true)
                                                                                                                                       {
                                                                                                                                          while(true)
                                                                                                                                          {
                                                                                                                                             while(true)
                                                                                                                                             {
                                                                                                                                                while(true)
                                                                                                                                                {
                                                                                                                                                   while(true)
                                                                                                                                                   {
                                                                                                                                                      if(_loc22_ < 0)
                                                                                                                                                      {
                                                                                                                                                         addr0ad8:
                                                                                                                                                         §§push(_loc18_);
                                                                                                                                                         if(_loc27_)
                                                                                                                                                         {
                                                                                                                                                            §§push(uint(§§pop()));
                                                                                                                                                         }
                                                                                                                                                         _loc6_ = §§pop();
                                                                                                                                                         if(_loc27_)
                                                                                                                                                         {
                                                                                                                                                            addr0ae9:
                                                                                                                                                            while(true)
                                                                                                                                                            {
                                                                                                                                                               loop27:
                                                                                                                                                               while(true)
                                                                                                                                                               {
                                                                                                                                                                  while(true)
                                                                                                                                                                  {
                                                                                                                                                                     §§push(_loc6_);
                                                                                                                                                                     if(_loc27_)
                                                                                                                                                                     {
                                                                                                                                                                        addr0d22:
                                                                                                                                                                        var _temp_71:* = §§pop() > 0;
                                                                                                                                                                        addr0d24:
                                                                                                                                                                        §§push(_temp_71);
                                                                                                                                                                        if(_temp_71)
                                                                                                                                                                        {
                                                                                                                                                                           §§pop();
                                                                                                                                                                           if(!(_loc28_ && Boolean(param2)))
                                                                                                                                                                           {
                                                                                                                                                                              addr0d4c:
                                                                                                                                                                              addr0d37:
                                                                                                                                                                              addr0d4b:
                                                                                                                                                                              addr0d39:
                                                                                                                                                                              if(_loc20_ < (_loc16_[int(_loc6_ - 1)] as b2Bound).value)
                                                                                                                                                                              {
                                                                                                                                                                                 break loop27;
                                                                                                                                                                              }
                                                                                                                                                                           }
                                                                                                                                                                           addr0d5b:
                                                                                                                                                                           §§push(_loc5_);
                                                                                                                                                                           if(!_loc28_)
                                                                                                                                                                           {
                                                                                                                                                                              addr0d63:
                                                                                                                                                                              addr0d64:
                                                                                                                                                                              §§push(uint(§§pop() + 1));
                                                                                                                                                                           }
                                                                                                                                                                           _loc5_ = §§pop();
                                                                                                                                                                           while(true)
                                                                                                                                                                           {
                                                                                                                                                                              §§goto(addr0d69);
                                                                                                                                                                              _loc5_ = §§pop();
                                                                                                                                                                           }
                                                                                                                                                                           break loop6;
                                                                                                                                                                           addr0d67:
                                                                                                                                                                        }
                                                                                                                                                                        §§goto(addr0d4c);
                                                                                                                                                                     }
                                                                                                                                                                     §§goto(addr0d63);
                                                                                                                                                                  }
                                                                                                                                                                  §§goto(addr0ae9);
                                                                                                                                                               }
                                                                                                                                                               _loc7_ = _loc16_[_loc6_];
                                                                                                                                                               _loc8_ = _loc16_[int(_loc6_ - 1)];
                                                                                                                                                               §§push(_loc8_.proxyId);
                                                                                                                                                               if(!_loc28_)
                                                                                                                                                               {
                                                                                                                                                                  §§push(uint(§§pop()));
                                                                                                                                                               }
                                                                                                                                                               _loc23_ = §§pop();
                                                                                                                                                               _loc24_ = this.m_proxyPool[_loc23_];
                                                                                                                                                               while(true)
                                                                                                                                                               {
                                                                                                                                                                  if(_loc27_ || Boolean(param2))
                                                                                                                                                                  {
                                                                                                                                                                     _loc25_ = _loc8_;
                                                                                                                                                                     _loc26_ = _loc25_.stabbingCount - 1;
                                                                                                                                                                     if(_loc27_ || Boolean(this))
                                                                                                                                                                     {
                                                                                                                                                                        _loc25_.stabbingCount = _loc26_;
                                                                                                                                                                     }
                                                                                                                                                                     if(!(_loc27_ || Boolean(param2)))
                                                                                                                                                                     {
                                                                                                                                                                        break;
                                                                                                                                                                     }
                                                                                                                                                                     §§push(_loc8_.IsLower());
                                                                                                                                                                     if(!(_loc28_ && Boolean(param1)))
                                                                                                                                                                     {
                                                                                                                                                                        if(§§pop() != true)
                                                                                                                                                                        {
                                                                                                                                                                           addr0c37:
                                                                                                                                                                           _loc3_ = _loc24_.upperBounds;
                                                                                                                                                                           while(true)
                                                                                                                                                                           {
                                                                                                                                                                              if(_loc27_)
                                                                                                                                                                              {
                                                                                                                                                                                 §§push(int(_loc3_[_loc5_]));
                                                                                                                                                                                 if(_loc27_)
                                                                                                                                                                                 {
                                                                                                                                                                                    _loc4_ = §§pop();
                                                                                                                                                                                    §§push(_loc4_);
                                                                                                                                                                                    if(!(_loc28_ && Boolean(this)))
                                                                                                                                                                                    {
                                                                                                                                                                                       §§push(§§pop() + 1);
                                                                                                                                                                                    }
                                                                                                                                                                                 }
                                                                                                                                                                                 _loc4_ = §§pop();
                                                                                                                                                                                 if(_loc28_ && Boolean(_loc3_))
                                                                                                                                                                                 {
                                                                                                                                                                                    break;
                                                                                                                                                                                 }
                                                                                                                                                                              }
                                                                                                                                                                              _loc3_[_loc5_] = _loc4_;
                                                                                                                                                                              if(_loc27_ || Boolean(_loc3_))
                                                                                                                                                                              {
                                                                                                                                                                                 _loc25_ = _loc7_;
                                                                                                                                                                                 _loc26_ = _loc25_.stabbingCount + 1;
                                                                                                                                                                                 if(!(_loc28_ && Boolean(_loc3_)))
                                                                                                                                                                                 {
                                                                                                                                                                                    _loc25_.stabbingCount = _loc26_;
                                                                                                                                                                                 }
                                                                                                                                                                              }
                                                                                                                                                                              break;
                                                                                                                                                                           }
                                                                                                                                                                           addr0ca5:
                                                                                                                                                                           _loc3_ = _loc13_.upperBounds;
                                                                                                                                                                           while(true)
                                                                                                                                                                           {
                                                                                                                                                                              if(_loc27_)
                                                                                                                                                                              {
                                                                                                                                                                                 while(true)
                                                                                                                                                                                 {
                                                                                                                                                                                    §§push(int(_loc3_[_loc5_]));
                                                                                                                                                                                    if(_loc27_)
                                                                                                                                                                                    {
                                                                                                                                                                                       _loc4_ = §§pop();
                                                                                                                                                                                       §§push(_loc4_);
                                                                                                                                                                                       if(_loc28_ && Boolean(_loc3_))
                                                                                                                                                                                       {
                                                                                                                                                                                          break;
                                                                                                                                                                                       }
                                                                                                                                                                                    }
                                                                                                                                                                                    §§push(§§pop() - 1);
                                                                                                                                                                                    break;
                                                                                                                                                                                 }
                                                                                                                                                                                 _loc4_ = §§pop();
                                                                                                                                                                                 if(_loc28_ && Boolean(param1))
                                                                                                                                                                                 {
                                                                                                                                                                                    break;
                                                                                                                                                                                 }
                                                                                                                                                                              }
                                                                                                                                                                              _loc3_[_loc5_] = _loc4_;
                                                                                                                                                                              if(!_loc28_)
                                                                                                                                                                              {
                                                                                                                                                                                 break;
                                                                                                                                                                              }
                                                                                                                                                                              continue loop28;
                                                                                                                                                                           }
                                                                                                                                                                           _loc7_.Swap(_loc8_);
                                                                                                                                                                           if(_loc27_ || Boolean(param2))
                                                                                                                                                                           {
                                                                                                                                                                              §§push(_loc6_);
                                                                                                                                                                              if(_loc27_ || Boolean(_loc3_))
                                                                                                                                                                              {
                                                                                                                                                                                 §§push(uint(§§pop() - 1));
                                                                                                                                                                              }
                                                                                                                                                                              _loc6_ = §§pop();
                                                                                                                                                                           }
                                                                                                                                                                           continue loop28;
                                                                                                                                                                        }
                                                                                                                                                                        if(_loc28_ && Boolean(_loc3_))
                                                                                                                                                                        {
                                                                                                                                                                           break;
                                                                                                                                                                        }
                                                                                                                                                                        §§push(this.TestOverlap(_loc15_,_loc24_));
                                                                                                                                                                     }
                                                                                                                                                                     if(!§§pop())
                                                                                                                                                                     {
                                                                                                                                                                        break;
                                                                                                                                                                     }
                                                                                                                                                                     if(!(_loc27_ || Boolean(param1)))
                                                                                                                                                                     {
                                                                                                                                                                        break;
                                                                                                                                                                     }
                                                                                                                                                                  }
                                                                                                                                                                  this.m_pairManager.RemoveBufferedPair(param1,_loc23_);
                                                                                                                                                                  break;
                                                                                                                                                               }
                                                                                                                                                               §§push(_loc24_.lowerBounds);
                                                                                                                                                               if(!_loc28_)
                                                                                                                                                               {
                                                                                                                                                                  _loc3_ = §§pop();
                                                                                                                                                                  if(_loc27_)
                                                                                                                                                                  {
                                                                                                                                                                     while(true)
                                                                                                                                                                     {
                                                                                                                                                                        §§push(int(_loc3_[_loc5_]));
                                                                                                                                                                        if(_loc27_ || Boolean(_loc3_))
                                                                                                                                                                        {
                                                                                                                                                                           _loc4_ = §§pop();
                                                                                                                                                                           §§push(_loc4_);
                                                                                                                                                                           if(!(_loc27_ || Boolean(param2)))
                                                                                                                                                                           {
                                                                                                                                                                              break;
                                                                                                                                                                           }
                                                                                                                                                                        }
                                                                                                                                                                        §§push(§§pop() + 1);
                                                                                                                                                                        break;
                                                                                                                                                                     }
                                                                                                                                                                     _loc4_ = §§pop();
                                                                                                                                                                     if(_loc27_ || Boolean(param2))
                                                                                                                                                                     {
                                                                                                                                                                        _loc3_[_loc5_] = _loc4_;
                                                                                                                                                                        if(!(_loc28_ && Boolean(_loc3_)))
                                                                                                                                                                        {
                                                                                                                                                                           _loc25_ = _loc7_;
                                                                                                                                                                           _loc26_ = _loc25_.stabbingCount - 1;
                                                                                                                                                                           if(!(_loc28_ && Boolean(_loc3_)))
                                                                                                                                                                           {
                                                                                                                                                                              _loc25_.stabbingCount = _loc26_;
                                                                                                                                                                           }
                                                                                                                                                                        }
                                                                                                                                                                     }
                                                                                                                                                                  }
                                                                                                                                                               }
                                                                                                                                                               else
                                                                                                                                                               {
                                                                                                                                                                  §§goto(addr0c37);
                                                                                                                                                               }
                                                                                                                                                               §§goto(addr0ca5);
                                                                                                                                                            }
                                                                                                                                                            break loop6;
                                                                                                                                                         }
                                                                                                                                                         §§goto(addr0d37);
                                                                                                                                                      }
                                                                                                                                                      §§goto(addr0d5b);
                                                                                                                                                   }
                                                                                                                                                   §§goto(addr0acc);
                                                                                                                                                }
                                                                                                                                                §§goto(addr0acb);
                                                                                                                                             }
                                                                                                                                             §§goto(addr0ad2);
                                                                                                                                          }
                                                                                                                                          §§goto(addr0ad0);
                                                                                                                                       }
                                                                                                                                       §§goto(addr0892);
                                                                                                                                    }
                                                                                                                                    §§goto(addr0d4b);
                                                                                                                                 }
                                                                                                                                 §§goto(addr0acc);
                                                                                                                              }
                                                                                                                              §§goto(addr0d24);
                                                                                                                           }
                                                                                                                           §§goto(addr0a92);
                                                                                                                        }
                                                                                                                        _loc7_ = _loc16_[_loc6_];
                                                                                                                        _loc9_ = _loc16_[int(_loc6_ + 1)];
                                                                                                                        §§push(_loc9_.proxyId);
                                                                                                                        if(!_loc28_)
                                                                                                                        {
                                                                                                                           §§push(uint(§§pop()));
                                                                                                                        }
                                                                                                                        _loc10_ = §§pop();
                                                                                                                        _loc11_ = this.m_proxyPool[_loc10_];
                                                                                                                        loop15:
                                                                                                                        while(true)
                                                                                                                        {
                                                                                                                           loop16:
                                                                                                                           while(true)
                                                                                                                           {
                                                                                                                              while(true)
                                                                                                                              {
                                                                                                                                 if(!_loc28_)
                                                                                                                                 {
                                                                                                                                    _loc25_ = _loc9_;
                                                                                                                                    _loc26_ = _loc25_.stabbingCount - 1;
                                                                                                                                    if(_loc27_)
                                                                                                                                    {
                                                                                                                                       _loc25_.stabbingCount = _loc26_;
                                                                                                                                    }
                                                                                                                                    if(_loc27_)
                                                                                                                                    {
                                                                                                                                       §§push(_loc9_.IsUpper());
                                                                                                                                       if(!_loc27_)
                                                                                                                                       {
                                                                                                                                          break;
                                                                                                                                       }
                                                                                                                                       if(!§§pop())
                                                                                                                                       {
                                                                                                                                          §§push(_loc11_.lowerBounds);
                                                                                                                                          break loop16;
                                                                                                                                       }
                                                                                                                                       if(!(_loc27_ || Boolean(this)))
                                                                                                                                       {
                                                                                                                                          break loop15;
                                                                                                                                       }
                                                                                                                                    }
                                                                                                                                 }
                                                                                                                                 §§push(this.TestOverlap(_loc15_,_loc11_));
                                                                                                                                 break;
                                                                                                                              }
                                                                                                                              if(§§pop())
                                                                                                                              {
                                                                                                                                 if(_loc27_)
                                                                                                                                 {
                                                                                                                                    break loop15;
                                                                                                                                 }
                                                                                                                              }
                                                                                                                              §§goto(addr0934);
                                                                                                                           }
                                                                                                                           _loc3_ = §§pop();
                                                                                                                           while(true)
                                                                                                                           {
                                                                                                                              if(_loc27_)
                                                                                                                              {
                                                                                                                                 while(true)
                                                                                                                                 {
                                                                                                                                    §§push(int(_loc3_[_loc5_]));
                                                                                                                                    if(!(_loc28_ && Boolean(this)))
                                                                                                                                    {
                                                                                                                                       _loc4_ = §§pop();
                                                                                                                                       §§push(_loc4_);
                                                                                                                                       if(!(_loc27_ || Boolean(this)))
                                                                                                                                       {
                                                                                                                                          break;
                                                                                                                                       }
                                                                                                                                    }
                                                                                                                                    §§push(§§pop() - 1);
                                                                                                                                    break;
                                                                                                                                 }
                                                                                                                                 _loc4_ = §§pop();
                                                                                                                                 if(!(_loc27_ || Boolean(_loc3_)))
                                                                                                                                 {
                                                                                                                                    break;
                                                                                                                                 }
                                                                                                                              }
                                                                                                                              _loc3_[_loc5_] = _loc4_;
                                                                                                                              if(!_loc28_)
                                                                                                                              {
                                                                                                                                 break;
                                                                                                                              }
                                                                                                                              §§goto(addr0a14);
                                                                                                                           }
                                                                                                                           _loc25_ = _loc7_;
                                                                                                                           _loc26_ = _loc25_.stabbingCount + 1;
                                                                                                                           if(!(_loc28_ && Boolean(param1)))
                                                                                                                           {
                                                                                                                              _loc25_.stabbingCount = _loc26_;
                                                                                                                           }
                                                                                                                           §§goto(addr0a14);
                                                                                                                        }
                                                                                                                        this.m_pairManager.RemoveBufferedPair(param1,_loc10_);
                                                                                                                        addr0934:
                                                                                                                        §§push(_loc11_.upperBounds);
                                                                                                                        if(_loc28_)
                                                                                                                        {
                                                                                                                           break loop16;
                                                                                                                        }
                                                                                                                        _loc3_ = §§pop();
                                                                                                                        if(!_loc28_)
                                                                                                                        {
                                                                                                                           while(true)
                                                                                                                           {
                                                                                                                              §§push(int(_loc3_[_loc5_]));
                                                                                                                              if(!_loc28_)
                                                                                                                              {
                                                                                                                                 _loc4_ = §§pop();
                                                                                                                                 §§push(_loc4_);
                                                                                                                                 if(_loc28_ && Boolean(this))
                                                                                                                                 {
                                                                                                                                    break;
                                                                                                                                 }
                                                                                                                              }
                                                                                                                              §§push(§§pop() - 1);
                                                                                                                              break;
                                                                                                                           }
                                                                                                                           _loc4_ = §§pop();
                                                                                                                           if(_loc27_)
                                                                                                                           {
                                                                                                                              _loc3_[_loc5_] = _loc4_;
                                                                                                                              if(_loc27_)
                                                                                                                              {
                                                                                                                                 _loc25_ = _loc7_;
                                                                                                                                 _loc26_ = _loc25_.stabbingCount - 1;
                                                                                                                                 if(_loc27_ || Boolean(param2))
                                                                                                                                 {
                                                                                                                                    _loc25_.stabbingCount = _loc26_;
                                                                                                                                 }
                                                                                                                              }
                                                                                                                           }
                                                                                                                        }
                                                                                                                        addr0a14:
                                                                                                                        _loc3_ = _loc13_.lowerBounds;
                                                                                                                        if(!_loc28_)
                                                                                                                        {
                                                                                                                           while(true)
                                                                                                                           {
                                                                                                                              §§push(int(_loc3_[_loc5_]));
                                                                                                                              if(_loc27_)
                                                                                                                              {
                                                                                                                                 _loc4_ = §§pop();
                                                                                                                                 §§push(_loc4_);
                                                                                                                                 if(_loc28_ && Boolean(_loc3_))
                                                                                                                                 {
                                                                                                                                    break;
                                                                                                                                 }
                                                                                                                              }
                                                                                                                              §§push(§§pop() + 1);
                                                                                                                              break;
                                                                                                                           }
                                                                                                                           _loc4_ = §§pop();
                                                                                                                           if(!(_loc27_ || Boolean(param2)))
                                                                                                                           {
                                                                                                                              continue;
                                                                                                                           }
                                                                                                                           _loc3_[_loc5_] = _loc4_;
                                                                                                                           if(_loc28_ && Boolean(_loc3_))
                                                                                                                           {
                                                                                                                              continue;
                                                                                                                           }
                                                                                                                           _loc7_.Swap(_loc9_);
                                                                                                                           if(_loc28_ && Boolean(param1))
                                                                                                                           {
                                                                                                                              continue;
                                                                                                                           }
                                                                                                                        }
                                                                                                                        §§push(_loc6_);
                                                                                                                        if(!_loc28_)
                                                                                                                        {
                                                                                                                           §§push(uint(§§pop() + 1));
                                                                                                                        }
                                                                                                                        _loc6_ = §§pop();
                                                                                                                     }
                                                                                                                     break loop6;
                                                                                                                  }
                                                                                                                  §§goto(addr0d5b);
                                                                                                               }
                                                                                                               break loop23;
                                                                                                            }
                                                                                                            continue loop25;
                                                                                                         }
                                                                                                         §§goto(addr0aa7);
                                                                                                      }
                                                                                                      addr0602:
                                                                                                      _loc7_ = _loc16_[_loc6_];
                                                                                                      _loc9_ = _loc16_[int(_loc6_ + 1)];
                                                                                                      §§push(_loc9_.proxyId);
                                                                                                      if(_loc27_ || Boolean(param2))
                                                                                                      {
                                                                                                         §§push(uint(§§pop()));
                                                                                                      }
                                                                                                      _loc10_ = §§pop();
                                                                                                      _loc11_ = this.m_proxyPool[_loc10_];
                                                                                                      if(_loc27_ || Boolean(param1))
                                                                                                      {
                                                                                                         addr064f:
                                                                                                         _loc25_ = _loc9_;
                                                                                                         _loc26_ = _loc25_.stabbingCount + 1;
                                                                                                         if(!(_loc28_ && Boolean(param1)))
                                                                                                         {
                                                                                                            _loc25_.stabbingCount = _loc26_;
                                                                                                         }
                                                                                                         loop34:
                                                                                                         while(true)
                                                                                                         {
                                                                                                            while(true)
                                                                                                            {
                                                                                                               if(_loc27_)
                                                                                                               {
                                                                                                                  while(true)
                                                                                                                  {
                                                                                                                     §§push(_loc9_.IsLower());
                                                                                                                     if(_loc27_ || Boolean(param1))
                                                                                                                     {
                                                                                                                        if(§§pop() == true)
                                                                                                                        {
                                                                                                                           if(_loc28_ && Boolean(param2))
                                                                                                                           {
                                                                                                                              break;
                                                                                                                           }
                                                                                                                           §§push(this.TestOverlap(_loc14_,_loc11_));
                                                                                                                        }
                                                                                                                        else
                                                                                                                        {
                                                                                                                           addr074a:
                                                                                                                           _loc3_ = _loc11_.upperBounds;
                                                                                                                           if(!(_loc28_ && Boolean(param2)))
                                                                                                                           {
                                                                                                                              §§push(int(_loc3_[_loc5_]));
                                                                                                                              if(_loc27_)
                                                                                                                              {
                                                                                                                                 _loc4_ = §§pop();
                                                                                                                                 §§push(_loc4_);
                                                                                                                                 if(!_loc28_)
                                                                                                                                 {
                                                                                                                                    addr0770:
                                                                                                                                    §§push(§§pop() - 1);
                                                                                                                                 }
                                                                                                                                 _loc4_ = §§pop();
                                                                                                                                 if(!_loc28_)
                                                                                                                                 {
                                                                                                                                    addr0779:
                                                                                                                                    _loc3_[_loc5_] = _loc4_;
                                                                                                                                    if(_loc27_)
                                                                                                                                    {
                                                                                                                                       addr0786:
                                                                                                                                       _loc25_ = _loc7_;
                                                                                                                                       _loc26_ = _loc25_.stabbingCount - 1;
                                                                                                                                       if(_loc27_)
                                                                                                                                       {
                                                                                                                                          _loc25_.stabbingCount = _loc26_;
                                                                                                                                       }
                                                                                                                                    }
                                                                                                                                    addr07a0:
                                                                                                                                    _loc3_ = _loc13_.upperBounds;
                                                                                                                                    if(_loc27_)
                                                                                                                                    {
                                                                                                                                       §§push(int(_loc3_[_loc5_]));
                                                                                                                                       if(!_loc28_)
                                                                                                                                       {
                                                                                                                                          _loc4_ = §§pop();
                                                                                                                                          §§push(_loc4_);
                                                                                                                                          if(!(_loc28_ && Boolean(_loc3_)))
                                                                                                                                          {
                                                                                                                                             §§push(§§pop() + 1);
                                                                                                                                          }
                                                                                                                                       }
                                                                                                                                       _loc4_ = §§pop();
                                                                                                                                       if(!(_loc28_ && Boolean(this)))
                                                                                                                                       {
                                                                                                                                          _loc3_[_loc5_] = _loc4_;
                                                                                                                                          if(!_loc28_)
                                                                                                                                          {
                                                                                                                                             _loc7_.Swap(_loc9_);
                                                                                                                                             if(_loc27_ || Boolean(_loc3_))
                                                                                                                                             {
                                                                                                                                                addr07ff:
                                                                                                                                                §§push(_loc6_);
                                                                                                                                                if(_loc27_)
                                                                                                                                                {
                                                                                                                                                   §§push(uint(§§pop() + 1));
                                                                                                                                                }
                                                                                                                                                _loc6_ = §§pop();
                                                                                                                                             }
                                                                                                                                             while(true)
                                                                                                                                             {
                                                                                                                                                §§push(_loc6_);
                                                                                                                                                §§push(_loc12_);
                                                                                                                                                if(_loc28_)
                                                                                                                                                {
                                                                                                                                                   break loop25;
                                                                                                                                                }
                                                                                                                                                §§push(§§pop() - 1);
                                                                                                                                                if(!_loc27_)
                                                                                                                                                {
                                                                                                                                                   break loop34;
                                                                                                                                                }
                                                                                                                                                var _temp_87:* = §§pop() < §§pop();
                                                                                                                                                while(true)
                                                                                                                                                {
                                                                                                                                                   while(true)
                                                                                                                                                   {
                                                                                                                                                      §§push(_temp_87);
                                                                                                                                                      §§push(_temp_87);
                                                                                                                                                      if(!_loc28_)
                                                                                                                                                      {
                                                                                                                                                         §§goto(addr0824);
                                                                                                                                                      }
                                                                                                                                                      else
                                                                                                                                                      {
                                                                                                                                                         §§goto(addr0aa2);
                                                                                                                                                      }
                                                                                                                                                   }
                                                                                                                                                   §§goto(addr0602);
                                                                                                                                                }
                                                                                                                                                §§goto(addr0acc);
                                                                                                                                             }
                                                                                                                                             break loop6;
                                                                                                                                             addr080b:
                                                                                                                                          }
                                                                                                                                          §§goto(addr07ff);
                                                                                                                                       }
                                                                                                                                    }
                                                                                                                                    §§goto(addr080b);
                                                                                                                                 }
                                                                                                                                 §§goto(addr0786);
                                                                                                                              }
                                                                                                                              §§goto(addr0770);
                                                                                                                           }
                                                                                                                           §§goto(addr0779);
                                                                                                                        }
                                                                                                                     }
                                                                                                                     if(§§pop())
                                                                                                                     {
                                                                                                                        if(!(_loc28_ && Boolean(param1)))
                                                                                                                        {
                                                                                                                           this.m_pairManager.AddBufferedPair(param1,_loc10_);
                                                                                                                        }
                                                                                                                     }
                                                                                                                     break;
                                                                                                                  }
                                                                                                               }
                                                                                                            }
                                                                                                            §§goto(addr064f);
                                                                                                         }
                                                                                                         §§goto(addr0a92);
                                                                                                      }
                                                                                                      §§push(_loc11_.lowerBounds);
                                                                                                      if(!_loc28_)
                                                                                                      {
                                                                                                         _loc3_ = §§pop();
                                                                                                         if(_loc27_ || Boolean(param2))
                                                                                                         {
                                                                                                            while(true)
                                                                                                            {
                                                                                                               §§push(int(_loc3_[_loc5_]));
                                                                                                               if(_loc27_)
                                                                                                               {
                                                                                                                  _loc4_ = §§pop();
                                                                                                                  §§push(_loc4_);
                                                                                                                  if(_loc28_ && Boolean(_loc3_))
                                                                                                                  {
                                                                                                                     break;
                                                                                                                  }
                                                                                                               }
                                                                                                               §§push(§§pop() - 1);
                                                                                                               break;
                                                                                                            }
                                                                                                            _loc4_ = §§pop();
                                                                                                            while(true)
                                                                                                            {
                                                                                                               if(_loc27_)
                                                                                                               {
                                                                                                                  _loc3_[_loc5_] = _loc4_;
                                                                                                                  if(_loc28_)
                                                                                                                  {
                                                                                                                     break;
                                                                                                                  }
                                                                                                               }
                                                                                                               _loc25_ = _loc7_;
                                                                                                               _loc26_ = _loc25_.stabbingCount + 1;
                                                                                                               if(_loc27_ || Boolean(param1))
                                                                                                               {
                                                                                                                  _loc25_.stabbingCount = _loc26_;
                                                                                                               }
                                                                                                               break;
                                                                                                            }
                                                                                                         }
                                                                                                      }
                                                                                                      else
                                                                                                      {
                                                                                                         §§goto(addr074a);
                                                                                                      }
                                                                                                      §§goto(addr07a0);
                                                                                                   }
                                                                                                   §§goto(addr0d4b);
                                                                                                }
                                                                                                §§goto(addr084e);
                                                                                             }
                                                                                             §§goto(addr0ad8);
                                                                                          }
                                                                                          §§goto(addr0d39);
                                                                                       }
                                                                                       §§goto(addr0d37);
                                                                                    }
                                                                                    §§goto(addr05d7);
                                                                                 }
                                                                                 §§goto(addr0880);
                                                                              }
                                                                              §§goto(addr0870);
                                                                           }
                                                                           §§goto(addr0829);
                                                                        }
                                                                        break loop24;
                                                                     }
                                                                     §§goto(addr0d64);
                                                                  }
                                                                  §§goto(addr0ad8);
                                                               }
                                                               §§goto(addr02e8);
                                                            }
                                                            §§goto(addr02e5);
                                                         }
                                                         §§goto(addr02e3);
                                                      }
                                                      §§goto(addr02de);
                                                   }
                                                   §§goto(addr02e8);
                                                }
                                                §§goto(addr02bd);
                                             }
                                             §§goto(addr02e3);
                                          }
                                          §§goto(addr02ea);
                                       }
                                       §§goto(addr02e8);
                                    }
                                    §§goto(addr02bd);
                                 }
                                 §§goto(addr0281);
                              }
                              §§goto(addr02de);
                           }
                        }
                        §§goto(addr0236);
                        §§push(_loc5_);
                     }
                     §§goto(addr0d6b);
                  }
                  §§goto(addr0d6f);
               }
               break;
            }
            _loc5_ = §§pop();
            if(_loc27_)
            {
               §§goto(addr0d67);
            }
            addr0d6f:
            return;
         }
      }
      
      public function Commit() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_ || _loc2_)
         {
            this.m_pairManager.Commit();
         }
      }
      
      public function QueryAABB(param1:b2AABB, param2:*, param3:int) : int
      {
         §§push(false);
         var _loc13_:Boolean = true;
         var _loc14_:* = §§pop();
         var _loc6_:uint = 0;
         var _loc7_:uint = 0;
         var _loc12_:b2Proxy = null;
         var _loc4_:Array = new Array();
         var _loc5_:Array = new Array();
         if(_loc13_ || Boolean(param1))
         {
            this.ComputeBounds(_loc4_,_loc5_,param1);
         }
         var _loc8_:Array = [_loc6_];
         var _loc9_:Array = [_loc7_];
         while(true)
         {
            if(_loc13_)
            {
               this.Query(_loc8_,_loc9_,_loc4_[0],_loc5_[0],this.m_bounds[0],2 * this.m_proxyCount,0);
               if(_loc14_)
               {
                  break;
               }
            }
            this.Query(_loc8_,_loc9_,_loc4_[1],_loc5_[1],this.m_bounds[1],2 * this.m_proxyCount,1);
            break;
         }
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         loop0:
         while(true)
         {
            §§push(_loc11_);
            if(!_loc14_)
            {
               loop2:
               while(true)
               {
                  while(true)
                  {
                     §§push(this.m_queryResultCount);
                     if(_loc13_)
                     {
                        §§push(§§pop() < §§pop());
                        if(!_loc13_)
                        {
                           break;
                        }
                        var _temp_2:* = §§pop();
                        §§push(_temp_2);
                        if(!_temp_2)
                        {
                           break;
                        }
                        if(_loc14_)
                        {
                           break;
                        }
                        §§pop();
                        if(!(_loc13_ || Boolean(param2)))
                        {
                           break loop0;
                        }
                        §§push(_loc10_);
                        if(!(_loc13_ || Boolean(this)))
                        {
                           break loop2;
                        }
                        §§push(param3);
                     }
                     §§push(§§pop() < §§pop());
                     break;
                  }
                  if(!§§pop())
                  {
                     if(!_loc14_)
                     {
                        this.m_queryResultCount = 0;
                        if(_loc14_ && Boolean(param3))
                        {
                           break loop0;
                        }
                     }
                     this.IncrementTimeStamp();
                     break loop0;
                  }
                  _loc12_ = this.m_proxyPool[this.m_queryResults[_loc11_]];
                  if(_loc13_ || Boolean(param2))
                  {
                     param2[_loc11_] = _loc12_.userData;
                     if(!_loc14_)
                     {
                        _loc11_++;
                        if(_loc14_)
                        {
                           continue loop0;
                        }
                     }
                  }
                  _loc10_++;
                  continue loop0;
               }
            }
            break loop2;
         }
         §§push(_loc10_);
         break loop2;
      }
      
      public function Validate() : void
      {
         §§push(false);
         var _loc11_:Boolean = true;
         var _loc12_:* = §§pop();
         var _loc1_:b2Pair = null;
         var _loc2_:b2Proxy = null;
         var _loc3_:b2Proxy = null;
         var _loc4_:Boolean = false;
         var _loc6_:b2Bound = null;
         var _loc7_:* = 0;
         var _loc8_:* = 0;
         var _loc9_:* = 0;
         var _loc10_:b2Bound = null;
         var _loc5_:int = 0;
         loop0:
         while(_loc5_ < 2)
         {
            _loc6_ = this.m_bounds[_loc5_];
            loop2:
            while(true)
            {
               loop3:
               while(true)
               {
                  while(true)
                  {
                     if(!(_loc12_ && Boolean(_loc1_)))
                     {
                        §§push(2);
                        if(!(_loc11_ || Boolean(_loc1_)))
                        {
                           break;
                        }
                        §§push(uint(§§pop() * this.m_proxyCount));
                        if(!(_loc11_ || Boolean(_loc1_)))
                        {
                           break loop3;
                        }
                        _loc7_ = §§pop();
                        if(!(_loc11_ || Boolean(this)))
                        {
                           break loop2;
                        }
                     }
                     §§push(0);
                     if(!_loc11_)
                     {
                        break;
                     }
                     §§push(uint(§§pop()));
                     if(_loc12_ && Boolean(this))
                     {
                        break loop3;
                     }
                     _loc8_ = §§pop();
                     if(!(_loc12_ && Boolean(this)))
                     {
                        break loop2;
                     }
                     §§goto(addr0196);
                  }
                  §§goto(addr00ca);
               }
               _loc9_ = §§pop();
               if(!(_loc11_ || Boolean(_loc2_)))
               {
                  continue loop0;
               }
               §§goto(addr0174);
            }
            addr00ca:
            §§push(0);
            if(!_loc12_)
            {
               break loop3;
            }
            addr0176:
            if(§§pop() < _loc7_)
            {
               _loc10_ = _loc6_[_loc9_];
               if(_loc10_.IsLower() == true)
               {
                  while(true)
                  {
                     if(!_loc12_)
                     {
                        §§push(_loc8_);
                        if(!(_loc12_ && Boolean(this)))
                        {
                           §§push(§§pop() + 1);
                           if(_loc11_)
                           {
                              §§push(uint(§§pop()));
                              if(!(_loc12_ && Boolean(_loc1_)))
                              {
                                 _loc8_ = §§pop();
                                 if(_loc11_ || Boolean(_loc2_))
                                 {
                                    addr0172:
                                    addr0168:
                                    §§push(_loc9_);
                                    if(!_loc12_)
                                    {
                                       addr0171:
                                       addr0170:
                                       §§push(uint(§§pop() + 1));
                                    }
                                    _loc9_ = §§pop();
                                 }
                                 while(true)
                                 {
                                    §§goto(addr0176);
                                 }
                                 break loop0;
                                 addr0174:
                              }
                              §§goto(addr0172);
                           }
                           §§goto(addr0171);
                        }
                        addr014a:
                        §§push(§§pop() - 1);
                        if(_loc11_)
                        {
                           §§push(uint(§§pop()));
                           if(!(_loc12_ && Boolean(_loc1_)))
                           {
                              _loc8_ = §§pop();
                              if(_loc11_)
                              {
                                 §§goto(addr0168);
                              }
                              §§goto(addr0174);
                           }
                           §§goto(addr0170);
                        }
                        §§goto(addr0171);
                     }
                     §§goto(addr0168);
                  }
                  if(!(_loc12_ && Boolean(_loc1_)))
                  {
                     addr0196:
                     _loc5_++;
                  }
                  continue;
               }
               addr013a:
               while(true)
               {
                  while(true)
                  {
                     §§push(_loc8_);
                     if(_loc11_ || Boolean(_loc2_))
                     {
                        §§goto(addr014a);
                     }
                     §§goto(addr0172);
                  }
                  §§goto(addr013a);
               }
            }
            break loop5;
         }
      }
      
      private function ComputeBounds(param1:Array, param2:Array, param3:b2AABB) : void
      {
         var _temp_1:* = true;
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = _temp_1;
         §§push(param3.lowerBound.x);
         if(!_loc8_)
         {
            §§push(Number(§§pop()));
         }
         var _loc4_:* = §§pop();
         §§push(param3.lowerBound.y);
         if(_loc9_)
         {
            §§push(Number(§§pop()));
         }
         var _loc5_:* = §§pop();
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  if(!(_loc8_ && Boolean(param1)))
                  {
                     §§push(b2Math.b2Min(_loc4_,this.m_worldAABB.upperBound.x));
                     if(!(_loc9_ || Boolean(param1)))
                     {
                        break;
                     }
                     §§push(Number(§§pop()));
                     if(_loc8_ && Boolean(param3))
                     {
                        break loop1;
                     }
                     _loc4_ = §§pop();
                     if(_loc9_)
                     {
                        §§push(b2Math.b2Min(_loc5_,this.m_worldAABB.upperBound.y));
                        if(!_loc8_)
                        {
                           §§push(Number(§§pop()));
                           if(!_loc9_)
                           {
                              break loop1;
                           }
                        }
                        _loc5_ = §§pop();
                        if(!_loc9_)
                        {
                           break loop0;
                        }
                     }
                  }
                  _loc4_ = b2Math.b2Max(_loc4_,this.m_worldAABB.lowerBound.x);
                  if(!_loc8_)
                  {
                     §§push(b2Math.b2Max(_loc5_,this.m_worldAABB.lowerBound.y));
                     if(!_loc8_)
                     {
                        _loc5_ = §§pop();
                        break loop0;
                     }
                     break loop1;
                  }
                  break loop0;
               }
               var _loc6_:* = §§pop();
               §§push(param3.upperBound.y);
               if(!_loc8_)
               {
                  §§push(Number(§§pop()));
               }
               var _loc7_:* = §§pop();
               loop3:
               while(true)
               {
                  while(true)
                  {
                     §§push(b2Math.b2Min(_loc6_,this.m_worldAABB.upperBound.x));
                     if(!(_loc8_ && Boolean(param2)))
                     {
                        §§push(Number(§§pop()));
                        if(!(_loc9_ || Boolean(param3)))
                        {
                           break;
                        }
                        _loc6_ = §§pop();
                        if(_loc8_ && Boolean(param1))
                        {
                           break loop3;
                        }
                        §§push(b2Math.b2Min(_loc7_,this.m_worldAABB.upperBound.y));
                     }
                     _loc7_ = §§pop();
                     break loop3;
                  }
                  _loc6_ = Number(§§pop());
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
                              loop9:
                              while(true)
                              {
                                 loop10:
                                 while(true)
                                 {
                                    if(_loc9_ || Boolean(param3))
                                    {
                                       _loc7_ = b2Math.b2Max(_loc7_,this.m_worldAABB.lowerBound.y);
                                       if(!_loc9_)
                                       {
                                          break loop7;
                                       }
                                       loop11:
                                       while(true)
                                       {
                                          §§push(param1);
                                          if(_loc9_)
                                          {
                                             §§push(0);
                                             if(!(_loc9_ || Boolean(this)))
                                             {
                                                break;
                                             }
                                             while(true)
                                             {
                                                §§push(uint(this.m_quantizationFactor.x * (_loc4_ - this.m_worldAABB.lowerBound.x)) & b2Settings.USHRT_MAX - 1);
                                                if(_loc9_ || Boolean(param1))
                                                {
                                                   §§pop()[§§pop()] = §§pop();
                                                   §§push(param2);
                                                   if(_loc8_)
                                                   {
                                                      break;
                                                   }
                                                   §§push(0);
                                                   if(!(_loc9_ || Boolean(this)))
                                                   {
                                                      break loop11;
                                                   }
                                                   §§push(uint(this.m_quantizationFactor.x * (_loc6_ - this.m_worldAABB.lowerBound.x)) & 0xFFFF);
                                                   if(_loc8_ && Boolean(param2))
                                                   {
                                                      break loop9;
                                                   }
                                                }
                                                §§push(1);
                                                if(_loc9_ || Boolean(param3))
                                                {
                                                   §§push(§§pop() | §§pop());
                                                   if(_loc9_)
                                                   {
                                                      §§pop()[§§pop()] = §§pop();
                                                      §§push(param1);
                                                      if(!_loc8_)
                                                      {
                                                         break;
                                                      }
                                                      break loop8;
                                                   }
                                                   break loop9;
                                                }
                                                break loop10;
                                             }
                                          }
                                          §§push(1);
                                          if(_loc9_)
                                          {
                                             break;
                                          }
                                          break loop6;
                                       }
                                       §§push(uint(this.m_quantizationFactor.y * (_loc5_ - this.m_worldAABB.lowerBound.y)) & b2Settings.USHRT_MAX - 1);
                                       if(_loc8_)
                                       {
                                          break loop5;
                                       }
                                       §§pop()[§§pop()] = §§pop();
                                    }
                                    §§push(param2);
                                    break loop8;
                                 }
                                 §§goto(addr0284);
                              }
                              §§goto(addr0285);
                           }
                           §§push(1);
                           break loop6;
                        }
                        §§goto(addr0287);
                     }
                     §§push(uint(this.m_quantizationFactor.y * (_loc7_ - this.m_worldAABB.lowerBound.y)) & 0xFFFF);
                     if(!_loc8_)
                     {
                        break;
                     }
                     §§goto(addr0285);
                  }
                  addr0285:
                  §§pop()[§§pop()] = §§pop() | 1;
                  addr0287:
                  return;
                  addr0284:
               }
               §§push(b2Math.b2Max(_loc6_,this.m_worldAABB.lowerBound.x));
               break loop4;
            }
            §§push(Number(§§pop()));
            break loop2;
         }
         §§push(param3.upperBound.x);
         break loop1;
      }
      
      private function TestOverlapValidate(param1:b2Proxy, param2:b2Proxy) : Boolean
      {
         var _temp_1:* = true;
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = _temp_1;
         var _loc4_:Array = null;
         var _loc5_:b2Bound = null;
         var _loc6_:b2Bound = null;
         var _loc3_:int = 0;
         while(true)
         {
            if(_loc3_ >= 2)
            {
               return true;
            }
            _loc4_ = this.m_bounds[_loc3_];
            _loc5_ = _loc4_[param1.lowerBounds[_loc3_]];
            _loc6_ = _loc4_[param2.upperBounds[_loc3_]];
            if(_loc7_ && Boolean(_loc3_))
            {
               break;
            }
            if(_loc5_.value > _loc6_.value)
            {
               if(_loc8_ || Boolean(this))
               {
                  break;
               }
            }
            _loc5_ = _loc4_[param1.upperBounds[_loc3_]];
            _loc6_ = _loc4_[param2.lowerBounds[_loc3_]];
            if(!(_loc7_ && Boolean(param2)))
            {
               if(_loc5_.value < _loc6_.value)
               {
                  if(_loc8_)
                  {
                     return false;
                  }
                  continue;
               }
            }
            _loc3_++;
         }
         return false;
      }
      
      public function TestOverlap(param1:b2BoundValues, param2:b2Proxy) : Boolean
      {
         §§push(false);
         var _loc6_:Boolean = true;
         var _loc7_:* = §§pop();
         var _loc4_:Array = null;
         var _loc5_:b2Bound = null;
         var _loc3_:int = 0;
         while(true)
         {
            if(_loc3_ >= 2)
            {
               return true;
            }
            _loc4_ = this.m_bounds[_loc3_];
            _loc5_ = _loc4_[param2.upperBounds[_loc3_]];
            if(!(_loc6_ || Boolean(this)))
            {
               break;
            }
            if(param1.lowerValues[_loc3_] > _loc5_.value)
            {
               if(!_loc7_)
               {
                  break;
               }
            }
            _loc5_ = _loc4_[param2.lowerBounds[_loc3_]];
            if(_loc6_ || Boolean(param1))
            {
               if(param1.upperValues[_loc3_] < _loc5_.value)
               {
                  if(_loc6_)
                  {
                     return false;
                  }
               }
               _loc3_++;
            }
         }
         return false;
      }
      
      private function Query(param1:Array, param2:Array, param3:uint, param4:uint, param5:Array, param6:uint, param7:int) : void
      {
         var _temp_1:* = true;
         var _loc15_:Boolean = false;
         var _loc16_:Boolean = _temp_1;
         var _loc10_:b2Bound = null;
         var _loc12_:* = 0;
         var _loc13_:* = 0;
         var _loc14_:b2Proxy = null;
         §§push(BinarySearch(param5,param6,param3));
         if(!_loc15_)
         {
            §§push(uint(§§pop()));
         }
         var _loc8_:* = §§pop();
         §§push(BinarySearch(param5,param6,param4));
         if(_loc16_)
         {
            §§push(uint(§§pop()));
         }
         var _loc9_:* = §§pop();
         §§push(_loc8_);
         if(!(_loc15_ && Boolean(param3)))
         {
            §§push(uint(§§pop()));
         }
         var _loc11_:* = §§pop();
         loop0:
         while(true)
         {
            §§push(_loc11_);
            if(!(_loc15_ && Boolean(param3)))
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
                        if(§§pop() >= _loc9_)
                        {
                           loop5:
                           while(true)
                           {
                              if(!(_loc15_ && Boolean(this)))
                              {
                                 §§push(_loc8_);
                                 if(_loc15_)
                                 {
                                    break loop0;
                                 }
                                 while(true)
                                 {
                                    addr01c4:
                                    if(§§pop() > 0)
                                    {
                                       addr01f8:
                                       if(_loc16_ || Boolean(this))
                                       {
                                          §§push(_loc8_);
                                          break loop0;
                                       }
                                       §§push(param2);
                                       break loop5;
                                    }
                                    §§push(param1);
                                    if(_loc16_)
                                    {
                                       §§push(0);
                                       if(_loc16_ || Boolean(param3))
                                       {
                                          break;
                                       }
                                       break loop4;
                                    }
                                    break loop5;
                                 }
                                 §§push(_loc8_);
                                 if(_loc15_)
                                 {
                                    break loop3;
                                 }
                                 §§pop()[§§pop()] = §§pop();
                                 if(_loc15_)
                                 {
                                    break loop2;
                                 }
                              }
                              §§goto(addr01f8);
                           }
                        }
                        else
                        {
                           §§push(param5);
                           if(!_loc15_)
                           {
                              _loc10_ = §§pop()[_loc11_];
                              if(_loc10_.IsLower())
                              {
                                 if(!(_loc16_ || Boolean(param3)))
                                 {
                                    continue loop0;
                                 }
                                 this.IncrementOverlapCount(_loc10_.proxyId);
                                 if(!_loc16_)
                                 {
                                    continue loop0;
                                 }
                              }
                              §§push(_loc11_);
                              if(!(_loc15_ && Boolean(param3)))
                              {
                                 §§push(uint(§§pop() + 1));
                              }
                              _loc11_ = §§pop();
                              continue loop0;
                           }
                        }
                        addr01f9:
                        §§push(0);
                        break;
                     }
                     addr01fb:
                     §§push(_loc9_);
                     break;
                  }
                  §§pop()[§§pop()] = §§pop();
                  break;
               }
               return;
            }
            break;
         }
         _loc12_ = int(§§pop() - 1);
         while(true)
         {
            while(true)
            {
               if(_loc16_)
               {
                  §§push(param5);
                  if(_loc15_)
                  {
                     break;
                  }
                  §§push(_loc12_);
                  if(_loc16_)
                  {
                     while(true)
                     {
                        _loc10_ = §§pop()[§§pop()];
                        §§push(int(_loc10_.stabbingCount));
                        if(_loc16_)
                        {
                           _loc13_ = §§pop();
                           if(!_loc16_)
                           {
                              break;
                           }
                           while(true)
                           {
                           }
                           break;
                           addr01be:
                        }
                        if(!§§pop())
                        {
                           break;
                        }
                        _loc10_ = param5[_loc12_];
                        if(_loc10_.IsLower())
                        {
                           if(_loc16_)
                           {
                              _loc14_ = this.m_proxyPool[_loc10_.proxyId];
                              if(!(_loc15_ && Boolean(this)))
                              {
                                 if(_loc8_ <= _loc14_.upperBounds[param7])
                                 {
                                    if(!_loc15_)
                                    {
                                       this.IncrementOverlapCount(_loc10_.proxyId);
                                       if(_loc16_ || Boolean(param2))
                                       {
                                          addr01a0:
                                          §§push(_loc13_);
                                          if(_loc16_ || Boolean(this))
                                          {
                                             §§push(§§pop() - 1);
                                          }
                                          _loc13_ = §§pop();
                                       }
                                       addr01b3:
                                       §§push(_loc12_);
                                       if(!_loc15_)
                                       {
                                          §§push(§§pop() - 1);
                                       }
                                       _loc12_ = §§pop();
                                       §§goto(addr01be);
                                    }
                                    §§goto(addr01a0);
                                 }
                              }
                              §§goto(addr01b3);
                           }
                           §§goto(addr01be);
                        }
                        §§goto(addr01b3);
                     }
                     §§goto(addr01c4);
                  }
                  §§goto(addr01db);
               }
               §§goto(addr01f8);
            }
            §§goto(addr01f9);
         }
         §§goto(addr01fb);
      }
      
      private function IncrementOverlapCount(param1:uint) : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc2_:b2Proxy = this.m_proxyPool[param1];
         if(_loc2_.timeStamp < this.m_timeStamp)
         {
            if(_loc6_)
            {
               _loc2_.timeStamp = this.m_timeStamp;
               if(!(_loc5_ && Boolean(_loc3_)))
               {
                  _loc2_.overlapCount = 1;
               }
            }
         }
         else
         {
            _loc2_.overlapCount = 2;
            this.m_queryResults[this.m_queryResultCount] = param1;
            if(_loc6_)
            {
               var _loc3_:b2BroadPhase = this;
               §§push(_loc3_.m_queryResultCount);
               if(_loc6_)
               {
                  §§push(§§pop() + 1);
               }
               var _loc4_:* = §§pop();
               if(!_loc5_)
               {
                  _loc3_.m_queryResultCount = _loc4_;
               }
            }
         }
      }
      
      private function IncrementTimeStamp() : void
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         var _loc1_:* = 0;
         loop2:
         while(true)
         {
            if(!(_loc5_ && Boolean(this)))
            {
               while(true)
               {
                  §§push(this.m_timeStamp);
                  if(!(_loc5_ && Boolean(_loc1_)))
                  {
                     if(§§pop() != b2Settings.USHRT_MAX)
                     {
                        var _loc2_:b2BroadPhase = this;
                        var _loc3_:Number = _loc2_.m_timeStamp + 1;
                        if(_loc4_)
                        {
                           _loc2_.m_timeStamp = _loc3_;
                        }
                        break loop2;
                     }
                     if(!(_loc4_ || Boolean(_loc1_)))
                     {
                        break;
                     }
                     §§push(0);
                  }
                  _loc1_ = §§pop();
                  break;
               }
            }
            loop0:
            do
            {
               §§push(_loc1_);
               while(true)
               {
                  if(§§pop() >= b2Settings.b2_maxProxies)
                  {
                     if(_loc4_)
                     {
                        this.m_timeStamp = 1;
                        if(!_loc5_)
                        {
                           break loop0;
                        }
                        break loop2;
                     }
                     break loop0;
                  }
                  (this.m_proxyPool[_loc1_] as b2Proxy).timeStamp = 0;
                  if(!_loc4_)
                  {
                     break loop2;
                  }
                  §§push(_loc1_);
                  if(!_loc5_)
                  {
                     §§push(uint(§§pop() + 1));
                     if(_loc4_ || Boolean(_loc3_))
                     {
                        continue loop0;
                     }
                  }
               }
               break loop2;
            }
            while(_loc1_ = §§pop(), _loc4_ || Boolean(_loc3_));
            break;
         }
      }
   }
}

