package Box2D.Dynamics
{
   import Box2D.Collision.*;
   import Box2D.Collision.Shapes.*;
   import Box2D.Common.*;
   import Box2D.Common.Math.*;
   import Box2D.Dynamics.Contacts.*;
   
   public class b2ContactManager extends b2PairCallback
   {
      
      private static const s_evalCP:b2ContactPoint;
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      if(!(_loc2_ && _loc1_))
      {
         s_evalCP = new b2ContactPoint();
      }
      
      public var m_world:b2World;
      
      public var m_nullContact:b2NullContact;
      
      public var m_destroyImmediate:Boolean;
      
      public function b2ContactManager()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(_loc2_ || _loc2_)
            {
               this.m_nullContact = new b2NullContact();
               if(!(_loc1_ && _loc2_))
               {
                  super();
                  if(!(_loc2_ || _loc1_))
                  {
                     break;
                  }
                  this.m_world = null;
                  if(_loc1_)
                  {
                     break;
                  }
               }
            }
            this.m_destroyImmediate = false;
            break;
         }
      }
      
      override public function PairAdded(param1:*, param2:*) : *
      {
         var _temp_1:* = true;
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = _temp_1;
         var _loc3_:b2Shape = param1 as b2Shape;
         var _loc4_:b2Shape = param2 as b2Shape;
         var _loc5_:b2Body = _loc3_.m_body;
         var _loc6_:b2Body = _loc4_.m_body;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               loop18:
               while(true)
               {
                  loop19:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(_loc5_.IsStatic());
                        if(!_loc10_)
                        {
                           §§push(Boolean(§§pop()));
                           if(!(_loc10_ && Boolean(this)))
                           {
                              var _temp_18:* = §§pop();
                              §§push(_temp_18);
                              §§push(_temp_18);
                              if(_loc11_ || Boolean(param1))
                              {
                                 if(§§pop())
                                 {
                                    §§pop();
                                    §§push(_loc6_.IsStatic());
                                 }
                                 if(§§pop())
                                 {
                                    §§push(this.m_nullContact);
                                    if(!(_loc10_ && Boolean(param1)))
                                    {
                                       return §§pop();
                                    }
                                 }
                                 else if(_loc3_.m_body == _loc4_.m_body)
                                 {
                                    §§push(this.m_nullContact);
                                    if(_loc10_ && Boolean(param1))
                                    {
                                       break loop18;
                                    }
                                 }
                                 else
                                 {
                                    §§push(_loc6_.IsConnected(_loc5_));
                                    if(!(_loc11_ || Boolean(this)))
                                    {
                                       break loop19;
                                    }
                                    if(§§pop())
                                    {
                                       §§push(this.m_nullContact);
                                       if(_loc11_ || Boolean(param2))
                                       {
                                          return §§pop();
                                       }
                                       break loop18;
                                    }
                                    §§push(this.m_world);
                                    if(_loc10_ && Boolean(this))
                                    {
                                       break loop1;
                                    }
                                    §§push(§§pop().m_contactFilter);
                                    if(!(_loc11_ || Boolean(param2)))
                                    {
                                       break loop0;
                                    }
                                    addr010e:
                                    var _temp_26:* = §§pop() != null;
                                    §§push(_temp_26);
                                    §§push(_temp_26);
                                    if(!_loc11_)
                                    {
                                       break;
                                    }
                                    if(§§pop())
                                    {
                                       if(!_loc10_)
                                       {
                                          §§pop();
                                          §§push(this.m_world);
                                          break loop1;
                                       }
                                    }
                                    §§goto(addr0131);
                                 }
                                 return §§pop();
                              }
                              break;
                           }
                           break loop19;
                        }
                        §§goto(addr010e);
                     }
                     §§goto(addr0130);
                  }
                  §§goto(addr012f);
               }
               §§goto(addr013f);
            }
            §§push(§§pop().m_contactFilter);
            break;
         }
         addr012f:
         addr0131:
         addr0130:
         if(§§pop().ShouldCollide(_loc3_,_loc4_) == false)
         {
            if(!_loc10_)
            {
               addr013f:
               return this.m_nullContact;
            }
         }
         var _loc7_:b2Contact = b2Contact.Create(_loc3_,_loc4_,this.m_world.m_blockAllocator);
         if(_loc7_ == null)
         {
            if(!_loc10_)
            {
               return this.m_nullContact;
            }
         }
         _loc3_ = _loc7_.m_shape1;
         _loc4_ = _loc7_.m_shape2;
         _loc5_ = _loc3_.m_body;
         _loc6_ = _loc4_.m_body;
         _loc7_.m_prev = null;
         loop2:
         while(true)
         {
            loop3:
            while(true)
            {
               loop4:
               while(true)
               {
                  loop7:
                  while(true)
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
                              loop12:
                              while(true)
                              {
                                 if(!(_loc10_ && Boolean(param2)))
                                 {
                                    _loc7_.m_next = this.m_world.m_contactList;
                                    while(true)
                                    {
                                       if(!(_loc10_ && Boolean(_loc3_)))
                                       {
                                          loop14:
                                          while(true)
                                          {
                                             loop15:
                                             while(true)
                                             {
                                                while(true)
                                                {
                                                   §§push(this.m_world);
                                                   if(!(_loc10_ && Boolean(param2)))
                                                   {
                                                      §§push(§§pop().m_contactList);
                                                      if(!_loc11_)
                                                      {
                                                         break;
                                                      }
                                                      if(§§pop() == null)
                                                      {
                                                         break loop15;
                                                      }
                                                      if(_loc10_ && Boolean(this))
                                                      {
                                                         break loop11;
                                                      }
                                                      §§push(this.m_world);
                                                      if(!_loc11_)
                                                      {
                                                         break loop14;
                                                      }
                                                   }
                                                   §§push(§§pop().m_contactList);
                                                   break;
                                                }
                                                §§pop().m_prev = _loc7_;
                                                break;
                                             }
                                             §§push(this.m_world);
                                             if(_loc11_)
                                             {
                                                break;
                                             }
                                             break loop10;
                                          }
                                          §§pop().m_contactList = _loc7_;
                                          §§push(_loc7_.m_node1);
                                          if(!(_loc11_ || Boolean(_loc3_)))
                                          {
                                             break;
                                          }
                                          §§pop().contact = _loc7_;
                                          if(!_loc11_)
                                          {
                                             break loop9;
                                          }
                                          §§push(_loc7_.m_node1);
                                          if(!_loc11_)
                                          {
                                             break;
                                          }
                                          §§pop().other = _loc6_;
                                       }
                                       §§push(_loc7_.m_node1);
                                       if(!_loc10_)
                                       {
                                          §§pop().prev = null;
                                          if(_loc11_ || Boolean(_loc3_))
                                          {
                                             §§push(_loc7_.m_node1);
                                             break;
                                          }
                                          break loop9;
                                       }
                                       break;
                                    }
                                    §§pop().next = _loc5_.m_contactList;
                                    while(true)
                                    {
                                       §§push(_loc5_.m_contactList);
                                       if(!_loc10_)
                                       {
                                          §§push(null);
                                          if(!(_loc11_ || Boolean(_loc3_)))
                                          {
                                             break loop7;
                                          }
                                          if(§§pop() == §§pop())
                                          {
                                             break;
                                          }
                                          if(!_loc11_)
                                          {
                                             break loop11;
                                          }
                                          §§push(_loc5_.m_contactList);
                                          if(_loc10_ && Boolean(param2))
                                          {
                                             break loop12;
                                          }
                                       }
                                       §§pop().prev = _loc7_.m_node1;
                                       break;
                                    }
                                    _loc5_.m_contactList = _loc7_.m_node1;
                                    §§push(_loc7_.m_node2);
                                    if(_loc10_)
                                    {
                                       break loop4;
                                    }
                                    §§pop().contact = _loc7_;
                                    §§push(_loc7_.m_node2);
                                    if(_loc10_)
                                    {
                                       break loop3;
                                    }
                                    §§pop().other = _loc5_;
                                    if(!(_loc11_ || Boolean(this)))
                                    {
                                       break loop2;
                                    }
                                 }
                                 §§push(_loc7_.m_node2);
                                 if(!_loc10_)
                                 {
                                    break loop4;
                                 }
                                 break loop3;
                              }
                              §§goto(addr0313);
                           }
                           §§goto(addr0333);
                        }
                        §§goto(addr034f);
                     }
                     §§goto(addr0385);
                  }
                  §§goto(addr0314);
               }
               §§pop().prev = null;
               while(true)
               {
                  if(_loc11_ || Boolean(param2))
                  {
                     break loop2;
                  }
                  §§goto(addr0333);
               }
               §§goto(addr034b);
            }
            §§pop().next = _loc6_.m_contactList;
            loop5:
            while(true)
            {
               §§push(_loc6_.m_contactList);
               if(_loc11_)
               {
                  addr0314:
                  addr0313:
                  if(§§pop() == null)
                  {
                     break;
                  }
                  §§push(_loc6_.m_contactList);
               }
               §§pop().prev = _loc7_.m_node2;
               while(true)
               {
                  if(!(_loc10_ && Boolean(this)))
                  {
                     break loop5;
                  }
                  addr034b:
                  addr034f:
                  var _loc8_:b2World = this.m_world;
                  §§push(_loc8_.m_contactCount);
                  if(_loc11_)
                  {
                     §§push(§§pop() + 1);
                  }
                  var _loc9_:* = §§pop();
                  if(_loc11_ || Boolean(_loc3_))
                  {
                     _loc8_.m_contactCount = _loc9_;
                  }
                  break;
               }
               §§goto(addr0385);
            }
            addr0333:
            _loc6_.m_contactList = _loc7_.m_node2;
            if(_loc11_ || Boolean(param2))
            {
               §§goto(addr034b);
            }
            addr0385:
            return _loc7_;
         }
         §§push(_loc7_.m_node2);
         break loop3;
      }
      
      override public function PairRemoved(param1:*, param2:*, param3:*) : void
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         if(!(_loc6_ && Boolean(param3)))
         {
            if(param3 == null)
            {
               if(!(_loc6_ && Boolean(this)))
               {
                  §§goto(addr0041);
               }
            }
            var _loc4_:b2Contact = param3 as b2Contact;
            if(_loc4_ == this.m_nullContact)
            {
               if(_loc5_ || Boolean(param2))
               {
                  return;
               }
            }
            this.Destroy(_loc4_);
            return;
         }
         addr0041:
      }
      
      public function Destroy(param1:b2Contact) : void
      {
         §§push(false);
         var _loc19_:Boolean = true;
         var _loc20_:* = §§pop();
         var _loc7_:b2Body = null;
         var _loc8_:b2Body = null;
         var _loc9_:Array = null;
         var _loc10_:b2ContactPoint = null;
         var _loc11_:int = 0;
         var _loc12_:b2Manifold = null;
         var _loc13_:* = 0;
         var _loc14_:b2ManifoldPoint = null;
         var _loc15_:b2Vec2 = null;
         var _loc16_:b2Vec2 = null;
         var _loc2_:b2Shape = param1.m_shape1;
         var _loc3_:b2Shape = param1.m_shape2;
         §§push(param1.m_manifoldCount);
         if(!_loc20_)
         {
            §§push(int(§§pop()));
         }
         while(true)
         {
            var _loc4_:* = §§pop();
            §§push(_loc4_ > 0);
            if(!(_loc20_ && Boolean(_loc3_)))
            {
               var _temp_3:* = §§pop();
               §§push(_temp_3);
               if(!_temp_3)
               {
                  break;
               }
               if(!(_loc19_ || Boolean(_loc2_)))
               {
                  break;
               }
            }
            §§pop();
            §§goto(addr0099);
         }
         if(§§pop())
         {
            addr0099:
            if(_loc19_)
            {
               §§push(Boolean(this.m_world.m_contactListener));
               break loop2;
            }
            _loc7_ = _loc2_.m_body;
            _loc8_ = _loc3_.m_body;
            _loc9_ = param1.GetManifolds();
            _loc10_ = s_evalCP;
            _loc10_.shape1 = param1.m_shape1;
            while(true)
            {
               if(!(_loc20_ && Boolean(this)))
               {
                  _loc10_.shape2 = param1.m_shape2;
                  if(!_loc19_)
                  {
                     break;
                  }
               }
               _loc10_.friction = param1.m_friction;
               if(!_loc20_)
               {
                  break;
               }
               §§goto(addr0109);
            }
            _loc10_.restitution = param1.m_restitution;
            if(!(_loc20_ && Boolean(_loc3_)))
            {
               _loc11_ = 0;
            }
            addr0109:
            while(_loc11_ < _loc4_)
            {
               _loc12_ = _loc9_[_loc11_];
               if(!_loc19_)
               {
                  continue;
               }
               _loc10_.normal.SetV(_loc12_.normal);
               if(!(_loc19_ || Boolean(param1)))
               {
                  continue;
               }
               §§push(0);
               if(_loc19_)
               {
                  _loc13_ = §§pop();
                  if(_loc20_)
                  {
                     continue;
                  }
                  while(true)
                  {
                  }
                  break;
                  addr0229:
               }
               if(§§pop() < _loc12_.pointCount)
               {
                  _loc14_ = _loc12_.points[_loc13_];
                  if(_loc19_ || Boolean(this))
                  {
                     _loc10_.position = _loc7_.GetWorldPoint(_loc14_.localPoint1);
                  }
                  _loc15_ = _loc7_.GetLinearVelocityFromLocalPoint(_loc14_.localPoint1);
                  _loc16_ = _loc8_.GetLinearVelocityFromLocalPoint(_loc14_.localPoint2);
                  if(_loc19_)
                  {
                     §§push(_loc10_.velocity);
                     §§push(_loc16_.x);
                     if(!_loc20_)
                     {
                        while(true)
                        {
                           §§push(_loc15_.x);
                           if(!_loc20_)
                           {
                              addr01b8:
                              §§push(§§pop() - §§pop());
                              §§push(_loc16_.y);
                              if(!(_loc20_ && Boolean(_loc2_)))
                              {
                                 §§push(§§pop() - _loc15_.y);
                              }
                           }
                           §§pop().Set(§§pop(),§§pop());
                           if(_loc19_ || Boolean(param1))
                           {
                              _loc10_.separation = _loc14_.separation;
                              if(!_loc20_)
                              {
                                 _loc10_.id.key = _loc14_.id._key;
                                 if(!(_loc20_ && Boolean(param1)))
                                 {
                                    addr020c:
                                    this.m_world.m_contactListener.Remove(_loc10_);
                                    if(_loc19_ || Boolean(param1))
                                    {
                                       addr0227:
                                       _loc13_++;
                                    }
                                    §§goto(addr0229);
                                 }
                                 §§goto(addr0227);
                              }
                           }
                           §§goto(addr020c);
                        }
                        addr0234:
                        if(_loc19_)
                        {
                           _loc11_++;
                        }
                        continue;
                     }
                     §§goto(addr01b8);
                  }
                  §§goto(addr020c);
               }
               §§goto(addr0234);
            }
            §§goto(addr0244);
         }
         addr0244:
         loop5:
         while(true)
         {
            while(true)
            {
               §§push(param1.m_prev);
               if(!(_loc20_ && Boolean(_loc3_)))
               {
                  if(!§§pop())
                  {
                     break;
                  }
                  if(!(_loc19_ || Boolean(_loc2_)))
                  {
                     break loop5;
                  }
                  §§push(param1.m_prev);
               }
               §§pop().m_next = param1.m_next;
               if(_loc19_ || Boolean(_loc3_))
               {
                  break;
               }
               break loop5;
            }
            loop20:
            while(true)
            {
               while(true)
               {
                  §§push(param1.m_next);
                  if(!_loc20_)
                  {
                     if(!§§pop())
                     {
                        break;
                     }
                     if(!_loc19_)
                     {
                        break loop20;
                     }
                     §§push(param1.m_next);
                  }
                  §§pop().m_prev = param1.m_prev;
                  if(_loc19_ || Boolean(param1))
                  {
                     break;
                  }
                  break loop20;
               }
               if(param1 == this.m_world.m_contactList)
               {
                  if(!(_loc20_ && Boolean(this)))
                  {
                     break;
                  }
               }
               break loop5;
            }
            this.m_world.m_contactList = param1.m_next;
            break;
         }
         var _loc5_:b2Body = _loc2_.m_body;
         var _loc6_:b2Body = _loc3_.m_body;
         loop7:
         while(true)
         {
            loop8:
            while(true)
            {
               loop9:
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
                              if(_loc19_ || Boolean(_loc2_))
                              {
                                 loop18:
                                 while(true)
                                 {
                                    while(true)
                                    {
                                       §§push(param1.m_node1);
                                       if(!(_loc20_ && Boolean(param1)))
                                       {
                                          §§push(§§pop().prev);
                                          if(!(_loc19_ || Boolean(this)))
                                          {
                                             break loop14;
                                          }
                                          if(§§pop())
                                          {
                                             if(_loc20_ && Boolean(this))
                                             {
                                                continue loop11;
                                             }
                                             §§push(param1.m_node1);
                                             if(!(_loc19_ || Boolean(_loc3_)))
                                             {
                                                break;
                                             }
                                             §§push(§§pop().prev);
                                             if(_loc20_)
                                             {
                                                break loop9;
                                             }
                                             §§push(param1.m_node1.next);
                                             if(_loc20_)
                                             {
                                                break loop8;
                                             }
                                             §§pop().next = §§pop();
                                             if(!_loc19_)
                                             {
                                                break loop7;
                                             }
                                          }
                                          §§push(param1.m_node1);
                                          if(_loc20_)
                                          {
                                             break loop18;
                                          }
                                       }
                                       addr03a9:
                                       §§push(§§pop().next);
                                       if(_loc19_ || Boolean(_loc2_))
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc19_ || Boolean(_loc2_))
                                             {
                                                §§push(param1.m_node1);
                                                if(_loc19_ || Boolean(_loc3_))
                                                {
                                                   break;
                                                }
                                                break loop18;
                                             }
                                             §§goto(addr03dc);
                                          }
                                          addr03cf:
                                          §§push(param1.m_node1);
                                          break loop18;
                                       }
                                       §§push(param1.m_node1.prev);
                                       if(!(_loc19_ || Boolean(this)))
                                       {
                                          break loop16;
                                       }
                                       §§pop().prev = §§pop();
                                       if(_loc20_ && Boolean(this))
                                       {
                                          break loop15;
                                       }
                                       §§goto(addr03cf);
                                    }
                                    §§push(§§pop().next);
                                    if(_loc19_)
                                    {
                                       §§goto(addr03a9);
                                    }
                                    else
                                    {
                                       §§goto(addr0445);
                                    }
                                 }
                                 if(§§pop() == _loc5_.m_contactList)
                                 {
                                    addr03dc:
                                    _loc5_.m_contactList = param1.m_node1.next;
                                 }
                              }
                              §§push(param1.m_node2);
                              if(!_loc20_)
                              {
                                 §§push(§§pop().prev);
                                 if(_loc19_ || Boolean(this))
                                 {
                                    break loop14;
                                 }
                                 break loop9;
                              }
                              break;
                           }
                           §§goto(addr045b);
                        }
                        §§goto(addr0465);
                     }
                     §§goto(addr0481);
                  }
                  if(§§pop())
                  {
                     if(!(_loc20_ && Boolean(_loc3_)))
                     {
                        §§push(param1.m_node2);
                        if(!_loc20_)
                        {
                           §§push(§§pop().prev);
                           break;
                        }
                        break loop10;
                     }
                  }
                  continue loop11;
               }
               §§push(param1.m_node2.next);
               break;
            }
            §§pop().next = §§pop();
            if(!_loc20_)
            {
               loop10:
               while(true)
               {
                  loop11:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(param1.m_node2);
                        if(!_loc20_)
                        {
                           §§push(§§pop().next);
                           if(!_loc19_)
                           {
                              break;
                           }
                           if(!§§pop())
                           {
                              break loop11;
                           }
                           §§push(param1.m_node2);
                           if(_loc20_ && Boolean(_loc2_))
                           {
                              break loop10;
                           }
                        }
                        addr045b:
                        §§push(§§pop().next);
                        break;
                     }
                     addr0465:
                     §§pop().prev = param1.m_node2.prev;
                     while(true)
                     {
                        if(!_loc20_)
                        {
                           break loop11;
                        }
                        §§goto(addr0481);
                     }
                  }
                  §§push(param1.m_node2);
                  break;
               }
               if(§§pop() != _loc6_.m_contactList)
               {
                  break;
               }
               if(_loc19_)
               {
                  addr0481:
                  _loc6_.m_contactList = param1.m_node2.next;
                  if(_loc19_)
                  {
                     break;
                  }
                  §§goto(addr04d2);
               }
            }
            §§goto(addr04a1);
         }
         b2Contact.Destroy(param1,this.m_world.m_blockAllocator);
         addr04a1:
         var _loc17_:b2World = this.m_world;
         §§push(_loc17_.m_contactCount);
         if(_loc19_)
         {
            §§push(§§pop() - 1);
         }
         var _loc18_:* = §§pop();
         if(!_loc20_)
         {
            _loc17_.m_contactCount = _loc18_;
         }
         addr04d2:
      }
      
      public function Collide() : void
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         var _loc2_:b2Body = null;
         var _loc3_:b2Body = null;
         var _loc1_:b2Contact = this.m_world.m_contactList;
         loop0:
         for(; _loc1_; _loc1_ = _loc1_.m_next)
         {
            _loc2_ = _loc1_.m_shape1.m_body;
            _loc3_ = _loc1_.m_shape2.m_body;
            if(_loc4_)
            {
               loop1:
               while(true)
               {
                  §§push(_loc2_.IsSleeping());
                  if(_loc4_)
                  {
                     §§push(Boolean(§§pop()));
                     if(!_loc4_)
                     {
                        break;
                     }
                  }
                  var _temp_1:* = §§pop();
                  while(true)
                  {
                     §§push(_temp_1);
                     if(_temp_1)
                     {
                        if(!(_loc4_ || Boolean(_loc3_)))
                        {
                           break loop1;
                        }
                        §§pop();
                        if(_loc5_)
                        {
                           break;
                        }
                        §§push(_loc3_.IsSleeping());
                        if(!(_loc5_ && Boolean(this)))
                        {
                           break loop1;
                        }
                     }
                     addr0092:
                     if(§§pop())
                     {
                        if(_loc4_ || Boolean(_loc1_))
                        {
                           break;
                        }
                     }
                     else
                     {
                        _loc1_.Update(this.m_world.m_contactListener);
                     }
                     continue loop0;
                  }
               }
               §§goto(addr0092);
            }
         }
      }
   }
}

