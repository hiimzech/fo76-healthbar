package
{
   import Shared.GlobalFunc;
   import flash.display.MovieClip;
   import flash.events.*;
   import flash.filters.DropShadowFilter;
   import flash.net.*;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import flash.utils.Timer;
   import flash.utils.getQualifiedClassName;
   import scaleform.gfx.TextFieldEx;
   
   public class ImprovedHealthBars extends MovieClip
   {
       
      
      public var logger_tf:TextField;
      
      private var HPPercent_tf:TextField;
      
      private var UpdateHPTimer:Timer;
      
      private var topLevel:* = null;
      
      public function ImprovedHealthBars()
      {
         this.logger_tf = new TextField();
         this.HPPercent_tf = new TextField();
         this.UpdateHPTimer = new Timer(33,0);
         super();
         this.visible = true;
         addEventListener(Event.ADDED_TO_STAGE,this.addedToStageHandler);
         trace("IHB Loaded");
      }
      
      private function displayError(param1:String) : void
      {
         this.logger_tf.width = 1600;
         GlobalFunc.SetText(this.logger_tf,this.logger_tf.text + "\n" + param1,false);
         TextFieldEx.setTextAutoSize(this.logger_tf,TextFieldEx.TEXTAUTOSZ_SHRINK);
         this.logger_tf.autoSize = TextFieldAutoSize.RIGHT;
         this.logger_tf.wordWrap = true;
         this.logger_tf.multiline = true;
         addChild(this.logger_tf);
         this.logger_tf.visible = true;
         var _loc2_:TextFormat = new TextFormat("Arial",8,16777215);
         this.logger_tf.defaultTextFormat = _loc2_;
         this.logger_tf.setTextFormat(_loc2_);
         this.logger_tf.mouseEnabled = false;
      }
      
      private function addedToStageHandler(param1:Event) : *
      {
         this.topLevel = stage.getChildAt(0);
         if(this.topLevel != null && getQualifiedClassName(this.topLevel) == "HUDMenu")
         {
            this.initialize();
         }
         else
         {
            trace("ERROR: Not injected into HUDMenu.");
         }
      }
      
      private function initialize() : void
      {
         this.displayHealthBarPips();
      }
      
      private function displayHealthBarPips() : void
      {
         var _loc1_:TextFormat = null;
         var _loc2_:int = 0;
         var _loc3_:TextFormat = null;
         var _loc4_:* = undefined;
         var _loc5_:TextField = null;
         if(this.topLevel.LeftMeters_mc != null && this.topLevel.LeftMeters_mc.HPMeter_mc != null && this.topLevel.LeftMeters_mc.HPMeter_mc.MeterBar_mc != null)
         {
            _loc1_ = new TextFormat("$MAIN_Font_Bold",30,0);
            _loc2_ = 0;
            while(_loc2_ < 4)
            {
               _loc5_ = new TextField();
               GlobalFunc.SetText(_loc5_,"|",false);
               this.topLevel.LeftMeters_mc.HPMeter_mc.addChild(_loc5_);
               this.topLevel.LeftMeters_mc.HPMeter_mc.addChild(_loc5_);
               _loc5_.setTextFormat(_loc1_);
               _loc5_.width = 18;
               _loc5_.height = 25;
               _loc5_.visible = true;
               _loc5_.alpha = 0.9;
               _loc5_.background = false;
               _loc5_.sharpness = 400;
               _loc5_.x = this.topLevel.LeftMeters_mc.HPMeter_mc.x + 315 * 0.2 * (_loc2_ + 1);
               _loc5_.y = this.topLevel.LeftMeters_mc.HPMeter_mc.y + 10;
               _loc2_++;
            }
            _loc3_ = new TextFormat("$MAIN_Font_Bold",32,16777163);
            _loc4_ = new DropShadowFilter(2,45,0,1,4,4,1,3,false,false,false);
            this.HPPercent_tf.filters = [_loc4_];
            this.HPPercent_tf.setTextFormat(_loc3_);
            this.HPPercent_tf.width = 40;
            this.HPPercent_tf.height = 34;
            this.HPPercent_tf.visible = true;
            TextFieldEx.setTextAutoSize(this.HPPercent_tf,TextFieldEx.TEXTAUTOSZ_FIT);
            this.topLevel.LeftMeters_mc.HPMeter_mc.addChild(this.HPPercent_tf);
            this.HPPercent_tf.x = _loc5_.x + 76;
            this.HPPercent_tf.y = this.topLevel.LeftMeters_mc.HPMeter_mc.DisplayText_mc.y;
            this.topLevel.LeftMeters_mc.RadsMeter_mc.RadsIcon_mc.y -= 16;
            this.UpdateHPTimer.addEventListener(TimerEvent.TIMER_COMPLETE,this.updateHPHandler);
            this.UpdateHPTimer.reset();
            this.UpdateHPTimer.start();
         }
      }
      
      private function updateHPHandler(param1:TimerEvent) : void
      {
         var _loc2_:Number = this.topLevel.LeftMeters_mc.HPMeter_mc.MeterBar_mc.Percent >= 0.999 ? 1 : Number(this.topLevel.LeftMeters_mc.HPMeter_mc.MeterBar_mc.Percent);
         var _loc3_:String = (this.correctFloatingPointError(_loc2_) * 100).toPrecision(3);
         if(_loc3_ != this.HPPercent_tf.text)
         {
            GlobalFunc.SetText(this.HPPercent_tf,_loc3_,false);
            this.topLevel.HUDNotificationsGroup_mc.Messages_mc.Update;
         }
      }
      
      public function correctFloatingPointError(param1:Number, param2:int = 3) : Number
      {
         var _loc3_:Number = Math.pow(10,param2);
         return Math.round(_loc3_ * param1) / _loc3_;
      }
   }
}
