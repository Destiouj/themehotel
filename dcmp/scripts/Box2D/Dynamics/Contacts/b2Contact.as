package Box2D.Dynamics.Contacts
{
   import Box2D.Collision.*;
   import Box2D.Collision.Shapes.*;
   import Box2D.Common.*;
   import Box2D.Common.Math.*;
   import Box2D.Dynamics.*;
   
   public class b2Contact
   {
      
      public static var e_nonSolidFlag:uint = 1;
      
      public static var e_slowFlag:uint = 2;
      
      public static var e_islandFlag:uint = 4;
      
      public static var e_toiFlag:uint = 8;
      
      public static var s_registers:Array;
      
      public static var s_initialized:Boolean = false;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      if(_loc2_)
      {
         e_nonSolidFlag = 1;
         while(true)
         {
            if(!(_loc1_ && Boolean(b2Contact)))
            {
               e_slowFlag = 2;
               if(!(_loc2_ || Boolean(b2Contact)))
               {
                  break;
               }
               e_islandFlag = 4;
               if(!_loc1_)
               {
                  e_toiFlag = 8;
                  if(!_loc2_)
                  {
                     break;
                  }
               }
            }
            s_initialized = false;
            break;
         }
      }
      
      public var m_flags:uint;
      
      public var m_prev:b2Contact;
      
      public var m_next:b2Contact;
      
      public var m_node1:b2ContactEdge;
      
      public var m_node2:b2ContactEdge;
      
      public var m_shape1:b2Shape;
      
      public var m_shape2:b2Shape;
      
      public var m_manifoldCount:int;
      
      public var m_friction:Number;
      
      public var m_restitution:Number;
      
      public var m_toi:Number;
      
      public function b2Contact(param1:b2Shape = null, param2:b2Shape = null)
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         this.m_node1 = new b2ContactEdge();
         this.m_node2 = new b2ContactEdge();
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               loop5:
               while(true)
               {
                  if(!_loc4_)
                  {
                     super();
                     this.m_flags = 0;
                     loop10:
                     while(true)
                     {
                        while(true)
                        {
                           §§push(!param1);
                           if(!_loc4_)
                           {
                              var _temp_11:* = §§pop();
                              §§push(_temp_11);
                              §§push(_temp_11);
                              if(!_loc3_)
                              {
                                 break;
                              }
                              if(!§§pop())
                              {
                                 §§pop();
                                 if(!(_loc3_ || Boolean(param2)))
                                 {
                                    break loop5;
                                 }
                                 §§push(!param2);
                              }
                              if(§§pop())
                              {
                                 addr005e:
                                 this.m_shape1 = null;
                                 if(!(_loc4_ && Boolean(this)))
                                 {
                                    this.m_shape2 = null;
                                    if(_loc3_ || _loc3_)
                                    {
                                       return;
                                    }
                                    break loop1;
                                 }
                                 break loop0;
                              }
                              §§push(param1.IsSensor());
                              if(_loc4_)
                              {
                                 break loop10;
                              }
                              §§push(Boolean(§§pop()));
                           }
                           var _temp_15:* = §§pop();
                           §§push(_temp_15);
                           §§push(_temp_15);
                           break;
                        }
                        if(!§§pop())
                        {
                           if(_loc3_ || _loc3_)
                           {
                              §§pop();
                              §§push(param2.IsSensor());
                           }
                        }
                        break;
                     }
                     if(§§pop())
                     {
                        if(!_loc4_)
                        {
                           this.m_flags |= e_nonSolidFlag;
                           if(_loc4_ && Boolean(param1))
                           {
                              break;
                           }
                           addr00d0:
                           this.m_shape1 = param1;
                           this.m_shape2 = param2;
                           this.m_manifoldCount = 0;
                           if(_loc3_)
                           {
                              break loop1;
                           }
                           continue loop8;
                        }
                        §§goto(addr0220);
                     }
                     §§goto(addr00d0);
                  }
                  §§goto(addr005e);
               }
               §§goto(addr0218);
            }
            this.m_friction = Math.sqrt(this.m_shape1.m_friction * this.m_shape2.m_friction);
            this.m_restitution = b2Math.b2Max(this.m_shape1.m_restitution,this.m_shape2.m_restitution);
            this.m_prev = null;
            this.m_next = null;
            while(true)
            {
               while(true)
               {
                  if(_loc3_ || Boolean(param2))
                  {
                     loop8:
                     while(true)
                     {
                        while(true)
                        {
                           §§push(this.m_node1);
                           if(!_loc4_)
                           {
                              §§push(null);
                              if(_loc4_ && _loc3_)
                              {
                                 break;
                              }
                              §§pop().contact = §§pop();
                              §§push(this.m_node1);
                              if(_loc4_)
                              {
                                 break loop8;
                              }
                              §§push(null);
                              if(_loc4_)
                              {
                                 break;
                              }
                              §§pop().prev = §§pop();
                              if(!(_loc4_ && Boolean(param2)))
                              {
                                 §§push(this.m_node1);
                                 if(!(_loc3_ || Boolean(param2)))
                                 {
                                    break loop8;
                                 }
                              }
                              else
                              {
                                 §§goto(addr01cc);
                              }
                           }
                           §§push(null);
                           if(_loc3_)
                           {
                              break;
                           }
                           §§goto(addr0197);
                        }
                        §§pop().next = §§pop();
                        §§push(this.m_node1);
                        break;
                     }
                     addr0197:
                     §§pop().other = null;
                     if(!(_loc4_ && Boolean(param1)))
                     {
                        break loop0;
                     }
                     break;
                  }
                  §§goto(addr01cc);
               }
               §§goto(addr01ec);
            }
            §§goto(addr021c);
         }
         loop2:
         while(true)
         {
            loop3:
            while(true)
            {
               §§push(this.m_node2);
               if(!(_loc4_ && Boolean(param2)))
               {
                  §§push(null);
                  if(_loc4_ && Boolean(this))
                  {
                     break loop2;
                  }
                  §§pop().contact = §§pop();
                  §§push(this.m_node2);
                  if(_loc3_)
                  {
                     §§push(null);
                     if(_loc4_ && Boolean(this))
                     {
                        break loop2;
                     }
                     §§pop().prev = §§pop();
                     while(true)
                     {
                        if(_loc3_)
                        {
                           addr01ec:
                           §§push(this.m_node2);
                           if(_loc4_)
                           {
                              break;
                           }
                           §§push(null);
                           if(_loc4_)
                           {
                              break loop2;
                           }
                           §§pop().next = §§pop();
                           if(!(_loc3_ || Boolean(this)))
                           {
                              break loop3;
                           }
                        }
                        addr0218:
                        §§push(this.m_node2);
                        break;
                     }
                  }
               }
               addr021c:
               §§push(null);
               break loop2;
            }
            addr0220:
            return;
         }
         §§pop().other = §§pop();
         break loop3;
      }
      
      public static function AddType(param1:Function, param2:Function, param3:int, param4:int) : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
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
                        §§push(s_registers);
                        if(_loc6_)
                        {
                           while(true)
                           {
                              §§push(param3);
                              if(!_loc5_)
                              {
                                 §§pop()[§§pop()][param4].createFcn = param1;
                                 §§push(s_registers);
                                 if(_loc5_ && Boolean(param1))
                                 {
                                    break;
                                 }
                                 §§push(param3);
                                 if(_loc5_ && Boolean(param3))
                                 {
                                    break loop4;
                                 }
                              }
                              §§pop()[§§pop()][param4].destroyFcn = param2;
                              §§push(s_registers);
                              if(_loc6_ || Boolean(param3))
                              {
                                 break;
                              }
                              break loop3;
                           }
                           §§push(param3);
                           if(!_loc6_)
                           {
                              break loop2;
                           }
                           §§pop()[§§pop()][param4].primary = true;
                           if(!_loc5_)
                           {
                              if(param3 == param4)
                              {
                                 break loop1;
                              }
                           }
                           §§push(s_registers);
                           if(_loc5_)
                           {
                              break loop0;
                           }
                        }
                        §§push(param4);
                        if(!_loc5_)
                        {
                           §§pop()[§§pop()][param3].createFcn = param1;
                           if(_loc6_ || Boolean(param3))
                           {
                              §§push(s_registers);
                              if(!_loc5_)
                              {
                                 break loop0;
                              }
                              break loop3;
                           }
                           break loop1;
                        }
                        break;
                     }
                     §§goto(addr00dd);
                  }
                  §§goto(addr00f8);
               }
               §§goto(addr00fa);
            }
            return;
         }
         addr00fa:
         §§push(param4);
         if(!(_loc5_ && Boolean(param3)))
         {
            §§pop()[§§pop()][param3].destroyFcn = param2;
            addr00f8:
            addr00dd:
            §§push(s_registers);
            §§push(param4);
         }
         §§pop()[§§pop()][param3].primary = false;
         break loop1;
      }
      
      public static function InitializeRegisters() : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:* = 0;
         if(_loc4_ || Boolean(_loc2_))
         {
            s_registers = new Array(b2Shape.e_shapeTypeCount);
         }
         var _loc1_:int = 0;
         loop0:
         while(true)
         {
            §§push(_loc1_);
            loop1:
            while(true)
            {
               §§push(b2Shape.e_shapeTypeCount);
               loop2:
               while(true)
               {
                  if(§§pop() < §§pop())
                  {
                     loop4:
                     while(true)
                     {
                        §§push(s_registers);
                        if(_loc4_ || Boolean(_loc1_))
                        {
                           §§push(_loc1_);
                           if(_loc4_)
                           {
                              §§pop()[§§pop()] = new Array(b2Shape.e_shapeTypeCount);
                              §§push(0);
                              if(!_loc4_)
                              {
                                 break loop2;
                              }
                              _loc2_ = §§pop();
                              if(_loc3_ && _loc3_)
                              {
                                 break loop1;
                              }
                              while(true)
                              {
                                 §§push(_loc2_);
                                 if(!(_loc4_ || _loc3_))
                                 {
                                    break loop2;
                                 }
                                 §§push(b2Shape.e_shapeTypeCount);
                                 if(_loc3_)
                                 {
                                    continue loop2;
                                 }
                                 if(§§pop() >= §§pop())
                                 {
                                    break loop4;
                                 }
                                 addr0081:
                                 §§push(s_registers);
                                 §§push(_loc1_);
                              }
                              break loop0;
                              addr00aa:
                           }
                           §§pop()[§§pop()][_loc2_] = new b2ContactRegister();
                           _loc2_++;
                           if(!(_loc3_ && _loc3_))
                           {
                              §§goto(addr00aa);
                           }
                           §§goto(addr014e);
                        }
                        §§goto(addr0081);
                     }
                     if(_loc4_ || Boolean(_loc1_))
                     {
                        break loop1;
                     }
                     break loop0;
                  }
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     break loop0;
                  }
                  AddType(b2PolyAndCircleContact.Create,b2PolyAndCircleContact.Destroy,b2Shape.e_polygonShape,b2Shape.e_circleShape);
                  AddType(b2PolygonContact.Create,b2PolygonContact.Destroy,b2Shape.e_polygonShape,b2Shape.e_polygonShape);
                  addr014e:
                  return;
               }
            }
            _loc1_++;
         }
         AddType(b2CircleContact.Create,b2CircleContact.Destroy,b2Shape.e_circleShape,b2Shape.e_circleShape);
         §§goto(addr010a);
      }
      
      public static function Create(param1:b2Shape, param2:b2Shape, param3:*) : b2Contact
      {
         var _temp_1:* = true;
         var _loc11_:Boolean = false;
         var _loc12_:Boolean = _temp_1;
         var _loc8_:b2Contact = null;
         var _loc9_:int = 0;
         var _loc10_:b2Manifold = null;
         while(true)
         {
            if(_loc12_ || Boolean(param1))
            {
               if(s_initialized != false)
               {
                  break;
               }
               if(_loc11_)
               {
                  break;
               }
               InitializeRegisters();
               if(!(_loc12_ || Boolean(param3)))
               {
                  break;
               }
            }
            s_initialized = true;
            break;
         }
         §§push(param1.m_type);
         if(_loc12_ || Boolean(param2))
         {
            §§push(int(§§pop()));
         }
         var _loc4_:* = §§pop();
         §§push(param2.m_type);
         if(!_loc11_)
         {
            §§push(int(§§pop()));
         }
         var _loc5_:* = §§pop();
         var _loc6_:b2ContactRegister = s_registers[_loc4_][_loc5_];
         var _loc7_:Function = _loc6_.createFcn;
         if(_loc7_ != null)
         {
            if(_loc12_)
            {
               if(_loc6_.primary)
               {
                  if(_loc12_)
                  {
                     §§goto(addr00bf);
                  }
               }
               _loc8_ = _loc7_(param2,param1,param3);
               if(!(_loc11_ && Boolean(param3)))
               {
                  _loc9_ = 0;
               }
               while(_loc9_ < _loc8_.m_manifoldCount)
               {
                  _loc10_ = _loc8_.GetManifolds()[_loc9_];
                  _loc10_.normal = _loc10_.normal.Negative();
                  if(!(_loc11_ && Boolean(param2)))
                  {
                     _loc9_++;
                  }
               }
               return _loc8_;
            }
            addr00bf:
            return _loc7_(param1,param2,param3);
         }
         return null;
      }
      
      public static function Destroy(param1:b2Contact, param2:*) : void
      {
         §§push(false);
         var _loc7_:Boolean = true;
         var _loc8_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc7_)
               {
                  §§push(param1.m_manifoldCount);
                  if(_loc8_)
                  {
                     break;
                  }
                  if(§§pop() <= 0)
                  {
                     break loop0;
                  }
                  if(_loc8_ && Boolean(param2))
                  {
                     break loop0;
                  }
               }
               §§push(param1.m_shape1);
               if(_loc7_ || Boolean(param1))
               {
                  §§push(§§pop().m_body);
                  if(_loc7_ || Boolean(b2Contact))
                  {
                     §§pop().WakeUp();
                     if(!(_loc7_ || Boolean(_loc3_)))
                     {
                        break loop0;
                     }
                     §§push(param1.m_shape2.m_body);
                  }
                  §§pop().WakeUp();
                  break loop0;
               }
               §§goto(addr008b);
            }
            §§goto(addr0095);
         }
         addr008b:
         §§push(param1.m_shape1.m_type);
         if(!_loc8_)
         {
            break loop1;
         }
         addr0095:
         var _loc3_:* = §§pop();
         §§push(param1.m_shape2.m_type);
         if(!_loc8_)
         {
            §§push(int(§§pop()));
         }
         var _loc4_:* = §§pop();
         var _loc5_:b2ContactRegister = s_registers[_loc3_][_loc4_];
         var _loc6_:Function = _loc5_.destroyFcn;
         _loc6_(param1,param2);
      }
      
      public function GetManifolds() : Array
      {
         return null;
      }
      
      public function GetManifoldCount() : int
      {
         return this.m_manifoldCount;
      }
      
      public function IsSolid() : Boolean
      {
         return (this.m_flags & e_nonSolidFlag) == 0;
      }
      
      public function GetNext() : b2Contact
      {
         return this.m_next;
      }
      
      public function GetShape1() : b2Shape
      {
         return this.m_shape1;
      }
      
      public function GetShape2() : b2Shape
      {
         return this.m_shape2;
      }
      
      public function Update(param1:b2ContactListener) : void
      {
         var _temp_1:* = true;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = _temp_1;
         §§push(this.m_manifoldCount);
         if(!(_loc6_ && Boolean(_loc3_)))
         {
            §§push(int(§§pop()));
         }
         var _loc2_:* = §§pop();
         if(_loc7_ || Boolean(_loc2_))
         {
            this.Evaluate(param1);
         }
         §§push(this.m_manifoldCount);
         if(_loc7_ || Boolean(this))
         {
            §§push(int(§§pop()));
         }
         var _loc3_:* = §§pop();
         var _loc4_:b2Body = this.m_shape1.m_body;
         var _loc5_:b2Body = this.m_shape2.m_body;
         if(!_loc6_)
         {
            loop0:
            while(true)
            {
               loop1:
               while(true)
               {
                  loop2:
                  while(true)
                  {
                     loop4:
                     while(true)
                     {
                        while(true)
                        {
                           while(true)
                           {
                              §§push(_loc3_);
                              if(_loc7_)
                              {
                                 §§push(0);
                                 if(!_loc7_)
                                 {
                                    break;
                                 }
                                 §§push(§§pop() == §§pop());
                                 if(_loc7_ || Boolean(_loc2_))
                                 {
                                    var _temp_16:* = §§pop();
                                    §§push(_temp_16);
                                    §§push(_temp_16);
                                    if(!_loc7_)
                                    {
                                       break loop4;
                                    }
                                    if(!§§pop())
                                    {
                                       break loop2;
                                    }
                                    if(!(_loc7_ || Boolean(_loc3_)))
                                    {
                                       break loop1;
                                    }
                                    §§pop();
                                    if(!_loc7_)
                                    {
                                       break loop0;
                                    }
                                    §§push(_loc2_);
                                 }
                                 else
                                 {
                                    §§goto(addr0125);
                                 }
                              }
                              §§push(0);
                              break;
                           }
                           §§push(§§pop() > §§pop());
                           if(_loc7_)
                           {
                              break loop2;
                           }
                           §§goto(addr0154);
                        }
                        §§goto(addr0155);
                     }
                     if(!§§pop())
                     {
                        if(_loc7_ || Boolean(_loc2_))
                        {
                           §§pop();
                           if(!(_loc6_ && Boolean(param1)))
                           {
                              break loop0;
                           }
                           §§goto(addr0179);
                        }
                        §§goto(addr0174);
                     }
                     §§goto(addr0154);
                  }
                  while(true)
                  {
                     if(§§pop())
                     {
                        if(_loc7_)
                        {
                           _loc4_.WakeUp();
                           if(_loc6_ && Boolean(_loc2_))
                           {
                              break;
                           }
                           _loc5_.WakeUp();
                        }
                     }
                     var _temp_9:* = _loc4_.IsStatic();
                     §§push(_temp_9);
                     §§push(_temp_9);
                     if(_loc6_ && Boolean(this))
                     {
                        break loop4;
                     }
                     loop6:
                     while(true)
                     {
                        while(true)
                        {
                           if(!§§pop())
                           {
                              §§pop();
                              if(!_loc7_)
                              {
                                 break;
                              }
                              §§push(_loc4_.IsBullet());
                              if(!_loc7_)
                              {
                                 break loop1;
                              }
                              §§push(Boolean(§§pop()));
                              if(!(_loc7_ || Boolean(_loc3_)))
                              {
                                 break loop6;
                              }
                           }
                           addr0125:
                           var _temp_12:* = §§pop();
                           §§push(_temp_12);
                           §§push(_temp_12);
                           if(_loc7_)
                           {
                              break loop4;
                           }
                           §§goto(addr0155);
                        }
                        §§goto(addr0179);
                     }
                     §§goto(addr0175);
                  }
                  §§goto(addr019f);
               }
               §§pop();
               while(true)
               {
                  if(_loc7_)
                  {
                     §§goto(addr0174);
                     §§push(_loc5_.IsBullet());
                  }
                  §§goto(addr0179);
               }
            }
            addr0154:
            var _temp_5:* = _loc5_.IsStatic();
            addr0175:
            addr0155:
            §§push(_temp_5);
            if(!_temp_5)
            {
               if(!(_loc6_ && Boolean(param1)))
               {
                  break loop1;
               }
               addr0174:
               §§push(Boolean(§§pop()));
            }
            if(§§pop())
            {
               addr0179:
               this.m_flags &= ~e_slowFlag;
               if(_loc7_ || Boolean(_loc3_))
               {
                  addr019f:
               }
            }
            else
            {
               this.m_flags |= e_slowFlag;
            }
         }
      }
      
      public function Evaluate(param1:b2ContactListener) : void
      {
      }
   }
}

