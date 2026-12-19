package HotelCommon
{
   import FGKit.Graphics.MovieClipEx;
   import FGKit.Utils;
   import Hotel.Objects.Fountain;
   import Hotel.Objects.Room_Lux_Pr;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.geom.Matrix;
   import flash.geom.Point;
   
   public class PresidentLuxGraphic extends RoomGraphic
   {
      
      private static var s_fountainPositions:Vector.<Point>;
      
      private static var s_fountain:MovieClipEx;
      
      private static const fountainCount:int = 2;
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      while(true)
      {
         if(!_loc2_)
         {
            s_fountainPositions = new Vector.<Point>();
            if(!(_loc1_ || _loc1_))
            {
               break;
            }
            s_fountain = new MovieClipEx(new Fountain());
            if(!_loc1_)
            {
               break;
            }
         }
         fountainCount = 2;
         break;
      }
      
      private var m_fountainFrames:Vector.<Number>;
      
      public function PresidentLuxGraphic()
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(!_loc3_)
            {
               this.m_fountainFrames = new Vector.<Number>();
               if(!(_loc2_ || Boolean(_loc1_)))
               {
                  break;
               }
            }
            super();
            break;
         }
         var _loc1_:int = 0;
         while(_loc1_ < fountainCount)
         {
            this.m_fountainFrames.push(Utils.RandomInt(1,s_fountain.GetRawClip().totalFrames));
            if(_loc3_)
            {
               break;
            }
            _loc1_++;
            if(!(_loc2_ || Boolean(_loc3_)))
            {
               break;
            }
         }
      }
      
      private function UpdatePositions() : void
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         var _loc3_:MovieClip = null;
         if(!(_loc5_ && Boolean(_loc3_)))
         {
            if(s_fountainPositions.length > 0)
            {
               if(!_loc5_)
               {
                  §§goto(addr0038);
               }
            }
            var _loc1_:MovieClip = new Room_Lux_Pr();
            var _loc2_:int = 0;
            while(_loc2_ < fountainCount)
            {
               _loc3_ = _loc1_.getChildByName("fountain_" + (_loc2_ + 1)) as MovieClip;
               if(_loc4_ || Boolean(_loc1_))
               {
                  s_fountainPositions.push(new Point(_loc3_.x,_loc3_.y));
                  if(_loc5_)
                  {
                     continue;
                  }
               }
               _loc2_++;
            }
            return;
         }
         addr0038:
      }
      
      override public function IsUpdatable() : Boolean
      {
         return true;
      }
      
      override public function Update(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc2_:* = 0;
         var _loc3_:* = 0;
         var _loc4_:* = NaN;
         loop2:
         while(true)
         {
            loop3:
            while(true)
            {
               while(true)
               {
                  if(_loc6_ || Boolean(_loc2_))
                  {
                     if(s_fountainPositions.length <= 0)
                     {
                        break;
                     }
                     if(_loc5_ && Boolean(_loc2_))
                     {
                        break loop2;
                     }
                     §§push(s_fountain.GetRawClip().totalFrames);
                     if(!(_loc6_ || Boolean(_loc3_)))
                     {
                        break loop3;
                     }
                     _loc2_ = §§pop();
                     if(!_loc6_)
                     {
                        break loop2;
                     }
                  }
                  §§push(0);
                  break loop3;
               }
               §§goto(addr0117);
            }
            _loc3_ = §§pop();
            break;
         }
         loop0:
         while(_loc3_ < this.m_fountainFrames.length)
         {
            loop4:
            while(true)
            {
               §§push(this.m_fountainFrames[_loc3_] + param1 * 30);
               if(!(_loc5_ && Boolean(param1)))
               {
                  _loc4_ = §§pop();
                  if(_loc5_ && Boolean(_loc2_))
                  {
                     break loop0;
                  }
                  while(true)
                  {
                     if(int(_loc4_) <= _loc2_)
                     {
                        break loop4;
                     }
                     §§push(_loc4_);
                     if(_loc6_)
                     {
                        §§push(§§pop() - _loc2_);
                        if(_loc6_ || Boolean(param1))
                        {
                           §§push(Number(§§pop()));
                        }
                     }
                  }
                  break loop0;
                  addr00d4:
               }
               _loc4_ = §§pop();
               if(_loc6_ || Boolean(param1))
               {
                  §§goto(addr00d4);
               }
               addr0104:
               _loc3_++;
               if(_loc5_)
               {
                  break loop0;
               }
               continue loop0;
            }
            if(_loc5_)
            {
               break;
            }
            this.m_fountainFrames[_loc3_] = _loc4_;
            if(!_loc6_)
            {
               continue;
            }
            §§goto(addr0104);
         }
         addr0117:
      }
      
      override public function Render(param1:BitmapData, param2:Matrix, param3:Matrix) : void
      {
         §§push(false);
         var _loc6_:Boolean = true;
         var _loc7_:* = §§pop();
         var _loc5_:Matrix = null;
         while(true)
         {
            if(!(_loc7_ && Boolean(this)))
            {
               super.Render(param1,param2,param3);
               if(!(_loc6_ || Boolean(this)))
               {
                  break;
               }
            }
            this.UpdatePositions();
            break;
         }
         var _loc4_:int = 0;
         while(_loc4_ < s_fountainPositions.length)
         {
            _loc5_ = param2.clone();
            _loc5_.translate(s_fountainPositions[_loc4_].x,s_fountainPositions[_loc4_].y);
            if(_loc6_ || Boolean(this))
            {
               s_fountain.Render(param1,this.m_fountainFrames[_loc4_],Utils.Concat(_loc5_,param3),true,null,null,true);
               if(_loc7_)
               {
                  continue;
               }
            }
            _loc4_++;
         }
      }
   }
}

