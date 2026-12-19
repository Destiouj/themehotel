package Box2D.Collision.Shapes
{
   import Box2D.Common.*;
   import Box2D.Common.Math.*;
   
   public class b2PolygonDef extends b2ShapeDef
   {
      
      private static var s_mat:b2Mat22;
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      if(!_loc2_)
      {
         s_mat = new b2Mat22();
      }
      
      public var vertices:Array;
      
      public var vertexCount:int;
      
      public function b2PolygonDef()
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(!_loc2_)
            {
               this.vertices = new Array(b2Settings.b2_maxPolygonVertices);
               if(!(_loc2_ && _loc2_))
               {
                  super();
                  if(_loc2_ && _loc2_)
                  {
                     break;
                  }
               }
               type = b2Shape.e_polygonShape;
               if(_loc2_ && _loc2_)
               {
                  break;
               }
            }
            this.vertexCount = 0;
            break;
         }
         var _loc1_:int = 0;
         while(_loc1_ < b2Settings.b2_maxPolygonVertices)
         {
            this.vertices[_loc1_] = new b2Vec2();
            if(!_loc2_)
            {
               _loc1_++;
               if(!(_loc3_ || Boolean(this)))
               {
                  break;
               }
            }
         }
      }
      
      public function SetAsBox(param1:Number, param2:Number) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         if(!(_loc4_ && Boolean(param2)))
         {
            this.vertexCount = 4;
            loop0:
            while(true)
            {
               loop1:
               while(true)
               {
                  while(true)
                  {
                     if(!(_loc4_ && Boolean(this)))
                     {
                        §§push(this.vertices);
                        if(_loc4_ && _loc3_)
                        {
                           break;
                        }
                        §§push(0);
                        if(_loc4_ && Boolean(param1))
                        {
                           break loop1;
                        }
                        §§pop()[§§pop()].Set(-param1,-param2);
                        if(_loc4_ && Boolean(param1))
                        {
                           break loop0;
                        }
                     }
                     §§push(this.vertices);
                     if(_loc3_)
                     {
                        §§push(1);
                        if(_loc4_)
                        {
                           break loop1;
                        }
                        §§pop()[§§pop()].Set(param1,-param2);
                        if(_loc4_)
                        {
                           break loop0;
                        }
                        §§push(this.vertices);
                        if(!(_loc4_ && Boolean(param2)))
                        {
                           break;
                        }
                     }
                     §§goto(addr00d6);
                  }
                  §§push(2);
                  if(!_loc4_)
                  {
                     break;
                  }
                  §§goto(addr00d8);
               }
               §§pop()[§§pop()].Set(param1,param2);
               if(_loc3_)
               {
                  addr00d8:
                  this.vertices[3].Set(-param1,param2);
                  addr00d6:
               }
               break;
            }
         }
         break loop0;
      }
      
      public function SetAsOrientedBox(param1:Number, param2:Number, param3:b2Vec2 = null, param4:Number = 0) : void
      {
         var _temp_1:* = true;
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = _temp_1;
         var _loc5_:b2Vec2 = null;
         var _loc6_:b2Mat22 = null;
         var _loc7_:int = 0;
         loop1:
         while(true)
         {
            loop2:
            while(true)
            {
               while(true)
               {
                  if(!_loc8_)
                  {
                     this.vertexCount = 4;
                     §§push(this.vertices);
                     if(_loc8_)
                     {
                        break;
                     }
                     §§push(0);
                     if(!(_loc8_ && Boolean(param3)))
                     {
                        §§pop()[§§pop()].Set(-param1,-param2);
                        §§push(this.vertices);
                        if(_loc8_)
                        {
                           break;
                        }
                        §§push(1);
                        if(!(_loc9_ || Boolean(param3)))
                        {
                           break loop2;
                        }
                     }
                     §§pop()[§§pop()].Set(param1,-param2);
                     if(!_loc9_)
                     {
                        break loop1;
                     }
                  }
                  §§push(this.vertices);
                  if(!(_loc8_ && Boolean(param1)))
                  {
                     §§push(2);
                     if(_loc9_ || Boolean(param3))
                     {
                        §§pop()[§§pop()].Set(param1,param2);
                        break loop1;
                     }
                     break loop2;
                  }
                  break;
               }
               §§goto(addr00b0);
            }
            §§pop()[§§pop()].Set(-param1,param2);
            loop4:
            while(true)
            {
               if(_loc9_)
               {
                  if(!param3)
                  {
                     break;
                  }
               }
               _loc5_ = param3;
               _loc6_ = s_mat;
               _loc6_.Set(param4);
               if(_loc9_ || Boolean(this))
               {
                  _loc7_ = 0;
               }
               loop0:
               while(true)
               {
                  if(_loc7_ >= this.vertexCount)
                  {
                     break loop4;
                  }
                  param3 = this.vertices[_loc7_];
                  while(true)
                  {
                     if(!(_loc8_ && Boolean(this)))
                     {
                        §§push(_loc5_.x);
                        if(!(_loc8_ && Boolean(param2)))
                        {
                           loop6:
                           while(true)
                           {
                              while(true)
                              {
                                 §§push(_loc6_.col1.x);
                                 if(_loc9_)
                                 {
                                    §§push(param3.x);
                                    if(!(_loc9_ || Boolean(param2)))
                                    {
                                       break;
                                    }
                                    §§push(§§pop() * §§pop());
                                    if(_loc8_ && Boolean(param3))
                                    {
                                       break loop6;
                                    }
                                 }
                                 §§push(_loc6_.col2.x);
                                 if(!(_loc8_ && Boolean(this)))
                                 {
                                    break;
                                 }
                                 addr016e:
                                 §§push(§§pop() + §§pop());
                                 break loop6;
                              }
                              §§goto(addr016e);
                           }
                           §§push(§§pop() + §§pop());
                           if(!(_loc8_ && Boolean(param3)))
                           {
                              §§push(Number(§§pop()));
                           }
                        }
                        param1 = §§pop();
                        if(!(_loc9_ || Boolean(param1)))
                        {
                           continue loop0;
                        }
                        §§push(param3);
                        §§push(_loc5_.y);
                        if(!_loc8_)
                        {
                           §§push(_loc6_.col1.y);
                           if(_loc9_ || Boolean(this))
                           {
                              loop8:
                              while(true)
                              {
                                 while(true)
                                 {
                                    §§push(param3.x);
                                    if(_loc9_ || Boolean(param3))
                                    {
                                       §§push(§§pop() * §§pop());
                                       if(!_loc9_)
                                       {
                                          break;
                                       }
                                       §§push(_loc6_.col2.y);
                                       if(_loc8_)
                                       {
                                          break loop8;
                                       }
                                    }
                                    §§push(§§pop() * param3.y);
                                    break loop8;
                                 }
                              }
                              §§push(§§pop() + §§pop());
                              break loop9;
                           }
                           §§push(§§pop() + §§pop());
                        }
                        §§pop().y = §§pop();
                        if(!_loc9_)
                        {
                           break;
                        }
                     }
                     param3.x = param1;
                     if(_loc9_ || Boolean(param3))
                     {
                        break;
                     }
                     continue loop0;
                  }
                  _loc7_++;
               }
               break;
            }
            return;
         }
         addr00b0:
         §§push(this.vertices);
         §§push(3);
         break loop2;
      }
   }
}

