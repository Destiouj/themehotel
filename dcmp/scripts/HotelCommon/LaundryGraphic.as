package HotelCommon
{
   import FGKit.Graphics.MovieClipEx;
   import FGKit.Utils;
   import Hotel.Objects.Laundry;
   import Hotel.Objects.laundy_automate_baraban_with_cap;
   import Hotel.Objects.laundy_automate_baraban_with_cap_2;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.geom.Matrix;
   import flash.geom.Point;
   
   public class LaundryGraphic extends BreakableRoomGraphic
   {
      
      private static var s_barabanPositions:Vector.<Point>;
      
      private static const barabanCount:int = 4;
      
      private static var s_barabans:Array;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      if(_loc2_ || _loc1_)
      {
         s_barabanPositions = new Vector.<Point>();
         while(true)
         {
            if(_loc2_)
            {
               barabanCount = 4;
               if(_loc1_ && _loc1_)
               {
                  break;
               }
            }
            s_barabans = [new MovieClipEx(new laundy_automate_baraban_with_cap()),new MovieClipEx(new laundy_automate_baraban_with_cap_2())];
            break;
         }
      }
      
      private var m_barabanFrames:Vector.<Number>;
      
      public function LaundryGraphic()
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && _loc2_))
         {
            this.m_barabanFrames = new Vector.<Number>();
            if(!(_loc2_ && _loc2_))
            {
               super();
            }
         }
         var _loc1_:int = 0;
         while(_loc1_ < barabanCount)
         {
            this.m_barabanFrames.push(Utils.RandomInt(1,s_barabans[0].GetRawClip().totalFrames));
            if(!(_loc3_ || Boolean(_loc1_)))
            {
               break;
            }
            _loc1_++;
            if(!_loc3_)
            {
               break;
            }
         }
      }
      
      private function UpdatePositions() : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc4_:MovieClip = null;
         if(_loc6_)
         {
            if(s_barabanPositions.length > 0)
            {
               if(!_loc5_)
               {
                  return;
               }
            }
         }
         var _loc1_:int = (s_barabans[0] as MovieClipEx).GetRawClip().totalFrames;
         var _loc2_:MovieClip = new Laundry();
         var _loc3_:int = 0;
         while(_loc3_ < barabanCount)
         {
            _loc4_ = _loc2_.getChildByName("w_baraban_" + (_loc3_ + 1)) as MovieClip;
            if(!_loc5_)
            {
               s_barabanPositions.push(new Point(_loc4_.x,_loc4_.y));
               if(_loc5_ && Boolean(_loc1_))
               {
                  continue;
               }
            }
            _loc3_++;
         }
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
         while(true)
         {
            if(!_loc5_)
            {
               super.Update(param1);
               if(!(_loc6_ || Boolean(_loc3_)))
               {
                  break;
               }
            }
            if(this.m_barabanFrames.length > 0)
            {
               if(!_loc5_)
               {
                  §§push((s_barabans[0] as MovieClipEx).GetRawClip().totalFrames);
                  if(!(_loc5_ && Boolean(_loc2_)))
                  {
                     _loc2_ = §§pop();
                     if(_loc5_ && Boolean(_loc3_))
                     {
                        break;
                     }
                     §§push(0);
                  }
                  _loc3_ = §§pop();
               }
               break;
            }
            §§goto(addr0120);
         }
         loop0:
         while(_loc3_ < this.m_barabanFrames.length)
         {
            loop3:
            while(true)
            {
               §§push(this.m_barabanFrames[_loc3_] + param1 * 30);
               if(_loc6_ || Boolean(param1))
               {
                  _loc4_ = §§pop();
                  if(_loc6_)
                  {
                     while(true)
                     {
                        if(int(_loc4_) <= _loc2_)
                        {
                           break loop3;
                        }
                        §§push(_loc4_);
                        if(!_loc5_)
                        {
                           §§push(§§pop() - _loc2_);
                           if(_loc6_)
                           {
                              addr00c6:
                              §§push(Number(§§pop()));
                           }
                        }
                        _loc4_ = §§pop();
                        if(_loc6_ || Boolean(param1))
                        {
                           continue;
                        }
                        addr00f1:
                        this.m_barabanFrames[_loc3_] = _loc4_;
                        if(!_loc5_)
                        {
                           _loc3_++;
                           if(!_loc6_)
                           {
                              break;
                           }
                        }
                        continue loop0;
                     }
                  }
                  break loop0;
               }
               §§goto(addr00c6);
            }
            if(!(_loc6_ || Boolean(_loc2_)))
            {
               break;
            }
            §§goto(addr00f1);
         }
         addr0120:
      }
      
      override public function Render(param1:BitmapData, param2:Matrix, param3:Matrix) : void
      {
         §§push(false);
         var _loc7_:Boolean = true;
         var _loc8_:* = §§pop();
         var _loc6_:Matrix = null;
         while(true)
         {
            if(!(_loc8_ && Boolean(this)))
            {
               super.Render(param1,param2,param3);
               if(_loc8_ && Boolean(param3))
               {
                  break;
               }
            }
            this.UpdatePositions();
            break;
         }
         var _loc4_:LaundryBehaviour = GetEntity().GetBehaviourByClass(LaundryBehaviour) as LaundryBehaviour;
         var _loc5_:int = 0;
         while(_loc5_ < s_barabanPositions.length)
         {
            if(_loc4_.IsTableBusy(_loc5_))
            {
               if(_loc8_)
               {
                  break;
               }
               _loc6_ = param2.clone();
               _loc6_.translate(s_barabanPositions[_loc5_].x,s_barabanPositions[_loc5_].y);
               if(!_loc8_)
               {
                  (s_barabans[_loc5_ % 2] as MovieClipEx).Render(param1,this.m_barabanFrames[_loc5_],Utils.Concat(_loc6_,param3),true,null,null,true);
               }
            }
            _loc5_++;
            if(_loc8_)
            {
               break;
            }
         }
      }
   }
}

