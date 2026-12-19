package HotelCommon
{
   import Hotel.Objects.number_for_floor;
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class FloorDisplayer
   {
      
      private static var m_bitmaps:Dictionary;
      
      private var m_gameLogic:HotelGameLogic;
      
      public function FloorDisplayer(param1:HotelGameLogic)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         super();
         this.m_gameLogic = param1;
         if(m_bitmaps == null)
         {
            loop0:
            while(true)
            {
               if(!_loc2_)
               {
                  m_bitmaps = new Dictionary();
                  if(!_loc3_)
                  {
                     break;
                  }
               }
               this.CreateBitmap(0.5);
               while(true)
               {
                  if(!(_loc2_ && _loc2_))
                  {
                     break loop0;
                  }
                  addr0078:
                  this.CreateBitmap(1.6);
                  break;
               }
            }
            this.CreateBitmap(1);
            if(!(_loc2_ && _loc3_))
            {
               §§goto(addr0078);
            }
         }
      }
      
      private function CreateBitmap(param1:Number) : void
      {
         §§push(false);
         var _loc8_:Boolean = true;
         var _loc9_:* = §§pop();
         var _loc6_:* = NaN;
         var _loc7_:Matrix = null;
         var _loc2_:number_for_floor = new number_for_floor();
         var _loc3_:BitmapData = new BitmapData(_loc2_.width,this.m_gameLogic.GetWorld().GetHeight() * param1,true,0);
         var _loc4_:int = this.m_gameLogic.GetWorld().GetHeight() / Config.floorHeight;
         var _loc5_:int = 1;
         while(true)
         {
            if(_loc5_ >= _loc4_)
            {
               if(_loc8_ || Boolean(_loc3_))
               {
                  break;
               }
            }
            else
            {
               §§push(this.m_gameLogic.GetWorldQuery().GetPositionByFloor(_loc5_));
               if(_loc8_)
               {
                  while(true)
                  {
                     §§push(Config.floorHeight);
                     if(_loc8_)
                     {
                        §§push(§§pop() - §§pop());
                        if(!(_loc8_ || Boolean(this)))
                        {
                           break;
                        }
                        §§push(param1);
                     }
                     §§push(§§pop() * §§pop());
                     if(_loc8_ || Boolean(_loc2_))
                     {
                        break;
                     }
                  }
               }
               _loc6_ = §§pop();
               if(!(_loc8_ || Boolean(_loc3_)))
               {
                  break;
               }
               _loc2_.number_floor.text = "floor " + _loc5_;
               if(_loc8_ || Boolean(_loc3_))
               {
                  _loc7_ = new Matrix();
                  _loc7_.tx = _loc3_.width;
                  if(!_loc9_)
                  {
                     _loc7_.ty = _loc6_;
                     if(!(_loc9_ && Boolean(_loc2_)))
                     {
                        _loc3_.draw(_loc2_,_loc7_);
                        if(_loc9_ && Boolean(this))
                        {
                           continue;
                        }
                     }
                  }
                  _loc5_++;
                  continue;
               }
            }
            §§goto(addr0143);
         }
         m_bitmaps[param1] = _loc3_;
         addr0143:
      }
      
      public function Render(param1:BitmapData) : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc2_:Point = new Point();
         var _loc3_:Number = this.m_gameLogic.GetCamera().GetScale().x;
         if(!_loc5_)
         {
            this.m_gameLogic.GetCamera().PointScreenToWorld(new Point(0,0),_loc2_,new Point(1,1));
         }
         var _loc4_:BitmapData = m_bitmaps[_loc3_];
         if(_loc6_)
         {
            param1.copyPixels(_loc4_,new Rectangle(0,_loc2_.y * _loc3_,_loc4_.width,param1.height),new Point(param1.width - _loc4_.width,0));
         }
      }
   }
}

