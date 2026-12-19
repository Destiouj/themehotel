package Box2D.Dynamics.Contacts
{
   import Box2D.Collision.*;
   import Box2D.Collision.Shapes.*;
   import Box2D.Common.*;
   import Box2D.Common.Math.*;
   import Box2D.Dynamics.*;
   
   public class b2PolyAndCircleContact extends b2Contact
   {
      
      private static const s_evalCP:b2ContactPoint;
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      if(_loc1_ || Boolean(b2PolyAndCircleContact))
      {
         s_evalCP = new b2ContactPoint();
      }
      
      private var m_manifolds:Array;
      
      public var m_manifold:b2Manifold;
      
      private var m0:b2Manifold;
      
      public function b2PolyAndCircleContact(param1:b2Shape, param2:b2Shape)
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         this.m_manifolds = [new b2Manifold()];
         if(!_loc5_)
         {
            this.m0 = new b2Manifold();
            if(!(_loc5_ && Boolean(param1)))
            {
               super(param1,param2);
            }
         }
         this.m_manifold = this.m_manifolds[0];
         b2Settings.b2Assert(m_shape1.m_type == b2Shape.e_polygonShape);
         b2Settings.b2Assert(m_shape2.m_type == b2Shape.e_circleShape);
         §§push(this.m_manifold);
         if(_loc4_)
         {
            §§pop().pointCount = 0;
            §§push(this.m_manifold);
         }
         var _loc3_:b2ManifoldPoint = §§pop().points[0];
         if(!(_loc5_ && Boolean(param2)))
         {
            _loc3_.normalImpulse = 0;
            if(!_loc5_)
            {
               _loc3_.tangentImpulse = 0;
            }
         }
      }
      
      public static function Create(param1:b2Shape, param2:b2Shape, param3:*) : b2Contact
      {
         return new b2PolyAndCircleContact(param1,param2);
      }
      
      public static function Destroy(param1:b2Contact, param2:*) : void
      {
      }
      
      override public function Evaluate(param1:b2ContactListener) : void
      {
         var _temp_1:* = true;
         var _loc14_:Boolean = false;
         var _loc15_:Boolean = _temp_1;
         var _loc2_:* = 0;
         var _loc3_:b2Vec2 = null;
         var _loc4_:b2Vec2 = null;
         var _loc5_:b2ManifoldPoint = null;
         var _loc10_:b2ManifoldPoint = null;
         var _loc11_:* = false;
         var _loc12_:* = 0;
         var _loc13_:* = 0;
         var _loc6_:b2Body = m_shape1.m_body;
         var _loc7_:b2Body = m_shape2.m_body;
         while(true)
         {
            if(_loc15_ || Boolean(_loc2_))
            {
               this.m0.Set(this.m_manifold);
               if(!_loc15_)
               {
                  break;
               }
            }
            b2Collision.b2CollidePolygonAndCircle(this.m_manifold,m_shape1 as b2PolygonShape,_loc6_.m_xf,m_shape2 as b2CircleShape,_loc7_.m_xf);
            break;
         }
         var _loc8_:Array = [false,false];
         var _loc9_:b2ContactPoint = s_evalCP;
         _loc9_.shape1 = m_shape1;
         loop4:
         while(true)
         {
            while(true)
            {
               if(!(_loc14_ && Boolean(this)))
               {
                  _loc9_.shape2 = m_shape2;
                  if(!_loc14_)
                  {
                     _loc9_.friction = m_friction;
                     if(!(_loc15_ || Boolean(param1)))
                     {
                        break;
                     }
                  }
                  _loc9_.restitution = m_restitution;
                  if(!_loc15_)
                  {
                     break loop4;
                  }
               }
               §§push(this.m_manifold.pointCount);
               if(_loc15_)
               {
                  if(§§pop() > 0)
                  {
                     if(!_loc14_)
                     {
                        break loop4;
                     }
                     break;
                  }
                  addr0552:
                  m_manifoldCount = 0;
                  while(true)
                  {
                     if(_loc15_)
                     {
                        addr0421:
                        if(param1 == null)
                        {
                           return;
                        }
                        addr054e:
                        addr0547:
                        §§push(0);
                        if(!_loc14_)
                        {
                           _loc2_ = §§pop();
                           if(_loc14_ && Boolean(_loc3_))
                           {
                              break;
                           }
                           while(true)
                           {
                              _loc2_++;
                           }
                           break;
                           addr0546:
                        }
                        if(§§pop() >= this.m0.pointCount)
                        {
                           break;
                        }
                        addr045a:
                        addr0459:
                        if(_loc8_[_loc2_])
                        {
                           addr0544:
                           _loc2_++;
                           §§goto(addr0546);
                        }
                        _loc5_ = this.m0.points[_loc2_];
                        if(!(_loc14_ && Boolean(this)))
                        {
                           _loc9_.position = _loc6_.GetWorldPoint(_loc5_.localPoint1);
                        }
                        _loc3_ = _loc6_.GetLinearVelocityFromLocalPoint(_loc5_.localPoint1);
                        _loc4_ = _loc7_.GetLinearVelocityFromLocalPoint(_loc5_.localPoint2);
                        if(!(_loc14_ && Boolean(param1)))
                        {
                           §§push(_loc9_.velocity);
                           §§push(_loc4_.x);
                           if(_loc15_ || Boolean(_loc2_))
                           {
                              §§push(_loc3_.x);
                              if(_loc15_)
                              {
                                 addr04cb:
                                 §§push(§§pop() - §§pop());
                                 §§push(_loc4_.y);
                                 if(_loc15_)
                                 {
                                    §§push(§§pop() - _loc3_.y);
                                 }
                              }
                              §§pop().Set(§§pop(),§§pop());
                              if(_loc15_ || Boolean(_loc3_))
                              {
                                 _loc9_.normal.SetV(this.m0.normal);
                                 if(!_loc14_)
                                 {
                                    _loc9_.separation = _loc5_.separation;
                                    if(!(_loc14_ && Boolean(_loc3_)))
                                    {
                                       _loc9_.id.key = _loc5_.id._key;
                                       if(_loc15_ || Boolean(this))
                                       {
                                          addr053d:
                                          param1.Remove(_loc9_);
                                       }
                                    }
                                    §§goto(addr0544);
                                 }
                                 §§goto(addr053d);
                              }
                              §§goto(addr0544);
                           }
                           §§goto(addr04cb);
                        }
                        §§goto(addr053d);
                     }
                     §§goto(addr0546);
                  }
                  return;
               }
               §§goto(addr00ff);
            }
            loop0:
            while(true)
            {
               §§push(_loc2_);
               if(_loc14_)
               {
                  break;
               }
               §§push(this.m_manifold.pointCount);
               if(_loc15_)
               {
                  while(true)
                  {
                     if(§§pop() >= §§pop())
                     {
                        while(true)
                        {
                           if(!(_loc14_ && Boolean(param1)))
                           {
                              m_manifoldCount = 1;
                              if(_loc14_ && Boolean(_loc2_))
                              {
                                 break;
                              }
                           }
                           §§goto(addr0421);
                        }
                     }
                     else
                     {
                        §§push(this.m_manifold.points);
                        if(_loc15_)
                        {
                           §§push(_loc2_);
                           if(_loc15_)
                           {
                              _loc10_ = §§pop()[§§pop()];
                              _loc10_.normalImpulse = 0;
                              _loc10_.tangentImpulse = 0;
                              _loc11_ = false;
                              §§push(_loc10_.id._key);
                              if(!(_loc14_ && Boolean(_loc3_)))
                              {
                                 §§push(uint(§§pop()));
                              }
                              _loc12_ = §§pop();
                              §§push(0);
                              if(_loc15_)
                              {
                                 _loc13_ = §§pop();
                                 while(true)
                                 {
                                 }
                                 break loop0;
                                 addr029d:
                              }
                              loop12:
                              while(true)
                              {
                                 loop13:
                                 while(true)
                                 {
                                    loop16:
                                    while(true)
                                    {
                                       if(§§pop() < this.m0.pointCount)
                                       {
                                          while(true)
                                          {
                                             if(_loc8_[_loc13_] != true)
                                             {
                                                _loc5_ = this.m0.points[_loc13_];
                                                if(_loc5_.id._key == _loc12_)
                                                {
                                                   if(_loc15_)
                                                   {
                                                      _loc8_[_loc13_] = true;
                                                      _loc10_.normalImpulse = _loc5_.normalImpulse;
                                                      loop18:
                                                      while(true)
                                                      {
                                                         if(!_loc14_)
                                                         {
                                                            _loc10_.tangentImpulse = _loc5_.tangentImpulse;
                                                            §§push(true);
                                                            if(_loc14_ && Boolean(param1))
                                                            {
                                                               break loop16;
                                                            }
                                                            _loc11_ = §§pop();
                                                            if(!_loc15_)
                                                            {
                                                               break loop13;
                                                            }
                                                            if(param1 == null)
                                                            {
                                                               break;
                                                            }
                                                         }
                                                         _loc9_.position = _loc6_.GetWorldPoint(_loc10_.localPoint1);
                                                         if(_loc15_)
                                                         {
                                                            §§push(_loc6_.GetLinearVelocityFromLocalPoint(_loc10_.localPoint1));
                                                            if(!_loc14_)
                                                            {
                                                               _loc3_ = §§pop();
                                                               _loc4_ = _loc7_.GetLinearVelocityFromLocalPoint(_loc10_.localPoint2);
                                                               if(!(_loc14_ && Boolean(_loc3_)))
                                                               {
                                                                  while(true)
                                                                  {
                                                                     §§push(_loc9_.velocity);
                                                                     §§push(_loc4_.x);
                                                                     if(!_loc14_)
                                                                     {
                                                                        §§push(_loc3_.x);
                                                                        if(_loc14_ && Boolean(param1))
                                                                        {
                                                                           break;
                                                                        }
                                                                        §§push(§§pop() - §§pop());
                                                                     }
                                                                     §§push(_loc4_.y);
                                                                     if(_loc15_)
                                                                     {
                                                                        break;
                                                                     }
                                                                     addr023f:
                                                                     §§pop().Set(§§pop(),§§pop());
                                                                     while(true)
                                                                     {
                                                                        if(!_loc14_)
                                                                        {
                                                                           _loc9_.normal.SetV(this.m_manifold.normal);
                                                                           if(!_loc15_)
                                                                           {
                                                                              break;
                                                                           }
                                                                        }
                                                                        _loc9_.separation = _loc10_.separation;
                                                                        if(!(_loc14_ && Boolean(_loc3_)))
                                                                        {
                                                                           _loc9_.id.key = _loc12_;
                                                                           if(_loc15_)
                                                                           {
                                                                              break;
                                                                           }
                                                                           break loop18;
                                                                        }
                                                                        break;
                                                                     }
                                                                  }
                                                                  §§goto(addr023f);
                                                               }
                                                               param1.Persist(_loc9_);
                                                               break;
                                                            }
                                                            break loop12;
                                                         }
                                                         break loop13;
                                                      }
                                                      break;
                                                   }
                                                   break loop13;
                                                }
                                             }
                                             _loc13_++;
                                             if(!(_loc15_ || Boolean(_loc3_)))
                                             {
                                                break;
                                             }
                                             §§goto(addr029d);
                                          }
                                       }
                                       §§push(_loc11_);
                                       if(!_loc15_)
                                       {
                                          break;
                                       }
                                       while(true)
                                       {
                                          §§push(false);
                                          if(!(_loc14_ && Boolean(_loc3_)))
                                          {
                                             §§push(§§pop() == §§pop());
                                             if(_loc14_)
                                             {
                                                break;
                                             }
                                             var _temp_42:* = §§pop();
                                             §§push(_temp_42);
                                             §§push(_temp_42);
                                          }
                                          if(§§pop())
                                          {
                                             if(!(_loc14_ && Boolean(_loc2_)))
                                             {
                                                §§pop();
                                                break loop13;
                                             }
                                          }
                                          break;
                                       }
                                       §§goto(addr02fc);
                                    }
                                    §§goto(addr02fc);
                                 }
                                 §§push(param1 == null);
                                 if(_loc15_ || Boolean(this))
                                 {
                                    break loop16;
                                 }
                                 addr02fc:
                                 if(§§pop())
                                 {
                                    if(!(_loc14_ && Boolean(param1)))
                                    {
                                       _loc9_.position = _loc6_.GetWorldPoint(_loc10_.localPoint1);
                                    }
                                    §§push(_loc6_.GetLinearVelocityFromLocalPoint(_loc10_.localPoint1));
                                    break;
                                 }
                                 continue loop0;
                              }
                              _loc3_ = §§pop();
                              _loc4_ = _loc7_.GetLinearVelocityFromLocalPoint(_loc10_.localPoint2);
                              loop14:
                              while(true)
                              {
                                 if(_loc15_ || Boolean(_loc3_))
                                 {
                                    while(true)
                                    {
                                       §§push(_loc9_.velocity);
                                       §§push(_loc4_.x);
                                       if(!(_loc14_ && Boolean(_loc2_)))
                                       {
                                          §§push(_loc3_.x);
                                          if(_loc14_)
                                          {
                                             break;
                                          }
                                          §§push(§§pop() - §§pop());
                                       }
                                       §§push(_loc4_.y);
                                       if(_loc15_)
                                       {
                                          break;
                                       }
                                       addr0377:
                                       §§pop().Set(§§pop(),§§pop());
                                       if(!_loc15_)
                                       {
                                          break loop14;
                                       }
                                    }
                                    §§goto(addr0377);
                                 }
                                 _loc9_.normal.SetV(this.m_manifold.normal);
                                 if(!(_loc14_ && Boolean(_loc3_)))
                                 {
                                    break;
                                 }
                                 addr03b3:
                                 _loc9_.id.key = _loc12_;
                                 if(!(_loc14_ && Boolean(param1)))
                                 {
                                    param1.Add(_loc9_);
                                 }
                                 continue loop0;
                              }
                              _loc9_.separation = _loc10_.separation;
                              if(!(_loc15_ || Boolean(param1)))
                              {
                                 continue loop0;
                              }
                              §§goto(addr03b3);
                           }
                           else
                           {
                              §§goto(addr045a);
                           }
                        }
                        §§goto(addr0459);
                     }
                     §§goto(addr0546);
                  }
                  §§goto(addr0552);
               }
               §§goto(addr054e);
               _loc2_++;
            }
            §§goto(addr0547);
         }
         addr00ff:
         _loc2_ = 0;
         break loop5;
      }
      
      override public function GetManifolds() : Array
      {
         return this.m_manifolds;
      }
   }
}

