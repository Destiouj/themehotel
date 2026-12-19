package FGKit.Graphics
{
   import FGKit.Utils;
   import flash.geom.Point;
   
   public class ParticleData
   {
      
      public var minLifeTime:Number = 1;
      
      public var maxLifeTime:Number = 1;
      
      public var duration:Number = 0;
      
      public var interval:Number = 0.1;
      
      public var speedMinRadius:Number = 0;
      
      public var speedMaxRadius:Number = 0;
      
      public var speedMinAngle:Number = 0;
      
      public var speedMaxAngle:Number = 0;
      
      public var gravity:Point;
      
      public var friction:Number = 0;
      
      public var scale:Array;
      
      public var alpha:Array;
      
      public var minBaseScale:Number = 1;
      
      public var maxBaseScale:Number = 1;
      
      public var bitmaps:Array;
      
      public var blendMode:String;
      
      public var minSpin:Number = 0;
      
      public var maxSpin:Number = 0;
      
      public var rotateForward:Boolean = false;
      
      public var randomAngle:Boolean = false;
      
      public var positionMinRadius:Number = 0;
      
      public var positionMaxRadius:Number = 0;
      
      public var positionMinAngle:Number = 0;
      
      public var positionMaxAngle:Number = 0;
      
      public function ParticleData()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!_loc1_)
         {
            super();
         }
      }
      
      public function Clone() : ParticleData
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         var _loc1_:ParticleData = new ParticleData();
         _loc1_.interval = this.interval;
         _loc1_.duration = this.duration;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  while(true)
                  {
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        _loc1_.minLifeTime = this.minLifeTime;
                        if(_loc3_ && Boolean(_loc1_))
                        {
                           break;
                        }
                        _loc1_.maxLifeTime = this.maxLifeTime;
                        if(!(_loc3_ && Boolean(_loc1_)))
                        {
                           _loc1_.speedMinRadius = this.speedMinRadius;
                           _loc1_.speedMaxRadius = this.speedMaxRadius;
                           _loc1_.speedMinAngle = this.speedMinAngle;
                           _loc1_.speedMaxAngle = this.speedMaxAngle;
                           if(_loc3_)
                           {
                              break loop2;
                           }
                        }
                        _loc1_.gravity = this.gravity.clone();
                        if(_loc3_)
                        {
                           break loop1;
                        }
                        _loc1_.friction = this.friction;
                        if(!(_loc2_ || Boolean(_loc3_)))
                        {
                           break loop0;
                        }
                        _loc1_.scale = Utils.CloneArray(this.scale);
                     }
                     _loc1_.alpha = Utils.CloneArray(this.alpha);
                     break;
                  }
                  _loc1_.minBaseScale = this.minBaseScale;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.maxBaseScale = this.maxBaseScale;
                     break;
                  }
                  §§goto(addr0174);
               }
               _loc1_.bitmaps = Utils.CloneArray(this.bitmaps);
               if(!_loc3_)
               {
                  _loc1_.blendMode = this.blendMode;
                  _loc1_.minSpin = this.minSpin;
                  break loop0;
               }
               break;
            }
            _loc1_.positionMaxRadius = this.positionMaxRadius;
            if(_loc2_)
            {
               _loc1_.positionMinAngle = this.positionMinAngle;
            }
            _loc1_.positionMaxAngle = this.positionMaxAngle;
            addr0174:
            return _loc1_;
         }
         _loc1_.maxSpin = this.maxSpin;
         if(_loc2_ || Boolean(_loc3_))
         {
            _loc1_.rotateForward = this.rotateForward;
         }
         _loc1_.randomAngle = this.randomAngle;
         if(!_loc3_)
         {
            _loc1_.positionMinRadius = this.positionMinRadius;
         }
         break loop1;
      }
   }
}

