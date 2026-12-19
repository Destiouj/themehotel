package HotelCommon
{
   import FGKit.Graphics.MovieClipEx;
   import FGKit.Properties.IntProperty;
   import FGKit.Properties.NumberProperty;
   import FGKit.Properties.PointProperty;
   import FGKit.Properties.StringProperty;
   import FGKit.Resources.MovieClipResourceManager;
   import FGKit.Utils;
   import FGKit.World.Graphic;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class ElevatorGraphic extends Graphic
   {
      
      private var m_colorTransform:ColorTransform;
      
      private var m_shaftMC:MovieClipEx;
      
      private var m_cabinMC:MovieClipEx;
      
      private var m_consoleMC:MovieClipEx;
      
      public function ElevatorGraphic()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(!(_loc1_ && _loc1_))
            {
               super();
               if(!(_loc2_ || _loc2_))
               {
                  break;
               }
            }
            AddProperty(IntProperty.Create("floors",1));
            break;
         }
         AddProperty(StringProperty.Create("cabinMC","ElevatorCabin"));
         AddProperty(StringProperty.Create("shaftMC","ElevatorShaft"));
         if(_loc2_ || _loc2_)
         {
            AddProperty(StringProperty.Create("consoleMC","ElevatorConsole"));
            if(_loc2_)
            {
               AddProperty(PointProperty.Create("consolePos",0,0));
               AddProperty(NumberProperty.Create("shaftPos",60));
            }
         }
      }
      
      override public function OnPropertyChanged(param1:String) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         super.OnPropertyChanged(param1);
         loop0:
         while(true)
         {
            §§push(param1);
            if(!(_loc2_ && Boolean(param1)))
            {
               if(§§pop() != "cabinMC")
               {
                  while(true)
                  {
                     §§push(param1);
                     if(!_loc2_)
                     {
                        if(§§pop() == "shaftMC")
                        {
                           addr005d:
                           this.m_shaftMC = null;
                           break loop0;
                        }
                        §§push(param1);
                        if(_loc2_ && _loc3_)
                        {
                           break;
                        }
                     }
                     if(§§pop() == "consoleMC")
                     {
                        this.m_consoleMC = null;
                        if(_loc3_)
                        {
                        }
                        break loop0;
                     }
                     §§push(param1);
                     break;
                  }
                  addr008a:
                  if(§§pop() == "floors")
                  {
                     if(_loc3_ || _loc3_)
                     {
                        dispatchEvent(new Event(Graphic.SHAPE_CHANGED));
                     }
                  }
                  break;
               }
               if(_loc3_ || _loc2_)
               {
                  this.m_cabinMC = null;
                  break;
               }
               §§goto(addr005d);
            }
            §§goto(addr008a);
         }
      }
      
      private function UpdateMovieClip() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(this.m_cabinMC == null)
         {
            this.m_cabinMC = MovieClipResourceManager.Instance().GetResource(GetStringPropertyValue("cabinMC"));
         }
         if(this.m_shaftMC == null)
         {
            this.m_shaftMC = MovieClipResourceManager.Instance().GetResource(GetStringPropertyValue("shaftMC"));
         }
         if(this.m_consoleMC == null)
         {
            this.m_consoleMC = MovieClipResourceManager.Instance().GetResource(GetStringPropertyValue("consoleMC"));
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
      
      override public function GetLocalBounds() : Rectangle
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(!_loc3_)
         {
            this.UpdateMovieClip();
         }
         var _loc1_:Rectangle = this.m_shaftMC.GetLocalBounds();
         while(true)
         {
            §§push(Config.floorHeight);
            if(_loc4_ || Boolean(this))
            {
               §§push(§§pop() * GetIntPropertyValue("floors"));
               if(_loc3_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc2_:* = §§pop();
         return new Rectangle(0,-_loc2_,_loc1_.width,_loc2_);
      }
      
      override public function Render(param1:BitmapData, param2:Matrix, param3:Matrix) : void
      {
         var _temp_1:* = true;
         var _loc14_:Boolean = false;
         var _loc15_:Boolean = _temp_1;
         var _loc8_:Point = null;
         var _loc9_:* = 0;
         var _loc10_:IElevatorUser = null;
         var _loc11_:Boolean = false;
         if(_loc15_ || Boolean(this))
         {
            this.UpdateMovieClip();
         }
         var _loc4_:int = GetIntPropertyValue("floors");
         var _loc5_:Matrix = new Matrix();
         _loc5_.tx = param2.tx;
         if(_loc15_)
         {
            _loc5_.ty = param2.ty;
         }
         var _loc6_:int = 0;
         while(_loc6_ < _loc4_)
         {
            this.m_shaftMC.Render(param1,1,Utils.Concat(_loc5_,param3),true,this.m_colorTransform,null,true);
            if(_loc14_ && Boolean(this))
            {
               break;
            }
            _loc5_.ty -= Config.floorHeight;
            if(!(_loc14_ && Boolean(param3)))
            {
               _loc6_++;
               if(_loc14_)
               {
                  break;
               }
            }
         }
         loop2:
         while(true)
         {
            var _loc7_:ElevatorBehaviour = GetEntity().GetBehaviourByClass(ElevatorBehaviour) as ElevatorBehaviour;
            §§push(_loc7_ == null);
            if(!(_loc14_ && Boolean(param1)))
            {
               §§push(!§§pop());
               if(_loc15_)
               {
                  var _temp_8:* = §§pop();
                  §§push(_temp_8);
                  if(_temp_8)
                  {
                     while(true)
                     {
                        if(_loc15_)
                        {
                           §§pop();
                           if(_loc14_ && Boolean(param2))
                           {
                              break loop2;
                           }
                           §§push(_loc7_.m_floor == -1);
                           if(_loc14_)
                           {
                              break;
                           }
                        }
                        §§push(!§§pop());
                        break;
                     }
                  }
               }
            }
            if(§§pop())
            {
               if(_loc15_)
               {
                  break;
               }
               addr0175:
               _loc8_ = GetPointPropertyValue("consolePos");
               if(_loc15_)
               {
                  _loc5_.tx = GetEntity().GetX() + _loc8_.x;
                  loop4:
                  while(true)
                  {
                     while(true)
                     {
                        if(!_loc14_)
                        {
                           §§push(_loc7_.GetWorldQuery().GetRoomBottomFloor(_loc7_.GetEntity()));
                           if(!(_loc15_ || Boolean(param1)))
                           {
                              break;
                           }
                           §§push(int(§§pop()));
                           if(_loc14_ && Boolean(param1))
                           {
                              break;
                           }
                           _loc9_ = §§pop();
                           if(_loc14_)
                           {
                              break loop4;
                           }
                        }
                        §§push(0);
                        break;
                     }
                     var _loc12_:* = §§pop();
                     if(!_loc14_)
                     {
                        for each(_loc10_ in _loc7_.m_queue)
                        {
                           if(_loc15_)
                           {
                              _loc5_.ty = GetEntity().GetY() - (_loc10_.GetFloor() - _loc9_) * Config.floorHeight + _loc8_.y;
                              if(_loc14_)
                              {
                                 continue;
                              }
                              _loc11_ = _loc10_.GetTargetFloor() > _loc10_.GetFloor();
                              if(_loc14_)
                              {
                                 continue;
                              }
                           }
                           this.m_consoleMC.Render(param1,_loc11_ ? 2 : 3,Utils.Concat(_loc5_,param3),true,null,null,true);
                        }
                     }
                     break;
                  }
               }
            }
            break loop4;
         }
         _loc5_.tx = GetEntity().GetX() + GetNumberPropertyValue("shaftPos");
         while(true)
         {
            if(_loc15_)
            {
               _loc5_.ty = _loc7_.GetCabinY();
               if(_loc14_)
               {
                  break;
               }
            }
            this.m_cabinMC.Render(param1,1,Utils.Concat(_loc5_,param3),true,null,null,true);
            break;
         }
         §§goto(addr0175);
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

