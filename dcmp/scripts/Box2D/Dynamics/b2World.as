package Box2D.Dynamics
{
   import Box2D.Collision.*;
   import Box2D.Collision.Shapes.*;
   import Box2D.Common.*;
   import Box2D.Common.Math.*;
   import Box2D.Dynamics.Contacts.*;
   import Box2D.Dynamics.Joints.*;
   
   public class b2World
   {
      
      private static var s_jointColor:b2Color;
      
      private static var s_coreColor:b2Color;
      
      private static var s_xf:b2XForm;
      
      public static var m_positionCorrection:Boolean;
      
      public static var m_warmStarting:Boolean;
      
      public static var m_continuousPhysics:Boolean;
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      while(true)
      {
         if(_loc1_ || _loc1_)
         {
            s_jointColor = new b2Color(0.5,0.8,0.8);
            if(_loc2_)
            {
               break;
            }
            s_coreColor = new b2Color(0.9,0.6,0.6);
            if(_loc2_ && Boolean(b2World))
            {
               break;
            }
         }
         s_xf = new b2XForm();
         break;
      }
      
      public var m_blockAllocator:*;
      
      public var m_stackAllocator:*;
      
      public var m_lock:Boolean;
      
      public var m_broadPhase:b2BroadPhase;
      
      public var m_contactManager:b2ContactManager;
      
      public var m_bodyList:b2Body;
      
      public var m_jointList:b2Joint;
      
      public var m_contactList:b2Contact;
      
      public var m_bodyCount:int;
      
      public var m_contactCount:int;
      
      public var m_jointCount:int;
      
      public var m_gravity:b2Vec2;
      
      public var m_allowSleep:Boolean;
      
      public var m_groundBody:b2Body;
      
      public var m_destructionListener:b2DestructionListener;
      
      public var m_boundaryListener:b2BoundaryListener;
      
      public var m_contactFilter:b2ContactFilter;
      
      public var m_contactListener:b2ContactListener;
      
      public var m_debugDraw:b2DebugDraw;
      
      public var m_inv_dt0:Number;
      
      public var m_positionIterationCount:int;
      
      public function b2World(param1:b2AABB, param2:b2Vec2, param3:Boolean)
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         this.m_contactManager = new b2ContactManager();
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc6_)
               {
                  super();
                  if(!(_loc5_ && Boolean(this)))
                  {
                     this.m_destructionListener = null;
                     if(!(_loc6_ || param3))
                     {
                        break;
                     }
                     this.m_boundaryListener = null;
                     this.m_contactFilter = b2ContactFilter.b2_defaultFilter;
                     if(!(_loc6_ || Boolean(this)))
                     {
                        break loop0;
                     }
                  }
                  else
                  {
                     §§goto(addr00b3);
                  }
               }
               this.m_contactListener = null;
               break loop0;
            }
            this.m_gravity = param2;
            if(_loc6_ || Boolean(param2))
            {
               this.m_lock = false;
               if(_loc5_)
               {
                  break loop2;
               }
               §§goto(addr00f9);
            }
            §§goto(addr0117);
         }
         this.m_debugDraw = null;
         this.m_bodyList = null;
         this.m_contactList = null;
         this.m_jointList = null;
         this.m_bodyCount = 0;
         this.m_contactCount = 0;
         loop2:
         while(true)
         {
            while(true)
            {
               if(_loc6_)
               {
                  this.m_jointCount = 0;
                  m_positionCorrection = true;
                  m_warmStarting = true;
                  addr00b3:
                  m_continuousPhysics = true;
                  if(_loc6_ || Boolean(param1))
                  {
                     this.m_allowSleep = param3;
                     if(!(_loc5_ && Boolean(this)))
                     {
                        break loop1;
                     }
                     break;
                  }
                  addr00ff:
                  this.m_contactManager.m_world = this;
                  break loop2;
               }
               addr00f9:
               this.m_inv_dt0 = 0;
               §§goto(addr00ff);
            }
            addr0117:
            var _loc4_:b2BodyDef = new b2BodyDef();
            if(_loc6_ || param3)
            {
               this.m_groundBody = this.CreateBody(_loc4_);
            }
            return;
         }
         this.m_broadPhase = new b2BroadPhase(param1,this.m_contactManager);
         break loop3;
      }
      
      public function SetDestructionListener(param1:b2DestructionListener) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || Boolean(this))
         {
            this.m_destructionListener = param1;
         }
      }
      
      public function SetBoundaryListener(param1:b2BoundaryListener) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && Boolean(param1)))
         {
            this.m_boundaryListener = param1;
         }
      }
      
      public function SetContactFilter(param1:b2ContactFilter) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!_loc2_)
         {
            this.m_contactFilter = param1;
         }
      }
      
      public function SetContactListener(param1:b2ContactListener) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_)
         {
            this.m_contactListener = param1;
         }
      }
      
      public function SetDebugDraw(param1:b2DebugDraw) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_)
         {
            this.m_debugDraw = param1;
         }
      }
      
      public function Validate() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_ || _loc1_)
         {
            this.m_broadPhase.Validate();
         }
      }
      
      public function GetProxyCount() : int
      {
         return this.m_broadPhase.m_proxyCount;
      }
      
      public function GetPairCount() : int
      {
         return this.m_broadPhase.m_pairManager.m_pairCount;
      }
      
      public function CreateBody(param1:b2BodyDef) : b2Body
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         if(_loc6_)
         {
            if(this.m_lock == true)
            {
               if(!(_loc5_ && Boolean(this)))
               {
                  §§goto(addr0033);
               }
            }
            var _loc2_:b2Body = new b2Body(param1,this);
            _loc2_.m_prev = null;
            _loc2_.m_next = this.m_bodyList;
            while(true)
            {
               §§push(this.m_bodyList);
               if(_loc6_)
               {
                  if(!§§pop())
                  {
                     break;
                  }
                  §§push(this.m_bodyList);
               }
               §§pop().m_prev = _loc2_;
               if(_loc6_)
               {
                  break;
               }
               §§goto(addr007e);
            }
            this.m_bodyList = _loc2_;
            if(_loc6_)
            {
               addr007e:
               var _loc3_:b2World = this;
               §§push(_loc3_.m_bodyCount);
               if(!_loc5_)
               {
                  §§push(§§pop() + 1);
               }
               var _loc4_:* = §§pop();
               if(!_loc5_)
               {
                  _loc3_.m_bodyCount = _loc4_;
               }
               §§goto(addr00aa);
            }
            addr00aa:
            return _loc2_;
         }
         addr0033:
         return null;
      }
      
      public function DestroyBody(param1:b2Body) : void
      {
         var _temp_1:* = true;
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = _temp_1;
         var _loc4_:b2JointEdge = null;
         var _loc5_:b2Shape = null;
         if(!_loc8_)
         {
            if(this.m_lock == true)
            {
               if(!_loc8_)
               {
                  §§goto(addr0035);
               }
            }
            var _loc2_:b2JointEdge = param1.m_jointList;
            loop0:
            while(_loc2_)
            {
               _loc4_ = _loc2_;
               _loc2_ = _loc2_.next;
               if(_loc9_)
               {
                  while(true)
                  {
                     §§push(this.m_destructionListener);
                     if(!(_loc8_ && Boolean(param1)))
                     {
                        if(!§§pop())
                        {
                           break;
                        }
                        if(!_loc9_)
                        {
                           break;
                        }
                        §§push(this.m_destructionListener);
                     }
                     §§pop().SayGoodbyeJoint(_loc4_.joint);
                     if(_loc9_)
                     {
                        break;
                     }
                     continue loop0;
                  }
                  this.DestroyJoint(_loc4_.joint);
               }
            }
            var _loc3_:b2Shape = param1.m_shapeList;
            loop1:
            while(_loc3_)
            {
               _loc5_ = _loc3_;
               _loc3_ = _loc3_.m_next;
               loop3:
               while(true)
               {
                  loop4:
                  while(true)
                  {
                     while(true)
                     {
                        if(!_loc8_)
                        {
                           §§push(this.m_destructionListener);
                           if(_loc8_)
                           {
                              break;
                           }
                           if(!§§pop())
                           {
                              break loop4;
                           }
                           if(!(_loc9_ || Boolean(this)))
                           {
                              break loop3;
                           }
                        }
                        §§push(this.m_destructionListener);
                        break;
                     }
                     §§pop().SayGoodbyeShape(_loc5_);
                     if(!(_loc8_ && Boolean(this)))
                     {
                        break;
                     }
                     continue loop1;
                  }
                  _loc5_.DestroyProxy(this.m_broadPhase);
                  if(!(_loc8_ && Boolean(param1)))
                  {
                     break;
                  }
                  continue loop1;
               }
               b2Shape.Destroy(_loc5_,this.m_blockAllocator);
            }
            while(true)
            {
               §§push(param1.m_prev);
               if(_loc9_)
               {
                  if(!§§pop())
                  {
                     break;
                  }
                  §§push(param1.m_prev);
               }
               §§pop().m_next = param1.m_next;
               break;
            }
            while(true)
            {
               §§push(param1.m_next);
               if(_loc9_ || Boolean(param1))
               {
                  if(!§§pop())
                  {
                     break;
                  }
                  §§push(param1.m_next);
               }
               §§pop().m_prev = param1.m_prev;
               break;
            }
            if(param1 == this.m_bodyList)
            {
               this.m_bodyList = param1.m_next;
            }
            var _loc6_:b2World = this;
            §§push(_loc6_.m_bodyCount);
            if(_loc9_ || Boolean(_loc3_))
            {
               §§push(§§pop() - 1);
            }
            var _loc7_:* = §§pop();
            if(_loc9_ || Boolean(_loc3_))
            {
               _loc6_.m_bodyCount = _loc7_;
            }
            return;
         }
         addr0035:
      }
      
      public function CreateJoint(param1:b2JointDef) : b2Joint
      {
         §§push(false);
         var _loc7_:Boolean = true;
         var _loc8_:* = §§pop();
         var _loc3_:b2Body = null;
         var _loc4_:b2Shape = null;
         var _loc2_:b2Joint = b2Joint.Create(param1,this.m_blockAllocator);
         _loc2_.m_prev = null;
         _loc2_.m_next = this.m_jointList;
         loop1:
         while(true)
         {
            loop2:
            while(true)
            {
               loop3:
               while(true)
               {
                  if(!_loc8_)
                  {
                     while(true)
                     {
                        §§push(this.m_jointList);
                        if(_loc7_)
                        {
                           if(!§§pop())
                           {
                              break;
                           }
                           §§push(this.m_jointList);
                        }
                        §§pop().m_prev = _loc2_;
                        break;
                     }
                     this.m_jointList = _loc2_;
                     var _loc5_:b2World = this;
                     §§push(_loc5_.m_jointCount);
                     if(!_loc8_)
                     {
                        §§push(§§pop() + 1);
                     }
                     var _loc6_:* = §§pop();
                     if(_loc7_ || Boolean(_loc2_))
                     {
                        _loc5_.m_jointCount = _loc6_;
                     }
                     loop5:
                     while(true)
                     {
                        §§push(_loc2_.m_node1);
                        if(_loc7_ || Boolean(_loc2_))
                        {
                           §§pop().joint = _loc2_;
                           while(true)
                           {
                              §§push(_loc2_.m_node1);
                              if(!(_loc8_ && Boolean(param1)))
                              {
                                 §§pop().other = _loc2_.m_body2;
                                 if(_loc8_)
                                 {
                                    break loop5;
                                 }
                                 §§push(_loc2_.m_node1);
                                 if(_loc8_ && Boolean(this))
                                 {
                                    break;
                                 }
                              }
                              §§pop().prev = null;
                              §§push(_loc2_.m_node1);
                              break;
                           }
                        }
                        §§pop().next = _loc2_.m_body1.m_jointList;
                        loop7:
                        while(true)
                        {
                           if(_loc7_)
                           {
                              loop8:
                              while(true)
                              {
                                 loop9:
                                 while(true)
                                 {
                                    §§push(_loc2_.m_body1);
                                    if(_loc7_)
                                    {
                                       §§push(§§pop().m_jointList);
                                       if(!(_loc7_ || Boolean(_loc3_)))
                                       {
                                          break loop8;
                                       }
                                       while(true)
                                       {
                                          if(§§pop())
                                          {
                                             §§push(_loc2_.m_body1);
                                             if(_loc8_)
                                             {
                                                break;
                                             }
                                             §§push(§§pop().m_jointList);
                                             if(_loc8_)
                                             {
                                                break loop9;
                                             }
                                             §§pop().prev = _loc2_.m_node1;
                                          }
                                          §§push(_loc2_.m_body1);
                                          break;
                                       }
                                    }
                                    §§pop().m_jointList = _loc2_.m_node1;
                                    while(true)
                                    {
                                       while(true)
                                       {
                                          if(_loc7_ || Boolean(_loc3_))
                                          {
                                             break loop5;
                                          }
                                          addr0198:
                                          §§push(_loc2_.m_body2);
                                          if(_loc7_ || Boolean(this))
                                          {
                                             §§push(§§pop().m_jointList);
                                             if(!_loc8_)
                                             {
                                                break loop9;
                                             }
                                             break loop8;
                                          }
                                          break loop7;
                                       }
                                       addr01b6:
                                       §§push(_loc2_.m_body2);
                                       if(_loc7_)
                                       {
                                          §§push(§§pop().m_jointList);
                                          break loop8;
                                       }
                                       break loop7;
                                    }
                                 }
                                 if(!§§pop())
                                 {
                                    break loop11;
                                 }
                                 §§goto(addr01b6);
                              }
                              §§pop().prev = _loc2_.m_node2;
                           }
                           break loop11;
                        }
                        §§pop().m_jointList = _loc2_.m_node2;
                        if(_loc7_ || Boolean(_loc3_))
                        {
                           while(true)
                           {
                              §§push(param1.collideConnected);
                              if(!(_loc8_ && Boolean(param1)))
                              {
                                 if(§§pop() != false)
                                 {
                                    break loop2;
                                 }
                                 if(!(_loc7_ || Boolean(this)))
                                 {
                                    break;
                                 }
                                 §§push(param1.body1);
                                 if(!(_loc7_ || Boolean(param1)))
                                 {
                                    break loop3;
                                 }
                                 §§push(§§pop().m_shapeCount < param1.body2.m_shapeCount);
                              }
                              if(§§pop())
                              {
                                 break;
                              }
                              §§push(param1.body2);
                              break loop1;
                           }
                        }
                     }
                     loop14:
                     while(true)
                     {
                        §§push(_loc2_.m_node2);
                        if(!(_loc8_ && Boolean(this)))
                        {
                           §§pop().joint = _loc2_;
                           while(true)
                           {
                              §§push(_loc2_.m_node2);
                              if(!(_loc8_ && Boolean(_loc2_)))
                              {
                                 §§pop().other = _loc2_.m_body1;
                                 if(!_loc7_)
                                 {
                                    break loop14;
                                 }
                                 §§push(_loc2_.m_node2);
                                 if(_loc8_)
                                 {
                                    break;
                                 }
                              }
                              §§pop().prev = null;
                              if(_loc7_)
                              {
                                 §§push(_loc2_.m_node2);
                                 break;
                              }
                              break loop14;
                           }
                        }
                        §§pop().next = _loc2_.m_body2.m_jointList;
                        if(!_loc7_)
                        {
                           break loop11;
                        }
                        §§goto(addr0198);
                     }
                     §§goto(addr01b6);
                  }
                  §§push(param1.body1);
                  break;
               }
               §§push(§§pop());
               break loop1;
            }
            return _loc2_;
         }
         _loc3_ = §§pop();
         _loc4_ = _loc3_.m_shapeList;
         while(true)
         {
            if(!_loc4_)
            {
               break loop2;
            }
            _loc4_.RefilterProxy(this.m_broadPhase,_loc3_.m_xf);
            if(_loc8_)
            {
               break loop2;
            }
            _loc4_ = _loc4_.m_next;
         }
         break loop2;
      }
      
      public function DestroyJoint(param1:b2Joint) : void
      {
         var _temp_1:* = true;
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = _temp_1;
         var _loc5_:b2Body = null;
         var _loc6_:b2Shape = null;
         §§push(param1.m_collideConnected);
         if(!_loc9_)
         {
            §§push(Boolean(§§pop()));
         }
         var _loc2_:* = §§pop();
         while(true)
         {
            §§push(param1.m_prev);
            if(!(_loc9_ && Boolean(_loc2_)))
            {
               if(!§§pop())
               {
                  break;
               }
               §§push(param1.m_prev);
            }
            §§pop().m_next = param1.m_next;
            break;
         }
         while(true)
         {
            §§push(param1.m_next);
            if(_loc10_ || Boolean(_loc2_))
            {
               if(!§§pop())
               {
                  break;
               }
               §§push(param1.m_next);
            }
            §§pop().m_prev = param1.m_prev;
            break;
         }
         if(param1 == this.m_jointList)
         {
            this.m_jointList = param1.m_next;
         }
         var _loc3_:b2Body = param1.m_body1;
         var _loc4_:b2Body = param1.m_body2;
         _loc3_.WakeUp();
         _loc4_.WakeUp();
         while(true)
         {
            loop4:
            while(true)
            {
               loop11:
               while(true)
               {
                  while(true)
                  {
                     loop13:
                     while(true)
                     {
                        loop14:
                        while(true)
                        {
                           loop15:
                           while(true)
                           {
                              loop16:
                              while(true)
                              {
                                 while(true)
                                 {
                                    §§push(param1.m_node1);
                                    if(!(_loc9_ && Boolean(param1)))
                                    {
                                       §§push(§§pop().prev);
                                       if(_loc9_ && Boolean(param1))
                                       {
                                          break;
                                       }
                                       if(§§pop())
                                       {
                                          if(!_loc10_)
                                          {
                                             break loop16;
                                          }
                                          §§push(param1.m_node1);
                                          if(!(_loc10_ || Boolean(param1)))
                                          {
                                             break loop15;
                                          }
                                          §§push(§§pop().prev);
                                          if(_loc9_ && Boolean(param1))
                                          {
                                             break loop14;
                                          }
                                          §§push(param1.m_node1.next);
                                          if(_loc9_ && Boolean(_loc3_))
                                          {
                                             break loop13;
                                          }
                                          §§pop().next = §§pop();
                                       }
                                       §§push(param1.m_node1.next);
                                       if(_loc10_ || Boolean(param1))
                                       {
                                          if(§§pop())
                                          {
                                             §§push(param1.m_node1.next);
                                             if(_loc10_ || Boolean(_loc2_))
                                             {
                                                §§push(param1.m_node1.prev);
                                                if(!_loc10_)
                                                {
                                                   break loop4;
                                                }
                                                §§pop().prev = §§pop();
                                                if(_loc9_ && Boolean(_loc3_))
                                                {
                                                   continue loop5;
                                                }
                                             }
                                             else
                                             {
                                                §§goto(addr020b);
                                             }
                                          }
                                          addr014c:
                                          while(true)
                                          {
                                             if(param1.m_node1 == _loc3_.m_jointList)
                                             {
                                                if(!_loc10_)
                                                {
                                                   break;
                                                }
                                                _loc3_.m_jointList = param1.m_node1.next;
                                             }
                                             §§push(param1.m_node1);
                                             §§push(null);
                                             if(_loc10_ || Boolean(_loc3_))
                                             {
                                                §§pop().prev = §§pop();
                                                while(true)
                                                {
                                                   if(_loc10_ || Boolean(_loc2_))
                                                   {
                                                      §§push(param1.m_node1);
                                                      break loop15;
                                                   }
                                                   §§goto(addr02ba);
                                                }
                                                §§goto(addr031a);
                                             }
                                             §§goto(addr0198);
                                          }
                                          §§goto(addr0242);
                                       }
                                       else
                                       {
                                          §§goto(addr0200);
                                       }
                                    }
                                    §§goto(addr014c);
                                 }
                                 §§goto(addr01bc);
                              }
                              §§push(param1.m_node2.prev);
                              break loop14;
                           }
                           addr0198:
                           §§pop().next = null;
                           while(true)
                           {
                              if(_loc10_)
                              {
                                 §§push(param1.m_node2);
                                 if(!_loc10_)
                                 {
                                    break loop11;
                                 }
                                 §§push(§§pop().prev);
                                 if(_loc9_ && Boolean(_loc2_))
                                 {
                                    break loop14;
                                 }
                                 if(!§§pop())
                                 {
                                    continue loop5;
                                 }
                                 while(true)
                                 {
                                    if(!(_loc9_ && Boolean(this)))
                                    {
                                       break loop16;
                                    }
                                    §§goto(addr0230);
                                 }
                                 §§goto(addr0250);
                              }
                              §§goto(addr02ba);
                           }
                           §§goto(addr031a);
                        }
                        §§push(param1.m_node2.next);
                        break;
                     }
                     §§pop().next = §§pop();
                     if(_loc9_)
                     {
                        break;
                     }
                     continue loop5;
                  }
                  §§goto(addr0215);
               }
               §§goto(addr0219);
            }
            §§pop().prev = §§pop();
            §§goto(addr0215);
         }
         loop5:
         while(true)
         {
            while(true)
            {
               §§push(param1.m_node2);
               if(!_loc9_)
               {
                  while(true)
                  {
                     §§push(§§pop().next);
                     if(!(_loc9_ && Boolean(this)))
                     {
                        addr0200:
                        if(!§§pop())
                        {
                           break;
                        }
                        §§push(param1.m_node2.next);
                     }
                     addr020b:
                     §§push(param1.m_node2.prev);
                     break loop4;
                  }
                  addr0215:
                  addr0219:
                  if(param1.m_node2 == _loc4_.m_jointList)
                  {
                     if(_loc9_ && Boolean(param1))
                     {
                        break;
                     }
                     _loc4_.m_jointList = param1.m_node2.next;
                     if(_loc9_)
                     {
                        break loop5;
                     }
                  }
                  addr0242:
               }
               §§push(null);
               if(!_loc9_)
               {
                  §§pop().prev = §§pop();
                  break;
               }
               addr0255:
               §§pop().next = §§pop();
               if(_loc9_)
               {
                  break loop5;
               }
               b2Joint.Destroy(param1,this.m_blockAllocator);
               while(true)
               {
                  while(true)
                  {
                     if(_loc10_ || Boolean(_loc3_))
                     {
                        var _loc7_:b2World = this;
                        §§push(_loc7_.m_jointCount);
                        if(_loc10_ || Boolean(_loc3_))
                        {
                           §§push(§§pop() - 1);
                        }
                        var _loc8_:* = §§pop();
                        if(!(_loc9_ && Boolean(this)))
                        {
                           _loc7_.m_jointCount = _loc8_;
                        }
                        if(!_loc9_)
                        {
                           break loop5;
                        }
                     }
                     §§goto(addr02c8);
                  }
                  §§goto(addr031a);
               }
               §§goto(addr02d3);
            }
            addr0250:
            §§goto(addr0255);
         }
         loop7:
         while(true)
         {
            §§push(_loc2_);
            if(!_loc9_)
            {
               if(§§pop() != false)
               {
                  break;
               }
               §§push(_loc3_.m_shapeCount < _loc4_.m_shapeCount);
            }
            addr02d3:
            _loc5_ = §§pop() ? _loc3_ : _loc4_;
            _loc6_ = _loc5_.m_shapeList;
            while(true)
            {
               if(!_loc6_)
               {
                  break loop7;
               }
               _loc6_.RefilterProxy(this.m_broadPhase,_loc5_.m_xf);
               if(_loc9_ && Boolean(param1))
               {
                  break loop7;
               }
               _loc6_ = _loc6_.m_next;
            }
            break;
         }
         addr031a:
      }
      
      public function Refilter(param1:b2Shape) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || _loc2_)
         {
            param1.RefilterProxy(this.m_broadPhase,param1.m_body.m_xf);
         }
      }
      
      public function SetWarmStarting(param1:Boolean) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_)
         {
            m_warmStarting = param1;
         }
      }
      
      public function SetPositionCorrection(param1:Boolean) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || Boolean(this))
         {
            m_positionCorrection = param1;
         }
      }
      
      public function SetContinuousPhysics(param1:Boolean) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!_loc2_)
         {
            m_continuousPhysics = param1;
         }
      }
      
      public function GetBodyCount() : int
      {
         return this.m_bodyCount;
      }
      
      public function GetJointCount() : int
      {
         return this.m_jointCount;
      }
      
      public function GetContactCount() : int
      {
         return this.m_contactCount;
      }
      
      public function SetGravity(param1:b2Vec2) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || Boolean(param1))
         {
            this.m_gravity = param1;
         }
      }
      
      public function GetGroundBody() : b2Body
      {
         return this.m_groundBody;
      }
      
      public function Step(param1:Number, param2:int) : void
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         if(_loc4_ || Boolean(param1))
         {
            this.m_lock = true;
         }
         var _loc3_:b2TimeStep = new b2TimeStep();
         _loc3_.dt = param1;
         _loc3_.maxIterations = param2;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               loop3:
               while(true)
               {
                  while(true)
                  {
                     §§push(param1);
                     if(_loc4_ || Boolean(param2))
                     {
                        §§push(0);
                        if(_loc5_)
                        {
                           break;
                        }
                        while(true)
                        {
                           if(§§pop() > §§pop())
                           {
                              _loc3_.inv_dt = 1 / param1;
                              if(_loc5_ && Boolean(param2))
                              {
                                 break;
                              }
                           }
                           else
                           {
                              _loc3_.inv_dt = 0;
                           }
                           §§push(_loc3_);
                           §§push(this.m_inv_dt0);
                           if(_loc4_ || Boolean(this))
                           {
                              §§push(§§pop() * param1);
                           }
                           §§pop().dtRatio = §§pop();
                           if(_loc4_)
                           {
                              _loc3_.positionCorrection = m_positionCorrection;
                              _loc3_.warmStarting = m_warmStarting;
                              break;
                           }
                           break loop3;
                        }
                        this.m_contactManager.Collide();
                        if(!_loc4_)
                        {
                           break loop1;
                        }
                        §§push(_loc3_.dt);
                        if(!(_loc4_ || Boolean(this)))
                        {
                           break loop0;
                        }
                     }
                     §§push(0);
                     if(_loc4_)
                     {
                        break;
                     }
                     §§goto(addr011c);
                  }
                  if(§§pop() > §§pop())
                  {
                     break loop1;
                  }
                  §§goto(addr00dd);
               }
               §§goto(addr0135);
            }
            this.Solve(_loc3_);
            addr00dd:
            while(true)
            {
               §§push(m_continuousPhysics);
               if(_loc4_)
               {
                  §§push(Boolean(§§pop()));
                  if(!(_loc4_ || Boolean(this)))
                  {
                     break;
                  }
               }
               var _temp_5:* = §§pop();
               §§push(_temp_5);
               if(!_temp_5)
               {
                  break;
               }
               if(_loc5_ && Boolean(this))
               {
                  break;
               }
               §§pop();
               if(_loc4_ || Boolean(param1))
               {
                  §§push(_loc3_.dt);
                  break loop0;
               }
               §§goto(addr015d);
            }
            §§goto(addr011d);
         }
         addr011d:
         addr011c:
         while(true)
         {
            if(§§pop() > 0)
            {
               this.SolveTOI(_loc3_);
               if(_loc5_ && Boolean(param1))
               {
                  break;
               }
            }
            addr0135:
            this.DrawDebugData();
            if(_loc4_)
            {
               break;
            }
            §§goto(addr0158);
         }
         this.m_inv_dt0 = _loc3_.inv_dt;
         if(_loc4_)
         {
            addr0158:
            this.m_lock = false;
            §§goto(addr015d);
         }
         addr015d:
      }
      
      public function Query(param1:b2AABB, param2:Array, param3:int) : int
      {
         §§push(false);
         var _loc7_:Boolean = true;
         var _loc8_:* = §§pop();
         var _loc4_:Array = new Array(param3);
         §§push(this.m_broadPhase.QueryAABB(param1,_loc4_,param3));
         if(_loc7_)
         {
            §§push(int(§§pop()));
         }
         var _loc5_:* = §§pop();
         var _loc6_:int = 0;
         while(true)
         {
            §§push(_loc6_);
            if(!(_loc7_ || Boolean(param1)))
            {
               return §§pop();
            }
            addr008f:
            if(§§pop() >= _loc5_)
            {
               break;
            }
            param2[_loc6_] = _loc4_[_loc6_];
            if(!(_loc8_ && Boolean(param1)))
            {
               _loc6_++;
               if(!_loc7_)
               {
                  break;
               }
            }
         }
         §§goto(addr008f);
         §§push(_loc5_);
      }
      
      public function GetBodyList() : b2Body
      {
         return this.m_bodyList;
      }
      
      public function GetJointList() : b2Joint
      {
         return this.m_jointList;
      }
      
      public function Solve(param1:b2TimeStep) : void
      {
         §§push(false);
         var _loc17_:Boolean = true;
         var _loc18_:* = §§pop();
         var _loc2_:b2Body = null;
         var _loc9_:* = 0;
         var _loc10_:* = 0;
         var _loc11_:b2Body = null;
         var _loc12_:b2ContactEdge = null;
         var _loc13_:b2JointEdge = null;
         var _loc14_:* = false;
         if(_loc17_ || Boolean(_loc2_))
         {
            this.m_positionIterationCount = 0;
         }
         var _loc3_:b2Island = new b2Island(this.m_bodyCount,this.m_contactCount,this.m_jointCount,this.m_stackAllocator,this.m_contactListener);
         _loc2_ = this.m_bodyList;
         while(_loc2_)
         {
            _loc2_.m_flags &= ~b2Body.e_islandFlag;
            if(!_loc17_)
            {
               break;
            }
            _loc2_ = _loc2_.m_next;
         }
         var _loc4_:b2Contact = this.m_contactList;
         loop9:
         while(true)
         {
            if(!(_loc18_ && Boolean(_loc3_)))
            {
               while(true)
               {
                  if(!_loc4_)
                  {
                     break loop9;
                  }
                  _loc4_.m_flags &= ~b2Contact.e_islandFlag;
                  if(!(_loc17_ || Boolean(this)))
                  {
                     break loop9;
                  }
               }
               break;
               addr00d2:
            }
            _loc4_ = _loc4_.m_next;
            §§goto(addr00d2);
         }
         var _loc5_:b2Joint = this.m_jointList;
         loop10:
         while(true)
         {
            if(_loc17_ || Boolean(_loc2_))
            {
               while(true)
               {
                  if(!_loc5_)
                  {
                     break loop10;
                  }
                  _loc5_.m_islandFlag = false;
                  if(_loc18_ && Boolean(param1))
                  {
                     break loop10;
                  }
               }
               break;
               addr010f:
            }
            _loc5_ = _loc5_.m_next;
            §§goto(addr010f);
         }
         §§push(this.m_bodyCount);
         if(_loc17_)
         {
            §§push(int(§§pop()));
         }
         var _loc6_:* = §§pop();
         var _loc7_:Array = new Array(_loc6_);
         var _loc8_:b2Body = this.m_bodyList;
         loop3:
         for(; _loc8_; _loc8_ = _loc8_.m_next)
         {
            §§push(_loc8_.m_flags);
            §§push(b2Body.e_islandFlag | b2Body.e_sleepFlag);
            if(_loc17_)
            {
               §§push(§§pop() | b2Body.e_frozenFlag);
            }
            §§push(§§pop() & §§pop());
            if(!(_loc18_ && Boolean(_loc2_)))
            {
               if(§§pop())
               {
                  if(!_loc18_)
                  {
                     continue;
                  }
               }
               else
               {
                  if(_loc8_.IsStatic())
                  {
                     if(_loc17_ || Boolean(_loc2_))
                     {
                     }
                     continue;
                  }
                  _loc3_.Clear();
               }
               §§push(0);
            }
            _loc9_ = §§pop();
            if(!_loc18_)
            {
               var _loc15_:Number;
               _loc7_[_loc15_ = _loc9_++] = _loc8_;
               loop11:
               while(true)
               {
                  loop12:
                  while(true)
                  {
                     if(_loc17_)
                     {
                        _loc8_.m_flags |= b2Body.e_islandFlag;
                        if(_loc17_)
                        {
                           loop5:
                           while(true)
                           {
                              §§push(_loc9_);
                              if(_loc18_ && Boolean(_loc3_))
                              {
                                 break loop12;
                              }
                              §§push(0);
                              if(_loc18_ && Boolean(param1))
                              {
                                 break loop11;
                              }
                              if(§§pop() <= §§pop())
                              {
                                 _loc3_.Solve(param1,this.m_gravity,m_positionCorrection,this.m_allowSleep);
                              }
                              else
                              {
                                 _loc2_ = _loc7_[--_loc9_];
                                 while(true)
                                 {
                                    if(_loc17_)
                                    {
                                       _loc3_.AddBody(_loc2_);
                                       if(!_loc17_)
                                       {
                                          break;
                                       }
                                    }
                                    _loc2_.m_flags &= ~b2Body.e_sleepFlag;
                                    if(!(_loc18_ && Boolean(this)))
                                    {
                                       break;
                                    }
                                    addr020f:
                                    continue loop5;
                                 }
                                 if(_loc2_.IsStatic())
                                 {
                                    §§goto(addr020f);
                                 }
                                 else
                                 {
                                    _loc12_ = _loc2_.m_contactList;
                                    if(!_loc18_)
                                    {
                                       loop6:
                                       for(; _loc12_; _loc12_ = _loc12_.next)
                                       {
                                          loop15:
                                          while(true)
                                          {
                                             loop16:
                                             while(true)
                                             {
                                                while(true)
                                                {
                                                   §§push(_loc12_.contact);
                                                   if(!(_loc18_ && Boolean(param1)))
                                                   {
                                                      §§push(§§pop().m_flags & (b2Contact.e_islandFlag | b2Contact.e_nonSolidFlag));
                                                      if(!_loc17_)
                                                      {
                                                         break;
                                                      }
                                                      if(§§pop())
                                                      {
                                                         if(_loc18_ && Boolean(this))
                                                         {
                                                            break loop16;
                                                         }
                                                         continue loop6;
                                                      }
                                                      §§push(_loc12_.contact);
                                                      if(!_loc17_)
                                                      {
                                                         break loop15;
                                                      }
                                                   }
                                                   §§push(§§pop().m_manifoldCount);
                                                   break;
                                                }
                                                if(§§pop() != 0)
                                                {
                                                   _loc3_.AddContact(_loc12_.contact);
                                                   if(_loc17_ || Boolean(_loc3_))
                                                   {
                                                      §§push(_loc12_.contact);
                                                      break loop15;
                                                   }
                                                   break loop6;
                                                }
                                                if(_loc18_ && Boolean(_loc3_))
                                                {
                                                   break;
                                                }
                                                continue loop6;
                                             }
                                             _loc11_ = _loc12_.other;
                                             if(_loc11_.m_flags & b2Body.e_islandFlag)
                                             {
                                                if(_loc18_ && Boolean(param1))
                                                {
                                                }
                                             }
                                             else
                                             {
                                                var _loc16_:Number;
                                                _loc7_[_loc16_ = _loc9_++] = _loc11_;
                                                if(_loc17_ || Boolean(this))
                                                {
                                                   _loc11_.m_flags |= b2Body.e_islandFlag;
                                                }
                                             }
                                             continue loop6;
                                          }
                                          §§pop().m_flags = _loc12_.contact.m_flags | b2Contact.e_islandFlag;
                                          if(!_loc18_)
                                          {
                                             break loop16;
                                          }
                                          break;
                                       }
                                    }
                                    _loc13_ = _loc2_.m_jointList;
                                    if(!_loc18_)
                                    {
                                       loop8:
                                       while(true)
                                       {
                                          if(!_loc13_)
                                          {
                                             continue loop5;
                                          }
                                          while(true)
                                          {
                                             §§push(_loc13_.joint);
                                             if(!(_loc18_ && Boolean(_loc3_)))
                                             {
                                                if(§§pop().m_islandFlag == true)
                                                {
                                                   if(!(_loc17_ || Boolean(_loc3_)))
                                                   {
                                                      break;
                                                   }
                                                   continue loop8;
                                                }
                                                _loc3_.AddJoint(_loc13_.joint);
                                                if(!(_loc17_ || Boolean(_loc3_)))
                                                {
                                                   break;
                                                }
                                                §§push(_loc13_.joint);
                                             }
                                             §§pop().m_islandFlag = true;
                                             if(_loc17_)
                                             {
                                                break;
                                             }
                                             continue loop5;
                                          }
                                          _loc13_ = _loc13_.next;
                                       }
                                       break loop3;
                                       addr03f4:
                                    }
                                    _loc11_ = _loc13_.other;
                                    if(_loc11_.m_flags & b2Body.e_islandFlag)
                                    {
                                       if(_loc17_ || Boolean(_loc2_))
                                       {
                                       }
                                       addr03ea:
                                       _loc13_ = _loc13_.next;
                                       §§goto(addr03f4);
                                    }
                                    _loc7_[_loc16_ = _loc9_++] = _loc11_;
                                    if(_loc17_ || Boolean(param1))
                                    {
                                       _loc11_.m_flags |= b2Body.e_islandFlag;
                                    }
                                    §§goto(addr03ea);
                                 }
                              }
                           }
                           break;
                        }
                     }
                     while(true)
                     {
                        while(true)
                        {
                           §§push(_loc3_.m_positionIterationCount);
                           if(_loc17_ || Boolean(_loc3_))
                           {
                              break loop12;
                           }
                           §§goto(addr047d);
                        }
                        §§goto(addr04d1);
                     }
                     §§goto(addr04c9);
                  }
                  §§push(this.m_positionIterationCount);
                  if(!(_loc18_ && Boolean(param1)))
                  {
                     break;
                  }
                  §§goto(addr04cd);
               }
               while(true)
               {
                  if(§§pop() > §§pop())
                  {
                     this.m_positionIterationCount = _loc3_.m_positionIterationCount;
                     if(_loc18_ && Boolean(param1))
                     {
                        break;
                     }
                  }
                  §§push(0);
                  if(_loc17_ || Boolean(this))
                  {
                     addr047d:
                     _loc10_ = §§pop();
                     if(_loc18_ && Boolean(_loc3_))
                     {
                        break;
                     }
                     while(true)
                     {
                     }
                     break loop3;
                     addr04c7:
                  }
                  addr04c9:
                  addr04cd:
                  if(§§pop() >= _loc3_.m_bodyCount)
                  {
                     break;
                  }
                  _loc2_ = _loc3_.m_bodies[_loc10_];
                  if(!_loc18_)
                  {
                     if(_loc2_.IsStatic())
                     {
                        if(!_loc18_)
                        {
                           addr04b2:
                           _loc2_.m_flags &= ~b2Body.e_islandFlag;
                           if(_loc17_)
                           {
                              addr04c5:
                              _loc10_++;
                           }
                        }
                        §§goto(addr04c7);
                     }
                     §§goto(addr04c5);
                  }
                  §§goto(addr04b2);
               }
               addr04d1:
            }
         }
         _loc2_ = this.m_bodyList;
         loop21:
         while(true)
         {
            if(_loc17_ || Boolean(_loc3_))
            {
               loop4:
               while(true)
               {
                  if(!_loc2_)
                  {
                     break loop21;
                  }
                  if(!(_loc2_.m_flags & (b2Body.e_sleepFlag | b2Body.e_frozenFlag)))
                  {
                     loop22:
                     while(true)
                     {
                        §§push(_loc2_.IsStatic());
                        if(_loc17_)
                        {
                           if(§§pop())
                           {
                              continue loop4;
                           }
                           loop23:
                           while(true)
                           {
                              while(true)
                              {
                                 §§push(_loc2_.SynchronizeShapes());
                                 if(!(_loc18_ && Boolean(_loc3_)))
                                 {
                                    var _temp_38:* = §§pop();
                                    §§push(_temp_38);
                                    §§push(_temp_38);
                                    if(_loc18_)
                                    {
                                       break;
                                    }
                                    _loc14_ = §§pop();
                                    if(!(_loc17_ || Boolean(_loc2_)))
                                    {
                                       break loop23;
                                    }
                                 }
                                 §§push(false);
                                 if(_loc17_ || Boolean(this))
                                 {
                                    var _temp_41:* = §§pop() == §§pop();
                                    §§push(_temp_41);
                                    §§push(_temp_41);
                                 }
                                 break;
                              }
                              if(§§pop())
                              {
                                 if(_loc17_)
                                 {
                                    break;
                                 }
                              }
                              break loop22;
                           }
                        }
                        break loop23;
                     }
                     addr0581:
                     if(§§pop())
                     {
                        addr0589:
                        this.m_boundaryListener.Violation(_loc2_);
                        if(_loc18_)
                        {
                           §§goto(addr05b6);
                        }
                     }
                  }
                  _loc2_ = _loc2_.m_next;
               }
               break;
            }
            §§push(this.m_boundaryListener);
            if(_loc17_ || Boolean(_loc2_))
            {
               §§goto(addr0581);
               §§push(§§pop() != null);
            }
            §§goto(addr0589);
         }
         this.m_broadPhase.Commit();
         addr05b6:
      }
      
      public function SolveTOI(param1:b2TimeStep) : void
      {
         var _temp_1:* = true;
         var _loc24_:Boolean = false;
         var _loc25_:Boolean = _temp_1;
         var _loc2_:b2Body = null;
         var _loc3_:b2Shape = null;
         var _loc4_:b2Shape = null;
         var _loc5_:b2Body = null;
         var _loc6_:b2Body = null;
         var _loc7_:b2ContactEdge = null;
         var _loc11_:b2Contact = null;
         var _loc12_:b2Contact = null;
         var _loc13_:* = NaN;
         var _loc14_:b2Body = null;
         var _loc15_:* = 0;
         var _loc16_:b2TimeStep = null;
         var _loc17_:* = 0;
         var _loc18_:* = NaN;
         var _loc19_:* = NaN;
         var _loc20_:b2Body = null;
         var _loc21_:* = false;
         var _loc8_:b2Island = new b2Island(this.m_bodyCount,b2Settings.b2_maxTOIContactsPerIsland,0,this.m_stackAllocator,this.m_contactListener);
         §§push(this.m_bodyCount);
         if(_loc25_)
         {
            §§push(int(§§pop()));
         }
         var _loc9_:* = §§pop();
         var _loc10_:Array = new Array(_loc9_);
         _loc2_ = this.m_bodyList;
         while(_loc2_)
         {
            _loc2_.m_flags &= ~b2Body.e_islandFlag;
            if(_loc25_)
            {
               _loc2_.m_sweep.t0 = 0;
               if(_loc24_ && Boolean(this))
               {
                  break;
               }
            }
            _loc2_ = _loc2_.m_next;
         }
         _loc11_ = this.m_contactList;
         if(!_loc24_)
         {
            while(_loc11_)
            {
               §§push(_loc11_);
               §§push(_loc11_.m_flags);
               §§push(b2Contact.e_toiFlag | b2Contact.e_islandFlag);
               if(!_loc24_)
               {
                  §§push(~§§pop());
               }
               §§pop().m_flags = §§pop() & §§pop();
               if(_loc24_)
               {
                  break;
               }
               _loc11_ = _loc11_.m_next;
            }
         }
         loop2:
         while(true)
         {
            _loc12_ = null;
            if(!(_loc24_ && Boolean(param1)))
            {
               _loc13_ = 1;
            }
            _loc11_ = this.m_contactList;
            loop3:
            for(; _loc11_; _loc11_ = _loc11_.m_next)
            {
               loop9:
               while(true)
               {
                  loop10:
                  while(true)
                  {
                     loop24:
                     while(true)
                     {
                        while(true)
                        {
                           §§push(_loc11_.m_flags);
                           if(!_loc24_)
                           {
                              §§push(b2Contact.e_slowFlag);
                              if(!(_loc25_ || Boolean(this)))
                              {
                                 break;
                              }
                              §§push(§§pop() & (§§pop() | b2Contact.e_nonSolidFlag));
                              if(_loc24_)
                              {
                                 break loop24;
                              }
                              if(§§pop())
                              {
                                 if(!_loc24_)
                                 {
                                    continue loop3;
                                 }
                                 §§goto(addr04ec);
                              }
                              else
                              {
                                 §§push(1);
                                 if(!_loc25_)
                                 {
                                    break loop10;
                                 }
                                 §§push(Number(§§pop()));
                                 if(!_loc25_)
                                 {
                                    break loop9;
                                 }
                                 _loc18_ = §§pop();
                                 §§push(_loc11_.m_flags);
                              }
                           }
                           §§push(b2Contact.e_toiFlag);
                           break;
                        }
                        §§push(§§pop() & §§pop());
                        if(_loc25_)
                        {
                           break loop10;
                        }
                        break;
                     }
                     §§goto(addr04ee);
                  }
                  if(§§pop())
                  {
                     loop25:
                     while(true)
                     {
                        loop26:
                        while(true)
                        {
                           if(_loc25_)
                           {
                              §§push(_loc11_.m_toi);
                              if(!_loc24_)
                              {
                                 §§push(Number(§§pop()));
                                 if(!(_loc24_ && Boolean(this)))
                                 {
                                    _loc18_ = §§pop();
                                    loop27:
                                    while(true)
                                    {
                                       while(true)
                                       {
                                          §§push(Number.MIN_VALUE < _loc18_);
                                          if(!_loc24_)
                                          {
                                             var _temp_41:* = §§pop();
                                             §§push(_temp_41);
                                             §§push(_temp_41);
                                             if(!(_loc25_ || Boolean(_loc3_)))
                                             {
                                                break;
                                             }
                                             if(!§§pop())
                                             {
                                                break loop26;
                                             }
                                             if(_loc24_ && Boolean(_loc2_))
                                             {
                                                break loop27;
                                             }
                                          }
                                          §§pop();
                                          if(!_loc25_)
                                          {
                                             break loop3;
                                          }
                                       }
                                       if(§§pop())
                                       {
                                          break loop25;
                                       }
                                       if(_loc24_ && Boolean(this))
                                       {
                                          break loop25;
                                       }
                                       §§goto(addr04dd);
                                    }
                                    var _temp_40:* = §§pop();
                                    §§push(_temp_40);
                                    §§push(_temp_40);
                                    break loop28;
                                 }
                              }
                              break loop9;
                           }
                           §§push(_loc18_);
                           if(_loc25_)
                           {
                              break loop9;
                           }
                           §§goto(addr04f7);
                        }
                        §§goto(addr047d);
                     }
                     §§goto(addr04fa);
                  }
                  else
                  {
                     §§push(_loc11_.m_shape1);
                     if(_loc25_)
                     {
                        _loc3_ = §§pop();
                        _loc4_ = _loc11_.m_shape2;
                        _loc5_ = _loc3_.m_body;
                        _loc6_ = _loc4_.m_body;
                        loop29:
                        while(true)
                        {
                           loop30:
                           while(true)
                           {
                              while(true)
                              {
                                 loop33:
                                 while(true)
                                 {
                                    loop37:
                                    while(true)
                                    {
                                       loop39:
                                       while(true)
                                       {
                                          loop41:
                                          while(true)
                                          {
                                             loop42:
                                             while(true)
                                             {
                                                loop43:
                                                while(true)
                                                {
                                                   loop44:
                                                   while(true)
                                                   {
                                                      if(_loc25_)
                                                      {
                                                         loop45:
                                                         while(true)
                                                         {
                                                            loop46:
                                                            while(true)
                                                            {
                                                               while(true)
                                                               {
                                                                  §§push(_loc5_.IsStatic());
                                                                  if(_loc25_ || Boolean(_loc2_))
                                                                  {
                                                                     var _temp_61:* = §§pop();
                                                                     §§push(_temp_61);
                                                                     §§push(_temp_61);
                                                                     if(_loc25_ || Boolean(_loc2_))
                                                                     {
                                                                        if(!§§pop())
                                                                        {
                                                                           if(_loc24_)
                                                                           {
                                                                              break;
                                                                           }
                                                                           §§pop();
                                                                           §§push(_loc5_.IsSleeping());
                                                                           if(!_loc25_)
                                                                           {
                                                                              break loop42;
                                                                           }
                                                                           §§push(Boolean(§§pop()));
                                                                        }
                                                                        var _temp_63:* = §§pop();
                                                                        §§push(_temp_63);
                                                                        §§push(_temp_63);
                                                                        if(!_loc25_)
                                                                        {
                                                                           break loop46;
                                                                        }
                                                                     }
                                                                     if(!§§pop())
                                                                     {
                                                                        break loop45;
                                                                     }
                                                                  }
                                                                  §§pop();
                                                                  §§push(_loc6_.IsStatic());
                                                                  if(!_loc24_)
                                                                  {
                                                                     break;
                                                                  }
                                                                  break loop39;
                                                               }
                                                               var _temp_64:* = Boolean(§§pop());
                                                               §§push(_temp_64);
                                                               §§push(_temp_64);
                                                               if(_loc25_ || Boolean(param1))
                                                               {
                                                                  break;
                                                               }
                                                               break loop41;
                                                            }
                                                            if(!§§pop())
                                                            {
                                                               if(_loc25_ || Boolean(_loc3_))
                                                               {
                                                                  §§pop();
                                                                  §§push(_loc6_.IsSleeping());
                                                                  break;
                                                               }
                                                               break loop39;
                                                            }
                                                            break;
                                                         }
                                                         if(§§pop())
                                                         {
                                                            if(!(_loc25_ || Boolean(param1)))
                                                            {
                                                               break loop37;
                                                            }
                                                            continue loop3;
                                                         }
                                                         §§push(_loc5_.m_sweep.t0);
                                                         if(!_loc25_)
                                                         {
                                                            break loop33;
                                                         }
                                                         while(true)
                                                         {
                                                            §§push(Number(§§pop()));
                                                            if(!_loc24_)
                                                            {
                                                               _loc19_ = §§pop();
                                                               if(_loc24_ && Boolean(_loc2_))
                                                               {
                                                                  continue loop35;
                                                               }
                                                               §§push(_loc5_.m_sweep);
                                                               if(_loc24_)
                                                               {
                                                                  break;
                                                               }
                                                               §§push(§§pop().t0);
                                                               if(!_loc25_)
                                                               {
                                                                  break loop44;
                                                               }
                                                            }
                                                            while(true)
                                                            {
                                                               §§push(_loc6_.m_sweep);
                                                               if(!(_loc24_ && Boolean(_loc3_)))
                                                               {
                                                                  if(§§pop() < §§pop().t0)
                                                                  {
                                                                     if(!_loc24_)
                                                                     {
                                                                        §§push(_loc6_.m_sweep);
                                                                        if(_loc25_ || Boolean(_loc2_))
                                                                        {
                                                                           §§push(§§pop().t0);
                                                                           if(_loc24_ && Boolean(_loc2_))
                                                                           {
                                                                              break loop44;
                                                                           }
                                                                           _loc19_ = Number(§§pop());
                                                                           if(_loc24_ && Boolean(param1))
                                                                           {
                                                                              break;
                                                                           }
                                                                           §§push(_loc5_.m_sweep);
                                                                        }
                                                                        §§push(_loc19_);
                                                                        if(_loc24_ && Boolean(_loc2_))
                                                                        {
                                                                           break loop43;
                                                                        }
                                                                        §§pop().Advance(§§pop());
                                                                     }
                                                                     break loop37;
                                                                  }
                                                                  §§push(_loc6_.m_sweep.t0);
                                                                  §§push(_loc5_.m_sweep);
                                                               }
                                                               if(§§pop() < §§pop().t0)
                                                               {
                                                                  break;
                                                               }
                                                               break loop37;
                                                            }
                                                            §§push(_loc5_.m_sweep);
                                                            break;
                                                         }
                                                         §§push(§§pop().t0);
                                                         if(!_loc25_)
                                                         {
                                                            break loop30;
                                                         }
                                                         §§push(Number(§§pop()));
                                                         if(!_loc25_)
                                                         {
                                                            break loop29;
                                                         }
                                                         _loc19_ = §§pop();
                                                      }
                                                      §§push(_loc6_.m_sweep);
                                                      §§push(_loc19_);
                                                      break loop43;
                                                   }
                                                   §§goto(addr03df);
                                                }
                                                §§pop().Advance(§§pop());
                                                break loop37;
                                             }
                                             §§goto(addr03b9);
                                          }
                                          if(!§§pop())
                                          {
                                             break loop42;
                                          }
                                          §§pop();
                                          if(!_loc24_)
                                          {
                                             continue loop35;
                                          }
                                          §§goto(addr041a);
                                       }
                                       var _temp_51:* = §§pop();
                                       §§push(_temp_51);
                                       §§push(_temp_51);
                                       break loop41;
                                    }
                                    §§push(b2TimeOfImpact.TimeOfImpact(_loc11_.m_shape1,_loc5_.m_sweep,_loc11_.m_shape2,_loc6_.m_sweep));
                                    if(_loc24_)
                                    {
                                       break;
                                    }
                                    while(true)
                                    {
                                       _loc18_ = Number(§§pop());
                                       §§push(_loc18_);
                                       §§push(0);
                                       if(!_loc24_)
                                       {
                                          §§push(§§pop() > §§pop());
                                          if(!_loc24_)
                                          {
                                             break loop39;
                                          }
                                          §§goto(addr03b9);
                                       }
                                       §§goto(addr03d0);
                                    }
                                    §§goto(addr041a);
                                 }
                                 while(true)
                                 {
                                    §§push(1);
                                    if(_loc25_ || Boolean(this))
                                    {
                                       addr03b9:
                                       if(§§pop() >= §§pop())
                                       {
                                          break loop35;
                                       }
                                       if(!_loc25_)
                                       {
                                          continue loop27;
                                       }
                                       §§push(1);
                                       if(_loc24_)
                                       {
                                          break loop34;
                                       }
                                       §§push((§§pop() - _loc18_) * _loc19_);
                                       if(_loc24_ && Boolean(this))
                                       {
                                          break loop29;
                                       }
                                       §§goto(addr03df);
                                    }
                                    §§goto(addr0404);
                                 }
                                 §§goto(addr040b);
                              }
                              while(true)
                              {
                                 while(true)
                                 {
                                    while(true)
                                    {
                                       §§push(_loc18_);
                                       if(!_loc24_)
                                       {
                                          break loop33;
                                       }
                                       addr03df:
                                       §§push(_loc18_);
                                       if(_loc25_ || Boolean(param1))
                                       {
                                          §§push(§§pop() + §§pop());
                                          break loop30;
                                       }
                                       §§goto(addr03f2);
                                    }
                                    §§goto(addr0404);
                                 }
                                 §§goto(addr0413);
                              }
                              §§goto(addr040a);
                           }
                           §§push(Number(§§pop()));
                           break;
                        }
                        var _temp_45:* = §§pop();
                        addr03f2:
                        while(true)
                        {
                           _loc18_ = §§pop();
                           §§push(_loc18_);
                           if(!(_loc24_ && Boolean(param1)))
                           {
                              addr0404:
                              if(§§pop() <= 1)
                              {
                                 break;
                              }
                              §§push(1);
                           }
                           addr040b:
                           _loc18_ = §§pop();
                           if(_loc25_)
                           {
                              break;
                           }
                           addr041a:
                           _loc11_.m_flags |= b2Contact.e_toiFlag;
                           continue loop27;
                        }
                        addr0413:
                        _loc11_.m_toi = _loc18_;
                        §§goto(addr041a);
                     }
                  }
                  §§goto(addr0507);
               }
               §§push(_loc13_);
               if(!_loc24_)
               {
                  §§push(§§pop() < §§pop());
                  if(!(_loc24_ && Boolean(_loc2_)))
                  {
                     addr047d:
                     if(§§pop())
                     {
                        if(_loc24_)
                        {
                           break loop2;
                        }
                        _loc12_ = _loc11_;
                        if(_loc25_)
                        {
                           §§push(_loc18_);
                           if(!(_loc24_ && Boolean(param1)))
                           {
                              §§push(Number(§§pop()));
                           }
                           _loc13_ = §§pop();
                        }
                     }
                     continue;
                  }
                  addr04dd:
                  addr04dd:
                  §§pop();
                  if(!(_loc25_ || Boolean(_loc3_)))
                  {
                     break loop2;
                  }
                  addr04f7:
                  addr04ee:
                  addr04ec:
                  §§push(1 - 100 * Number.MIN_VALUE);
                  §§push(_loc13_);
               }
               addr04fa:
               if(§§pop() < §§pop())
               {
                  break loop2;
               }
               addr0507:
               _loc3_ = _loc12_.m_shape1;
               _loc4_ = _loc12_.m_shape2;
               _loc5_ = _loc3_.m_body;
               _loc6_ = _loc4_.m_body;
               loop11:
               while(true)
               {
                  while(true)
                  {
                     if(!(_loc24_ && Boolean(this)))
                     {
                        _loc5_.Advance(_loc13_);
                        if(!_loc24_)
                        {
                           _loc6_.Advance(_loc13_);
                           if(!_loc25_)
                           {
                              break;
                           }
                        }
                        _loc12_.Update(this.m_contactListener);
                        if(!_loc25_)
                        {
                           break loop11;
                        }
                     }
                     _loc12_.m_flags &= ~b2Contact.e_toiFlag;
                     if(_loc25_ || Boolean(this))
                     {
                        break;
                     }
                     break loop11;
                  }
                  if(_loc12_.m_manifoldCount == 0)
                  {
                     break;
                  }
                  while(true)
                  {
                     _loc14_ = _loc5_;
                     if(_loc14_.IsStatic())
                     {
                        if(_loc24_ && Boolean(this))
                        {
                           break;
                        }
                        _loc14_ = _loc6_;
                     }
                     _loc8_.Clear();
                     if(_loc25_)
                     {
                        break;
                     }
                     addr05bc:
                     var _loc22_:Number;
                     _loc10_[_loc22_ = _loc15_++] = _loc14_;
                     if(_loc25_)
                     {
                        _loc14_.m_flags |= b2Body.e_islandFlag;
                        if(!_loc24_)
                        {
                           while(_loc15_ > 0)
                           {
                              _loc2_ = _loc10_[--_loc15_];
                              while(true)
                              {
                                 if(!(_loc24_ && Boolean(this)))
                                 {
                                    _loc8_.AddBody(_loc2_);
                                    if(_loc24_ && Boolean(_loc3_))
                                    {
                                       break;
                                    }
                                 }
                                 _loc2_.m_flags &= ~b2Body.e_sleepFlag;
                                 if(_loc24_)
                                 {
                                    break;
                                 }
                                 if(_loc2_.IsStatic())
                                 {
                                    break;
                                 }
                                 _loc7_ = _loc2_.m_contactList;
                                 loop5:
                                 for(; _loc7_; _loc7_ = _loc7_.next)
                                 {
                                    loop15:
                                    while(true)
                                    {
                                       while(true)
                                       {
                                          §§push(_loc8_.m_contactCount);
                                          if(!_loc24_)
                                          {
                                             §§push(_loc8_.m_contactCapacity);
                                             if(_loc24_ && Boolean(_loc3_))
                                             {
                                                break;
                                             }
                                             if(§§pop() == §§pop())
                                             {
                                                continue loop5;
                                             }
                                             §§push(_loc7_.contact);
                                             if(_loc24_ && Boolean(_loc3_))
                                             {
                                                break loop15;
                                             }
                                             §§push(§§pop().m_flags);
                                             §§push(b2Contact.e_islandFlag | b2Contact.e_slowFlag);
                                             if(!_loc24_)
                                             {
                                                §§push(§§pop() | b2Contact.e_nonSolidFlag);
                                             }
                                             §§push(§§pop() & §§pop());
                                             if(!(_loc24_ && Boolean(_loc3_)))
                                             {
                                                if(§§pop())
                                                {
                                                   continue loop5;
                                                }
                                                §§push(_loc7_.contact);
                                                if(!(_loc25_ || Boolean(_loc2_)))
                                                {
                                                   break loop15;
                                                }
                                                §§push(§§pop().m_manifoldCount);
                                             }
                                          }
                                          §§push(0);
                                          break;
                                       }
                                       if(§§pop() != §§pop())
                                       {
                                          _loc8_.AddContact(_loc7_.contact);
                                          §§push(_loc7_.contact);
                                          break;
                                       }
                                       continue loop5;
                                    }
                                    §§pop().m_flags = _loc7_.contact.m_flags | b2Contact.e_islandFlag;
                                    if(_loc24_)
                                    {
                                       break;
                                    }
                                    _loc20_ = _loc7_.other;
                                    if(_loc20_.m_flags & b2Body.e_islandFlag)
                                    {
                                       if(!(_loc24_ && Boolean(_loc3_)))
                                       {
                                          continue;
                                       }
                                       addr073e:
                                       _loc20_.WakeUp();
                                       if(_loc24_)
                                       {
                                          continue;
                                       }
                                    }
                                    else if(_loc20_.IsStatic() == false)
                                    {
                                       if(_loc24_)
                                       {
                                          continue;
                                       }
                                       _loc20_.Advance(_loc13_);
                                       if(!_loc24_)
                                       {
                                          §§goto(addr073e);
                                       }
                                    }
                                    var _loc23_:Number;
                                    _loc10_[_loc23_ = _loc15_++] = _loc20_;
                                    if(!_loc24_)
                                    {
                                       _loc20_.m_flags |= b2Body.e_islandFlag;
                                    }
                                 }
                                 break;
                              }
                           }
                        }
                     }
                     _loc16_ = new b2TimeStep();
                     §§push(_loc16_);
                     §§push(1 - _loc13_);
                     if(!(_loc24_ && Boolean(_loc2_)))
                     {
                        §§push(§§pop() * param1.dt);
                     }
                     §§pop().dt = §§pop();
                     loop17:
                     while(true)
                     {
                        loop18:
                        while(true)
                        {
                           loop19:
                           while(true)
                           {
                              if(_loc25_ || Boolean(_loc3_))
                              {
                                 _loc16_.inv_dt = 1 / _loc16_.dt;
                                 if(!_loc25_)
                                 {
                                    break;
                                 }
                                 _loc16_.maxIterations = param1.maxIterations;
                                 _loc8_.SolveTOI(_loc16_);
                                 §§push(0);
                                 if(!_loc25_)
                                 {
                                    break loop18;
                                 }
                                 _loc17_ = §§pop();
                                 if(_loc24_)
                                 {
                                    break loop17;
                                 }
                              }
                              loop6:
                              while(true)
                              {
                                 §§push(_loc17_);
                                 if(!_loc25_)
                                 {
                                    break;
                                 }
                                 §§push(_loc8_.m_bodyCount);
                                 if(_loc25_ || Boolean(param1))
                                 {
                                    if(§§pop() >= §§pop())
                                    {
                                       if(!_loc24_)
                                       {
                                          break loop19;
                                       }
                                       addr0939:
                                    }
                                    else
                                    {
                                       §§push(_loc8_.m_bodies);
                                       if(!(_loc24_ && Boolean(param1)))
                                       {
                                          §§push(_loc17_);
                                          if(!(_loc24_ && Boolean(param1)))
                                          {
                                             _loc2_ = §§pop()[§§pop()];
                                             loop20:
                                             while(true)
                                             {
                                                loop21:
                                                while(true)
                                                {
                                                   if(!_loc24_)
                                                   {
                                                      _loc2_.m_flags &= ~b2Body.e_islandFlag;
                                                      if(!(_loc2_.m_flags & (b2Body.e_sleepFlag | b2Body.e_frozenFlag)))
                                                      {
                                                         if(!_loc2_.IsStatic())
                                                         {
                                                            §§push(_loc2_.SynchronizeShapes());
                                                            if(!_loc24_)
                                                            {
                                                               var _temp_34:* = Boolean(§§pop());
                                                               while(true)
                                                               {
                                                                  §§push(_temp_34);
                                                                  §§push(_temp_34);
                                                                  if(!_loc24_)
                                                                  {
                                                                     _loc21_ = §§pop();
                                                                     §§push(false);
                                                                     if(_loc25_)
                                                                     {
                                                                        §§push(§§pop() == §§pop());
                                                                        if(_loc24_ && Boolean(param1))
                                                                        {
                                                                           break;
                                                                        }
                                                                        var _temp_36:* = §§pop();
                                                                        §§push(_temp_36);
                                                                        §§push(_temp_36);
                                                                     }
                                                                  }
                                                                  if(§§pop())
                                                                  {
                                                                     §§pop();
                                                                     §§push(this.m_boundaryListener);
                                                                     if(_loc24_ && Boolean(_loc3_))
                                                                     {
                                                                        break loop21;
                                                                     }
                                                                     §§push(§§pop() == null);
                                                                     if(_loc25_ || Boolean(_loc2_))
                                                                     {
                                                                        break;
                                                                     }
                                                                  }
                                                               }
                                                            }
                                                            if(§§pop())
                                                            {
                                                               addr08aa:
                                                               §§push(this.m_boundaryListener);
                                                               break;
                                                            }
                                                            break loop20;
                                                         }
                                                      }
                                                      §§goto(addr0908);
                                                   }
                                                   §§goto(addr08aa);
                                                }
                                                §§pop().Violation(_loc2_);
                                                if(!_loc24_)
                                                {
                                                   break;
                                                }
                                                continue loop6;
                                             }
                                             _loc7_ = _loc2_.m_contactList;
                                             loop22:
                                             while(true)
                                             {
                                                if(_loc25_ || Boolean(param1))
                                                {
                                                   while(true)
                                                   {
                                                      if(!_loc7_)
                                                      {
                                                         break loop22;
                                                      }
                                                      _loc7_.contact.m_flags &= ~b2Contact.e_toiFlag;
                                                      if(!(_loc25_ || Boolean(this)))
                                                      {
                                                         break loop22;
                                                      }
                                                   }
                                                   break loop2;
                                                   addr0902:
                                                }
                                                _loc7_ = _loc7_.next;
                                                §§goto(addr0902);
                                             }
                                             addr0908:
                                             _loc17_++;
                                             continue;
                                          }
                                          §§goto(addr0945);
                                       }
                                       §§goto(addr0943);
                                    }
                                    §§goto(addr0982);
                                 }
                                 §§goto(addr0989);
                              }
                              addr0937:
                              _loc17_ = §§pop();
                              §§goto(addr0939);
                           }
                           §§push(0);
                           if(!_loc25_)
                           {
                              break;
                           }
                           §§goto(addr0937);
                        }
                        addr0984:
                        if(§§pop() >= _loc8_.m_contactCount)
                        {
                           break;
                        }
                        addr0945:
                        _loc11_ = _loc8_.m_contacts[_loc17_];
                        addr0943:
                        §§push(_loc11_);
                        §§push(_loc11_.m_flags);
                        §§push(b2Contact.e_toiFlag | b2Contact.e_islandFlag);
                        if(_loc25_ || Boolean(this))
                        {
                           §§push(~§§pop());
                        }
                        §§pop().m_flags = §§pop() & §§pop();
                        if(!_loc24_)
                        {
                           _loc17_++;
                        }
                        while(true)
                        {
                           §§goto(addr0984);
                        }
                        break loop2;
                        addr0982:
                        addr0989:
                     }
                     this.m_broadPhase.Commit();
                     continue loop2;
                  }
                  _loc15_ = 0;
                  §§goto(addr05bc);
               }
               continue loop2;
            }
            §§push(_loc12_ == null);
            if(_loc25_)
            {
               break loop27;
            }
            §§goto(addr04dd);
         }
      }
      
      public function DrawJoint(param1:b2Joint) : void
      {
         var _temp_1:* = true;
         var _loc15_:Boolean = false;
         var _loc16_:Boolean = _temp_1;
         var _loc11_:b2PulleyJoint = null;
         var _loc12_:b2Vec2 = null;
         var _loc13_:b2Vec2 = null;
         var _loc2_:b2Body = param1.m_body1;
         var _loc3_:b2Body = param1.m_body2;
         var _loc4_:b2XForm = _loc2_.m_xf;
         var _loc5_:b2XForm = _loc3_.m_xf;
         var _loc6_:b2Vec2 = _loc4_.position;
         var _loc7_:b2Vec2 = _loc5_.position;
         var _loc8_:b2Vec2 = param1.GetAnchor1();
         var _loc9_:b2Vec2 = param1.GetAnchor2();
         var _loc10_:b2Color = s_jointColor;
         §§push(param1.m_type);
         if(!_loc15_)
         {
            var _loc14_:* = §§pop();
            loop0:
            while(true)
            {
               while(true)
               {
                  if(!_loc15_)
                  {
                     §§push(b2Joint.e_distanceJoint);
                     if(!_loc16_)
                     {
                        break;
                     }
                     while(true)
                     {
                        §§push(_loc14_);
                        if(!(_loc15_ && Boolean(param1)))
                        {
                           if(§§pop() !== §§pop())
                           {
                              §§push(b2Joint.e_pulleyJoint);
                              §§push(_loc14_);
                              if(!(_loc15_ && Boolean(this)))
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(!_loc15_)
                                    {
                                       addr01c7:
                                       §§push(1);
                                       if(_loc16_ || Boolean(_loc3_))
                                       {
                                       }
                                       break loop0;
                                    }
                                    break;
                                 }
                                 §§push(b2Joint.e_mouseJoint);
                                 §§push(_loc14_);
                              }
                              addr01ef:
                              if(§§pop() === §§pop())
                              {
                                 break;
                              }
                              §§push(3);
                              break loop0;
                           }
                           if(!_loc15_)
                           {
                              §§push(0);
                              break loop0;
                           }
                           §§goto(addr01c7);
                        }
                        §§goto(addr01ef);
                     }
                  }
                  §§push(2);
                  break;
               }
               break;
            }
         }
         switch(§§pop())
         {
            case 0:
               this.m_debugDraw.DrawSegment(_loc8_,_loc9_,_loc10_);
               if(_loc15_)
               {
               }
               break;
            case 1:
               _loc11_ = param1 as b2PulleyJoint;
               _loc12_ = _loc11_.GetGroundAnchor1();
               _loc13_ = _loc11_.GetGroundAnchor2();
               if(_loc16_ || Boolean(_loc2_))
               {
                  this.m_debugDraw.DrawSegment(_loc12_,_loc8_,_loc10_);
                  §§push(this.m_debugDraw);
                  if(!_loc15_)
                  {
                     §§pop().DrawSegment(_loc13_,_loc9_,_loc10_);
                     this.m_debugDraw.DrawSegment(_loc12_,_loc13_,_loc10_);
                     break;
                  }
                  addr015d:
                  §§pop().DrawSegment(_loc7_,_loc9_,_loc10_);
               }
               else
               {
                  addr0150:
                  if(_loc3_ != this.m_groundBody)
                  {
                     addr0159:
                     §§goto(addr015d);
                     §§push(this.m_debugDraw);
                  }
               }
               break;
            case 2:
               this.m_debugDraw.DrawSegment(_loc8_,_loc9_,_loc10_);
               break;
            default:
               loop4:
               while(true)
               {
                  while(true)
                  {
                     if(_loc2_ != this.m_groundBody)
                     {
                        §§push(this.m_debugDraw);
                        if(_loc15_)
                        {
                           break;
                        }
                        §§pop().DrawSegment(_loc6_,_loc8_,_loc10_);
                        if(_loc15_)
                        {
                           break loop4;
                        }
                     }
                     §§push(this.m_debugDraw);
                     if(_loc15_)
                     {
                        break;
                     }
                     §§pop().DrawSegment(_loc8_,_loc9_,_loc10_);
                     if(_loc16_ || Boolean(_loc3_))
                     {
                        break loop4;
                     }
                     §§goto(addr0159);
                  }
                  §§goto(addr015d);
               }
               §§goto(addr0150);
         }
      }
      
      public function DrawShape(param1:b2Shape, param2:b2XForm, param3:b2Color, param4:Boolean) : void
      {
         §§push(false);
         var _loc17_:Boolean = true;
         var _loc18_:* = §§pop();
         var _loc6_:b2CircleShape = null;
         var _loc7_:b2Vec2 = null;
         var _loc8_:* = NaN;
         var _loc9_:b2Vec2 = null;
         var _loc10_:* = 0;
         var _loc11_:b2PolygonShape = null;
         var _loc12_:* = 0;
         var _loc13_:Array = null;
         var _loc14_:Array = null;
         var _loc15_:Array = null;
         var _loc5_:b2Color = s_coreColor;
         §§push(param1.m_type);
         if(!(_loc18_ && Boolean(param3)))
         {
            var _loc16_:* = §§pop();
            loop2:
            while(true)
            {
               if(_loc17_)
               {
                  §§push(b2Shape.e_circleShape);
                  if(_loc17_)
                  {
                     while(true)
                     {
                        §§push(_loc16_);
                        if(!(_loc18_ && Boolean(param3)))
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc17_ || Boolean(param1))
                              {
                                 addr0242:
                                 §§push(0);
                                 if(_loc18_)
                                 {
                                 }
                                 break loop2;
                              }
                              break;
                           }
                           §§push(b2Shape.e_polygonShape);
                           if(_loc18_)
                           {
                              break loop2;
                           }
                           §§push(_loc16_);
                        }
                        if(§§pop() === §§pop())
                        {
                           break;
                        }
                        §§push(2);
                        break loop2;
                     }
                     §§push(1);
                     if(_loc17_)
                     {
                     }
                  }
                  break;
               }
               §§goto(addr0242);
            }
         }
         loop4:
         switch(§§pop())
         {
            case 0:
               _loc6_ = param1 as b2CircleShape;
               _loc7_ = b2Math.b2MulX(param2,_loc6_.m_localPosition);
               if(!(_loc18_ && Boolean(param1)))
               {
                  §§push(_loc6_.m_radius);
                  if(!(_loc18_ && Boolean(param2)))
                  {
                     §§push(Number(§§pop()));
                  }
                  _loc8_ = §§pop();
               }
               _loc9_ = param2.R.col1;
               loop5:
               while(true)
               {
                  while(true)
                  {
                     if(!_loc18_)
                     {
                        §§push(this.m_debugDraw);
                        if(!(_loc17_ || Boolean(param3)))
                        {
                           break;
                        }
                        §§pop().DrawSolidCircle(_loc7_,_loc8_,_loc9_,param3);
                        if(_loc18_ && Boolean(param3))
                        {
                           break loop5;
                        }
                     }
                     if(param4)
                     {
                        if(_loc17_ || Boolean(param3))
                        {
                           break loop5;
                        }
                     }
                     addr00f5:
                     break loop4;
                  }
                  §§push(_loc7_);
                  §§push(_loc8_);
                  if(_loc17_)
                  {
                     §§push(§§pop() - b2Settings.b2_toiSlop);
                  }
                  §§pop().DrawCircle(§§pop(),§§pop(),_loc5_);
                  §§goto(addr00f5);
               }
               §§push(this.m_debugDraw);
               break loop6;
            case 1:
               _loc11_ = param1 as b2PolygonShape;
               §§push(_loc11_.GetVertexCount());
               if(_loc17_)
               {
                  §§push(int(§§pop()));
               }
               _loc12_ = §§pop();
               _loc13_ = _loc11_.GetVertices();
               _loc14_ = new Array(b2Settings.b2_maxPolygonVertices);
               §§push(0);
               if(!_loc18_)
               {
                  _loc10_ = §§pop();
                  while(true)
                  {
                  }
                  addr0167:
                  this.m_debugDraw.DrawSolidPolygon(_loc14_,_loc12_,param3);
                  while(true)
                  {
                     if(_loc17_)
                     {
                        if(!param4)
                        {
                           break;
                        }
                     }
                     _loc15_ = _loc11_.GetCoreVertices();
                     if(_loc18_ && Boolean(this))
                     {
                        break;
                     }
                     §§push(0);
                     if(_loc17_)
                     {
                        _loc10_ = §§pop();
                        if(!(_loc17_ || Boolean(param1)))
                        {
                           break;
                        }
                        while(true)
                        {
                        }
                        addr01de:
                        if(_loc17_)
                        {
                           this.m_debugDraw.DrawPolygon(_loc14_,_loc12_,_loc5_);
                        }
                        break;
                        addr01d6:
                     }
                     if(§§pop() < _loc12_)
                     {
                        _loc14_[_loc10_] = b2Math.b2MulX(param2,_loc15_[_loc10_]);
                        if(_loc18_)
                        {
                           break;
                        }
                        _loc10_++;
                        if(!_loc17_)
                        {
                           break;
                        }
                        §§goto(addr01d6);
                     }
                     §§goto(addr01de);
                  }
                  break;
                  addr015f:
               }
               if(§§pop() < _loc12_)
               {
                  _loc14_[_loc10_] = b2Math.b2MulX(param2,_loc13_[_loc10_]);
                  if(_loc17_)
                  {
                     _loc10_++;
                     §§goto(addr015f);
                  }
               }
               §§goto(addr0167);
         }
      }
      
      public function DrawDebugData() : void
      {
         var _temp_1:* = true;
         var _loc29_:Boolean = false;
         var _loc30_:Boolean = _temp_1;
         var _loc2_:* = 0;
         var _loc3_:b2Body = null;
         var _loc4_:b2Shape = null;
         var _loc5_:b2Joint = null;
         var _loc6_:b2BroadPhase = null;
         var _loc11_:b2XForm = null;
         var _loc15_:Boolean = false;
         var _loc16_:* = 0;
         var _loc17_:b2Pair = null;
         var _loc18_:b2Proxy = null;
         var _loc19_:b2Proxy = null;
         var _loc20_:b2Vec2 = null;
         var _loc21_:b2Vec2 = null;
         var _loc22_:b2Proxy = null;
         var _loc23_:b2PolygonShape = null;
         var _loc24_:b2OBB = null;
         var _loc25_:b2Vec2 = null;
         var _loc26_:b2Mat22 = null;
         var _loc27_:b2Vec2 = null;
         var _loc28_:* = NaN;
         while(true)
         {
            if(!(_loc29_ && Boolean(_loc2_)))
            {
               §§push(this.m_debugDraw);
               if(_loc30_ || Boolean(_loc1_))
               {
                  if(§§pop() == null)
                  {
                     if(_loc30_)
                     {
                        return;
                     }
                  }
                  §§push(this.m_debugDraw);
                  if(_loc29_ && Boolean(_loc3_))
                  {
                     break;
                  }
               }
               §§pop().m_sprite.graphics.clear();
            }
            §§push(this.m_debugDraw);
            break;
         }
         §§push(§§pop().GetFlags());
         if(!_loc29_)
         {
            §§push(uint(§§pop()));
         }
         var _loc1_:* = §§pop();
         var _loc7_:b2Vec2 = new b2Vec2();
         var _loc8_:b2Vec2 = new b2Vec2();
         var _loc9_:b2Vec2 = new b2Vec2();
         var _loc10_:b2Color = new b2Color(0,0,0);
         var _loc12_:b2AABB = new b2AABB();
         var _loc13_:b2AABB = new b2AABB();
         var _loc14_:Array = [new b2Vec2(),new b2Vec2(),new b2Vec2(),new b2Vec2()];
         loop11:
         while(true)
         {
            while(true)
            {
               loop13:
               while(true)
               {
                  loop30:
                  while(true)
                  {
                     while(true)
                     {
                        if(!(_loc29_ && Boolean(this)))
                        {
                           §§push(_loc1_);
                           if(!_loc30_)
                           {
                              break;
                           }
                           §§push(b2DebugDraw.e_shapeBit);
                           if(_loc29_ && Boolean(this))
                           {
                              break loop30;
                           }
                           §§push(§§pop() & §§pop());
                           if(!_loc30_)
                           {
                              break loop13;
                           }
                           if(!§§pop())
                           {
                              continue loop27;
                           }
                           if(_loc29_)
                           {
                              break loop11;
                           }
                        }
                        §§push(_loc1_);
                        break;
                     }
                     §§push(b2DebugDraw.e_coreShapeBit);
                     break;
                  }
                  §§push(§§pop() & §§pop());
                  break;
               }
               _loc15_ = §§pop() == b2DebugDraw.e_coreShapeBit;
               break loop11;
            }
            while(true)
            {
               loop15:
               while(true)
               {
                  loop22:
                  while(true)
                  {
                     loop25:
                     while(true)
                     {
                        loop26:
                        while(true)
                        {
                           loop27:
                           while(true)
                           {
                              while(true)
                              {
                                 §§push(_loc1_);
                                 if(!_loc29_)
                                 {
                                    §§push(b2DebugDraw.e_jointBit);
                                    if(_loc30_ || Boolean(_loc2_))
                                    {
                                       §§push(§§pop() & §§pop());
                                       if(!(_loc30_ || Boolean(this)))
                                       {
                                          break loop22;
                                       }
                                       if(§§pop())
                                       {
                                          if(!(_loc30_ || Boolean(_loc1_)))
                                          {
                                             break loop15;
                                          }
                                          _loc5_ = this.m_jointList;
                                          if(!_loc29_)
                                          {
                                             while(_loc5_)
                                             {
                                                this.DrawJoint(_loc5_);
                                                if(!(_loc30_ || Boolean(_loc2_)))
                                                {
                                                   break;
                                                }
                                                _loc5_ = _loc5_.m_next;
                                             }
                                          }
                                       }
                                       §§push(_loc1_);
                                       if(_loc29_)
                                       {
                                          continue loop18;
                                       }
                                    }
                                    else
                                    {
                                       §§goto(addr07d2);
                                    }
                                 }
                                 §§push(b2DebugDraw.e_pairBit);
                                 if(_loc29_ && Boolean(_loc3_))
                                 {
                                    break loop25;
                                 }
                                 §§push(§§pop() & §§pop());
                                 if(_loc29_)
                                 {
                                    break loop26;
                                 }
                                 if(§§pop())
                                 {
                                    if(!_loc30_)
                                    {
                                       break loop18;
                                    }
                                    §§push(this.m_broadPhase);
                                    if(_loc29_)
                                    {
                                       break;
                                    }
                                    _loc6_ = §§pop();
                                    _loc7_.Set(1 / _loc6_.m_quantizationFactor.x,1 / _loc6_.m_quantizationFactor.y);
                                    if(!(_loc29_ && Boolean(this)))
                                    {
                                       _loc10_.Set(0.9,0.9,0.3);
                                       §§push(0);
                                       if(_loc30_ || Boolean(_loc3_))
                                       {
                                          _loc2_ = §§pop();
                                          if(_loc30_)
                                          {
                                          }
                                          while(true)
                                          {
                                             _loc2_++;
                                          }
                                          addr07b7:
                                          §§push(_loc1_);
                                          if(!(_loc30_ || Boolean(_loc2_)))
                                          {
                                             break loop27;
                                          }
                                          continue loop18;
                                          addr07ad:
                                       }
                                       if(§§pop() < b2Pair.b2_tableCapacity)
                                       {
                                          §§push(_loc6_.m_pairManager);
                                          if(_loc30_ || Boolean(_loc1_))
                                          {
                                             while(true)
                                             {
                                                §§push(§§pop().m_hashTable);
                                                if(_loc30_)
                                                {
                                                   §§push(uint(§§pop()[_loc2_]));
                                                   if(!_loc29_)
                                                   {
                                                      _loc16_ = §§pop();
                                                      while(true)
                                                      {
                                                      }
                                                      break;
                                                      addr07a0:
                                                   }
                                                   if(§§pop() == b2Pair.b2_nullPair)
                                                   {
                                                      _loc2_++;
                                                      §§goto(addr07ad);
                                                   }
                                                   addr0370:
                                                   §§push(_loc6_.m_pairManager.m_pairs);
                                                }
                                                _loc17_ = §§pop()[_loc16_];
                                                _loc18_ = _loc6_.m_proxyPool[_loc17_.proxyId1];
                                                _loc19_ = _loc6_.m_proxyPool[_loc17_.proxyId2];
                                                if(!_loc29_)
                                                {
                                                   §§push(_loc12_.lowerBound);
                                                   if(_loc30_)
                                                   {
                                                      §§push(_loc6_.m_worldAABB);
                                                      if(_loc30_)
                                                      {
                                                         §§push(§§pop().lowerBound);
                                                         if(!_loc29_)
                                                         {
                                                            §§push(§§pop().x);
                                                            §§push(_loc7_.x);
                                                            if(_loc30_ || Boolean(this))
                                                            {
                                                               §§push(_loc6_.m_bounds);
                                                               if(_loc30_)
                                                               {
                                                                  §§push(0);
                                                                  if(!_loc29_)
                                                                  {
                                                                     §§push(§§pop() + §§pop() * §§pop()[§§pop()][_loc18_.lowerBounds[0]].value);
                                                                     if(_loc30_)
                                                                     {
                                                                        §§pop().x = §§pop();
                                                                        if(_loc30_)
                                                                        {
                                                                           §§push(_loc12_.lowerBound);
                                                                           if(_loc30_ || Boolean(_loc2_))
                                                                           {
                                                                              §§push(_loc6_.m_worldAABB);
                                                                              if(_loc30_ || Boolean(_loc1_))
                                                                              {
                                                                                 §§push(§§pop().lowerBound);
                                                                                 if(_loc30_)
                                                                                 {
                                                                                    §§push(§§pop().y);
                                                                                    if(_loc30_)
                                                                                    {
                                                                                       addr043c:
                                                                                       §§push(_loc7_.y);
                                                                                       if(!_loc29_)
                                                                                       {
                                                                                          §§push(_loc6_.m_bounds);
                                                                                          if(_loc30_)
                                                                                          {
                                                                                             addr0451:
                                                                                             §§push(1);
                                                                                             if(!(_loc29_ && Boolean(_loc1_)))
                                                                                             {
                                                                                                addr0472:
                                                                                                §§push(§§pop() + §§pop() * §§pop()[§§pop()][_loc18_.lowerBounds[1]].value);
                                                                                                if(!(_loc29_ && Boolean(this)))
                                                                                                {
                                                                                                   §§pop().y = §§pop();
                                                                                                   if(!_loc29_)
                                                                                                   {
                                                                                                      §§push(_loc12_.upperBound);
                                                                                                      if(_loc30_)
                                                                                                      {
                                                                                                         §§push(_loc6_.m_worldAABB);
                                                                                                         if(!_loc29_)
                                                                                                         {
                                                                                                            §§push(§§pop().lowerBound);
                                                                                                            if(!(_loc29_ && Boolean(_loc1_)))
                                                                                                            {
                                                                                                               §§push(§§pop().x);
                                                                                                               if(!(_loc29_ && Boolean(this)))
                                                                                                               {
                                                                                                                  §§push(_loc7_.x);
                                                                                                                  if(_loc30_ || Boolean(_loc1_))
                                                                                                                  {
                                                                                                                     §§push(_loc6_.m_bounds);
                                                                                                                     if(_loc30_)
                                                                                                                     {
                                                                                                                        §§push(0);
                                                                                                                        if(!_loc29_)
                                                                                                                        {
                                                                                                                           §§push(§§pop() * §§pop()[§§pop()][_loc18_.upperBounds[0]].value);
                                                                                                                           if(_loc30_ || Boolean(this))
                                                                                                                           {
                                                                                                                              §§push(§§pop() + §§pop());
                                                                                                                              if(_loc30_)
                                                                                                                              {
                                                                                                                                 §§pop().x = §§pop();
                                                                                                                                 if(_loc30_ || Boolean(_loc3_))
                                                                                                                                 {
                                                                                                                                    addr051a:
                                                                                                                                    §§push(_loc12_.upperBound);
                                                                                                                                    if(_loc30_ || Boolean(_loc1_))
                                                                                                                                    {
                                                                                                                                       §§push(_loc6_.m_worldAABB);
                                                                                                                                       if(!_loc29_)
                                                                                                                                       {
                                                                                                                                          §§push(§§pop().lowerBound);
                                                                                                                                          if(!_loc29_)
                                                                                                                                          {
                                                                                                                                             §§push(§§pop().y);
                                                                                                                                             §§push(_loc7_.y);
                                                                                                                                             §§push(_loc6_.m_bounds);
                                                                                                                                             if(_loc30_)
                                                                                                                                             {
                                                                                                                                                addr0551:
                                                                                                                                                §§push(1);
                                                                                                                                                if(!(_loc29_ && Boolean(_loc3_)))
                                                                                                                                                {
                                                                                                                                                   §§push(§§pop() + §§pop() * §§pop()[§§pop()][_loc18_.upperBounds[1]].value);
                                                                                                                                                   if(!(_loc29_ && Boolean(_loc2_)))
                                                                                                                                                   {
                                                                                                                                                      §§pop().y = §§pop();
                                                                                                                                                      if(_loc30_)
                                                                                                                                                      {
                                                                                                                                                         §§push(_loc13_.lowerBound);
                                                                                                                                                         if(!_loc29_)
                                                                                                                                                         {
                                                                                                                                                            addr0593:
                                                                                                                                                            §§push(_loc6_.m_worldAABB);
                                                                                                                                                            if(_loc30_)
                                                                                                                                                            {
                                                                                                                                                               §§push(§§pop().lowerBound);
                                                                                                                                                               if(!_loc29_)
                                                                                                                                                               {
                                                                                                                                                                  addr05a6:
                                                                                                                                                                  §§push(§§pop().x);
                                                                                                                                                                  if(_loc30_)
                                                                                                                                                                  {
                                                                                                                                                                     §§push(_loc7_.x);
                                                                                                                                                                     §§push(_loc6_.m_bounds);
                                                                                                                                                                     if(_loc30_)
                                                                                                                                                                     {
                                                                                                                                                                        §§push(0);
                                                                                                                                                                        if(_loc30_)
                                                                                                                                                                        {
                                                                                                                                                                           addr05c5:
                                                                                                                                                                           §§push(§§pop() + §§pop() * §§pop()[§§pop()][_loc19_.lowerBounds[0]].value);
                                                                                                                                                                           if(!(_loc29_ && Boolean(_loc3_)))
                                                                                                                                                                           {
                                                                                                                                                                              addr05e5:
                                                                                                                                                                              §§pop().x = §§pop();
                                                                                                                                                                              addr05f2:
                                                                                                                                                                              addr05f0:
                                                                                                                                                                              addr05eb:
                                                                                                                                                                              §§push(_loc13_.lowerBound);
                                                                                                                                                                              §§push(_loc6_.m_worldAABB.lowerBound.y);
                                                                                                                                                                              if(_loc30_ || Boolean(_loc2_))
                                                                                                                                                                              {
                                                                                                                                                                                 addr0602:
                                                                                                                                                                                 addr060d:
                                                                                                                                                                                 addr060b:
                                                                                                                                                                                 addr061e:
                                                                                                                                                                                 §§push(§§pop() + _loc7_.y * _loc6_.m_bounds[1][_loc19_.lowerBounds[1]].value);
                                                                                                                                                                              }
                                                                                                                                                                              §§pop().y = §§pop();
                                                                                                                                                                              §§push(_loc13_.upperBound);
                                                                                                                                                                              if(!(_loc29_ && Boolean(_loc1_)))
                                                                                                                                                                              {
                                                                                                                                                                                 addr0634:
                                                                                                                                                                                 §§push(_loc6_.m_worldAABB);
                                                                                                                                                                                 if(_loc30_)
                                                                                                                                                                                 {
                                                                                                                                                                                    §§push(§§pop().lowerBound);
                                                                                                                                                                                    if(!_loc29_)
                                                                                                                                                                                    {
                                                                                                                                                                                       addr064d:
                                                                                                                                                                                       addr0647:
                                                                                                                                                                                       §§push(§§pop().x);
                                                                                                                                                                                       §§push(_loc7_.x);
                                                                                                                                                                                       §§push(_loc6_.m_bounds);
                                                                                                                                                                                       if(!(_loc29_ && Boolean(_loc2_)))
                                                                                                                                                                                       {
                                                                                                                                                                                          §§push(0);
                                                                                                                                                                                          if(_loc30_ || Boolean(_loc1_))
                                                                                                                                                                                          {
                                                                                                                                                                                             §§push(§§pop() + §§pop() * §§pop()[§§pop()][_loc19_.upperBounds[0]].value);
                                                                                                                                                                                             if(_loc30_ || Boolean(_loc2_))
                                                                                                                                                                                             {
                                                                                                                                                                                                §§pop().x = §§pop();
                                                                                                                                                                                                if(!_loc29_)
                                                                                                                                                                                                {
                                                                                                                                                                                                   addr06c3:
                                                                                                                                                                                                   _loc13_.upperBound.y = _loc6_.m_worldAABB.lowerBound.y + _loc7_.y * _loc6_.m_bounds[1][_loc19_.upperBounds[1]].value;
                                                                                                                                                                                                   addr06a6:
                                                                                                                                                                                                   addr06b1:
                                                                                                                                                                                                   addr06af:
                                                                                                                                                                                                   addr06a4:
                                                                                                                                                                                                   addr06a2:
                                                                                                                                                                                                   addr069d:
                                                                                                                                                                                                   addr06aa:
                                                                                                                                                                                                   if(_loc30_ || Boolean(this))
                                                                                                                                                                                                   {
                                                                                                                                                                                                      addr06d3:
                                                                                                                                                                                                      §§push(_loc8_);
                                                                                                                                                                                                      §§push(0.5);
                                                                                                                                                                                                      if(_loc30_)
                                                                                                                                                                                                      {
                                                                                                                                                                                                         §§push(_loc12_.lowerBound.x);
                                                                                                                                                                                                         if(_loc30_ || Boolean(this))
                                                                                                                                                                                                         {
                                                                                                                                                                                                            §§push(§§pop() + _loc12_.upperBound.x);
                                                                                                                                                                                                         }
                                                                                                                                                                                                         §§push(§§pop() * §§pop());
                                                                                                                                                                                                      }
                                                                                                                                                                                                      §§pop().x = §§pop();
                                                                                                                                                                                                      §§push(_loc8_);
                                                                                                                                                                                                      §§push(0.5);
                                                                                                                                                                                                      if(!(_loc29_ && Boolean(_loc1_)))
                                                                                                                                                                                                      {
                                                                                                                                                                                                         §§push(_loc12_.lowerBound.y);
                                                                                                                                                                                                         if(!_loc29_)
                                                                                                                                                                                                         {
                                                                                                                                                                                                            §§push(§§pop() + _loc12_.upperBound.y);
                                                                                                                                                                                                         }
                                                                                                                                                                                                         §§push(§§pop() * §§pop());
                                                                                                                                                                                                      }
                                                                                                                                                                                                      §§pop().y = §§pop();
                                                                                                                                                                                                      addr0732:
                                                                                                                                                                                                      §§push(_loc9_);
                                                                                                                                                                                                      §§push(0.5);
                                                                                                                                                                                                      if(!_loc29_)
                                                                                                                                                                                                      {
                                                                                                                                                                                                         §§push(_loc13_.lowerBound.x);
                                                                                                                                                                                                         if(_loc30_ || Boolean(_loc2_))
                                                                                                                                                                                                         {
                                                                                                                                                                                                            §§push(§§pop() + _loc13_.upperBound.x);
                                                                                                                                                                                                         }
                                                                                                                                                                                                         §§push(§§pop() * §§pop());
                                                                                                                                                                                                      }
                                                                                                                                                                                                      §§pop().x = §§pop();
                                                                                                                                                                                                   }
                                                                                                                                                                                                   §§push(_loc9_);
                                                                                                                                                                                                   §§push(0.5);
                                                                                                                                                                                                   if(_loc30_)
                                                                                                                                                                                                   {
                                                                                                                                                                                                      §§push(_loc13_.lowerBound.y);
                                                                                                                                                                                                      if(_loc30_)
                                                                                                                                                                                                      {
                                                                                                                                                                                                         §§push(§§pop() + _loc13_.upperBound.y);
                                                                                                                                                                                                      }
                                                                                                                                                                                                      §§push(§§pop() * §§pop());
                                                                                                                                                                                                   }
                                                                                                                                                                                                   §§pop().y = §§pop();
                                                                                                                                                                                                   addr077c:
                                                                                                                                                                                                   this.m_debugDraw.DrawSegment(_loc8_,_loc9_,_loc10_);
                                                                                                                                                                                                   §§push(_loc17_.next);
                                                                                                                                                                                                   if(_loc30_ || Boolean(_loc3_))
                                                                                                                                                                                                   {
                                                                                                                                                                                                      §§push(uint(§§pop()));
                                                                                                                                                                                                   }
                                                                                                                                                                                                   _loc16_ = §§pop();
                                                                                                                                                                                                   §§goto(addr07a0);
                                                                                                                                                                                                }
                                                                                                                                                                                                §§goto(addr06d3);
                                                                                                                                                                                             }
                                                                                                                                                                                             §§goto(addr06a6);
                                                                                                                                                                                          }
                                                                                                                                                                                          §§goto(addr06b1);
                                                                                                                                                                                       }
                                                                                                                                                                                       §§goto(addr06af);
                                                                                                                                                                                    }
                                                                                                                                                                                    §§goto(addr06a4);
                                                                                                                                                                                 }
                                                                                                                                                                                 §§goto(addr06a2);
                                                                                                                                                                              }
                                                                                                                                                                              §§goto(addr069d);
                                                                                                                                                                           }
                                                                                                                                                                           §§goto(addr0602);
                                                                                                                                                                        }
                                                                                                                                                                        §§goto(addr060d);
                                                                                                                                                                     }
                                                                                                                                                                     §§goto(addr060b);
                                                                                                                                                                  }
                                                                                                                                                                  §§goto(addr05e5);
                                                                                                                                                               }
                                                                                                                                                               §§goto(addr05f2);
                                                                                                                                                            }
                                                                                                                                                            §§goto(addr05f0);
                                                                                                                                                         }
                                                                                                                                                         §§goto(addr05eb);
                                                                                                                                                      }
                                                                                                                                                      §§goto(addr07a0);
                                                                                                                                                   }
                                                                                                                                                   §§goto(addr06c3);
                                                                                                                                                }
                                                                                                                                                §§goto(addr06b1);
                                                                                                                                             }
                                                                                                                                             §§goto(addr06af);
                                                                                                                                          }
                                                                                                                                          §§goto(addr06a4);
                                                                                                                                       }
                                                                                                                                       §§goto(addr06a2);
                                                                                                                                    }
                                                                                                                                    §§goto(addr069d);
                                                                                                                                 }
                                                                                                                                 §§goto(addr07a0);
                                                                                                                              }
                                                                                                                              §§goto(addr06c3);
                                                                                                                           }
                                                                                                                           §§goto(addr064d);
                                                                                                                        }
                                                                                                                        §§goto(addr06b1);
                                                                                                                     }
                                                                                                                     §§goto(addr0551);
                                                                                                                  }
                                                                                                                  §§goto(addr06aa);
                                                                                                               }
                                                                                                               §§goto(addr06a6);
                                                                                                            }
                                                                                                            §§goto(addr0647);
                                                                                                         }
                                                                                                         §§goto(addr06a2);
                                                                                                      }
                                                                                                      §§goto(addr0634);
                                                                                                   }
                                                                                                   §§goto(addr077c);
                                                                                                }
                                                                                                §§goto(addr0602);
                                                                                             }
                                                                                             §§goto(addr05c5);
                                                                                          }
                                                                                          §§goto(addr060b);
                                                                                       }
                                                                                       §§goto(addr0472);
                                                                                    }
                                                                                    §§goto(addr05e5);
                                                                                 }
                                                                                 §§goto(addr05a6);
                                                                              }
                                                                              §§goto(addr05f0);
                                                                           }
                                                                           §§goto(addr0593);
                                                                        }
                                                                        §§goto(addr0732);
                                                                     }
                                                                     §§goto(addr043c);
                                                                  }
                                                                  §§goto(addr060d);
                                                               }
                                                               §§goto(addr0451);
                                                            }
                                                            §§goto(addr061e);
                                                         }
                                                         §§goto(addr05f2);
                                                      }
                                                      §§goto(addr05f0);
                                                   }
                                                   §§goto(addr0593);
                                                }
                                                §§goto(addr051a);
                                             }
                                             §§goto(addr07b7);
                                          }
                                          §§goto(addr0370);
                                       }
                                       §§goto(addr07b7);
                                    }
                                    §§goto(addr07ad);
                                 }
                                 §§goto(addr07b7);
                              }
                              §§goto(addr07ef);
                           }
                           §§goto(addr0ab9);
                        }
                        §§goto(addr0acc);
                     }
                     §§goto(addr0ac5);
                  }
                  §§goto(addr0da6);
               }
               §§push(this.m_bodyList);
               if(!_loc29_)
               {
                  _loc3_ = §§pop();
                  if(!(_loc29_ && Boolean(_loc1_)))
                  {
                     loop6:
                     for(; _loc3_; _loc3_ = _loc3_.m_next)
                     {
                        _loc11_ = _loc3_.m_xf;
                        _loc4_ = _loc3_.GetShapeList();
                        if(_loc30_)
                        {
                           loop7:
                           while(true)
                           {
                              if(!_loc4_)
                              {
                                 continue loop6;
                              }
                              if(_loc4_.m_type != b2Shape.e_polygonShape)
                              {
                                 if(!(_loc30_ || Boolean(_loc3_)))
                                 {
                                    continue loop6;
                                 }
                              }
                              else
                              {
                                 _loc23_ = _loc4_ as b2PolygonShape;
                                 _loc24_ = _loc23_.GetOBB();
                                 _loc25_ = _loc24_.extents;
                                 _loc14_[0].Set(-_loc25_.x,-_loc25_.y);
                                 if(_loc30_ || Boolean(_loc2_))
                                 {
                                    _loc14_[1].Set(_loc25_.x,-_loc25_.y);
                                    loop23:
                                    while(true)
                                    {
                                       if(!(_loc29_ && Boolean(_loc1_)))
                                       {
                                          _loc14_[2].Set(_loc25_.x,_loc25_.y);
                                          _loc14_[3].Set(-_loc25_.x,_loc25_.y);
                                          if(!_loc29_)
                                          {
                                             §§push(0);
                                             if(_loc29_)
                                             {
                                                break;
                                             }
                                             _loc2_ = §§pop();
                                             if(!_loc30_)
                                             {
                                                continue loop7;
                                             }
                                          }
                                       }
                                       while(true)
                                       {
                                          §§push(_loc2_);
                                          break loop23;
                                       }
                                       break loop7;
                                       addr0d70:
                                    }
                                    if(§§pop() < 4)
                                    {
                                       _loc26_ = _loc24_.R;
                                       _loc27_ = _loc14_[_loc2_];
                                       if(_loc30_ || Boolean(_loc1_))
                                       {
                                          §§push(_loc24_.center.x);
                                          if(_loc30_)
                                          {
                                             §§push(_loc26_.col1.x);
                                             if(!(_loc29_ && Boolean(_loc2_)))
                                             {
                                                while(true)
                                                {
                                                   §§push(_loc27_.x);
                                                   if(_loc30_)
                                                   {
                                                      §§push(§§pop() * §§pop());
                                                      if(!_loc29_)
                                                      {
                                                         addr0c59:
                                                         addr0c40:
                                                         §§push(_loc26_.col2.x);
                                                         if(!(_loc29_ && Boolean(this)))
                                                         {
                                                            §§push(§§pop() * _loc27_.y);
                                                         }
                                                         §§push(§§pop() + §§pop());
                                                      }
                                                      §§push(§§pop() + §§pop());
                                                      if(!_loc29_)
                                                      {
                                                         addr0c61:
                                                         §§push(Number(§§pop()));
                                                      }
                                                      _loc28_ = §§pop();
                                                      if(!(_loc29_ && Boolean(_loc1_)))
                                                      {
                                                         _loc14_[_loc2_].y = _loc24_.center.y + (_loc26_.col1.y * _loc27_.x + _loc26_.col2.y * _loc27_.y);
                                                         if(_loc30_ || Boolean(_loc1_))
                                                         {
                                                            addr0ca7:
                                                            _loc14_[_loc2_].x = _loc28_;
                                                         }
                                                         _loc26_ = _loc11_.R;
                                                         if(_loc30_ || Boolean(_loc1_))
                                                         {
                                                            §§push(_loc11_.position.x);
                                                            if(_loc30_)
                                                            {
                                                               §§push(_loc26_.col1.x);
                                                               if(_loc30_)
                                                               {
                                                                  §§push(_loc27_.x);
                                                                  if(_loc30_ || Boolean(_loc3_))
                                                                  {
                                                                     addr0d1a:
                                                                     §§push(§§pop() * §§pop());
                                                                     if(_loc30_ || Boolean(_loc3_))
                                                                     {
                                                                        §§push(_loc26_.col2.x);
                                                                        if(!(_loc29_ && Boolean(_loc3_)))
                                                                        {
                                                                           addr0d14:
                                                                           §§push(§§pop() * _loc27_.y);
                                                                        }
                                                                        §§push(§§pop() + §§pop());
                                                                     }
                                                                     §§push(§§pop() + §§pop());
                                                                     if(!_loc29_)
                                                                     {
                                                                        addr0d21:
                                                                        §§push(Number(§§pop()));
                                                                     }
                                                                     _loc28_ = §§pop();
                                                                     if(!(_loc29_ && Boolean(this)))
                                                                     {
                                                                        _loc14_[_loc2_].y = _loc11_.position.y + (_loc26_.col1.y * _loc27_.x + _loc26_.col2.y * _loc27_.y);
                                                                        if(_loc30_)
                                                                        {
                                                                           _loc14_[_loc2_].x = _loc28_;
                                                                           if(!_loc29_)
                                                                           {
                                                                              addr0d6e:
                                                                              _loc2_++;
                                                                           }
                                                                        }
                                                                        §§goto(addr0d70);
                                                                     }
                                                                     §§goto(addr0d6e);
                                                                  }
                                                                  §§goto(addr0d14);
                                                               }
                                                               §§goto(addr0d1a);
                                                            }
                                                            §§goto(addr0d21);
                                                         }
                                                         §§goto(addr0d6e);
                                                      }
                                                      §§goto(addr0ca7);
                                                   }
                                                   §§goto(addr0c59);
                                                }
                                                addr0d77:
                                                this.m_debugDraw.DrawPolygon(_loc14_,4,_loc10_);
                                                continue;
                                             }
                                             §§goto(addr0c40);
                                          }
                                          §§goto(addr0c61);
                                       }
                                       §§goto(addr0ca7);
                                    }
                                 }
                                 §§goto(addr0d77);
                              }
                              _loc4_ = _loc4_.m_next;
                           }
                           break;
                           addr0d8d:
                        }
                        _loc4_ = _loc4_.m_next;
                        §§goto(addr0d8d);
                     }
                  }
                  §§goto(addr0d9e);
               }
               §§goto(addr0dae);
            }
            loop16:
            while(true)
            {
               loop17:
               while(true)
               {
                  loop18:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(b2DebugDraw.e_aabbBit);
                        if(_loc30_)
                        {
                           addr07d2:
                           §§push(§§pop() & §§pop());
                           if(_loc29_)
                           {
                              break;
                           }
                           if(§§pop())
                           {
                              if(!(_loc30_ || Boolean(this)))
                              {
                                 break loop18;
                              }
                              _loc6_ = this.m_broadPhase;
                              _loc20_ = _loc6_.m_worldAABB.lowerBound;
                              _loc21_ = _loc6_.m_worldAABB.upperBound;
                              _loc7_.Set(1 / _loc6_.m_quantizationFactor.x,1 / _loc6_.m_quantizationFactor.y);
                              _loc10_.Set(0.9,0.3,0.9);
                              while(true)
                              {
                                 §§push(0);
                                 if(_loc30_)
                                 {
                                    _loc2_ = §§pop();
                                    if(_loc29_ && Boolean(_loc3_))
                                    {
                                       break;
                                    }
                                    while(true)
                                    {
                                    }
                                    addr0a43:
                                    if(!(_loc29_ && Boolean(_loc1_)))
                                    {
                                       _loc14_[0].Set(_loc20_.x,_loc20_.y);
                                       _loc14_[1].Set(_loc21_.x,_loc20_.y);
                                       _loc14_[2].Set(_loc21_.x,_loc21_.y);
                                       _loc14_[3].Set(_loc20_.x,_loc21_.y);
                                       this.m_debugDraw.DrawPolygon(_loc14_,4,new b2Color(0.3,0.9,0.9));
                                    }
                                    break;
                                    addr0a39:
                                 }
                                 if(§§pop() < b2Settings.b2_maxProxies)
                                 {
                                    _loc22_ = _loc6_.m_proxyPool[_loc2_];
                                    if(_loc22_.IsValid() == false)
                                    {
                                       addr0a37:
                                       _loc2_++;
                                       §§goto(addr0a39);
                                    }
                                    §§push(_loc12_.lowerBound);
                                    if(!(_loc29_ && Boolean(this)))
                                    {
                                       §§push(_loc20_.x);
                                       if(_loc30_ || Boolean(this))
                                       {
                                          while(true)
                                          {
                                             §§push(_loc7_.x);
                                             if(!_loc29_)
                                             {
                                                §§push(_loc6_.m_bounds);
                                                if(!(_loc29_ && Boolean(_loc2_)))
                                                {
                                                   §§push(0);
                                                   if(_loc30_)
                                                   {
                                                      §§push(§§pop() * §§pop()[§§pop()][_loc22_.lowerBounds[0]].value);
                                                      if(!_loc29_)
                                                      {
                                                         §§push(§§pop() + §§pop());
                                                         if(!_loc29_)
                                                         {
                                                            addr08cc:
                                                            §§pop().x = §§pop();
                                                            addr08d2:
                                                            §§push(_loc12_.lowerBound);
                                                            §§push(_loc20_.y);
                                                            if(!_loc29_)
                                                            {
                                                               addr0906:
                                                               §§push(_loc7_.y);
                                                               if(_loc30_ || Boolean(_loc2_))
                                                               {
                                                                  addr08ee:
                                                                  addr08f5:
                                                                  addr08f3:
                                                                  §§push(§§pop() * _loc6_.m_bounds[1][_loc22_.lowerBounds[1]].value);
                                                               }
                                                               §§push(§§pop() + §§pop());
                                                            }
                                                         }
                                                         §§pop().y = §§pop();
                                                         if(!_loc29_)
                                                         {
                                                            §§push(_loc12_.upperBound);
                                                            if(_loc30_ || Boolean(this))
                                                            {
                                                               §§push(_loc20_.x);
                                                               if(!_loc29_)
                                                               {
                                                                  §§push(_loc7_.x);
                                                                  if(!_loc29_)
                                                                  {
                                                                     §§push(_loc6_.m_bounds);
                                                                     if(_loc30_)
                                                                     {
                                                                        §§push(0);
                                                                        if(!(_loc29_ && Boolean(_loc3_)))
                                                                        {
                                                                           §§push(§§pop() * §§pop()[§§pop()][_loc22_.upperBounds[0]].value);
                                                                           if(_loc30_)
                                                                           {
                                                                              addr0968:
                                                                              §§push(§§pop() + §§pop());
                                                                              if(_loc30_)
                                                                              {
                                                                                 §§pop().x = §§pop();
                                                                                 if(_loc30_ || Boolean(this))
                                                                                 {
                                                                                    addr09b9:
                                                                                    addr0984:
                                                                                    §§push(_loc12_.upperBound);
                                                                                    §§push(_loc20_.y);
                                                                                    if(_loc30_ || Boolean(_loc2_))
                                                                                    {
                                                                                       addr0996:
                                                                                       §§push(_loc7_.y);
                                                                                       if(!_loc29_)
                                                                                       {
                                                                                          addr09a0:
                                                                                          addr09a7:
                                                                                          addr09a5:
                                                                                          §§push(§§pop() * _loc6_.m_bounds[1][_loc22_.upperBounds[1]].value);
                                                                                       }
                                                                                       §§push(§§pop() + §§pop());
                                                                                    }
                                                                                    §§pop().y = §§pop();
                                                                                    _loc14_[0].Set(_loc12_.lowerBound.x,_loc12_.lowerBound.y);
                                                                                    addr09d1:
                                                                                    _loc14_[1].Set(_loc12_.upperBound.x,_loc12_.lowerBound.y);
                                                                                 }
                                                                                 _loc14_[2].Set(_loc12_.upperBound.x,_loc12_.upperBound.y);
                                                                                 if(_loc30_)
                                                                                 {
                                                                                    _loc14_[3].Set(_loc12_.lowerBound.x,_loc12_.upperBound.y);
                                                                                    if(_loc30_)
                                                                                    {
                                                                                       this.m_debugDraw.DrawPolygon(_loc14_,4,_loc10_);
                                                                                       if(!_loc29_)
                                                                                       {
                                                                                          §§goto(addr0a37);
                                                                                       }
                                                                                    }
                                                                                    §§goto(addr0a39);
                                                                                 }
                                                                                 §§goto(addr0a37);
                                                                              }
                                                                              §§goto(addr0996);
                                                                           }
                                                                           §§goto(addr09a0);
                                                                        }
                                                                        §§goto(addr09a7);
                                                                     }
                                                                     §§goto(addr09a5);
                                                                  }
                                                                  §§goto(addr0968);
                                                               }
                                                               §§goto(addr09b9);
                                                            }
                                                            §§goto(addr0984);
                                                         }
                                                         §§goto(addr09d1);
                                                      }
                                                      §§goto(addr08ee);
                                                   }
                                                   §§goto(addr08f5);
                                                }
                                                §§goto(addr08f3);
                                             }
                                             §§goto(addr0906);
                                          }
                                          §§goto(addr0a43);
                                       }
                                       §§goto(addr08cc);
                                    }
                                    §§goto(addr08d2);
                                 }
                                 §§goto(addr0a43);
                              }
                           }
                           §§push(_loc1_);
                           if(_loc29_)
                           {
                              break loop17;
                           }
                           §§push(b2DebugDraw.e_obbBit);
                           if(_loc29_)
                           {
                              break loop16;
                           }
                        }
                        addr0ac5:
                        §§push(§§pop() & §§pop());
                        if(!_loc29_)
                        {
                           break;
                        }
                        §§goto(addr0da6);
                     }
                     addr0acc:
                     if(§§pop())
                     {
                        if(!(_loc29_ && Boolean(_loc3_)))
                        {
                           _loc10_.Set(0.5,0.3,0.5);
                           if(_loc30_ || Boolean(this))
                           {
                              break loop15;
                           }
                           break;
                        }
                        break loop15;
                     }
                     addr0d9e:
                     §§push(_loc1_);
                     break loop17;
                  }
                  §§goto(addr0daa);
               }
               §§push(b2DebugDraw.e_centerOfMassBit);
               break;
            }
            addr0da6:
            if(§§pop() & §§pop())
            {
               addr0dae:
               _loc3_ = this.m_bodyList;
               addr0daa:
               if(_loc30_)
               {
                  while(_loc3_)
                  {
                     _loc11_ = s_xf;
                     _loc11_.R = _loc3_.m_xf.R;
                     if(!(_loc29_ && Boolean(_loc1_)))
                     {
                        _loc11_.position = _loc3_.GetWorldCenter();
                        if(!_loc29_)
                        {
                           this.m_debugDraw.DrawXForm(_loc11_);
                        }
                     }
                     _loc3_ = _loc3_.m_next;
                  }
               }
            }
            return;
         }
         _loc3_ = this.m_bodyList;
         loop0:
         while(true)
         {
            if(!_loc3_)
            {
               break loop12;
            }
            _loc11_ = _loc3_.m_xf;
            _loc4_ = _loc3_.GetShapeList();
            if(_loc30_ || Boolean(_loc1_))
            {
               while(true)
               {
                  if(!_loc4_)
                  {
                     continue loop0;
                  }
                  §§push(_loc3_.IsStatic());
                  if(_loc30_ || Boolean(_loc1_))
                  {
                     if(§§pop())
                     {
                        addr01c5:
                        this.DrawShape(_loc4_,_loc11_,new b2Color(0.5,0.9,0.5),_loc15_);
                        continue;
                     }
                     §§push(_loc3_.IsSleeping());
                  }
                  if(§§pop())
                  {
                     if(_loc30_)
                     {
                        this.DrawShape(_loc4_,_loc11_,new b2Color(0.5,0.5,0.9),_loc15_);
                        if(_loc30_)
                        {
                        }
                        continue;
                     }
                     continue loop0;
                  }
                  this.DrawShape(_loc4_,_loc11_,new b2Color(0.9,0.9,0.9),_loc15_);
                  _loc4_ = _loc4_.m_next;
               }
               break loop12;
            }
            §§goto(addr01c5);
            _loc3_ = _loc3_.m_next;
         }
         break loop12;
      }
   }
}

