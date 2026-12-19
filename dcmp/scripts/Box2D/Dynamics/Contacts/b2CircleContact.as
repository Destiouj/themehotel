package Box2D.Dynamics.Contacts
{
   import Box2D.Collision.*;
   import Box2D.Collision.Shapes.*;
   import Box2D.Common.*;
   import Box2D.Common.Math.*;
   import Box2D.Dynamics.*;
   
   public class b2CircleContact extends b2Contact
   {
      
      private static const s_evalCP:b2ContactPoint;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      if(_loc2_)
      {
         s_evalCP = new b2ContactPoint();
      }
      
      private var m_manifolds:Array;
      
      public var m_manifold:b2Manifold;
      
      private var m0:b2Manifold;
      
      public function b2CircleContact(param1:b2Shape, param2:b2Shape)
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         loop0:
         while(true)
         {
            if(_loc4_)
            {
               this.m_manifolds = [new b2Manifold()];
               if(_loc5_)
               {
                  break;
               }
            }
            this.m0 = new b2Manifold();
            while(true)
            {
               if(!_loc5_)
               {
                  super(param1,param2);
                  if(_loc4_)
                  {
                     break loop0;
                  }
                  break;
               }
               addr006f:
               §§push(this.m_manifold);
               if(!_loc5_)
               {
                  §§pop().pointCount = 0;
                  break;
               }
               §§goto(addr0082);
            }
            §§goto(addr007e);
         }
         this.m_manifold = this.m_manifolds[0];
         while(true)
         {
            if(!(_loc5_ && Boolean(_loc3_)))
            {
               §§goto(addr006f);
            }
            addr007e:
            §§goto(addr0082);
         }
         addr0082:
         var _loc3_:b2ManifoldPoint = §§pop().points[0];
         while(true)
         {
            if(_loc4_ || Boolean(this))
            {
               _loc3_.normalImpulse = 0;
               if(!(_loc4_ || Boolean(_loc3_)))
               {
                  break;
               }
            }
            _loc3_.tangentImpulse = 0;
            break;
         }
      }
      
      public static function Create(param1:b2Shape, param2:b2Shape, param3:*) : b2Contact
      {
         return new b2CircleContact(param1,param2);
      }
      
      public static function Destroy(param1:b2Contact, param2:*) : void
      {
      }
      
      override public function Evaluate(param1:b2ContactListener) : void
      {
         var _temp_1:* = true;
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = _temp_1;
         var _loc2_:b2Vec2 = null;
         var _loc3_:b2Vec2 = null;
         var _loc4_:b2ManifoldPoint = null;
         var _loc8_:b2ManifoldPoint = null;
         var _loc5_:b2Body = m_shape1.m_body;
         var _loc6_:b2Body = m_shape2.m_body;
         while(true)
         {
            if(_loc10_ || Boolean(this))
            {
               this.m0.Set(this.m_manifold);
               if(_loc9_ && Boolean(_loc2_))
               {
                  break;
               }
            }
            b2Collision.b2CollideCircles(this.m_manifold,m_shape1 as b2CircleShape,_loc5_.m_xf,m_shape2 as b2CircleShape,_loc6_.m_xf);
            break;
         }
         var _loc7_:b2ContactPoint = s_evalCP;
         _loc7_.shape1 = m_shape1;
         loop1:
         while(true)
         {
            loop2:
            while(true)
            {
               loop6:
               while(true)
               {
                  loop7:
                  while(true)
                  {
                     while(true)
                     {
                        if(!_loc9_)
                        {
                           _loc7_.shape2 = m_shape2;
                           _loc7_.friction = m_friction;
                           _loc7_.restitution = m_restitution;
                           §§push(this.m_manifold);
                           if(!(_loc10_ || Boolean(this)))
                           {
                              break;
                           }
                           §§push(§§pop().pointCount);
                           if(!_loc10_)
                           {
                              break loop7;
                           }
                           §§push(0);
                           if(!_loc10_)
                           {
                              break loop6;
                           }
                           if(§§pop() <= §§pop())
                           {
                              m_manifoldCount = 0;
                              break loop2;
                           }
                           if(!_loc10_)
                           {
                              break loop1;
                           }
                        }
                        m_manifoldCount = 1;
                        if(!_loc9_)
                        {
                           §§push(this.m_manifold);
                           break;
                        }
                        break loop2;
                     }
                     §§push(§§pop().points);
                     if(_loc10_ || Boolean(_loc3_))
                     {
                        §§push(0);
                        if(!(_loc9_ && Boolean(_loc3_)))
                        {
                           _loc8_ = §§pop()[§§pop()];
                           loop9:
                           while(true)
                           {
                              loop10:
                              while(true)
                              {
                                 if(!_loc9_)
                                 {
                                    §§push(this.m0);
                                    if(!(_loc9_ && Boolean(_loc2_)))
                                    {
                                       if(§§pop().pointCount == 0)
                                       {
                                          while(true)
                                          {
                                             if(_loc10_)
                                             {
                                                _loc8_.normalImpulse = 0;
                                                if(!(_loc9_ && Boolean(_loc2_)))
                                                {
                                                   _loc8_.tangentImpulse = 0;
                                                   if(!(_loc10_ || Boolean(_loc3_)))
                                                   {
                                                      break;
                                                   }
                                                }
                                             }
                                             if(param1)
                                             {
                                                if(_loc10_ || Boolean(this))
                                                {
                                                   break;
                                                }
                                                addr018d:
                                                _loc2_ = _loc5_.GetLinearVelocityFromLocalPoint(_loc8_.localPoint1);
                                                _loc3_ = _loc6_.GetLinearVelocityFromLocalPoint(_loc8_.localPoint2);
                                                loop12:
                                                while(true)
                                                {
                                                   if(_loc10_ || Boolean(this))
                                                   {
                                                      while(true)
                                                      {
                                                         §§push(_loc7_.velocity);
                                                         §§push(_loc3_.x);
                                                         if(_loc10_ || Boolean(param1))
                                                         {
                                                            §§push(_loc2_.x);
                                                            if(!(_loc10_ || Boolean(_loc3_)))
                                                            {
                                                               break;
                                                            }
                                                            §§push(§§pop() - §§pop());
                                                         }
                                                         §§push(_loc3_.y);
                                                         if(!(_loc9_ && Boolean(_loc3_)))
                                                         {
                                                            break;
                                                         }
                                                         addr01f4:
                                                         §§pop().Set(§§pop(),§§pop());
                                                         if(_loc10_ || Boolean(_loc2_))
                                                         {
                                                            _loc7_.normal.SetV(this.m_manifold.normal);
                                                            if(_loc9_ && Boolean(_loc3_))
                                                            {
                                                               break loop10;
                                                            }
                                                            _loc7_.separation = _loc8_.separation;
                                                            if(!(_loc10_ || Boolean(this)))
                                                            {
                                                               break loop12;
                                                            }
                                                         }
                                                      }
                                                      §§goto(addr01f4);
                                                   }
                                                   _loc7_.id.key = _loc8_.id._key;
                                                   if(_loc10_)
                                                   {
                                                      break;
                                                   }
                                                   break loop10;
                                                }
                                                param1.Add(_loc7_);
                                             }
                                             break loop10;
                                          }
                                          _loc7_.position = _loc5_.GetWorldPoint(_loc8_.localPoint1);
                                          §§goto(addr018d);
                                       }
                                       else
                                       {
                                          §§push(this.m0);
                                       }
                                    }
                                    _loc4_ = §§pop().points[0];
                                    if(_loc10_)
                                    {
                                       _loc8_.normalImpulse = _loc4_.normalImpulse;
                                       while(true)
                                       {
                                          if(!(_loc9_ && Boolean(_loc2_)))
                                          {
                                             _loc8_.tangentImpulse = _loc4_.tangentImpulse;
                                             if(_loc10_ || Boolean(_loc2_))
                                             {
                                                if(!param1)
                                                {
                                                   break loop9;
                                                }
                                                if(_loc9_)
                                                {
                                                   break;
                                                }
                                             }
                                          }
                                          _loc7_.position = _loc5_.GetWorldPoint(_loc8_.localPoint1);
                                          break;
                                       }
                                    }
                                    _loc2_ = _loc5_.GetLinearVelocityFromLocalPoint(_loc8_.localPoint1);
                                    _loc3_ = _loc6_.GetLinearVelocityFromLocalPoint(_loc8_.localPoint2);
                                    if(_loc10_)
                                    {
                                       while(true)
                                       {
                                          §§push(_loc7_.velocity);
                                          §§push(_loc3_.x);
                                          if(_loc10_ || Boolean(this))
                                          {
                                             §§push(_loc2_.x);
                                             if(_loc9_)
                                             {
                                                break;
                                             }
                                             §§push(§§pop() - §§pop());
                                          }
                                          §§push(_loc3_.y);
                                          if(_loc10_)
                                          {
                                             break;
                                          }
                                          addr0313:
                                          §§pop().Set(§§pop(),§§pop());
                                          if(_loc9_ && Boolean(_loc2_))
                                          {
                                             break loop9;
                                          }
                                          _loc7_.normal.SetV(this.m_manifold.normal);
                                          if(_loc10_)
                                          {
                                             _loc7_.separation = _loc8_.separation;
                                             if(!_loc9_)
                                             {
                                                _loc7_.id.key = _loc8_.id._key;
                                                if(_loc9_)
                                                {
                                                   break loop9;
                                                }
                                             }
                                          }
                                       }
                                       §§goto(addr0313);
                                    }
                                    param1.Persist(_loc7_);
                                    break loop9;
                                 }
                                 §§goto(addr018d);
                              }
                              break;
                           }
                           §§goto(addr0497);
                        }
                     }
                     else
                     {
                        §§goto(addr03a5);
                     }
                     §§goto(addr03a7);
                  }
                  §§goto(addr037b);
               }
               §§push(§§pop() > §§pop());
               if(_loc10_)
               {
                  var _temp_12:* = §§pop();
                  §§push(_temp_12);
                  if(_temp_12)
                  {
                     if(!(_loc9_ && Boolean(this)))
                     {
                        §§pop();
                        §§push(Boolean(param1));
                     }
                  }
               }
               if(§§pop())
               {
                  break loop1;
               }
               §§goto(addr0497);
            }
            §§push(this.m0);
            if(!_loc9_)
            {
               addr037b:
               §§push(§§pop().pointCount);
               §§push(0);
               break loop6;
            }
            §§goto(addr03a2);
         }
         addr03a7:
         _loc4_ = this.m0.points[0];
         addr03a2:
         addr03a5:
         if(_loc10_ || Boolean(_loc3_))
         {
            _loc7_.position = _loc5_.GetWorldPoint(_loc4_.localPoint1);
         }
         _loc2_ = _loc5_.GetLinearVelocityFromLocalPoint(_loc4_.localPoint1);
         _loc3_ = _loc6_.GetLinearVelocityFromLocalPoint(_loc4_.localPoint2);
         loop3:
         while(true)
         {
            while(true)
            {
               if(!(_loc9_ && Boolean(_loc2_)))
               {
                  while(true)
                  {
                     §§push(_loc7_.velocity);
                     §§push(_loc3_.x);
                     if(_loc10_)
                     {
                        §§push(_loc2_.x);
                        if(_loc9_ && Boolean(this))
                        {
                           break;
                        }
                        §§push(§§pop() - §§pop());
                     }
                     §§push(_loc3_.y);
                     if(!(_loc9_ && Boolean(this)))
                     {
                        §§push(§§pop() - _loc2_.y);
                     }
                     break;
                  }
                  §§pop().Set(§§pop(),§§pop());
                  if(_loc10_ || Boolean(this))
                  {
                     _loc7_.normal.SetV(this.m0.normal);
                     if(!(_loc10_ || Boolean(param1)))
                     {
                        break;
                     }
                     _loc7_.separation = _loc4_.separation;
                     if(!(_loc10_ || Boolean(this)))
                     {
                        break loop3;
                     }
                  }
               }
               _loc7_.id.key = _loc4_.id._key;
               if(!_loc9_)
               {
                  break loop3;
               }
               break;
            }
            addr0497:
            return;
         }
         param1.Remove(_loc7_);
         break loop4;
      }
      
      override public function GetManifolds() : Array
      {
         return this.m_manifolds;
      }
   }
}

