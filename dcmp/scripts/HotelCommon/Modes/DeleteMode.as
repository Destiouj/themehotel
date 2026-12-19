package HotelCommon.Modes
{
   import FGKit.Graphics.Helper;
   import FGKit.Graphics.MovieClipEx;
   import FGKit.Tracker.Tracker;
   import FGKit.Utils;
   import FGKit.World.Entity;
   import Hotel.Objects.Destroy_Room;
   import HotelCommon.Config;
   import HotelCommon.CorridorManager;
   import HotelCommon.Sounds;
   import flash.events.MouseEvent;
   import flash.geom.Matrix;
   import flash.geom.Point;
   
   public class DeleteMode extends Mode
   {
      
      private var m_hoveredEntity:Entity;
      
      private var m_hint:MovieClipEx;
      
      public function DeleteMode(param1:String)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(!(_loc3_ && Boolean(param1)))
            {
               this.m_hint = new MovieClipEx(new Destroy_Room());
               if(_loc3_ && Boolean(this))
               {
                  break;
               }
            }
            super(param1);
            break;
         }
      }
      
      private function SortByLayerDesc(param1:Entity, param2:Entity) : int
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         §§push(param2.GetLayer());
         if(_loc3_)
         {
            return §§pop() - param1.GetLayer();
         }
      }
      
      override public function Update(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = _temp_1;
         var _loc4_:Entity = null;
         if(_loc8_)
         {
            super.Update(param1);
         }
         var _loc2_:Point = new Point();
         if(_loc8_ || Boolean(param1))
         {
            m_gameLogic.GetCamera().PointScreenToWorld(new Point(m_gameLogic.GetContainer().mouseX,m_gameLogic.GetContainer().mouseY),_loc2_,new Point(1,1));
         }
         var _loc3_:Array = m_gameLogic.GetWorld().GetEntitiesAtPoint(_loc2_,0,1000);
         loop1:
         while(true)
         {
            if(!_loc7_)
            {
               if(_loc3_.length <= 0)
               {
                  break;
               }
               if(!_loc7_)
               {
                  _loc3_.sort(this.SortByLayerDesc);
               }
            }
            var _loc5_:int = 0;
            var _loc6_:* = _loc3_;
            while(true)
            {
               for each(_loc4_ in _loc6_)
               {
                  if(!(_loc8_ || Boolean(param1)))
                  {
                     break;
                  }
                  if(Config.EntityIsBuilding(_loc4_))
                  {
                     if(_loc8_)
                     {
                        this.m_hoveredEntity = _loc4_;
                        if(!(_loc7_ && Boolean(this)))
                        {
                           break;
                        }
                     }
                  }
               }
               if(!_loc7_)
               {
                  break loop1;
               }
               §§goto(addr010f);
            }
            return;
         }
         this.m_hoveredEntity = null;
         addr010f:
      }
      
      override public function OnScreenMouseDown(param1:MouseEvent) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(_loc3_ || Boolean(this))
            {
               if(this.m_hoveredEntity == null)
               {
                  break;
               }
               if(!_loc3_)
               {
                  break;
               }
               Tracker.Message("Destroyed " + this.m_hoveredEntity.GetTemplate().GetFriendlyName());
               if(_loc3_ || _loc2_)
               {
                  CorridorManager.DestroyEntity(m_gameLogic,this.m_hoveredEntity);
                  if(_loc2_ && Boolean(param1))
                  {
                     break;
                  }
                  Sounds.PlayDestroy();
                  if(!(_loc3_ || _loc2_))
                  {
                     break;
                  }
               }
            }
            this.m_hoveredEntity = null;
            break;
         }
      }
      
      override public function Render() : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc1_:Matrix = null;
         var _loc2_:Matrix = null;
         loop0:
         while(true)
         {
            if(!_loc3_)
            {
               if(this.m_hoveredEntity == null)
               {
                  break;
               }
            }
            _loc1_ = m_gameLogic.GetCamera().GetViewMatrix(new Point(1,1));
            if(!(_loc3_ && Boolean(this)))
            {
               Helper.RenderRect(m_gameLogic.GetScreen().bitmapData,this.m_hoveredEntity.GetWorldBounds(),4294901760,1442775040,3,null,_loc1_);
            }
            _loc2_ = this.m_hoveredEntity.GetTransform().clone();
            while(true)
            {
               if(_loc4_)
               {
                  _loc2_.tx += this.m_hoveredEntity.GetGraphic().GetWidth() * 0.5;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                     break;
                  }
               }
               _loc2_.ty -= this.m_hoveredEntity.GetGraphic().GetHeight() * 0.5;
               if(_loc4_)
               {
                  break;
               }
               break loop0;
            }
            this.m_hint.Render(m_gameLogic.GetScreen().bitmapData,1,Utils.Concat(_loc2_,_loc1_),true,null,null,true);
            break;
         }
      }
   }
}

