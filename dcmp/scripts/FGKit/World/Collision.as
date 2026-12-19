package FGKit.World
{
   import FGKit.Graphics.ShapeGraphic;
   import FGKit.Shapes.AxisAlignedBoxShape;
   import FGKit.Shapes.CircleShape;
   import FGKit.Shapes.PolygonShape;
   import FGKit.Shapes.Shape;
   import flash.errors.IllegalOperationError;
   
   public class Collision
   {
      
      public static var WALL:int = 1;
      
      public static var PLAYER_DAMAGE:int = 2;
      
      public static var PLAYER_INTERACTION:int = 4;
      
      public static var PLAYER:int = 8;
      
      public static var FLOOR:int = 128;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      if(_loc2_)
      {
         WALL = 1;
         while(true)
         {
            if(_loc2_)
            {
               PLAYER_DAMAGE = 2;
               if(_loc1_ && _loc2_)
               {
                  break;
               }
            }
            PLAYER_INTERACTION = 4;
            if(!(_loc1_ && Boolean(Collision)))
            {
               PLAYER = 8;
               if(_loc1_)
               {
                  break;
               }
            }
            FLOOR = 128;
            break;
         }
      }
      
      private var m_shape:Shape;
      
      public var typeMask:int;
      
      private var m_createFromGraphic:Boolean = true;
      
      public var enabled:Boolean = true;
      
      public function Collision()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!(_loc1_ && _loc2_))
         {
            this.typeMask = WALL;
            if(_loc2_ || _loc1_)
            {
               super();
            }
         }
      }
      
      public function SetTypeMask(param1:int) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_)
         {
            this.typeMask = param1;
         }
      }
      
      public function GetTypeMask() : int
      {
         return this.typeMask;
      }
      
      public function SetShape(param1:Shape) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!_loc3_)
         {
            this.m_shape = param1;
         }
      }
      
      public function GetShape() : Shape
      {
         return this.m_shape;
      }
      
      public function IsCreatedFromGraphic() : Boolean
      {
         return this.m_createFromGraphic;
      }
      
      public function SetCreatedFromGraphic(param1:Boolean) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!_loc2_)
         {
            this.m_createFromGraphic = param1;
         }
      }
      
      public function OnGraphicShapeChanged(param1:Graphic) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  §§push(this.m_createFromGraphic);
                  if(_loc3_ || _loc3_)
                  {
                     if(!§§pop())
                     {
                        return;
                     }
                     §§push(this.m_shape);
                     if(_loc2_)
                     {
                        break loop1;
                     }
                     §§push(§§pop() is PolygonShape);
                     if(!(_loc3_ || _loc3_))
                     {
                        break loop0;
                     }
                     while(true)
                     {
                        if(§§pop())
                        {
                           §§push(param1 is ShapeGraphic);
                           if(_loc3_)
                           {
                              if(§§pop())
                              {
                                 if(_loc2_)
                                 {
                                    break loop2;
                                 }
                                 (this.m_shape as PolygonShape).SetPoints((param1 as ShapeGraphic).GetRenderPoints(),true);
                              }
                              else
                              {
                                 §§push(this.m_shape);
                                 if(!_loc3_)
                                 {
                                    addr00ae:
                                    §§push(§§pop() is CircleShape);
                                    if(_loc3_)
                                    {
                                       break;
                                    }
                                    break loop0;
                                 }
                                 (§§pop() as PolygonShape).SetRectangle(param1.GetLocalBounds());
                              }
                              break loop2;
                           }
                           break;
                        }
                        §§push(this.m_shape);
                        §§goto(addr00ae);
                     }
                  }
                  if(§§pop())
                  {
                     if(!_loc2_)
                     {
                        (this.m_shape as CircleShape).SetRadius(param1.GetWidth() / 2);
                     }
                     break;
                  }
                  §§push(this.m_shape);
                  break loop1;
               }
               §§goto(addr011b);
            }
            §§push(§§pop() is AxisAlignedBoxShape);
            break;
         }
         if(§§pop())
         {
            if(!(_loc2_ && _loc3_))
            {
               (this.m_shape as AxisAlignedBoxShape).SetRectangle(param1.GetLocalBounds());
            }
            addr011b:
            return;
         }
         throw new IllegalOperationError("Unknown shape class");
      }
      
      public function Clone() : Collision
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         var _loc1_:Collision = new Collision();
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.m_shape = this.m_shape.Clone();
                  if(!(_loc3_ || Boolean(_loc1_)))
                  {
                     break;
                  }
                  _loc1_.typeMask = this.typeMask;
                  if(_loc2_)
                  {
                     break loop0;
                  }
               }
               _loc1_.m_createFromGraphic = this.m_createFromGraphic;
               if(_loc3_ || _loc3_)
               {
                  break;
               }
               break loop0;
            }
            _loc1_.enabled = this.enabled;
            break;
         }
         return _loc1_;
      }
      
      public function IsEnabled() : Boolean
      {
         return this.enabled;
      }
      
      public function SetEnabled(param1:Boolean) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || _loc2_)
         {
            this.enabled = param1;
         }
      }
   }
}

