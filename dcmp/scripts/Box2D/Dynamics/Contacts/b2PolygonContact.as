package Box2D.Dynamics.Contacts
{
   import Box2D.Collision.*;
   import Box2D.Collision.Shapes.*;
   import Box2D.Common.*;
   import Box2D.Common.Math.*;
   import Box2D.Dynamics.*;
   
   public class b2PolygonContact extends b2Contact
   {
      
      private static const s_evalCP:b2ContactPoint;
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      if(!(_loc2_ && Boolean(b2PolygonContact)))
      {
         s_evalCP = new b2ContactPoint();
      }
      
      private var m0:b2Manifold;
      
      private var m_manifolds:Array;
      
      public var m_manifold:b2Manifold;
      
      public function b2PolygonContact(param1:b2Shape, param2:b2Shape)
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         while(true)
         {
            if(!(_loc3_ && Boolean(param2)))
            {
               this.m0 = new b2Manifold();
               if(!(_loc4_ || _loc3_))
               {
                  break;
               }
               this.m_manifolds = [new b2Manifold()];
               if(_loc3_ && _loc3_)
               {
                  break;
               }
               super(param1,param2);
               if(!(_loc3_ && Boolean(param2)))
               {
                  this.m_manifold = this.m_manifolds[0];
                  if(!(_loc4_ || Boolean(param2)))
                  {
                     break;
                  }
               }
            }
            this.m_manifold.pointCount = 0;
            break;
         }
      }
      
      public static function Create(param1:b2Shape, param2:b2Shape, param3:*) : b2Contact
      {
         return new b2PolygonContact(param1,param2);
      }
      
      public static function Destroy(param1:b2Contact, param2:*) : void
      {
      }
      
      override public function Evaluate(param1:b2ContactListener) : void
      {
         var _temp_1:* = true;
         var _loc14_:Boolean = false;
         var _loc15_:Boolean = _temp_1;
         var _loc2_:b2Vec2 = null;
         var _loc3_:b2Vec2 = null;
         var _loc4_:b2ManifoldPoint = null;
         var _loc7_:b2ContactPoint = null;
         var _loc8_:* = 0;
         var _loc10_:b2ManifoldPoint = null;
         var _loc11_:* = false;
         var _loc12_:* = 0;
         var _loc13_:* = 0;
         var _loc5_:b2Body = m_shape1.m_body;
         var _loc6_:b2Body = m_shape2.m_body;
         if(!(_loc14_ && Boolean(_loc3_)))
         {
            this.m0.Set(this.m_manifold);
            if(!(_loc14_ && Boolean(param1)))
            {
               b2Collision.b2CollidePolygons(this.m_manifold,m_shape1 as b2PolygonShape,_loc5_.m_xf,m_shape2 as b2PolygonShape,_loc6_.m_xf);
            }
         }
         var _loc9_:Array = [false,false];
         _loc7_ = s_evalCP;
         _loc7_.shape1 = m_shape1;
         while(true)
         {
            if(!(_loc14_ && Boolean(param1)))
            {
               _loc7_.shape2 = m_shape2;
               if(_loc15_ || Boolean(param1))
               {
                  _loc7_.friction = m_friction;
                  if(_loc14_)
                  {
                     break;
                  }
                  _loc7_.restitution = m_restitution;
                  if(_loc14_ && Boolean(this))
                  {
                     break;
                  }
               }
            }
            §§push(this.m_manifold.pointCount);
            if(_loc15_)
            {
               if(§§pop() <= 0)
               {
                  m_manifoldCount = 0;
                  addr041c:
                  if(param1 == null)
                  {
                     if(!_loc14_)
                     {
                        return;
                     }
                     addr0449:
                     while(true)
                     {
                        _loc8_++;
                     }
                     return;
                     addr0538:
                  }
                  else
                  {
                     §§push(0);
                     if(_loc15_ || Boolean(param1))
                     {
                        _loc8_ = §§pop();
                        §§goto(addr0449);
                     }
                  }
                  addr0541:
                  addr053a:
                  if(§§pop() < this.m0.pointCount)
                  {
                     if(_loc9_[_loc8_])
                     {
                        addr0536:
                        _loc8_++;
                        §§goto(addr0538);
                     }
                     addr0466:
                     _loc4_ = this.m0.points[_loc8_];
                     addr045d:
                     addr0464:
                     if(_loc15_ || Boolean(param1))
                     {
                        _loc7_.position = _loc5_.GetWorldPoint(_loc4_.localPoint1);
                     }
                     _loc2_ = _loc5_.GetLinearVelocityFromLocalPoint(_loc4_.localPoint1);
                     _loc3_ = _loc6_.GetLinearVelocityFromLocalPoint(_loc4_.localPoint2);
                     while(true)
                     {
                        while(true)
                        {
                           if(_loc15_)
                           {
                              while(true)
                              {
                                 §§push(_loc7_.velocity);
                                 §§push(_loc3_.x);
                                 if(!_loc14_)
                                 {
                                    §§push(_loc2_.x);
                                    if(!_loc15_)
                                    {
                                       break;
                                    }
                                    §§push(§§pop() - §§pop());
                                 }
                                 §§push(_loc3_.y);
                                 if(!_loc14_)
                                 {
                                    §§push(§§pop() - _loc2_.y);
                                 }
                                 break;
                              }
                              §§pop().Set(§§pop(),§§pop());
                              if(_loc15_)
                              {
                                 _loc7_.normal.SetV(this.m0.normal);
                                 while(true)
                                 {
                                    if(!(_loc14_ && Boolean(param1)))
                                    {
                                       _loc7_.separation = _loc4_.separation;
                                       if(!_loc14_)
                                       {
                                          _loc7_.id.key = _loc4_.id._key;
                                          if(!(_loc15_ || Boolean(_loc2_)))
                                          {
                                             break;
                                          }
                                       }
                                    }
                                    param1.Remove(_loc7_);
                                    break;
                                 }
                              }
                           }
                           §§goto(addr0536);
                        }
                        §§goto(addr045d);
                     }
                  }
                  break loop4;
               }
               if(!(_loc15_ || Boolean(_loc2_)))
               {
                  break;
               }
               §§push(0);
            }
            _loc8_ = §§pop();
            break;
         }
         loop0:
         while(true)
         {
            §§push(_loc8_);
            if(!_loc15_)
            {
               break;
            }
            §§push(this.m_manifold.pointCount);
            if(!_loc14_)
            {
               if(§§pop() >= §§pop())
               {
                  if(!_loc15_)
                  {
                     break loop4;
                  }
                  m_manifoldCount = 1;
                  §§goto(addr041c);
               }
               else
               {
                  §§push(this.m_manifold.points);
                  if(!_loc14_)
                  {
                     §§push(_loc8_);
                     if(_loc15_ || Boolean(this))
                     {
                        _loc10_ = §§pop()[§§pop()];
                        _loc10_.normalImpulse = 0;
                        if(_loc15_ || Boolean(_loc3_))
                        {
                           _loc10_.tangentImpulse = 0;
                        }
                        _loc11_ = false;
                        if(!_loc14_)
                        {
                           §§push(_loc10_.id._key);
                           if(!_loc14_)
                           {
                              §§push(uint(§§pop()));
                           }
                           _loc12_ = §§pop();
                           §§push(0);
                           if(!(_loc14_ && Boolean(_loc3_)))
                           {
                              _loc13_ = §§pop();
                              while(true)
                              {
                                 _loc13_++;
                              }
                              break;
                              addr02e4:
                           }
                           loop8:
                           while(true)
                           {
                              loop9:
                              while(true)
                              {
                                 loop12:
                                 while(true)
                                 {
                                    if(§§pop() < this.m0.pointCount)
                                    {
                                       if(_loc9_[_loc13_] == true)
                                       {
                                          if(_loc14_ && Boolean(_loc2_))
                                          {
                                             addr02f1:
                                             while(true)
                                             {
                                                §§push(_loc11_);
                                                if(!(_loc14_ && Boolean(_loc3_)))
                                                {
                                                   §§push(false);
                                                   if(!(_loc14_ && Boolean(this)))
                                                   {
                                                      §§push(§§pop() == §§pop());
                                                      if(_loc14_)
                                                      {
                                                         break loop12;
                                                      }
                                                      var _temp_22:* = §§pop();
                                                      §§push(_temp_22);
                                                      §§push(_temp_22);
                                                   }
                                                   if(!§§pop())
                                                   {
                                                      break;
                                                   }
                                                   if(_loc15_ || Boolean(param1))
                                                   {
                                                      break loop12;
                                                   }
                                                }
                                                addr033a:
                                                §§push(!§§pop());
                                                break;
                                             }
                                             addr033b:
                                             if(§§pop())
                                             {
                                                break loop9;
                                             }
                                             §§goto(addr03e7);
                                          }
                                       }
                                       else
                                       {
                                          _loc4_ = this.m0.points[_loc13_];
                                          if(_loc4_.id._key == _loc12_)
                                          {
                                             if(_loc15_)
                                             {
                                                _loc9_[_loc13_] = true;
                                                _loc10_.normalImpulse = _loc4_.normalImpulse;
                                                _loc10_.tangentImpulse = _loc4_.tangentImpulse;
                                             }
                                             §§push(true);
                                             if(!_loc15_)
                                             {
                                                break;
                                             }
                                             _loc11_ = §§pop();
                                             if(param1 != null)
                                             {
                                                if(_loc14_)
                                                {
                                                   break loop9;
                                                }
                                                _loc7_.position = _loc5_.GetWorldPoint(_loc10_.localPoint1);
                                                §§push(_loc5_.GetLinearVelocityFromLocalPoint(_loc10_.localPoint1));
                                                if(_loc14_ && Boolean(param1))
                                                {
                                                   break loop8;
                                                }
                                                _loc2_ = §§pop();
                                                _loc3_ = _loc6_.GetLinearVelocityFromLocalPoint(_loc10_.localPoint2);
                                                loop14:
                                                while(true)
                                                {
                                                   if(_loc15_)
                                                   {
                                                      while(true)
                                                      {
                                                         §§push(_loc7_.velocity);
                                                         §§push(_loc3_.x);
                                                         if(!(_loc14_ && Boolean(_loc3_)))
                                                         {
                                                            §§push(_loc2_.x);
                                                            if(_loc14_)
                                                            {
                                                               break;
                                                            }
                                                            §§push(§§pop() - §§pop());
                                                         }
                                                         §§push(_loc3_.y);
                                                         if(_loc15_)
                                                         {
                                                            break;
                                                         }
                                                         addr0270:
                                                         §§pop().Set(§§pop(),§§pop());
                                                         if(!(_loc15_ || Boolean(_loc3_)))
                                                         {
                                                            break loop14;
                                                         }
                                                      }
                                                      §§goto(addr0270);
                                                   }
                                                   _loc7_.normal.SetV(this.m_manifold.normal);
                                                   if(_loc15_ || Boolean(_loc3_))
                                                   {
                                                      break;
                                                   }
                                                }
                                                _loc7_.separation = _loc10_.separation;
                                                if(!(_loc14_ && Boolean(param1)))
                                                {
                                                   _loc7_.id.key = _loc12_;
                                                   if(_loc15_ || Boolean(_loc2_))
                                                   {
                                                      param1.Persist(_loc7_);
                                                   }
                                                }
                                             }
                                             §§goto(addr02f1);
                                          }
                                       }
                                       _loc13_++;
                                       §§goto(addr02e4);
                                    }
                                    §§goto(addr02f1);
                                 }
                                 §§pop();
                                 if(_loc14_)
                                 {
                                    continue loop0;
                                 }
                                 §§push(param1 == null);
                                 if(_loc15_)
                                 {
                                    §§goto(addr033a);
                                 }
                                 §§goto(addr033b);
                              }
                              _loc7_.position = _loc5_.GetWorldPoint(_loc10_.localPoint1);
                              §§push(_loc5_.GetLinearVelocityFromLocalPoint(_loc10_.localPoint1));
                              break;
                           }
                           _loc2_ = §§pop();
                           _loc3_ = _loc6_.GetLinearVelocityFromLocalPoint(_loc10_.localPoint2);
                           loop10:
                           while(true)
                           {
                              if(!_loc14_)
                              {
                                 while(true)
                                 {
                                    §§push(_loc7_.velocity);
                                    §§push(_loc3_.x);
                                    if(!_loc14_)
                                    {
                                       §§push(_loc2_.x);
                                       if(!(_loc15_ || Boolean(_loc3_)))
                                       {
                                          break;
                                       }
                                       §§push(§§pop() - §§pop());
                                    }
                                    §§push(_loc3_.y);
                                    if(!(_loc14_ && Boolean(param1)))
                                    {
                                       break;
                                    }
                                    addr03a5:
                                    §§pop().Set(§§pop(),§§pop());
                                    if(_loc15_)
                                    {
                                       _loc7_.normal.SetV(this.m_manifold.normal);
                                       if(!_loc15_)
                                       {
                                          break loop10;
                                       }
                                    }
                                 }
                                 §§goto(addr03a5);
                              }
                              _loc7_.separation = _loc10_.separation;
                              if(!_loc14_)
                              {
                                 break;
                              }
                              addr03e0:
                              param1.Add(_loc7_);
                              addr03e7:
                              _loc8_++;
                              continue loop0;
                           }
                           _loc7_.id.key = _loc12_;
                           if(!_loc14_)
                           {
                              §§goto(addr03e0);
                           }
                           §§goto(addr03e7);
                        }
                        §§goto(addr02e4);
                     }
                  }
                  else
                  {
                     §§goto(addr0464);
                  }
                  §§goto(addr0466);
               }
            }
            §§goto(addr0541);
         }
         §§goto(addr053a);
      }
      
      override public function GetManifolds() : Array
      {
         return this.m_manifolds;
      }
   }
}

