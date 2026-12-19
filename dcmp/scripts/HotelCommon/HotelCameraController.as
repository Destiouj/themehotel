package HotelCommon
{
   import FGKit.Camera.Camera;
   import FGKit.Camera.CameraController;
   import FGKit.InputManager;
   import FGKit.Utils;
   import FGKit.World.Entity;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class HotelCameraController extends CameraController
   {
      
      private var m_logic:HotelGameLogic;
      
      private var m_targetEntity:Entity;
      
      public function HotelCameraController(param1:Camera, param2:HotelGameLogic)
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(_loc4_ || Boolean(param2))
         {
            super(param1);
            if(!_loc3_)
            {
               this.m_logic = param2;
            }
         }
      }
      
      public function SetTargetEntity(param1:Entity) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!(_loc3_ && Boolean(_loc3_)))
         {
            this.m_targetEntity = param1;
         }
      }
      
      override public function Update(param1:Number) : void
      {
         §§push(false);
         var _loc12_:Boolean = true;
         var _loc13_:* = §§pop();
         var _loc11_:Rectangle = null;
         var _loc2_:InputManager = this.m_logic.GetWorld().GetInputManager();
         var _loc3_:Point = m_camera.GetPosition().clone();
         while(true)
         {
            while(true)
            {
               §§push(_loc2_.IsActionActive(InputManager.ACTION_UP));
               if(_loc12_ || Boolean(this))
               {
                  if(§§pop())
                  {
                     if(!(_loc12_ || Boolean(_loc3_)))
                     {
                        break;
                     }
                     _loc3_.y -= param1 * 500;
                     this.m_targetEntity = null;
                  }
                  loop9:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(_loc2_.IsActionActive(InputManager.ACTION_DOWN));
                        if(!_loc13_)
                        {
                           if(§§pop())
                           {
                              if(!_loc12_)
                              {
                                 continue loop2;
                              }
                              _loc3_.y += param1 * 500;
                              if(_loc13_ && Boolean(_loc2_))
                              {
                                 break;
                              }
                              this.m_targetEntity = null;
                           }
                           §§push(_loc2_.IsActionActive(InputManager.ACTION_LEFT));
                           if(_loc13_ && Boolean(param1))
                           {
                              break loop9;
                           }
                        }
                        if(!§§pop())
                        {
                           §§push(_loc2_.IsActionActive(InputManager.ACTION_RIGHT));
                           break loop9;
                        }
                        _loc3_.x -= param1 * 500;
                        if(_loc12_)
                        {
                           break;
                        }
                        continue loop2;
                        addr00e3:
                     }
                     this.m_targetEntity = null;
                     §§goto(addr00e3);
                  }
               }
               break loop9;
            }
            _loc3_.x += param1 * 500;
            this.m_targetEntity = null;
            continue loop2;
         }
         var _loc4_:Number = m_camera.GetScale().x;
         var _loc5_:Number = m_camera.GetScale().y;
         loop2:
         while(true)
         {
            while(true)
            {
               if(_loc12_)
               {
                  §§push(this.m_targetEntity);
                  if(!_loc12_)
                  {
                     break;
                  }
                  if(§§pop() == null)
                  {
                     break loop2;
                  }
               }
               §§push(this.m_targetEntity);
               break;
            }
            _loc11_ = §§pop().GetWorldBounds();
            if(_loc3_.x < _loc11_.right - 100 / _loc4_)
            {
               _loc3_.x = Utils.AdvanceNumber(_loc3_.x,_loc11_.right - 100 / _loc4_,800 * param1);
            }
            while(true)
            {
               if(_loc3_.x > _loc11_.x + 300 / _loc4_)
               {
                  if(!_loc12_)
                  {
                     break;
                  }
                  _loc3_.x = Utils.AdvanceNumber(_loc3_.x,_loc11_.x + 300 / _loc4_,800 * param1);
               }
               if(!Config.EntityIsElevator(this.m_targetEntity))
               {
                  if(_loc3_.y < _loc11_.bottom - 200 / _loc5_)
                  {
                     break;
                  }
                  addr01e8:
                  if(_loc3_.y > _loc11_.y + 200 / _loc5_)
                  {
                     _loc3_.y = Utils.AdvanceNumber(_loc3_.y,_loc11_.y + 200 / _loc5_,800 * param1);
                  }
               }
               break loop2;
            }
            _loc3_.y = Utils.AdvanceNumber(_loc3_.y,_loc11_.bottom - 200 / _loc5_,800 * param1);
            §§goto(addr01e8);
         }
         §§push(150 / _loc4_);
         if(_loc12_ || Boolean(_loc3_))
         {
            §§push(Number(§§pop()));
         }
         var _loc6_:* = §§pop();
         §§push(Config.GetLeftBorderPos(this.m_logic.GetGameStatus()));
         if(!(_loc13_ && Boolean(param1)))
         {
            §§push(§§pop() + _loc6_);
            if(_loc12_ || Boolean(_loc2_))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc7_:* = §§pop();
         §§push(m_camera.GetHeight() * 0.5);
         if(_loc12_)
         {
            §§push(§§pop() / _loc5_);
            if(_loc12_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc8_:* = §§pop();
         §§push(Config.GetRightBorderPos(this.m_logic.GetGameStatus()));
         if(!_loc13_)
         {
            §§push(§§pop() - _loc6_);
            if(!(_loc13_ && Boolean(param1)))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc9_:* = §§pop();
         while(true)
         {
            §§push(this.m_logic.GetWorld().GetHeight() - _loc8_);
            if(!(_loc13_ && Boolean(param1)))
            {
               §§push(§§pop() - 25);
               if(_loc13_ && Boolean(_loc3_))
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc10_:* = §§pop();
         loop5:
         while(true)
         {
            while(true)
            {
               if(_loc3_.x < _loc7_)
               {
                  if(!(_loc12_ || Boolean(this)))
                  {
                     break;
                  }
                  _loc3_.x = _loc7_;
                  if(!_loc12_)
                  {
                     break loop5;
                  }
               }
               if(_loc3_.y < _loc8_)
               {
                  break loop5;
               }
               break;
            }
            while(true)
            {
               if(_loc3_.x > _loc9_)
               {
                  _loc3_.x = _loc9_;
                  if(_loc13_)
                  {
                     break;
                  }
               }
               if(_loc3_.y > _loc10_)
               {
                  if(!_loc13_)
                  {
                     _loc3_.y = _loc10_;
                     if(!_loc13_)
                     {
                        break;
                     }
                  }
                  §§goto(addr0341);
               }
               break;
            }
            m_camera.SetPosition(_loc3_);
            addr0341:
            return;
         }
         _loc3_.y = _loc8_;
         break loop6;
      }
   }
}

