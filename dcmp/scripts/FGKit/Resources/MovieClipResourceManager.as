package FGKit.Resources
{
   import FGKit.Application;
   import FGKit.Graphics.MovieClipEx;
   import FGKit.Utils;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.utils.Dictionary;
   
   public class MovieClipResourceManager
   {
      
      private static var m_instance:MovieClipResourceManager;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      if(!_loc1_)
      {
         m_instance = new MovieClipResourceManager();
      }
      
      private var m_resources:Dictionary;
      
      private var m_resourcesArray:Vector.<MovieClipEx>;
      
      private var m_movieClipContainer:MovieClip;
      
      private var m_notFoundMC:MovieClipEx;
      
      public function MovieClipResourceManager()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_)
         {
            this.m_resources = new Dictionary();
         }
         this.m_resourcesArray = new Vector.<MovieClipEx>();
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc1_ || Boolean(this))
               {
                  super();
                  if(_loc2_)
                  {
                     break;
                  }
                  if(!Utils.IsAir())
                  {
                     break loop0;
                  }
                  this.m_movieClipContainer = new MovieClip();
               }
               this.m_movieClipContainer.visible = false;
               break;
            }
            Application.Instance().GetMainWindow().addChild(this.m_movieClipContainer);
            break;
         }
      }
      
      public static function Instance() : MovieClipResourceManager
      {
         return m_instance;
      }
      
      public function RegisterResource(param1:String, param2:Class) : void
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc3_:MovieClip = new param2() as MovieClip;
         if(!(_loc4_ && Boolean(_loc3_)))
         {
            this.RegisterResourceObject(param1,_loc3_);
         }
      }
      
      public function RegisterResourceObject(param1:String, param2:MovieClip) : void
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         var _loc3_:MovieClipEx = new MovieClipEx(param2);
         if(!_loc5_)
         {
            this.m_resources[param1] = _loc3_;
            while(true)
            {
               if(!(_loc5_ && Boolean(this)))
               {
                  this.m_resourcesArray.push(_loc3_);
                  if(!(_loc4_ || Boolean(this)))
                  {
                     break;
                  }
               }
               if(Utils.IsAir())
               {
               }
               break;
            }
         }
      }
      
      public function GetResource(param1:String) : MovieClipEx
      {
         return this.m_resources[param1];
      }
      
      public function GetNotFoundStub() : MovieClipEx
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc1_:MovieClip = null;
         var _loc2_:TextField = null;
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc4_)
               {
                  §§push(this.m_notFoundMC);
                  if(!_loc4_)
                  {
                     break;
                  }
                  if(§§pop() != null)
                  {
                     break loop0;
                  }
               }
               _loc1_ = new MovieClip();
               _loc2_ = new TextField();
               if(_loc4_ || _loc3_)
               {
                  _loc2_.multiline = true;
                  _loc2_.text = "MovieClip resource not found";
                  _loc2_.width = 70;
                  if(_loc3_ && _loc3_)
                  {
                     break loop0;
                  }
                  _loc2_.height = 70;
                  _loc2_.backgroundColor = 4291611852;
                  _loc2_.opaqueBackground = true;
                  if(_loc4_)
                  {
                     _loc2_.background = true;
                  }
                  _loc2_.wordWrap = true;
                  _loc2_.border = false;
                  if(_loc3_)
                  {
                     break loop0;
                  }
                  _loc1_.addChild(_loc2_);
               }
               this.m_notFoundMC = new MovieClipEx(_loc1_);
               break loop0;
            }
            return §§pop();
         }
         §§push(this.m_notFoundMC);
         break loop1;
      }
      
      public function GetAllResources() : Dictionary
      {
         return this.m_resources;
      }
      
      public function GetResourcesArray() : Vector.<MovieClipEx>
      {
         return this.m_resourcesArray;
      }
   }
}

