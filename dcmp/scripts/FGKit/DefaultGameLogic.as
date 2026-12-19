package FGKit
{
   import Box2D.Dynamics.b2DebugDraw;
   import FGKit.Camera.Camera;
   import FGKit.Camera.CameraController;
   import FGKit.Physics.PhysicalWorldBox2D;
   import FGKit.World.CollisionRenderer;
   import FGKit.World.EntityTemplatesManager;
   import FGKit.World.World;
   import FGKit.World.WorldRenderer;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   
   public class DefaultGameLogic extends GameLogic
   {
      
      protected var m_world:World;
      
      protected var m_container:DisplayObjectContainer;
      
      protected var m_screen:Bitmap;
      
      protected var m_worldRenderer:WorldRenderer;
      
      protected var m_camera:Camera;
      
      protected var m_cameraController:CameraController;
      
      private var m_physicsDebugSprite:Sprite;
      
      private var m_collisionRenderer:CollisionRenderer;
      
      public function DefaultGameLogic()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_)
         {
            super();
         }
      }
      
      override public function Initialize(param1:DisplayObjectContainer, param2:World, param3:Point) : void
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         this.m_container = param1;
         this.m_world = param2;
         if(_loc4_ || Boolean(param3))
         {
            this.m_world.SetEntityTemplates(EntityTemplatesManager.Instance());
         }
         this.m_screen = new Bitmap(new BitmapData(param3.x,param3.y,false));
         while(true)
         {
            if(_loc4_ || Boolean(param3))
            {
               this.m_container.addChild(this.m_screen);
               if(_loc5_ && Boolean(param2))
               {
                  break;
               }
            }
            this.m_worldRenderer = new WorldRenderer(false);
            this.m_camera = new Camera(this.m_screen.width,this.m_screen.height);
            if(_loc4_ || Boolean(param1))
            {
               break;
            }
            §§goto(addr00fc);
         }
         this.InitKeyboardInput();
         if(!_loc5_)
         {
            this.InitMouseInput();
            if(_loc4_)
            {
               this.InitGame();
            }
         }
         this.InitCameraController();
         this.m_container.stage.addEventListener(Event.DEACTIVATE,this.OnDeactivate,false,0,true);
         addr00fc:
      }
      
      protected function OnDeactivate(param1:Event) : void
      {
      }
      
      override public function Destroy() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         this.m_container.stage.removeEventListener(Event.DEACTIVATE,this.OnDeactivate);
         this.DestroyGame();
         loop0:
         while(true)
         {
            if(_loc1_)
            {
               this.DestroyKeyboardInput();
               this.DestroyMouseInput();
               this.m_container.removeChild(this.m_screen);
               while(true)
               {
                  if(this.m_physicsDebugSprite != null)
                  {
                     this.m_container.removeChild(this.m_physicsDebugSprite);
                     if(_loc2_)
                     {
                        break;
                     }
                     this.m_physicsDebugSprite = null;
                     if(!_loc1_)
                     {
                        break loop0;
                     }
                  }
                  this.m_screen = null;
                  this.m_world = null;
                  if(_loc1_)
                  {
                     break;
                  }
                  break loop0;
               }
            }
            this.m_container = null;
            break;
         }
      }
      
      protected function InitGame() : void
      {
      }
      
      protected function DestroyGame() : void
      {
      }
      
      protected function UpdateGame(param1:Number) : void
      {
      }
      
      protected function InitCameraController() : void
      {
      }
      
      protected function InitKeyboardInput() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         while(true)
         {
            if(_loc1_)
            {
               this.m_world.GetInputManager().Init(this.m_container.stage);
               if(!(_loc1_ || Boolean(this)))
               {
                  break;
               }
            }
            this.m_container.stage.addEventListener(KeyboardEvent.KEY_DOWN,this.OnKeyDown,false,0,true);
            break;
         }
      }
      
      protected function DestroyKeyboardInput() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_ || Boolean(this))
         {
            this.m_container.stage.removeEventListener(KeyboardEvent.KEY_DOWN,this.OnKeyDown);
            if(_loc2_ || _loc2_)
            {
               this.m_world.GetInputManager().Uninit();
            }
         }
      }
      
      protected function InitMouseInput() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         while(true)
         {
            if(!_loc2_)
            {
               this.m_container.addEventListener(MouseEvent.MOUSE_DOWN,this.OnMouseDown,false,0,true);
               if(!_loc1_)
               {
                  break;
               }
               this.m_container.addEventListener(MouseEvent.MOUSE_UP,this.OnMouseUp,false,0,true);
               if(_loc2_)
               {
                  break;
               }
            }
            this.m_container.addEventListener(MouseEvent.MOUSE_MOVE,this.OnMouseMove,false,0,true);
            break;
         }
      }
      
      protected function DestroyMouseInput() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         while(true)
         {
            if(!_loc2_)
            {
               this.m_container.removeEventListener(MouseEvent.MOUSE_DOWN,this.OnMouseDown);
               if(!(_loc1_ || _loc1_))
               {
                  break;
               }
            }
            this.m_container.removeEventListener(MouseEvent.MOUSE_UP,this.OnMouseUp);
            if(_loc1_)
            {
               break;
            }
            §§goto(addr006e);
         }
         this.m_container.removeEventListener(MouseEvent.MOUSE_MOVE,this.OnMouseMove);
         addr006e:
      }
      
      protected function OnKeyDown(param1:KeyboardEvent) : void
      {
      }
      
      protected function OnMouseDown(param1:MouseEvent) : void
      {
      }
      
      protected function OnMouseUp(param1:MouseEvent) : void
      {
      }
      
      protected function OnMouseMove(param1:MouseEvent) : void
      {
      }
      
      protected function UpdateWorld(param1:Number) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_)
         {
            this.m_world.Update(param1);
         }
      }
      
      override public function Update(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            while(true)
            {
               if(!_loc2_)
               {
                  this.UpdateWorld(param1);
                  if(!(_loc3_ || Boolean(this)))
                  {
                     break loop0;
                  }
                  §§push(this.m_cameraController);
                  if(!_loc3_)
                  {
                     break;
                  }
                  if(§§pop() == null)
                  {
                     break loop0;
                  }
                  if(_loc2_)
                  {
                     break loop0;
                  }
               }
               §§push(this.m_cameraController);
               break;
            }
            §§pop().Update(param1);
            if(_loc3_ || Boolean(param1))
            {
               break;
            }
            §§goto(addr0070);
         }
         this.UpdateGame(param1);
         addr0070:
      }
      
      protected function ClearScreen() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_ || Boolean(_loc2_))
         {
            this.m_screen.bitmapData.fillRect(this.m_screen.bitmapData.rect,16777215);
         }
      }
      
      protected function RenderWorld() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_)
         {
            this.m_worldRenderer.Render(this.m_world,this.m_screen.bitmapData,this.m_camera);
         }
      }
      
      protected function RenderDebugInfo() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc1_)
               {
                  §§push(this.m_collisionRenderer);
                  if(_loc2_)
                  {
                     break;
                  }
                  if(§§pop() == null)
                  {
                     break loop0;
                  }
                  if(_loc2_ && Boolean(this))
                  {
                     break loop0;
                  }
               }
               §§push(this.m_collisionRenderer);
               break;
            }
            §§pop().Render(this.m_world,this.m_screen.bitmapData,this.m_camera);
            if(_loc1_ || Boolean(_loc2_))
            {
               break;
            }
            §§goto(addr007e);
         }
         this.m_world.GetCollider().RenderContacts(this.m_screen.bitmapData,this.m_camera);
         addr007e:
      }
      
      override public function Render() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_)
         {
            this.ClearScreen();
            while(true)
            {
               if(!(_loc1_ && _loc2_))
               {
                  this.RenderWorld();
                  if(_loc1_)
                  {
                     break;
                  }
               }
               this.RenderDebugInfo();
               break;
            }
         }
      }
      
      protected function SetRenderPhysicsDebug(param1:Boolean) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc2_:b2DebugDraw = null;
         loop0:
         while(true)
         {
            if(!(_loc4_ && param1))
            {
               loop1:
               while(true)
               {
                  loop2:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(param1);
                        if(!(_loc4_ && Boolean(this)))
                        {
                           var _temp_4:* = §§pop();
                           §§push(_temp_4);
                           §§push(_temp_4);
                           if(_loc4_)
                           {
                              break;
                           }
                           if(§§pop())
                           {
                              if(_loc4_)
                              {
                                 break loop2;
                              }
                              §§pop();
                              §§push(this.m_physicsDebugSprite == null);
                           }
                           if(§§pop())
                           {
                              if(!_loc4_)
                              {
                                 this.m_physicsDebugSprite = new Sprite();
                                 this.m_container.addChild(this.m_physicsDebugSprite);
                                 _loc2_ = new b2DebugDraw();
                                 if(_loc3_ || _loc3_)
                                 {
                                    _loc2_.m_sprite = this.m_physicsDebugSprite;
                                    if(!(_loc4_ && param1))
                                    {
                                       _loc2_.m_drawScale = 1 / Utils.PhysicsScale;
                                       _loc2_.m_fillAlpha = 0;
                                       _loc2_.m_lineThickness = 1;
                                       _loc2_.m_drawFlags = b2DebugDraw.e_shapeBit | b2DebugDraw.e_jointBit;
                                       (this.m_world.GetPhysicalWorld() as PhysicalWorldBox2D).GetRawWorld().SetDebugDraw(_loc2_);
                                    }
                                 }
                              }
                              else
                              {
                                 addr010b:
                                 this.m_container.removeChild(this.m_physicsDebugSprite);
                                 if(!(_loc4_ && param1))
                                 {
                                    this.m_physicsDebugSprite = null;
                                 }
                              }
                              §§goto(addr0134);
                           }
                           §§push(param1);
                           if(!_loc3_)
                           {
                              break loop1;
                           }
                        }
                        §§push(!§§pop());
                        if(_loc3_)
                        {
                           break loop1;
                        }
                        break loop0;
                     }
                     §§goto(addr00f5);
                  }
                  §§pop();
               }
               var _temp_3:* = §§pop();
               addr00f5:
               §§push(_temp_3);
               if(_temp_3)
               {
                  break loop2;
               }
               break;
            }
            §§push(this.m_physicsDebugSprite != null);
            break;
         }
         if(§§pop())
         {
            if(!_loc4_)
            {
               §§goto(addr010b);
            }
         }
         addr0134:
      }
      
      public function SetRenderCollisionsDebug(param1:Boolean) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && Boolean(this)))
         {
            while(true)
            {
               §§push(this);
               if(_loc3_)
               {
                  if(!param1)
                  {
                     §§push(null);
                     break;
                  }
               }
               §§push(new CollisionRenderer());
               break;
            }
            §§pop().m_collisionRenderer = §§pop();
         }
      }
      
      public function GetWorld() : World
      {
         return this.m_world;
      }
      
      public function GetContainer() : DisplayObjectContainer
      {
         return this.m_container;
      }
      
      public function GetCamera() : Camera
      {
         return this.m_camera;
      }
      
      public function GetScreen() : Bitmap
      {
         return this.m_screen;
      }
   }
}

