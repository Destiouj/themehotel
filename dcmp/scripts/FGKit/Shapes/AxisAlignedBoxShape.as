package FGKit.Shapes
{
   import Box2D.Collision.Shapes.b2PolygonDef;
   import Box2D.Collision.Shapes.b2PolygonShape;
   import Box2D.Collision.Shapes.b2Shape;
   import flash.geom.Rectangle;
   
   public class AxisAlignedBoxShape extends Shape
   {
      
      private var m_b2Shapes:Vector.<b2Shape>;
      
      private var m_rectangle:Rectangle;
      
      public function AxisAlignedBoxShape(param1:Rectangle = null)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || Boolean(this))
         {
            this.m_b2Shapes = new Vector.<b2Shape>();
            while(true)
            {
               if(_loc2_)
               {
                  super();
                  if(!_loc2_)
                  {
                     break;
                  }
                  if(param1 == null)
                  {
                     break;
                  }
                  if(_loc3_)
                  {
                     break;
                  }
               }
               this.SetRectangle(param1);
               break;
            }
         }
      }
      
      public function SetRectangle(param1:Rectangle) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(!(_loc3_ && Boolean(this)))
         {
            this.m_rectangle = param1.clone();
         }
         var _loc2_:b2PolygonDef = new b2PolygonDef();
         _loc2_.vertexCount = 4;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               loop3:
               while(true)
               {
                  §§push(_loc2_.vertices);
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§push(0);
                     if(_loc3_)
                     {
                        break;
                     }
                     §§pop()[§§pop()].x = param1.left;
                     if(!(_loc4_ || Boolean(this)))
                     {
                        break loop1;
                     }
                     §§push(_loc2_.vertices);
                     if(_loc3_)
                     {
                        break loop0;
                     }
                  }
                  while(true)
                  {
                     §§push(0);
                     if(_loc4_ || Boolean(this))
                     {
                        break loop3;
                     }
                     §§goto(addr00e7);
                  }
                  §§goto(addr011a);
               }
               §§pop()[§§pop()].y = param1.top;
               while(true)
               {
                  §§push(_loc2_.vertices);
                  if(!_loc3_)
                  {
                     §§pop()[1].x = param1.right;
                     §§push(_loc2_.vertices);
                     if(!(_loc4_ || Boolean(this)))
                     {
                        break loop0;
                     }
                     §§pop()[1].y = param1.top;
                     §§push(_loc2_.vertices);
                     if(_loc4_)
                     {
                        break loop0;
                     }
                     §§goto(addr0128);
                  }
                  §§goto(addr010b);
               }
               §§goto(addr011a);
            }
            this.m_b2Shapes = new Vector.<b2Shape>();
            §§goto(addr015d);
         }
         while(true)
         {
            §§push(2);
            if(_loc4_ || Boolean(this))
            {
               addr00e7:
               §§pop()[§§pop()].x = param1.right;
               _loc2_.vertices[2].y = param1.bottom;
               if(!_loc4_)
               {
                  break loop1;
               }
               §§push(_loc2_.vertices);
               §§push(3);
               if(_loc3_ && _loc3_)
               {
                  break;
               }
            }
            addr011a:
            §§pop()[§§pop()].x = param1.left;
            addr0128:
            §§push(_loc2_.vertices);
            §§push(3);
            break;
         }
         §§pop()[§§pop()].y = param1.bottom;
         if(_loc4_ || _loc3_)
         {
            break loop1;
         }
         addr015d:
         this.m_b2Shapes.push(new b2PolygonShape(_loc2_));
      }
      
      public function GetRectangle() : Rectangle
      {
         return this.m_rectangle;
      }
      
      override public function GetLocalBounds() : Rectangle
      {
         return this.m_rectangle;
      }
      
      override public function GetB2Shapes() : Vector.<b2Shape>
      {
         return this.m_b2Shapes;
      }
      
      override public function Clone() : Shape
      {
         return new AxisAlignedBoxShape(this.m_rectangle);
      }
   }
}

