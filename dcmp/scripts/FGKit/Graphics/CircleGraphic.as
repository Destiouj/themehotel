package FGKit.Graphics
{
   import FGKit.Properties.IntProperty;
   import FGKit.Properties.PointProperty;
   import FGKit.Utils;
   import FGKit.World.Graphic;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class CircleGraphic extends Graphic
   {
      
      private static var s_tempMatrix:Matrix;
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      if(!_loc2_)
      {
         s_tempMatrix = new Matrix();
      }
      
      private var m_localBounds:Rectangle;
      
      public function CircleGraphic()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            while(true)
            {
               if(!(_loc1_ && _loc1_))
               {
                  this.m_localBounds = new Rectangle();
                  if(!_loc2_)
                  {
                     break;
                  }
                  super();
                  if(_loc1_ && _loc2_)
                  {
                     break;
                  }
                  AddProperty(PointProperty.Create("radius",100,100));
                  AddProperty(IntProperty.Create("lineColor",4278190080));
                  if(_loc1_ && _loc2_)
                  {
                     break loop0;
                  }
               }
               AddProperty(IntProperty.Create("fillColor",4292730333));
               if(_loc2_)
               {
                  break;
               }
               break loop0;
            }
            this.UpdateLocalBounds();
            break;
         }
      }
      
      override public function GetWidth() : int
      {
         return GetPointPropertyValue("radius").x * 2;
      }
      
      override public function GetHeight() : int
      {
         return GetPointPropertyValue("radius").y * 2;
      }
      
      private function UpdateLocalBounds() : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         var _loc1_:Point = GetPointPropertyValue("radius");
         while(true)
         {
            if(_loc2_)
            {
               this.m_localBounds.x = -_loc1_.x;
               if(_loc3_)
               {
                  break;
               }
            }
            this.m_localBounds.y = -_loc1_.y;
            if(!_loc3_)
            {
               this.m_localBounds.width = _loc1_.x * 2;
               if(_loc2_)
               {
                  this.m_localBounds.height = _loc1_.y * 2;
               }
            }
            break;
         }
      }
      
      override public function OnPropertyChanged(param1:String) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!(_loc3_ && Boolean(_loc3_)))
         {
            if(param1 == "radius")
            {
               if(_loc2_ || Boolean(_loc3_))
               {
                  this.UpdateLocalBounds();
                  if(!(_loc3_ && _loc2_))
                  {
                     dispatchEvent(new Event(Graphic.SHAPE_CHANGED));
                  }
               }
            }
         }
      }
      
      override public function GetLocalBounds() : Rectangle
      {
         return this.m_localBounds;
      }
      
      override public function Render(param1:BitmapData, param2:Matrix, param3:Matrix) : void
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         var _loc4_:Point = GetPointPropertyValue("radius");
         if(!_loc6_)
         {
            Helper.RenderEllipse(param1,new Point(0,0),new Point(_loc4_.x,_loc4_.y),GetIntPropertyValue("lineColor"),null,GetIntPropertyValue("fillColor"),1,Utils.Concat(param2,param3));
         }
      }
   }
}

