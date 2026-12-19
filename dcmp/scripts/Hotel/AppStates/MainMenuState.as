package Hotel.AppStates
{
   import FGKit.AppStates.AppState;
   import FGKit.Camera.Camera;
   import FGKit.MainTimer;
   import FGKit.MainWindow;
   import FGKit.Utils;
   import FGKit.World.Entity;
   import FGKit.World.EntityTemplatesManager;
   import FGKit.World.World;
   import FGKit.World.WorldRenderer;
   import Hotel.Application;
   import Hotel.MainMenuWindow;
   import Hotel.Objects.Main_Menu_Back;
   import HotelCommon.MainMenuGuestBehaviour;
   import HotelCommon.Music;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class MainMenuState extends AppState
   {
      
      private var m_window:MainMenuWindow;
      
      private var m_world:World;
      
      private var m_worldRenderer:WorldRenderer;
      
      private var m_camera:Camera;
      
      private var m_bitmap:Bitmap;
      
      private var m_back:BitmapData;
      
      private var m_spawnTimer:Number = 0.3;
      
      public function MainMenuState()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_)
         {
            super();
         }
      }
      
      override public function OnEnter(param1:Object) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(!(_loc3_ && _loc3_))
         {
            Music.Instance().Play("mainmenu");
         }
         var _loc2_:MainWindow = Application.Instance().GetMainWindow();
         this.m_bitmap = new Bitmap(new BitmapData(_loc2_.GetWidth(),_loc2_.GetHeight(),false,0));
         loop0:
         while(true)
         {
            while(true)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc2_.addChild(this.m_bitmap);
                  this.m_window = new MainMenuWindow();
                  if(!_loc4_)
                  {
                     break;
                  }
                  this.m_window.InitAsRoot(_loc2_);
                  this.m_back = new BitmapData(_loc2_.GetWidth(),_loc2_.GetHeight(),false,0);
                  this.m_back.draw(new Main_Menu_Back());
                  if(!_loc4_)
                  {
                     break loop0;
                  }
               }
               this.m_camera = new Camera(_loc2_.GetWidth(),_loc2_.GetHeight());
               this.m_camera.SetPositionXY(_loc2_.GetWidth() * 0.5,_loc2_.GetHeight() * 0.5);
               while(true)
               {
                  if(_loc4_)
                  {
                     this.m_world = new World(_loc2_.GetWidth(),_loc2_.GetHeight());
                     if(!(_loc4_ || _loc3_))
                     {
                        break;
                     }
                  }
                  this.m_world.SetEntityTemplates(EntityTemplatesManager.Instance());
                  if(_loc4_)
                  {
                     break loop0;
                  }
                  §§goto(addr014c);
               }
               §§goto(addr0141);
            }
            return;
         }
         this.m_worldRenderer = new WorldRenderer(false);
         addr0141:
         MainTimer.Instance().AddHandler(this);
         addr014c:
         this.OnMainTimer(0.01);
         break loop1;
      }
      
      public function OnMainTimer(param1:Number) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc2_:Entity = null;
         while(true)
         {
            if(_loc3_ || Boolean(param1))
            {
               this.m_world.Update(param1);
               while(true)
               {
                  if(_loc3_)
                  {
                     this.m_bitmap.bitmapData.copyPixels(this.m_back,this.m_back.rect,new Point(0,0));
                     if(_loc4_)
                     {
                        break;
                     }
                  }
                  this.m_worldRenderer.Render(this.m_world,this.m_bitmap.bitmapData,this.m_camera);
                  if(!(_loc4_ && _loc3_))
                  {
                     break;
                  }
               }
               §§push(this);
               §§push(this.m_spawnTimer);
               if(!_loc4_)
               {
                  §§push(§§pop() - param1);
               }
               §§pop().m_spawnTimer = §§pop();
               if(_loc4_ && Boolean(param1))
               {
                  break;
               }
            }
            if(this.m_spawnTimer < 0)
            {
               break;
            }
            §§goto(addr0114);
         }
         _loc2_ = new Entity(this.m_world.GetEntityTemplates().GetTemplateByFriendlyName("MainMenuGuest"));
         if(!_loc4_)
         {
            this.m_world.AddEntity(_loc2_);
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               (_loc2_.GetBehaviourByClass(MainMenuGuestBehaviour) as MainMenuGuestBehaviour).Init();
               if(_loc3_ || Boolean(this))
               {
                  this.m_spawnTimer = Utils.Random(0.3,1);
               }
            }
         }
         addr0114:
      }
      
      override public function OnLeave() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         MainTimer.Instance().RemoveHandler(this);
         this.m_bitmap.parent.removeChild(this.m_bitmap);
         loop0:
         while(true)
         {
            while(true)
            {
               if(!_loc2_)
               {
                  this.m_camera = null;
                  if(_loc2_ && Boolean(_loc2_))
                  {
                     break;
                  }
                  this.m_world = null;
                  if(!_loc1_)
                  {
                     break loop0;
                  }
               }
               this.m_worldRenderer = null;
               this.m_bitmap = null;
               this.m_back = null;
               if(_loc1_)
               {
                  break;
               }
               §§goto(addr008d);
            }
            this.m_window.DestroyAsRoot();
            if(!(_loc2_ && _loc1_))
            {
               break;
            }
            §§goto(addr008d);
         }
         this.m_window = null;
         addr008d:
      }
   }
}

