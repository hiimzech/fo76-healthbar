package
{
   import Shared.GlobalFunc;
   import flash.display.MovieClip;
   import flash.events.*;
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
         trace("ImprovedHP Loaded");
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
         this.UpdateHPTimer.addEventListener(TimerEvent.TIMER_COMPLETE,this.updateHPHandler);
         this.UpdateHPTimer.reset();
         this.UpdateHPTimer.start();
      }
      
      private function updateHPHandler(param1:TimerEvent) : void
      {
         var _loc2_:Number = this.topLevel.LeftMeters_mc.HPMeter_mc.MeterBar_mc.Percent >= 0.999 ? 1 : Number(this.topLevel.LeftMeters_mc.HPMeter_mc.MeterBar_mc.Percent);
         var _loc3_:String = (this.correctFloatingPointError(_loc2_) * 100).toPrecision(3);
         if(_loc3_ != this.HPPercent_tf.text)
         {
            this.HPPercent_tf.text = _loc3_;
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
