package HotelCommon.Modes
{
   import FGKit.Graphics.MovieClipEx;
   import FGKit.Tracker.Tracker;
   import FGKit.Utils;
   import FGKit.World.Entity;
   import FGKit.World.EntityTemplatesManager;
   import Hotel.Objects.Cant_Build;
   import HotelCommon.Config;
   import HotelCommon.CorridorManager;
   import HotelCommon.Sounds;
   import HotelCommon.WorldQuery;
   import flash.events.MouseEvent;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Point;
   
   public class BuildMode extends Mode
   {
      
      protected var m_entity:Entity;
      
      protected var m_buildTransform:Matrix;
      
      protected var m_buildAllowed:Boolean = false;
      
      private var m_lastBuildCell:Point;
      
      private var s_enabledColorTransform:ColorTransform;
      
      private var s_disabledColorTransform:ColorTransform;
      
      private var m_cantBuild:MovieClipEx;
      
      public function BuildMode(param1:Entity)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         loop0:
         while(true)
         {
            if(_loc2_)
            {
               this.s_enabledColorTransform = new ColorTransform(1,1,1,0.5);
               while(true)
               {
                  if(!(_loc3_ && _loc2_))
                  {
                     this.s_disabledColorTransform = new ColorTransform(1,0.549,0,0.5);
                     if(!(_loc2_ || Boolean(this)))
                     {
                        break;
                     }
                  }
                  this.m_cantBuild = new MovieClipEx(new Cant_Build());
                  if(_loc2_ || Boolean(this))
                  {
                     super("build");
                     if(!_loc3_)
                     {
                        break;
                     }
                     break loop0;
                  }
                  break;
               }
            }
            this.m_entity = param1;
            break;
         }
      }
      
      protected function DoRender() : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:Matrix = null;
         var _loc1_:Matrix = m_gameLogic.GetCamera().GetViewMatrix(new Point(1,1));
         while(true)
         {
            if(_loc4_ || Boolean(_loc1_))
            {
               loop1:
               while(true)
               {
                  while(true)
                  {
                     §§push(this.m_entity);
                     if(_loc4_ || _loc3_)
                     {
                        §§push(§§pop().GetGraphic());
                        if(!_loc4_)
                        {
                           break;
                        }
                        (§§pop() as Object).SetColorTransform(this.m_buildAllowed ? this.s_enabledColorTransform : this.s_disabledColorTransform);
                        if(_loc3_)
                        {
                           break loop1;
                        }
                        §§push(this.m_entity);
                     }
                     §§push(§§pop().GetGraphic());
                     break;
                  }
                  §§pop().Render(m_gameLogic.GetScreen().bitmapData,this.m_buildTransform,_loc1_);
                  if(!_loc3_)
                  {
                     break;
                  }
               }
               if(this.m_buildAllowed)
               {
                  break;
               }
            }
            _loc2_ = this.m_buildTransform.clone();
            if(_loc4_)
            {
               _loc2_.tx += this.m_entity.GetGraphic().GetWidth() * 0.5;
               if(!(_loc4_ || Boolean(_loc2_)))
               {
                  break;
               }
               _loc2_.ty -= this.m_entity.GetGraphic().GetHeight() * 0.5;
               if(_loc3_)
               {
                  break;
               }
            }
            this.m_cantBuild.Render(m_gameLogic.GetScreen().bitmapData,1,Utils.Concat(_loc2_,_loc1_),true,null,null,true);
            break;
         }
      }
      
      override public function Render() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            while(true)
            {
               if(!_loc1_)
               {
                  var _temp_2:* = this.m_buildTransform != null;
                  loop2:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(_temp_2);
                        §§push(_temp_2);
                        if(_loc2_ || _loc1_)
                        {
                           if(!§§pop())
                           {
                              break;
                           }
                           §§pop();
                           if(_loc1_ && _loc2_)
                           {
                              break loop0;
                           }
                           var _temp_6:* = this.m_lastBuildCell == null;
                           §§push(_temp_6);
                           §§push(_temp_6);
                           if(_loc1_ && _loc1_)
                           {
                              break loop2;
                           }
                        }
                        if(!§§pop())
                        {
                           §§pop();
                           §§push(!this.m_lastBuildCell.equals(this.GetCell()));
                        }
                        break;
                     }
                     var _temp_8:* = §§pop();
                     §§push(_temp_8);
                     §§push(_temp_8);
                     break;
                  }
                  if(!§§pop())
                  {
                     break;
                  }
                  if(_loc1_ && Boolean(this))
                  {
                     break;
                  }
                  §§pop();
                  if(_loc1_)
                  {
                     break loop0;
                  }
               }
               §§push(m_gameLogic.GetWorldQuery().GetFloorByPosition(this.m_buildTransform.ty) > 0);
               break;
            }
            if(§§pop())
            {
               this.m_lastBuildCell = null;
               if(_loc2_)
               {
                  break;
               }
            }
            §§goto(addr00b6);
         }
         this.DoRender();
         addr00b6:
      }
      
      private function GetCell() : Point
      {
         return new Point(this.m_buildTransform.tx / Config.floorHeight,this.m_buildTransform.ty / Config.floorHeight);
      }
      
      public function DoBuild() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc1_ || Boolean(_loc2_))
               {
                  §§push(this.m_entity);
                  if(_loc2_ && Boolean(this))
                  {
                     break;
                  }
                  (§§pop().GetGraphic() as Object).SetColorTransform(null);
                  if(!(_loc1_ || Boolean(_loc2_)))
                  {
                     break loop0;
                  }
               }
               §§push(this.m_entity);
               break;
            }
            §§pop().SetPositionXY(this.m_buildTransform.tx,this.m_buildTransform.ty);
            if(_loc1_)
            {
               CorridorManager.BuildEntity(m_gameLogic,this.m_entity);
               if(_loc2_)
               {
                  break;
               }
            }
            Tracker.Message("Built entity " + this.m_entity.GetTemplate().GetFriendlyName());
            break;
         }
      }
      
      override public function OnScreenMouseDown(param1:MouseEvent) : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc2_:* = NaN;
         var _loc3_:* = NaN;
         var _loc4_:Entity = null;
         if(this.m_buildTransform != null)
         {
            if(this.m_buildAllowed)
            {
               while(true)
               {
                  §§push(m_gameLogic.GetGameStatus().money);
                  if(_loc6_ || Boolean(_loc2_))
                  {
                     _loc2_ = §§pop();
                     §§push(this.GetBuildCost());
                     if(!(_loc6_ || Boolean(_loc3_)))
                     {
                        break;
                     }
                  }
                  §§push(Number(§§pop()));
                  if(!_loc6_)
                  {
                     break;
                  }
                  _loc3_ = §§pop();
                  if(!_loc5_)
                  {
                     §§push(_loc3_);
                     break;
                  }
               }
               while(true)
               {
                  if(§§pop() <= _loc2_)
                  {
                     if(!_loc5_)
                     {
                        m_gameLogic.Charge(_loc3_,new Point(this.m_buildTransform.tx + this.m_entity.GetGraphic().GetWidth() * 0.5,this.m_buildTransform.ty));
                        if(_loc5_ && Boolean(this))
                        {
                           break;
                        }
                        this.DoBuild();
                        this.m_entity = new Entity(this.m_entity.GetTemplate());
                     }
                     this.m_lastBuildCell = this.GetCell();
                     if(_loc5_)
                     {
                        break;
                     }
                     this.m_buildAllowed = false;
                     if(!(_loc5_ && Boolean(param1)))
                     {
                        Sounds.PlayBuild();
                        if(!(_loc6_ || Boolean(param1)))
                        {
                           break;
                        }
                     }
                  }
                  else
                  {
                     _loc4_ = new Entity(EntityTemplatesManager.Instance().GetTemplateByFriendlyName("NotEnoughMoney"));
                     _loc4_.SetPositionXY(this.m_buildTransform.tx + this.m_entity.GetGraphic().GetWidth() * 0.5,this.m_buildTransform.ty - this.m_entity.GetGraphic().GetHeight() * 0.5);
                     if(!_loc5_)
                     {
                        m_gameLogic.GetWorld().AddEntity(_loc4_);
                        if(_loc6_)
                        {
                           Sounds.PlayNoMoney();
                        }
                     }
                  }
                  break;
               }
            }
            else
            {
               Sounds.PlayWrong();
            }
         }
      }
      
      override public function Update(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(_loc3_ || _loc2_)
            {
               this.m_buildTransform = this.GetCreatingTransform();
               if(!(_loc3_ || _loc3_))
               {
                  break;
               }
            }
            this.m_buildAllowed = this.IsBuildingAllowed();
            break;
         }
      }
      
      protected function GetBuildCost() : Number
      {
         return Config.GetBuildCost(this.m_entity.GetTemplate().GetFriendlyName());
      }
      
      private function IsBuildingAllowed() : Boolean
      {
         §§push(false);
         var _loc9_:Boolean = true;
         var _loc10_:* = §§pop();
         var _loc1_:WorldQuery = m_gameLogic.GetWorldQuery();
         §§push(Config.GetLeftBorderPos(m_gameLogic.GetGameStatus()));
         if(!_loc10_)
         {
            §§push(Number(§§pop()));
         }
         var _loc2_:* = §§pop();
         §§push(Config.GetRightBorderPos(m_gameLogic.GetGameStatus()));
         if(!(_loc10_ && Boolean(_loc3_)))
         {
            §§push(Number(§§pop()));
         }
         var _loc3_:* = §§pop();
         loop3:
         while(true)
         {
            while(true)
            {
               var _loc4_:Point = new Point(this.m_buildTransform.tx,this.m_buildTransform.ty);
               §§push(_loc4_.x + 5 < _loc2_);
               if(_loc9_)
               {
                  var _temp_3:* = §§pop();
                  §§push(_temp_3);
                  if(_temp_3)
                  {
                     break;
                  }
                  if(_loc10_)
                  {
                     break loop3;
                  }
               }
               §§pop();
               if(_loc9_ || Boolean(_loc3_))
               {
                  §§push(_loc4_.x + this.m_entity.GetGraphic().GetWidth() - 5);
                  if(_loc9_ || Boolean(this))
                  {
                     §§push(§§pop() > _loc3_);
                     if(_loc9_ || Boolean(_loc2_))
                     {
                        break;
                     }
                     break loop3;
                  }
                  §§goto(addr00f8);
               }
               §§goto(addr00c6);
            }
            if(§§pop())
            {
               if(_loc9_)
               {
                  §§push(false);
                  break;
               }
            }
            addr00c6:
            addr00f8:
            var _loc5_:int = §§pop();
            §§push(_loc1_.GetFloorByPosition(_loc4_.y));
            if(_loc9_ || Boolean(_loc2_))
            {
               §§push(int(§§pop()));
            }
            while(true)
            {
               var _loc6_:* = §§pop();
               if(_loc6_ < 1)
               {
                  if(!_loc10_)
                  {
                     §§push(false);
                     if(!_loc10_)
                     {
                        return §§pop();
                     }
                     break;
                  }
               }
               §§push(false);
               break;
            }
            var _loc7_:* = §§pop();
            var _loc8_:int = 0;
            loop0:
            while(true)
            {
               §§push(_loc8_);
               loop1:
               while(true)
               {
                  §§push(_loc5_);
                  while(true)
                  {
                     if(§§pop() >= §§pop())
                     {
                        §§push(true);
                        break loop0;
                     }
                     §§push(_loc1_.GetBuildingAtCell(_loc4_,_loc8_,0,false));
                     if(_loc10_)
                     {
                        break loop1;
                     }
                     §§push(null);
                     if(_loc9_)
                     {
                        if(§§pop() != §§pop())
                        {
                           §§push(false);
                           if(_loc9_)
                           {
                              return §§pop();
                           }
                           §§goto(addr01b3);
                        }
                        §§push(_loc6_);
                        if(!_loc10_)
                        {
                           §§push(1);
                           if(_loc9_ || Boolean(_loc1_))
                           {
                              if(§§pop() > §§pop())
                              {
                                 if(_loc9_ || Boolean(this))
                                 {
                                    §§push(_loc1_.GetBuildingAtCell(_loc4_,_loc8_,1,true));
                                    break loop1;
                                 }
                                 break;
                              }
                              addr01ba:
                              _loc8_++;
                              break;
                           }
                           continue;
                        }
                        continue loop1;
                     }
                     if(§§pop() == §§pop())
                     {
                        §§push(false);
                        if(_loc10_ && Boolean(_loc1_))
                        {
                           break loop0;
                        }
                        addr01b3:
                        return §§pop();
                     }
                     §§goto(addr01ba);
                  }
                  continue loop0;
               }
               §§goto(addr0192);
            }
            return §§pop();
         }
         int(this.m_entity.GetGraphic().GetWidth() + Config.floorHeight * 0.5) / int(Config.floorHeight);
         return §§pop();
      }
      
      private function GetCreatingTransform() : Matrix
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc1_:Point = new Point();
         while(true)
         {
            if(!(_loc4_ && Boolean(_loc1_)))
            {
               m_gameLogic.GetCamera().PointScreenToWorld(new Point(m_gameLogic.GetContainer().mouseX,m_gameLogic.GetContainer().mouseY),_loc1_,new Point(1,1));
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.y = int(_loc1_.y) - int(_loc1_.y) % Config.floorHeight + Config.floorHeight;
                  if(_loc4_ && _loc3_)
                  {
                     break;
                  }
               }
            }
            _loc1_.x = int(_loc1_.x) - int(_loc1_.x) % (Config.floorHeight * 2);
            break;
         }
         var _loc2_:Matrix = new Matrix();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc2_.tx = _loc1_.x;
            if(_loc3_ || _loc3_)
            {
               _loc2_.ty = _loc1_.y;
            }
         }
         return _loc2_;
      }
      
      public function GetEntity() : Entity
      {
         return this.m_entity;
      }
   }
}

