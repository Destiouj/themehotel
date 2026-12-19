package HotelCommon
{
   import FGKit.Graphics.MovieClipEx;
   import FGKit.Properties.StringProperty;
   import FGKit.Resources.MovieClipResourceManager;
   import FGKit.Utils;
   import FGKit.World.Entity;
   import FGKit.World.Graphic;
   import Hotel.Objects.Door_lux_info_green;
   import Hotel.Objects.Door_prlux_info_green;
   import Hotel.Objects.Door_single_info_green;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class RoomGraphic extends Graphic
   {
      
      private static var s_movieClips:Dictionary;
      
      private static var busyClips:Object;
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      if(_loc1_ || Boolean(_loc2_))
      {
         s_movieClips = new Dictionary();
         if(!(_loc2_ && Boolean(_loc2_)))
         {
            busyClips = {
               "Room":new MovieClipEx(new Door_single_info_green()),
               "Room_Lux":new MovieClipEx(new Door_lux_info_green()),
               "Room_Lux_Pr":new MovieClipEx(new Door_prlux_info_green())
            };
         }
      }
      
      private var m_colorTransform:ColorTransform;
      
      private var m_localBounds:Rectangle;
      
      private var m_busyClip:MovieClipEx;
      
      private var m_movieClip:MovieClipEx;
      
      private var m_lastDirtFactor:int = -1;
      
      private const maxDirt:int = 9;
      
      private var m_dirtUpdateTimer:int = 0;
      
      public function RoomGraphic()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_ || _loc1_)
         {
            super();
            if(_loc1_ || Boolean(this))
            {
               AddProperty(StringProperty.Create("movieClip",""));
            }
         }
      }
      
      override public function GetWidth() : int
      {
         return this.GetLocalBounds().width;
      }
      
      override public function GetHeight() : int
      {
         return this.GetLocalBounds().height;
      }
      
      private function GetDirtFactor() : int
      {
         var _loc1_:Entity = GetEntity();
         var _loc2_:int = Config.GetRoomCleannessPenalty(_loc1_.GetBehaviourByClass(RoomBehaviour) as RoomBehaviour);
         return int(Math.min(this.maxDirt,Math.ceil(_loc2_ * this.maxDirt / 200)));
      }
      
      private function GetMovieClip(param1:int) : MovieClipEx
      {
         §§push(false);
         var _loc9_:Boolean = true;
         var _loc10_:* = §§pop();
         var _loc4_:MovieClipEx = null;
         var _loc5_:MovieClip = null;
         var _loc6_:int = 0;
         var _loc7_:* = 0;
         var _loc8_:MovieClip = null;
         var _loc2_:String = GetStringPropertyValue("movieClip");
         §§push(_loc2_);
         if(!(_loc10_ && Boolean(this)))
         {
            §§push(§§pop() + param1);
         }
         var _loc3_:* = §§pop();
         loop2:
         while(true)
         {
            if(!_loc10_)
            {
               if(s_movieClips[_loc3_] != null)
               {
                  break;
               }
            }
            _loc4_ = MovieClipResourceManager.Instance().GetResource(_loc2_);
            if(_loc4_ == null)
            {
               _loc4_ = MovieClipResourceManager.Instance().GetNotFoundStub();
            }
            _loc5_ = new (Utils.GetClass(_loc4_.GetRawClip()))();
            if(_loc9_ || Boolean(_loc2_))
            {
               _loc6_ = 0;
            }
            loop0:
            while(true)
            {
               while(true)
               {
                  §§push(_loc6_);
                  if(!_loc10_)
                  {
                     if(§§pop() < _loc5_.numChildren)
                     {
                        _loc5_.getChildAt(_loc6_).visible = _loc4_.GetRawClip().getChildAt(_loc6_).visible;
                        if(_loc10_)
                        {
                           break loop0;
                        }
                        _loc6_++;
                        if(_loc10_ && Boolean(_loc2_))
                        {
                           break;
                        }
                        continue;
                     }
                     if(_loc10_)
                     {
                        break;
                     }
                     §§push(0);
                     if(_loc9_)
                     {
                        _loc7_ = §§pop();
                        if(!(_loc10_ && Boolean(_loc3_)))
                        {
                           break loop0;
                        }
                        break loop2;
                     }
                  }
                  §§goto(addr014f);
               }
               s_movieClips[_loc3_] = new MovieClipEx(_loc5_);
               break loop2;
            }
            addr010e:
            while(true)
            {
               addr014f:
               if(_loc7_ >= this.maxDirt)
               {
                  if(!_loc10_)
                  {
                     break loop3;
                  }
                  break loop2;
               }
               _loc8_ = _loc5_.getChildByName("dirt_" + (_loc7_ + 1)) as MovieClip;
               if(_loc8_ != null)
               {
                  if(!_loc10_)
                  {
                     _loc8_.visible = _loc7_ < param1;
                     if(!(_loc9_ || Boolean(_loc2_)))
                     {
                        continue;
                     }
                  }
               }
               _loc7_++;
            }
            §§goto(addr010e);
         }
         return s_movieClips[_loc3_];
      }
      
      override public function OnPropertyChanged(param1:String) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!_loc2_)
         {
            if(param1 == "movieClip")
            {
               while(true)
               {
                  if(!_loc2_)
                  {
                     this.m_localBounds = null;
                     if(_loc2_ && _loc3_)
                     {
                        break;
                     }
                  }
                  this.m_movieClip = null;
                  break;
               }
            }
         }
      }
      
      override public function GetLocalBounds() : Rectangle
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         while(true)
         {
            if(_loc1_)
            {
               if(this.m_localBounds != null)
               {
                  break;
               }
               if(!(_loc2_ && Boolean(_loc2_)))
               {
                  this.UpdateMovieClip();
                  if(!(_loc1_ || Boolean(_loc2_)))
                  {
                     break;
                  }
               }
            }
            this.m_localBounds = this.m_movieClip.GetLocalBounds(true);
            break;
         }
         return this.m_localBounds;
      }
      
      private function UpdateMovieClip() : void
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         while(true)
         {
            if(_loc5_)
            {
               if(this.m_busyClip == null)
               {
                  if(_loc4_)
                  {
                     break;
                  }
                  this.m_busyClip = busyClips[GetEntity().GetTemplate().GetFriendlyName()];
                  if(_loc4_ && Boolean(this))
                  {
                     break;
                  }
               }
            }
            var _loc2_:RoomGraphic = this;
            §§push(_loc2_.m_dirtUpdateTimer);
            if(_loc5_)
            {
               §§push(§§pop() + 1);
            }
            var _loc3_:* = §§pop();
            if(!(_loc4_ && Boolean(this)))
            {
               _loc2_.m_dirtUpdateTimer = _loc3_;
            }
            break;
         }
         §§push(this.GetDirtFactor());
         if(_loc5_ || Boolean(_loc3_))
         {
            §§push(int(§§pop()));
         }
         var _loc1_:* = §§pop();
         loop1:
         while(true)
         {
            loop2:
            while(true)
            {
               loop3:
               while(true)
               {
                  loop4:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(this.m_movieClip == null);
                        if(_loc5_ || Boolean(_loc2_))
                        {
                           var _temp_7:* = §§pop();
                           §§push(_temp_7);
                           §§push(_temp_7);
                           if(!(_loc5_ || Boolean(_loc3_)))
                           {
                              break;
                           }
                           if(§§pop())
                           {
                              break loop2;
                           }
                           if(!_loc4_)
                           {
                              §§pop();
                              §§push(_loc1_);
                              if(_loc4_)
                              {
                                 break loop4;
                              }
                              §§push(this.m_lastDirtFactor);
                              if(!_loc5_)
                              {
                                 break loop3;
                              }
                              §§push(§§pop() == §§pop());
                              if(_loc4_)
                              {
                                 break loop2;
                              }
                              §§push(!§§pop());
                              if(!(_loc5_ || Boolean(_loc3_)))
                              {
                                 break loop1;
                              }
                           }
                        }
                        var _temp_10:* = §§pop();
                        §§push(_temp_10);
                        §§push(_temp_10);
                        break;
                     }
                     if(§§pop())
                     {
                        if(!(_loc4_ && Boolean(this)))
                        {
                           break loop1;
                        }
                     }
                     break loop2;
                  }
                  §§goto(addr0103);
               }
               §§goto(addr0105);
            }
            if(§§pop())
            {
               this.m_dirtUpdateTimer = 0;
               this.m_movieClip = this.GetMovieClip(this.GetDirtFactor());
               if(!_loc4_)
               {
                  this.m_lastDirtFactor = _loc1_;
               }
            }
            return;
         }
         §§pop();
         addr0105:
         addr0103:
         §§push(this.m_dirtUpdateTimer >= 5);
         break loop2;
      }
      
      override public function Render(param1:BitmapData, param2:Matrix, param3:Matrix) : void
      {
         §§push(false);
         var _loc6_:Boolean = true;
         var _loc7_:* = §§pop();
         if(!_loc7_)
         {
            this.UpdateMovieClip();
         }
         var _loc4_:Matrix = Utils.Concat(param2,param3);
         if(!_loc7_)
         {
            this.m_movieClip.Render(param1,1,_loc4_,true,this.m_colorTransform,null,true);
         }
         loop0:
         while(true)
         {
            var _loc5_:GuestBehaviour = (GetEntity().GetBehaviourByClass(RoomBehaviour) as RoomBehaviour).GetGuest();
            §§push(_loc5_ == null);
            if(!_loc7_)
            {
               §§push(!§§pop());
               if(_loc7_ && Boolean(param1))
               {
                  break;
               }
            }
            var _temp_3:* = §§pop();
            §§push(_temp_3);
            if(_temp_3)
            {
               while(true)
               {
                  if(_loc6_)
                  {
                     §§pop();
                     if(_loc7_ && Boolean(param3))
                     {
                        break;
                     }
                     §§push(_loc5_.IsOccupyingRoom());
                     if(!(_loc6_ || Boolean(param1)))
                     {
                        break loop0;
                     }
                  }
                  §§push(Boolean(§§pop()));
                  break loop0;
               }
               this.m_busyClip.Render(param1,1,_loc4_,true,null,null,true);
               addr00e1:
               return;
               addr00c4:
            }
            break;
         }
         if(§§pop())
         {
            if(!(_loc7_ && Boolean(this)))
            {
               §§goto(addr00c4);
            }
         }
         §§goto(addr00e1);
      }
      
      public function SetColorTransform(param1:ColorTransform) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_)
         {
            this.m_colorTransform = param1;
         }
      }
   }
}

