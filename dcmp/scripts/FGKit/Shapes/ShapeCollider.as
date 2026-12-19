package FGKit.Shapes
{
   import Box2D.Collision.Shapes.b2CircleShape;
   import Box2D.Collision.Shapes.b2PolygonShape;
   import Box2D.Collision.Shapes.b2Shape;
   import Box2D.Collision.b2Collision;
   import Box2D.Collision.b2Manifold;
   import Box2D.Collision.b2ManifoldPoint;
   import Box2D.Collision.b2Segment;
   import Box2D.Common.Math.b2Vec2;
   import Box2D.Common.Math.b2XForm;
   import FGKit.Utils;
   import flash.errors.IllegalOperationError;
   import flash.geom.Matrix;
   import flash.geom.Point;
   
   public class ShapeCollider
   {
      
      private static var m_manifold:b2Manifold;
      
      private static var transform1:b2XForm;
      
      private static var transform2:b2XForm;
      
      private static var s_tempVec:b2Vec2;
      
      private static var s_testSegment:b2Segment;
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      while(true)
      {
         if(!_loc2_)
         {
            m_manifold = new b2Manifold();
            if(!(_loc2_ && _loc1_))
            {
               transform1 = new b2XForm();
               if(!_loc1_)
               {
                  break;
               }
            }
         }
         transform2 = new b2XForm();
         if(_loc1_ || _loc1_)
         {
            s_tempVec = new b2Vec2();
            if(!_loc1_)
            {
               break;
            }
         }
         s_testSegment = new b2Segment();
         break;
      }
      
      public function ShapeCollider()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_ || _loc1_)
         {
            super();
         }
      }
      
      public static function TestPoint(param1:Shape, param2:Matrix, param3:Point) : Boolean
      {
         §§push(false);
         var _loc7_:Boolean = true;
         var _loc8_:* = §§pop();
         var _loc4_:b2Shape = null;
         var _loc5_:int = 0;
         var _loc6_:* = param1.GetB2Shapes();
         do
         {
            loop0:
            for each(_loc4_ in _loc6_)
            {
               §§push(_loc4_ is b2PolygonShape);
               if(_loc7_)
               {
                  if(!§§pop())
                  {
                     throw new IllegalOperationError("Non polygon shapes not supported");
                  }
                  while(true)
                  {
                     if(_loc7_ || Boolean(param3))
                     {
                        Utils.MatrixTob2Matrix(param2,transform1);
                        §§push(s_tempVec);
                        if(!(_loc7_ || Boolean(param1)))
                        {
                           break;
                        }
                        §§pop().x = param3.x;
                        if(_loc8_)
                        {
                           break loop0;
                        }
                     }
                     §§push(s_tempVec);
                     break;
                  }
                  §§pop().y = param3.y;
                  §§push((_loc4_ as b2PolygonShape).TestPoint(transform1,s_tempVec));
                  if(_loc8_ && Boolean(param1))
                  {
                     §§goto(addr00aa);
                  }
               }
            }
            return false;
         }
         while(!§§pop());
         addr00aa:
         true;
         return §§pop();
      }
      
      public static function CastRay(param1:Shape, param2:Matrix, param3:Point, param4:Point, param5:Point) : Number
      {
         §§push(false);
         var _loc11_:Boolean = true;
         var _loc12_:* = §§pop();
         var _loc6_:Number = NaN;
         var _loc7_:b2Shape = null;
         var _loc8_:Array = null;
         if(!(_loc12_ && Boolean(param3)))
         {
            _loc6_ = Number.MAX_VALUE;
         }
         for each(_loc7_ in param1.GetB2Shapes())
         {
            if(!(_loc7_ is b2PolygonShape))
            {
               throw new IllegalOperationError("Non polygon shapes not supported");
            }
            if(!(_loc12_ && Boolean(param2)))
            {
               Utils.MatrixTob2Matrix(param2,transform1);
               if(_loc11_)
               {
                  _loc8_ = [];
                  if(!_loc12_)
                  {
                     loop1:
                     while(true)
                     {
                        while(true)
                        {
                           §§push(s_testSegment);
                           if(_loc11_ || Boolean(ShapeCollider))
                           {
                              §§push(§§pop().p1);
                              if(!_loc11_)
                              {
                                 break;
                              }
                              §§pop().x = param3.x;
                              §§push(s_testSegment);
                              if(!(_loc11_ || Boolean(param2)))
                              {
                                 break loop1;
                              }
                           }
                           loop3:
                           while(true)
                           {
                              §§push(§§pop().p2);
                              if(_loc11_ || Boolean(ShapeCollider))
                              {
                                 §§pop().x = param4.x;
                                 if(!(_loc11_ || Boolean(param2)))
                                 {
                                    break;
                                 }
                                 §§push(s_testSegment);
                                 if(!(_loc12_ && Boolean(param3)))
                                 {
                                    break loop1;
                                 }
                                 §§push(§§pop().p2);
                              }
                              §§pop().y = param4.y;
                              if((_loc7_ as b2PolygonShape).TestSegment(transform1,_loc8_,s_tempVec,s_testSegment,Math.min(_loc6_,1)))
                              {
                                 while(true)
                                 {
                                    if(_loc11_ || Boolean(param2))
                                    {
                                       break loop3;
                                    }
                                    addr0176:
                                    param5.y = s_tempVec.y;
                                    break;
                                 }
                              }
                           }
                           _loc6_ = Number(_loc8_[0]);
                           while(true)
                           {
                              if(!(_loc12_ && Boolean(param1)))
                              {
                                 if(param5 == null)
                                 {
                                    break;
                                 }
                                 if(!_loc11_)
                                 {
                                    break;
                                 }
                              }
                              param5.x = s_tempVec.x;
                              if(!(_loc11_ || Boolean(param3)))
                              {
                                 break;
                              }
                              §§goto(addr0176);
                           }
                        }
                        §§pop().y = param3.y;
                        §§goto(addr0101);
                     }
                     §§push(§§pop().p1);
                     break loop2;
                  }
               }
            }
         }
         return _loc6_;
      }
      
      public static function Collide(param1:Shape, param2:Matrix, param3:Shape, param4:Matrix, param5:Vector.<ShapeContact>) : int
      {
         var _temp_1:* = true;
         var _loc16_:Boolean = false;
         var _loc17_:Boolean = _temp_1;
         var _loc6_:b2Shape = null;
         var _loc7_:b2Shape = null;
         var _loc8_:* = 0;
         var _loc9_:* = 0;
         var _loc10_:ShapeContact = null;
         var _loc11_:b2ManifoldPoint = null;
         for each(_loc6_ in param1.GetB2Shapes())
         {
            if(_loc17_)
            {
               var _loc14_:int = 0;
               if(_loc17_ || Boolean(ShapeCollider))
               {
                  loop1:
                  for each(_loc7_ in param3.GetB2Shapes())
                  {
                     Utils.MatrixTob2Matrix(param2,transform1);
                     Utils.MatrixTob2Matrix(param4,transform2);
                     loop3:
                     while(true)
                     {
                        if(!(_loc16_ && Boolean(param3)))
                        {
                           var _temp_4:* = _loc6_ is b2PolygonShape;
                           loop4:
                           while(true)
                           {
                              loop5:
                              while(true)
                              {
                                 loop6:
                                 while(true)
                                 {
                                    while(true)
                                    {
                                       §§push(_temp_4);
                                       §§push(_temp_4);
                                       if(_loc17_)
                                       {
                                          if(§§pop())
                                          {
                                             §§pop();
                                             §§push(_loc7_ is b2PolygonShape);
                                             if(_loc16_ && Boolean(param1))
                                             {
                                                break;
                                             }
                                          }
                                          if(§§pop())
                                          {
                                             if(!(_loc17_ || Boolean(param1)))
                                             {
                                                continue loop1;
                                             }
                                             b2Collision.b2CollidePolygons(m_manifold,_loc6_ as b2PolygonShape,transform1,_loc7_ as b2PolygonShape,transform2);
                                             while(true)
                                             {
                                                if(!_loc16_)
                                                {
                                                   break loop6;
                                                }
                                                §§goto(addr01fb);
                                             }
                                             §§goto(addr0203);
                                          }
                                          else
                                          {
                                             §§push(_loc6_ is b2PolygonShape);
                                             if(_loc16_ && Boolean(param1))
                                             {
                                                break loop5;
                                             }
                                             var _temp_11:* = §§pop();
                                             §§push(_temp_11);
                                             §§push(_temp_11);
                                             if(!(_loc17_ || Boolean(ShapeCollider)))
                                             {
                                                break loop4;
                                             }
                                          }
                                       }
                                       if(§§pop())
                                       {
                                          §§pop();
                                          §§push(Boolean(_loc7_ as b2CircleShape));
                                          if(_loc17_ || Boolean(ShapeCollider))
                                          {
                                             break;
                                          }
                                          addr0177:
                                          var _temp_14:* = §§pop();
                                          §§push(_temp_14);
                                          §§push(_temp_14);
                                          break loop4;
                                       }
                                       break;
                                    }
                                    if(§§pop())
                                    {
                                       b2Collision.b2CollidePolygonAndCircle(m_manifold,_loc6_ as b2PolygonShape,transform1,_loc7_ as b2CircleShape,transform2);
                                       break;
                                    }
                                    §§push(_loc6_ is b2CircleShape);
                                    if(_loc16_ && Boolean(param3))
                                    {
                                       break loop5;
                                    }
                                    §§goto(addr0177);
                                 }
                                 §§push(m_manifold.pointCount);
                                 if(_loc17_ || Boolean(param2))
                                 {
                                    §§push(int(§§pop()));
                                    if(!(_loc17_ || Boolean(param1)))
                                    {
                                       break loop3;
                                    }
                                    _loc8_ = §§pop();
                                    addr01fb:
                                    §§push(0);
                                    if(!_loc17_)
                                    {
                                       break loop3;
                                    }
                                 }
                                 addr0203:
                                 _loc9_ = §§pop();
                              }
                              if(§§pop())
                              {
                                 b2Collision.b2CollidePolygonAndCircle(m_manifold,_loc7_ as b2PolygonShape,transform2,_loc6_ as b2CircleShape,transform1);
                                 break loop6;
                              }
                              b2Collision.b2CollideCircles(m_manifold,_loc6_ as b2CircleShape,transform1,_loc7_ as b2CircleShape,transform2);
                              if(!(_loc16_ && Boolean(param3)))
                              {
                                 break loop6;
                              }
                           }
                           if(§§pop())
                           {
                              if(_loc17_)
                              {
                                 §§pop();
                                 §§push(Boolean(_loc7_ as b2PolygonShape));
                              }
                           }
                           break loop5;
                        }
                        while(true)
                        {
                           §§push(_loc9_);
                           break loop3;
                        }
                        §§goto(addr0203);
                        addr0290:
                     }
                     if(§§pop() >= _loc8_)
                     {
                        continue;
                     }
                     _loc10_ = new ShapeContact();
                     _loc11_ = m_manifold.points[_loc9_];
                     _loc10_.position.x = _loc11_.localPoint1.x;
                     _loc10_.position.y = _loc11_.localPoint1.y;
                     _loc10_.normal.x = m_manifold.normal.x;
                     m_manifold.normal.y;
                     if(!(_loc16_ && Boolean(ShapeCollider)))
                     {
                        _loc10_.normal.y = m_manifold.normal.y;
                        if(!_loc16_)
                        {
                           §§push(_loc10_);
                           §§push(_loc11_.separation);
                           if(_loc17_)
                           {
                              §§push(-§§pop());
                           }
                           §§pop().depth = §§pop();
                           param5.push(_loc10_);
                        }
                     }
                     _loc9_++;
                     §§goto(addr0290);
                  }
               }
            }
         }
         return param5.length;
      }
   }
}

