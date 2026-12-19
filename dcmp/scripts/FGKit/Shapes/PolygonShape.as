package FGKit.Shapes
{
   import Box2D.Collision.Shapes.b2PolygonDef;
   import Box2D.Collision.Shapes.b2PolygonShape;
   import Box2D.Collision.Shapes.b2Shape;
   import Box2D.Common.Math.b2Vec2;
   import FGKit.Utils;
   import com.touchmypixel.geom.Polygon;
   import com.touchmypixel.geom.Triangulator;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class PolygonShape extends Shape
   {
      
      private var m_b2Shapes:Vector.<b2Shape>;
      
      private var m_localBounds:Rectangle;
      
      private var m_points:Array;
      
      public function PolygonShape(param1:Array = null, param2:Boolean = true)
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         while(true)
         {
            if(_loc4_)
            {
               this.m_localBounds = new Rectangle(Number.NaN);
               if(!_loc4_)
               {
                  break;
               }
               super();
               if(_loc4_ || Boolean(param1))
               {
                  if(param1 == null)
                  {
                     break;
                  }
                  if(!(_loc4_ || Boolean(this)))
                  {
                     break;
                  }
               }
            }
            this.SetPoints(param1,param2);
            break;
         }
      }
      
      public function SetRectangle(param1:Rectangle) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:Array = [param1.topLeft,new Point(param1.right,param1.top),param1.bottomRight,new Point(param1.left,param1.bottom)];
         if(_loc4_ || _loc3_)
         {
            this.SetPoints(_loc2_,false);
         }
      }
      
      public function SetPoints(param1:Array, param2:Boolean) : void
      {
         §§push(false);
         var _loc12_:Boolean = true;
         var _loc13_:* = §§pop();
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         var _loc5_:Polygon = null;
         var _loc6_:b2PolygonDef = null;
         var _loc7_:* = 0;
         var _loc8_:b2PolygonDef = null;
         var _loc9_:* = 0;
         loop3:
         while(true)
         {
            if(_loc12_)
            {
               this.m_points = Utils.CloneArrayDeep(param1);
               if(!_loc13_)
               {
                  this.m_b2Shapes = new Vector.<b2Shape>();
                  if(_loc12_)
                  {
                     if(!param2)
                     {
                        break;
                     }
                  }
               }
            }
            _loc3_ = Triangulator.triangulatePolygon(param1);
            while(true)
            {
               if(!_loc13_)
               {
                  if(_loc3_ != null)
                  {
                     break;
                  }
               }
               §§push(Triangulator.triangulatePolygon(Utils.ReverseArray(param1)));
               if(_loc12_)
               {
                  _loc3_ = §§pop();
                  break;
               }
               addr009b:
               _loc4_ = §§pop();
               if(_loc4_ != null)
               {
                  var _loc10_:int = 0;
                  var _loc11_:* = _loc4_;
                  for(; §§hasnext(_loc11_,_loc10_); this.m_b2Shapes.push(new b2PolygonShape(_loc6_)))
                  {
                     _loc5_ = §§nextvalue(_loc10_,_loc11_);
                     _loc6_ = new b2PolygonDef();
                     _loc6_.vertexCount = _loc5_.nVertices;
                     if(!_loc12_)
                     {
                        continue;
                     }
                     §§push(0);
                     if(!(_loc13_ && Boolean(param1)))
                     {
                        _loc7_ = §§pop();
                        while(true)
                        {
                           _loc7_++;
                        }
                        break loop3;
                        addr014c:
                     }
                     if(§§pop() >= _loc5_.nVertices)
                     {
                        continue;
                     }
                     §§push(_loc6_.vertices);
                     if(!(_loc13_ && Boolean(param1)))
                     {
                        §§push(_loc7_);
                        if(_loc12_)
                        {
                           §§pop()[§§pop()].x = _loc5_.x[_loc7_];
                           if(_loc12_ || Boolean(this))
                           {
                              addr013b:
                              _loc6_.vertices[_loc7_].y = _loc5_.y[_loc7_];
                              addr0139:
                           }
                           _loc7_++;
                           §§goto(addr014c);
                        }
                        §§goto(addr013b);
                     }
                     §§goto(addr0139);
                  }
               }
               break loop3;
            }
            §§goto(addr009b);
         }
         while(true)
         {
            if(this.m_b2Shapes.length == 0)
            {
               if(!_loc12_)
               {
                  break;
               }
               _loc8_ = new b2PolygonDef();
               _loc8_.vertexCount = param1.length;
               §§push(0);
               if(_loc12_)
               {
                  _loc9_ = §§pop();
                  loop6:
                  while(true)
                  {
                     if(_loc12_)
                     {
                        while(true)
                        {
                           addr01ec:
                           if(_loc9_ >= param1.length)
                           {
                              break loop6;
                           }
                           while(true)
                           {
                              §§push(_loc8_.vertices);
                              if(_loc12_)
                              {
                                 §§push(_loc9_);
                                 if(!_loc12_)
                                 {
                                    break;
                                 }
                                 §§pop()[§§pop()].x = param1[_loc9_].x;
                                 §§push(_loc8_.vertices);
                              }
                              §§push(_loc9_);
                              break;
                           }
                           §§pop()[§§pop()].y = param1[_loc9_].y;
                        }
                        break;
                        addr01ea:
                     }
                     _loc9_++;
                     if(_loc13_)
                     {
                        break;
                     }
                     §§goto(addr01ea);
                  }
                  this.m_b2Shapes.push(new b2PolygonShape(_loc8_));
                  addr020d:
                  this.m_localBounds.left = Number.NaN;
                  break;
               }
               §§goto(addr01ec);
            }
            §§goto(addr020d);
         }
      }
      
      public function GetPoints() : Array
      {
         return this.m_points;
      }
      
      override public function GetLocalBounds() : Rectangle
      {
         var _temp_1:* = true;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = _temp_1;
         var _loc1_:b2PolygonShape = null;
         var _loc2_:* = 0;
         var _loc3_:b2Vec2 = null;
         loop2:
         while(true)
         {
            while(true)
            {
               if(!_loc6_)
               {
                  if(!isNaN(this.m_localBounds.left))
                  {
                     break;
                  }
                  if(!(_loc7_ || Boolean(this)))
                  {
                     break loop2;
                  }
               }
               this.m_localBounds.left = (this.m_b2Shapes[0] as b2PolygonShape).m_vertices[0].x;
               if(_loc7_ || Boolean(_loc1_))
               {
                  this.m_localBounds.top = (this.m_b2Shapes[0] as b2PolygonShape).m_vertices[0].y;
                  if(!(_loc6_ && Boolean(_loc2_)))
                  {
                     break loop2;
                  }
                  §§goto(addr00aa);
               }
               §§goto(addr00b2);
            }
            return this.m_localBounds;
         }
         this.m_localBounds.width = 0;
         if(_loc7_)
         {
            addr00aa:
            this.m_localBounds.height = 0;
         }
         addr00b2:
         for each(_loc1_ in this.m_b2Shapes)
         {
            if(_loc6_)
            {
               continue;
            }
            §§push(1);
            if(!(_loc6_ && Boolean(_loc2_)))
            {
               _loc2_ = §§pop();
               if(_loc6_)
               {
                  continue;
               }
               while(true)
               {
               }
               break loop3;
               addr0195:
            }
            if(§§pop() >= _loc1_.m_vertexCount)
            {
               continue;
            }
            _loc3_ = _loc1_.m_vertices[_loc2_];
            if(_loc7_ || Boolean(_loc3_))
            {
               this.m_localBounds.left = Math.min(this.m_localBounds.left,_loc3_.x);
               if(!_loc6_)
               {
                  this.m_localBounds.top = Math.min(this.m_localBounds.top,_loc3_.y);
                  if(!(_loc6_ && Boolean(_loc3_)))
                  {
                     this.m_localBounds.right = Math.max(this.m_localBounds.right,_loc3_.x);
                     if(!(_loc6_ && Boolean(_loc3_)))
                     {
                        addr0176:
                        this.m_localBounds.bottom = Math.max(this.m_localBounds.bottom,_loc3_.y);
                        if(!_loc6_)
                        {
                           addr0193:
                           _loc2_++;
                        }
                        §§goto(addr0195);
                     }
                     §§goto(addr0193);
                  }
                  §§goto(addr0176);
               }
            }
            §§goto(addr0195);
         }
         break loop3;
      }
      
      override public function GetB2Shapes() : Vector.<b2Shape>
      {
         return this.m_b2Shapes;
      }
      
      override public function Clone() : Shape
      {
         return new PolygonShape(this.m_points,true);
      }
   }
}

