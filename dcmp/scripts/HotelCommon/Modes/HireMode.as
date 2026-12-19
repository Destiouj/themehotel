package HotelCommon.Modes
{
   import FGKit.Tracker.Tracker;
   import FGKit.World.Entity;
   import HotelCommon.Config;
   import HotelCommon.PersonAppearance;
   import HotelCommon.Sounds;
   import HotelCommon.WorkerBeaviour;
   import flash.events.MouseEvent;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Point;
   
   public class HireMode extends Mode
   {
      
      private var m_entity:Entity;
      
      private var m_creatingTransform:Matrix;
      
      private var m_createAllowed:Boolean = false;
      
      private var s_enabledColorTransform:ColorTransform;
      
      private var s_disabledColorTransform:ColorTransform;
      
      public function HireMode(param1:Entity)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            while(true)
            {
               if(!(_loc2_ && _loc2_))
               {
                  this.s_enabledColorTransform = new ColorTransform(1,1,1,0.5);
                  if(_loc3_ || Boolean(param1))
                  {
                     this.s_disabledColorTransform = new ColorTransform(1,0.3,0.3,0.5,150);
                     if(_loc2_)
                     {
                        break;
                     }
                     super("staff");
                     if(!(_loc3_ || _loc3_))
                     {
                        break loop0;
                     }
                  }
               }
               this.m_entity = param1;
               if(_loc3_)
               {
                  break loop0;
               }
               break;
            }
            return;
         }
         PersonAppearance.Randomize(this.m_entity);
         break loop1;
      }
      
      override public function Render() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!_loc1_)
         {
            loop0:
            while(true)
            {
               §§push(this.m_creatingTransform == null);
               if(_loc2_ || Boolean(this))
               {
                  §§push(!§§pop());
                  if(!(_loc1_ && _loc2_))
                  {
                     var _temp_4:* = §§pop();
                     §§push(_temp_4);
                     if(_temp_4)
                     {
                        if(_loc2_ || _loc2_)
                        {
                           §§pop();
                           if(_loc1_)
                           {
                              break;
                           }
                           §§push(m_gameLogic.GetWorldQuery().GetFloorByPosition(this.m_creatingTransform.ty) > 0);
                        }
                     }
                  }
               }
               if(§§pop())
               {
                  if(!_loc1_)
                  {
                     while(true)
                     {
                        §§push(this.m_entity);
                        if(!(_loc1_ && _loc2_))
                        {
                           §§push(§§pop().GetGraphic());
                           if(!(_loc2_ || _loc2_))
                           {
                              break;
                           }
                           (§§pop() as Object).SetColorTransform(this.m_createAllowed ? this.s_enabledColorTransform : this.s_disabledColorTransform);
                           if(_loc1_)
                           {
                              break loop0;
                           }
                           §§push(this.m_entity);
                        }
                        §§push(§§pop().GetGraphic());
                        break;
                     }
                     §§pop().Render(m_gameLogic.GetScreen().bitmapData,this.m_creatingTransform,m_gameLogic.GetCamera().GetViewMatrix(new Point(1,1)));
                  }
               }
               break;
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
            if(_loc3_)
            {
               this.m_creatingTransform = this.GetCreatingTransform();
               if(_loc2_ && Boolean(this))
               {
                  break;
               }
            }
            §§push(this);
            §§push(m_gameLogic.GetWorldQuery().GetBuildingAtPosition(new Point(this.m_creatingTransform.tx,this.m_creatingTransform.ty),true) == null);
            if(_loc3_ || Boolean(param1))
            {
               §§push(!§§pop());
            }
            §§pop().m_createAllowed = §§pop();
            break;
         }
      }
      
      override public function OnScreenMouseDown(param1:MouseEvent) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            §§push(this.m_creatingTransform == null);
            if(_loc2_ || Boolean(_loc3_))
            {
               §§push(!§§pop());
               if(!(_loc2_ || Boolean(_loc3_)))
               {
                  break;
               }
               var _temp_3:* = §§pop();
               §§push(_temp_3);
               if(!_temp_3)
               {
                  break;
               }
               if(_loc3_)
               {
                  break;
               }
            }
            §§pop();
            if(!(_loc3_ && Boolean(param1)))
            {
               §§push(this.m_createAllowed);
               if(_loc2_)
               {
                  §§push(Boolean(§§pop()));
               }
               break;
            }
            §§goto(addr0127);
         }
         if(§§pop())
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  §§push(this.m_entity);
                  if(_loc2_ || Boolean(_loc3_))
                  {
                     (§§pop().GetGraphic() as Object).SetColorTransform(null);
                     if(!(_loc2_ || Boolean(this)))
                     {
                        break;
                     }
                     §§push(this.m_entity);
                     if(!_loc2_)
                     {
                        break loop1;
                     }
                  }
                  §§pop().SetPositionXY(this.m_creatingTransform.tx,this.m_creatingTransform.ty);
                  m_gameLogic.GetWorld().AddEntity(this.m_entity);
                  if(!(_loc3_ && Boolean(this)))
                  {
                     break;
                  }
                  §§goto(addr0120);
               }
               §§push(this.m_entity);
               break;
            }
            (§§pop().GetBehaviourByClass(WorkerBeaviour) as WorkerBeaviour).OnHire();
            if(!(_loc3_ && Boolean(this)))
            {
               this.m_entity = new Entity(this.m_entity.GetTemplate());
               PersonAppearance.Randomize(this.m_entity);
               Tracker.Message("Hired " + this.m_entity.GetTemplate().GetFriendlyName());
            }
            addr0120:
            Sounds.PlayHire();
         }
         addr0127:
      }
      
      private function GetCreatingTransform() : Matrix
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc1_:Point = new Point();
         if(!_loc3_)
         {
            m_gameLogic.GetCamera().PointScreenToWorld(new Point(m_gameLogic.GetContainer().mouseX,m_gameLogic.GetContainer().mouseY),_loc1_,new Point(1,1));
            if(_loc4_ || _loc3_)
            {
               _loc1_.y = int(_loc1_.y) - int(_loc1_.y) % Config.floorHeight + Config.floorHeight - Config.personFloorShift;
            }
         }
         var _loc2_:Matrix = new Matrix();
         if(!(_loc3_ && _loc3_))
         {
            _loc2_.tx = _loc1_.x;
            if(_loc4_)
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

