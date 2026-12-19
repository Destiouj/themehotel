package FGKit.Camera
{
   import FGKit.World.Parallax;
   import FGKit.World.World;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class Camera
   {
      
      private static var s_tempRect:Rectangle;
      
      private static var tempPoint1:Point;
      
      private static var tempPoint2:Point;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      while(true)
      {
         if(_loc2_ || _loc2_)
         {
            s_tempRect = new Rectangle();
            if(_loc1_ && Boolean(Camera))
            {
               break;
            }
            tempPoint1 = new Point();
            if(_loc1_)
            {
               break;
            }
         }
         tempPoint2 = new Point();
         break;
      }
      
      private var m_position:Point;
      
      private var m_scale:Point;
      
      private var m_screenShift:Point;
      
      protected var m_width:int;
      
      protected var m_height:int;
      
      public function Camera(param1:int, param2:int)
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         super();
         this.m_scale = new Point(1,1);
         while(true)
         {
            if(_loc4_ || _loc3_)
            {
               this.m_screenShift = new Point(param1 / 2,param2 / 2);
               if(!(_loc4_ || Boolean(param1)))
               {
                  break;
               }
            }
            this.m_position = this.m_screenShift.clone();
            this.m_width = param1;
            this.m_height = param2;
            break;
         }
      }
      
      public function SetPositionXY(param1:Number, param2:Number) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         if(!_loc4_)
         {
            this.m_position.x = param1;
            if(_loc3_)
            {
               this.m_position.y = param2;
            }
         }
      }
      
      public function SetPosition(param1:Point) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_)
         {
            this.m_position.x = param1.x;
            if(_loc3_ || Boolean(param1))
            {
               this.m_position.y = param1.y;
            }
         }
      }
      
      public function GetWidth() : int
      {
         return this.m_width;
      }
      
      public function SetScreenShift(param1:Point) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!_loc3_)
         {
            this.m_screenShift = param1;
         }
      }
      
      public function GetScreenShift() : Point
      {
         return this.m_screenShift;
      }
      
      public function GetHeight() : int
      {
         return this.m_height;
      }
      
      public function SetWidth(param1:int) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && Boolean(param1)))
         {
            this.m_width = param1;
            if(!(_loc2_ && Boolean(this)))
            {
               this.m_screenShift.x = param1 / 2;
            }
         }
      }
      
      public function SetHeight(param1:int) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(_loc3_)
            {
               this.m_height = param1;
               if(_loc2_)
               {
                  break;
               }
            }
            this.m_screenShift.y = param1 / 2;
            break;
         }
      }
      
      public function SetScale(param1:Number, param2:Number) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         if(!(_loc4_ && Boolean(this)))
         {
            this.m_scale.x = param1;
            if(!_loc4_)
            {
               this.m_scale.y = param2;
            }
         }
      }
      
      public function GetPosition() : Point
      {
         return this.m_position;
      }
      
      public function GetScale() : Point
      {
         return this.m_scale;
      }
      
      public function RectScreenToWorld(param1:Rectangle, param2:Rectangle, param3:Point) : void
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         while(true)
         {
            if(!(_loc4_ && Boolean(param3)))
            {
               this.PointScreenToWorld(param1.topLeft,tempPoint1,param3);
               this.PointScreenToWorld(param1.bottomRight,tempPoint2,param3);
               if(_loc5_ || Boolean(param2))
               {
                  param2.left = tempPoint1.x;
                  if(_loc4_ && Boolean(param3))
                  {
                     break;
                  }
               }
               param2.top = tempPoint1.y;
               if(!_loc5_)
               {
                  break;
               }
            }
            param2.right = tempPoint2.x;
            param2.bottom = tempPoint2.y;
            break;
         }
      }
      
      public function RectWorldToScreen(param1:Rectangle, param2:Rectangle, param3:Point) : void
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         while(true)
         {
            if(_loc5_ || Boolean(this))
            {
               this.PointWorldToScreen(param1.topLeft,tempPoint1,param3);
               this.PointWorldToScreen(param1.bottomRight,tempPoint2,param3);
               param2.left = tempPoint1.x;
               param2.top = tempPoint1.y;
               if(!(_loc4_ && Boolean(this)))
               {
                  param2.right = tempPoint2.x;
                  if(!_loc5_)
                  {
                     break;
                  }
               }
            }
            param2.bottom = tempPoint2.y;
            break;
         }
      }
      
      public function PointScreenToWorld(param1:Point, param2:Point, param3:Point) : void
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         while(true)
         {
            if(_loc4_)
            {
               param2.x = (param1.x - this.m_screenShift.x) / this.m_scale.x + this.m_position.x * param3.x;
               if(_loc5_ && Boolean(param2))
               {
                  break;
               }
            }
            param2.y = (param1.y - this.m_screenShift.y) / this.m_scale.y + this.m_position.y * param3.y;
            break;
         }
      }
      
      public function PointWorldToScreen(param1:Point, param2:Point, param3:Point) : void
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         while(true)
         {
            if(_loc4_ || Boolean(param3))
            {
               param2.x = (param1.x - this.m_position.x * param3.x) * this.m_scale.x + this.m_screenShift.x;
               if(!_loc4_)
               {
                  break;
               }
            }
            param2.y = (param1.y - this.m_position.y * param3.y) * this.m_scale.y + this.m_screenShift.y;
            break;
         }
      }
      
      public function GetViewMatrix(param1:Point) : Matrix
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:Matrix = new Matrix();
         if(_loc4_)
         {
            _loc2_.a = this.m_scale.x;
            while(true)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  _loc2_.d = this.m_scale.y;
                  if(_loc3_ && Boolean(_loc2_))
                  {
                     break;
                  }
                  _loc2_.tx = -this.m_position.x * param1.x * this.m_scale.x + this.m_screenShift.x;
                  if(!_loc4_)
                  {
                     break;
                  }
               }
               _loc2_.ty = -this.m_position.y * param1.y * this.m_scale.y + this.m_screenShift.y;
               break;
            }
         }
         return _loc2_;
      }
      
      public function GetInvViewMatrix(param1:Point) : Matrix
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:Matrix = this.GetViewMatrix(param1);
         if(_loc4_)
         {
            _loc2_.invert();
         }
         return _loc2_;
      }
      
      public function GetVisibleEntitiesUnderPoint(param1:World, param2:Point) : Array
      {
         var _loc3_:Rectangle = new Rectangle(param2.x,param2.y,0,0);
         return this.GetVisibleEntities(param1,_loc3_);
      }
      
      public function GetVisibleEntities(param1:World, param2:Rectangle = null) : Array
      {
         var _temp_1:* = true;
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = _temp_1;
         var _loc5_:Parallax = null;
         while(true)
         {
            if(_loc9_)
            {
               if(param2 != null)
               {
                  break;
               }
            }
            param2 = new Rectangle(0,0,this.m_width,this.m_height);
            break;
         }
         var _loc3_:Array = new Array();
         var _loc4_:* = int.MIN_VALUE;
         for each(_loc5_ in param1.GetParallaxes())
         {
            if(!_loc8_)
            {
               this.RectScreenToWorld(param2,s_tempRect,_loc5_.Scale);
            }
            _loc3_ = _loc3_.concat(param1.GetEntitiesInRect(s_tempRect,_loc4_,_loc5_.MaxLayer));
            if(_loc9_ || Boolean(param2))
            {
               §§push(_loc5_.MaxLayer);
               if(_loc9_)
               {
                  §§push(int(§§pop() + 1));
               }
               _loc4_ = §§pop();
            }
         }
         return _loc3_;
      }
   }
}

