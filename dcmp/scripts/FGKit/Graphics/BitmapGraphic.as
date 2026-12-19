package FGKit.Graphics
{
   import FGKit.Temp;
   import FGKit.World.Graphic;
   import flash.display.BitmapData;
   import flash.errors.IllegalOperationError;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class BitmapGraphic extends Graphic
   {
      
      private var m_pivot:Point;
      
      private var m_localBounds:Rectangle;
      
      public function BitmapGraphic()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(_loc2_ || Boolean(this))
            {
               this.m_pivot = new Point(Number.NaN);
               if(_loc1_)
               {
                  break;
               }
               this.m_localBounds = new Rectangle(Number.NaN);
               if(!(_loc2_ || _loc2_))
               {
                  break;
               }
            }
            super();
            break;
         }
      }
      
      override public function GetWidth() : int
      {
         return this.GetBitmap().GetWidth();
      }
      
      override public function GetHeight() : int
      {
         return this.GetBitmap().GetHeight();
      }
      
      protected function GetBitmap() : Bitmap
      {
         throw new IllegalOperationError("Abstract function called");
      }
      
      protected function OnDimensionsChanged() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_)
         {
            this.m_localBounds.x = Number.NaN;
         }
      }
      
      override public function Render(param1:BitmapData, param2:Matrix, param3:Matrix) : void
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         while(true)
         {
            if(!(_loc5_ && Boolean(param2)))
            {
               Temp.matrix.identity();
               if(!(_loc4_ || Boolean(param2)))
               {
                  break;
               }
               Temp.matrix.translate(-this.m_pivot.x,-this.m_pivot.y);
               if(!(_loc4_ || Boolean(param2)))
               {
                  break;
               }
            }
            Temp.matrix.concat(param2);
            if(!_loc5_)
            {
               Temp.matrix.concat(param3);
               if(!_loc5_)
               {
                  this.GetBitmap().RenderTransformed(param1,Temp.matrix,null);
               }
            }
            break;
         }
      }
      
      override public function GetLocalBounds() : Rectangle
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_ || Boolean(this))
         {
            if(isNaN(this.m_localBounds.x))
            {
               while(true)
               {
                  if(_loc2_)
                  {
                     this.m_localBounds.left = -this.GetPivot().x;
                     if(_loc1_ && _loc1_)
                     {
                        break;
                     }
                  }
                  this.m_localBounds.top = -this.GetPivot().y;
                  if(!(_loc1_ && Boolean(this)))
                  {
                     this.m_localBounds.right = this.m_localBounds.left + this.GetWidth();
                     if(_loc2_)
                     {
                        this.m_localBounds.bottom = this.m_localBounds.top + this.GetHeight();
                     }
                  }
                  break;
               }
            }
         }
         return this.m_localBounds;
      }
      
      public function GetPivot() : Point
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(!_loc1_)
            {
               if(!isNaN(this.m_pivot.x))
               {
                  break;
               }
               if(_loc1_)
               {
                  break;
               }
               this.m_pivot.x = this.GetWidth() / 2;
               if(!_loc2_)
               {
                  break;
               }
            }
            this.m_pivot.y = this.GetHeight() / 2;
            break;
         }
         return this.m_pivot;
      }
      
      public function SetPivot(param1:Point) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || Boolean(this))
         {
            this.m_pivot = param1;
         }
      }
   }
}

