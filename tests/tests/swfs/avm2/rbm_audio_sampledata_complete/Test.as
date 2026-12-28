package {
    import flash.display.MovieClip;
    import flash.events.Event;
    import flash.events.SampleDataEvent;
    import flash.media.Sound;
    import flash.media.SoundChannel;
    import flash.media.SoundMixer;

    [SWF(frameRate="24")]
    public class Test extends MovieClip {

        private var sound:Sound = new Sound();
        private var channel:SoundChannel;
        private var calls:int = 0;
        private var complete:int = 0;
        private var ticks:int = 0;
        private var ordered:Boolean = true;
        public function Test() {
            sound.addEventListener(SampleDataEvent.SAMPLE_DATA, fill);
            channel = sound.play();
            trace("channel: " + (channel != null));
            if (channel) channel.addEventListener(Event.SOUND_COMPLETE, function(e:Event):void { complete++; });
            addEventListener(Event.ENTER_FRAME, step);
        }
        private function fill(e:SampleDataEvent):void {
            if (e.position != calls * 2048) ordered = false;
            calls++;
            var frames:int = calls <= 6 ? 2048 : calls == 7 ? 512 : 0;
            for (var i:int = 0; i < frames; i++) {
                e.data.writeFloat(0.25); e.data.writeFloat(-0.25);
            }
        }
        private function step(e:Event):void {
            if (++ticks == 18) {
                trace("ordered positions: " + ordered);
                trace("finite stream: " + (calls == 7));
                trace("completion once: " + (complete == 1));
                removeEventListener(Event.ENTER_FRAME, step);
            }
        }
    }
}
