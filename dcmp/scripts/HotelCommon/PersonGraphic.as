package HotelCommon
{
   import FGKit.Graphics.BitmapAtlas;
   import FGKit.Graphics.MovieClipEx;
   import FGKit.Properties.BoolProperty;
   import FGKit.Properties.IntProperty;
   import FGKit.Properties.StringProperty;
   import FGKit.Resources.MovieClipResourceManager;
   import FGKit.Utils;
   import FGKit.World.Behaviour;
   import FGKit.World.Entity;
   import FGKit.World.Graphic;
   import Hotel.Objects.Door_lux;
   import Hotel.Objects.Door_prlux;
   import Hotel.Objects.Door_single;
   import Hotel.Objects.Doorway_lux;
   import Hotel.Objects.Doorway_prlux;
   import Hotel.Objects.Doorway_single;
   import Hotel.Objects.Fired;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class PersonGraphic extends Graphic
   {
      
      private static var s_sharedMcs:Dictionary;
      
      private static var s_localBounds:Rectangle;
      
      public static var m_atlas:BitmapAtlas;
      
      private static var s_doorData:Object;
      
      private static var s_fired:MovieClipEx;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      
      private static var s_propFrameDepends:Object = {
         "hair":"hairType",
         "torso":"torsoType",
         "head":"headType",
         "leg":"calfType",
         "leg_b":"calfType",
         "bag":"bagType"
      };
      
      private static var s_showPropDepends:Object = {"bag":"hasBag"};
      
      private static var s_matrix:Matrix = new Matrix();
      
      private static var s_point:Point = new Point();
      
      while(true)
      {
         if(_loc2_ || _loc1_)
         {
            s_sharedMcs = new Dictionary();
            s_localBounds = new Rectangle(-14,-40,28,41);
            if(_loc1_ && Boolean(PersonGraphic))
            {
               break;
            }
            m_atlas = new BitmapAtlas(2048,2048);
         }
         s_doorData = {
            "Room":{
               "way":new MovieClipEx(new Doorway_single()),
               "door":new MovieClipEx(new Door_single())
            },
            "Room_Lux":{
               "way":new MovieClipEx(new Doorway_lux()),
               "door":new MovieClipEx(new Door_lux())
            },
            "Room_Lux_Pr":{
               "way":new MovieClipEx(new Doorway_prlux()),
               "door":new MovieClipEx(new Door_prlux())
            }
         };
         s_fired = new MovieClipEx(new Fired());
         break;
      }
      
      private var m_colorTransform:ColorTransform;
      
      private var m_frame:Number = 0;
      
      private var m_movieClips:Vector.<MovieClipEx>;
      
      private var m_enteringRoom:Entity;
      
      private var m_cycleProperty:BoolProperty;
      
      public function PersonGraphic()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         this.m_movieClips = new Vector.<MovieClipEx>();
         loop0:
         while(true)
         {
            while(true)
            {
               if(!(_loc2_ && Boolean(_loc2_)))
               {
                  super();
                  AddProperty(StringProperty.Create("movieClip",""));
                  if(!(_loc2_ && Boolean(this)))
                  {
                     AddProperty(IntProperty.Create("hairType",1));
                     if(_loc1_ || Boolean(_loc2_))
                     {
                        AddProperty(IntProperty.Create("torsoType",1));
                        if(!(_loc1_ || Boolean(this)))
                        {
                           break;
                        }
                        AddProperty(IntProperty.Create("headType",1));
                     }
                     AddProperty(IntProperty.Create("calfType",1));
                     AddProperty(IntProperty.Create("bagType",1));
                     if(!(_loc1_ || Boolean(_loc2_)))
                     {
                        break;
                     }
                  }
                  AddProperty(BoolProperty.Create("hasBag",false));
                  AddProperty(BoolProperty.Create("flip_x",false));
                  if(_loc2_ && Boolean(this))
                  {
                     break loop0;
                  }
               }
               this.m_cycleProperty = BoolProperty.Create("cyclic",true);
               if(!(_loc2_ && _loc1_))
               {
                  break loop0;
               }
               break;
            }
            return;
         }
         AddProperty(this.m_cycleProperty);
         break loop1;
      }
      
      override public function OnPropertyChanged(param1:String) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || Boolean(this))
         {
            this.m_frame = 1;
            if(_loc2_ || Boolean(_loc3_))
            {
               this.m_movieClips.length = 0;
            }
         }
      }
      
      private function HideAllBut(param1:MovieClip, param2:int) : void
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         var _loc4_:DisplayObject = null;
         var _loc3_:int = 0;
         while(_loc3_ < param1.numChildren)
         {
            _loc4_ = param1.getChildAt(_loc3_);
            _loc4_.visible = _loc3_ == param2;
            if(_loc5_ || Boolean(_loc3_))
            {
               _loc3_++;
            }
         }
      }
      
      private function BuildMovieClips() : void
      {
         §§push(false);
         var _loc13_:Boolean = true;
         var _loc14_:* = §§pop();
         var _loc5_:DisplayObject = null;
         var _loc6_:* = null;
         var _loc7_:* = 0;
         var _loc8_:* = null;
         var _loc9_:* = null;
         var _loc10_:MovieClipEx = null;
         var _loc11_:MovieClip = null;
         var _loc12_:MovieClip = null;
         if(!_loc14_)
         {
            if(this.m_movieClips.length > 0)
            {
               if(_loc13_ || Boolean(_loc3_))
               {
                  return;
               }
            }
         }
         var _loc1_:String = GetStringPropertyValue("movieClip");
         var _loc2_:MovieClipEx = MovieClipResourceManager.Instance().GetResource(_loc1_);
         var _loc3_:MovieClip = _loc2_.GetRawClip();
         var _loc4_:int = 0;
         loop0:
         while(_loc4_ < _loc3_.numChildren)
         {
            _loc5_ = _loc3_.getChildAt(_loc4_);
            if(_loc5_.name != "arm")
            {
               loop1:
               while(true)
               {
                  loop2:
                  while(true)
                  {
                     §§push(s_showPropDepends[_loc5_.name]);
                     if(!_loc14_)
                     {
                        var _temp_11:* = §§pop();
                        §§push(_temp_11);
                        §§push(_temp_11);
                        if(_loc14_ && Boolean(_loc1_))
                        {
                           break;
                        }
                        _loc6_ = §§pop();
                        if(_loc14_)
                        {
                           break loop1;
                        }
                     }
                     §§push(null);
                     if(_loc13_ || Boolean(_loc2_))
                     {
                        §§push(§§pop() == §§pop());
                        if(_loc13_ || Boolean(_loc2_))
                        {
                           while(true)
                           {
                              §§push(!§§pop());
                              if(!(_loc14_ && Boolean(_loc1_)))
                              {
                                 var _temp_16:* = §§pop();
                                 §§push(_temp_16);
                                 if(!_temp_16)
                                 {
                                    break;
                                 }
                                 if(_loc14_ && Boolean(_loc1_))
                                 {
                                    break;
                                 }
                              }
                              §§pop();
                              §§push(GetBoolPropertyValue(_loc6_) == false);
                              break;
                           }
                        }
                        if(§§pop())
                        {
                           addr0326:
                           _loc4_++;
                        }
                        else
                        {
                           while(true)
                           {
                              while(true)
                              {
                                 while(true)
                                 {
                                    §§push(-1);
                                    if(!(_loc13_ || Boolean(_loc3_)))
                                    {
                                       §§push(§§pop() - 1);
                                       if(_loc13_)
                                       {
                                          §§push(§§pop() % (_loc5_ as MovieClip).totalFrames);
                                          if(!(_loc14_ && Boolean(_loc3_)))
                                          {
                                             §§push(§§pop() + 1);
                                          }
                                       }
                                       §§push(int(§§pop()));
                                    }
                                    _loc7_ = §§pop();
                                    if(_loc13_)
                                    {
                                       §§push(s_propFrameDepends[_loc5_.name]);
                                       if(_loc13_)
                                       {
                                          var _temp_22:* = §§pop();
                                          §§push(_temp_22);
                                          §§push(_temp_22);
                                          break loop2;
                                       }
                                       break loop1;
                                    }
                                    continue loop0;
                                    addr01b1:
                                 }
                                 §§goto(addr01db);
                              }
                              §§goto(addr0229);
                           }
                           _loc7_ = §§pop();
                           if(_loc13_)
                           {
                              addr01db:
                              §§push(_loc1_);
                              if(_loc13_)
                              {
                                 loop8:
                                 while(true)
                                 {
                                    while(true)
                                    {
                                       §§push(§§pop() + "_");
                                       if(_loc13_)
                                       {
                                          §§push(_loc4_);
                                          if(!(_loc13_ || Boolean(_loc2_)))
                                          {
                                             break;
                                          }
                                          §§push(§§pop() + §§pop());
                                          if(!(_loc13_ || Boolean(_loc3_)))
                                          {
                                             break loop8;
                                          }
                                       }
                                       §§push(§§pop() + "_");
                                       if(!(_loc14_ && Boolean(this)))
                                       {
                                          §§push(_loc7_);
                                          break;
                                       }
                                       break loop8;
                                    }
                                    §§push(§§pop() + §§pop());
                                    break;
                                 }
                                 §§push(§§pop());
                              }
                              break loop1;
                           }
                        }
                        continue loop0;
                     }
                     addr0157:
                     if(§§pop() != §§pop())
                     {
                        while(true)
                        {
                           §§push(GetIntPropertyValue(_loc8_));
                           if(!(_loc14_ && Boolean(_loc1_)))
                           {
                              _loc7_ = §§pop();
                              §§push(_loc7_);
                              if(_loc14_ && Boolean(_loc1_))
                              {
                                 break;
                              }
                           }
                           if(§§pop() > (_loc5_ as MovieClip).totalFrames)
                           {
                              if(!_loc14_)
                              {
                                 §§push(_loc7_);
                                 if(!(_loc14_ && Boolean(this)))
                                 {
                                    break;
                                 }
                                 break loop6;
                              }
                              break loop7;
                           }
                        }
                        §§goto(addr01b1);
                     }
                     §§goto(addr01db);
                  }
                  _loc8_ = §§pop();
                  if(!(_loc13_ || Boolean(_loc3_)))
                  {
                     break;
                  }
                  §§goto(addr0157);
                  §§push(null);
               }
               _loc9_ = §§pop();
               if(!_loc13_)
               {
                  continue;
               }
               addr0229:
               while(true)
               {
                  _loc10_ = s_sharedMcs[_loc9_];
                  if(_loc10_ == null)
                  {
                     if(!_loc13_)
                     {
                        break;
                     }
                     _loc11_ = new (Utils.GetClass(_loc3_))();
                     while(true)
                     {
                        if(_loc13_ || Boolean(_loc2_))
                        {
                           this.HideAllBut(_loc11_,_loc4_);
                           if(!(_loc13_ || Boolean(_loc2_)))
                           {
                              break;
                           }
                        }
                        if(_loc7_ == -1)
                        {
                           break;
                        }
                        if(_loc13_)
                        {
                           (_loc11_.getChildAt(_loc4_) as MovieClip).gotoAndStop(_loc7_);
                           if(_loc13_ || Boolean(_loc2_))
                           {
                              break;
                           }
                        }
                        _loc12_ = _loc11_.getChildByName("arm") as MovieClip;
                        _loc12_.visible = true;
                        if(!(_loc14_ && Boolean(this)))
                        {
                           if(_loc7_ != -1)
                           {
                              if(!(_loc14_ && Boolean(_loc1_)))
                              {
                                 _loc12_.gotoAndStop(_loc7_);
                              }
                           }
                        }
                        _loc10_ = new MovieClipEx(_loc11_,m_atlas);
                        if(!(_loc14_ && Boolean(_loc1_)))
                        {
                           s_sharedMcs[_loc9_] = _loc10_;
                        }
                     }
                     if(_loc5_.name == "torso")
                     {
                        §§goto(addr02ac);
                     }
                     §§goto(addr02ec);
                  }
                  this.m_movieClips.push(_loc10_);
                  break;
               }
            }
            §§goto(addr0326);
         }
      }
      
      public function SetEnteringRoom(param1:Entity) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!_loc3_)
         {
            this.m_enteringRoom = param1;
         }
      }
      
      override public function GetLocalBounds() : Rectangle
      {
         return s_localBounds;
      }
      
      public function IsLastFrame() : Boolean
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_)
         {
            this.BuildMovieClips();
         }
         return this.m_frame == this.m_movieClips[0].GetRawClip().totalFrames;
      }
      
      override public function IsUpdatable() : Boolean
      {
         return true;
      }
      
      override public function Update(param1:Number) : void
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         if(!_loc5_)
         {
            this.BuildMovieClips();
         }
         var _loc2_:int = this.m_movieClips[0].GetRawClip().totalFrames;
         if(_loc4_ || Boolean(_loc2_))
         {
            §§push(this);
            §§push(this.m_frame);
            if(!_loc5_)
            {
               §§push(param1);
               if(_loc4_ || Boolean(this))
               {
                  §§push(§§pop() * 30);
               }
               §§push(§§pop() + §§pop());
            }
            §§pop().m_frame = §§pop();
         }
         §§push(this.m_cycleProperty.GetValue());
         if(_loc4_ || Boolean(_loc3_))
         {
            §§push(Boolean(§§pop()));
         }
         var _loc3_:* = §§pop();
         while(int(this.m_frame) > _loc2_)
         {
            if(_loc3_)
            {
               if(_loc5_ && Boolean(param1))
               {
                  break;
               }
               §§push(this);
               §§push(this.m_frame);
               if(_loc4_ || Boolean(_loc3_))
               {
                  §§push(§§pop() - _loc2_);
               }
               §§pop().m_frame = §§pop();
               if(_loc5_ && Boolean(_loc3_))
               {
                  break;
               }
            }
            else
            {
               this.m_frame = _loc2_;
               if(!(_loc4_ || Boolean(_loc2_)))
               {
                  break;
               }
            }
         }
      }
      
      override public function Render(param1:BitmapData, param2:Matrix, param3:Matrix) : void
      {
         var _temp_1:* = true;
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = _temp_1;
         var _loc5_:MovieClipEx = null;
         var _loc6_:Behaviour = null;
         if(_loc10_)
         {
            this.BuildMovieClips();
         }
         var _loc4_:Object = null;
         loop1:
         while(true)
         {
            if(_loc10_ || Boolean(param2))
            {
               if(this.m_enteringRoom != null)
               {
                  if(_loc9_ && Boolean(param3))
                  {
                     break;
                  }
                  _loc4_ = s_doorData[this.m_enteringRoom.GetTemplate().GetFriendlyName()];
               }
               Utils.CloneMatrixInplace(param2,s_matrix);
               if(!_loc9_)
               {
                  s_matrix.concat(param3);
               }
            }
            while(true)
            {
               if(GetBoolPropertyValue("flip_x"))
               {
                  Utils.PreScaleMatrix(-1,1,s_matrix);
                  if(!_loc10_)
                  {
                     break;
                  }
               }
               if(_loc4_ != null)
               {
                  break;
               }
               break loop1;
            }
            (_loc4_.way as MovieClipEx).Render(param1,1,Utils.Concat(this.m_enteringRoom.GetTransform(),param3),true,null,null,true);
            break;
         }
         for each(_loc5_ in this.m_movieClips)
         {
            _loc5_.Render(param1,int(this.m_frame),s_matrix,true,this.m_colorTransform,null,true);
         }
         while(true)
         {
            _loc6_ = GetEntity().GetBehaviourByClass(WorkerBeaviour);
            §§push(_loc6_ == null);
            if(_loc10_ || Boolean(param1))
            {
               §§push(!§§pop());
               if(!_loc10_)
               {
                  break;
               }
               var _temp_7:* = §§pop();
               §§push(_temp_7);
               if(!_temp_7)
               {
                  break;
               }
               if(!(_loc10_ || Boolean(param1)))
               {
                  break;
               }
            }
            §§pop();
            §§push(_loc6_.GetBoolPropertyValue("fired"));
            break;
         }
         loop4:
         while(true)
         {
            if(§§pop())
            {
               if(_loc9_)
               {
                  break;
               }
               while(true)
               {
                  if(GetBoolPropertyValue("flip_x"))
                  {
                     if(!(_loc10_ || Boolean(param3)))
                     {
                        break loop4;
                     }
                     Utils.PreScaleMatrix(-1,1,s_matrix);
                     if(!_loc10_)
                     {
                        break;
                     }
                  }
                  s_fired.Render(param1,1,s_matrix,true,null,null,true);
                  break;
               }
            }
            if(_loc4_ != null)
            {
               if(_loc10_)
               {
                  break;
               }
            }
            §§goto(addr01d9);
         }
         (_loc4_.door as MovieClipEx).Render(param1,1,Utils.Concat(this.m_enteringRoom.GetTransform(),param3),true,null,null,true);
         addr01d9:
      }
      
      public function SetColorTransform(param1:ColorTransform) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_)
         {
            this.m_colorTransform = param1;
         }
      }
   }
}

