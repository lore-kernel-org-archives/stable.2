Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796489000;
	b=ms1SHv4U7emxx0E+0FLG8Ff72/2lMMbHkQCT4ofNcXgimFjlg6jQ2WFLSsX7ECFFAj+p
	 VU9ZjawAyMA66V4LmjOqvIXKtFwQ5LQC5FYqh3oUWNRcjKH4WykBmdg/lrzHXqk619xxS
	 ZuP/eRulpcJEPziPxS4Dq12Mof7FujAq+tdDEknmED+gh4Pqq3nqp9kihUtsSe6AM9nyV
	 kbT9QJfrDj93eGM/aVrF4/FDjTbdDUc6F/f2Yme+agLGNAWf9hv0HLwHe4VRd8zIfL6Nv
	 uBskevyu+nCCfHLKo5WbOc2eGbwCwr0ls/NH0ETaHPUi6TMbm/llHXAX55I9d2yjqPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796489000;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=fBJ+6xpqUhwojACuC/tNb4fAUT938v3PpuTB1mrP6/4=;
	b=X/A1pJdu77W60FEELobRHLHxOVWFB12ILaMCp+2zYSYR8IOlzAxASK5S2LSpQ8bDmNFT
	 vPdFf2Nq3PaFAKAbq084soRhfNXo0BTvtS/U4/uELjzypJKaghFRGRiqz+Nx/wUx2waAI
	 8yP3DwOlzbLYYgwW3S8TvSgG662IQo52TWgTtKRBt34Ex8Fck02ZzeZoKSJae4FvLVEVn
	 xkgyPIOBoaKVnCLrk3ssyK7P1RAlxsbmbqReuLEm1QJARtK6S5Iy5OrNvlsKlbSII98Zm
	 OdGn6Xp+s5c9wuRoiWxWY445ZpuvZQyUn+X/odi9M2wjtOQvuSGLh276Is1Knmcg/jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AAAAE606A31F;
	Sat,  5 Dec 2026 16:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAAAE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=fBJ+6xpqUh
	wojACuC/tNb4fAUT938v3PpuTB1mrP6/4=; b=grQuBr3r8I2vcL3VtiVSf3Wmeu
	4TLMWsrC7RD9XDAtdnhQJk/o3le35yQuQPj2o3aUWQOJDq5D8w5BDzG7YoeB1Bia
	2TSz8ITJLAUcd/W6CH4rdN0a9fIHQUnIxobqKb8YhwJeMMB7erm5xlFK6OhZA/eN
	2ph7JhU3e62++mti8=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.118])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkBWfAIkPxRr7v+UAg--.34754S2;
	Sun, 06 Dec 2026 00:43:16 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Takashi Iwai <tiwai@suse.de>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH] ALSA: usx2y: Fix use-after-free of playback URBs at close
Date: Sun,  6 Dec 2026 00:43:16 +0800
Message-Id: <20261205164316.3665-1-25031212351@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:BrQMCkBWfAIkPxRr7v+UAg--.34754S2
X-Coremail-Antispam: 1UD129KBjvJXoWxur1kur15ZrW7Cw4rXF17GFg_yoWrGFyDpr
	WxW3y5KryUWFyvvrnrXanrZr1fZrs5tF40krWFva1Fkr1rtw1Ska4vya4vgrs5JrWkZa42
	qF1qq3yxJrn8urDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Ib7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17Mc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	c7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r1l42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr
	0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJb
	IYCTnIWIevJa73UjIFyTuYvjxUsNBMDUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAQUSD2sUKNsIuwAAsm

The capture completion handler prepares and submits the playback URBs:
when a capture URB completes, usx2y_usbframe_complete() takes the URB
stored in playbacksubs->completed_urb and passes it to
usx2y_urb_play_prepare(). snd_usx2y_pcm_hw_free() frees the playback
URBs first, and only releases the capture URBs afterwards, and only
when the capture substream is not open and prepared. Nothing waits for
a capture completion that is still running, so it can write the ISO
descriptors of a playback URB that was already freed:

  BUG: KASAN: slab-use-after-free in usx2y_urb_play_prepare
  Write of size 4 at addr ffff8880108620c0
  Call Trace:
   usx2y_urb_play_prepare sound/usb/usx2y/usbusx2yaudio.c:129
   usx2y_usbframe_complete sound/usb/usx2y/usbusx2yaudio.c:235
   i_usx2y_urb_complete sound/usb/usx2y/usbusx2yaudio.c:332
   __usb_hcd_giveback_urb
   usb_giveback_urb_bh

usb_kill_urb() only waits for the completion of the URB it is called
on, so killing the playback URBs does not wait for the capture
completion that uses them. Release the capture stream before the
playback URBs instead: its state is set to STATE_STOPPED first, so a
completion that runs later does not touch the playback path, and
usb_kill_urb() on the capture URBs waits for one that is still in
flight. The same order also covers the full-duplex case where the
capture substream is open and prepared: the playback URBs cannot be
freed while the capture completion is driving them.

usx2y_usbframe_complete() also ignores playbacksubs->completed_urb once
the playback stream was stopped, so a completion that is already
running cannot use the URB after it was freed.

A KASAN slab-use-after-free write was observed when an OSS PCM stream
was closed while a capture transfer was completing. The change is
compile-tested only, as no US-122 hardware was available.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
 sound/usb/usx2y/usbusx2yaudio.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/sound/usb/usx2y/usbusx2yaudio.c b/sound/usb/usx2y/usbusx2yaudio.c
index ef24c3ec690f..6cee877833a9 100644
--- a/sound/usb/usx2y/usbusx2yaudio.c
+++ b/sound/usb/usx2y/usbusx2yaudio.c
@@ -214,6 +214,8 @@ static int usx2y_usbframe_complete(struct snd_usx2y_substream *capsubs,
 	struct urb *urb = playbacksubs->completed_urb;
 
 	state = atomic_read(&playbacksubs->state);
+	if (state == STATE_STOPPED)
+		urb = NULL;
 	if (urb) {
 		if (state == STATE_RUNNING)
 			usx2y_urb_play_retire(playbacksubs, urb);
@@ -824,14 +826,14 @@ static int snd_usx2y_pcm_hw_free(struct snd_pcm_substream *substream)
 
 	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK) {
 		cap_subs = subs->usx2y->subs[SNDRV_PCM_STREAM_CAPTURE];
+		/*
+		 * The capture completion feeds the playback URBs; release
+		 * the capture stream first so usb_kill_urb() waits for it.
+		 */
 		atomic_set(&subs->state, STATE_STOPPED);
+		atomic_set(&cap_subs->state, STATE_STOPPED);
+		usx2y_urbs_release(cap_subs);
 		usx2y_urbs_release(subs);
-		if (!cap_subs->pcm_substream ||
-		    !cap_subs->pcm_substream->runtime ||
-		    cap_subs->pcm_substream->runtime->state < SNDRV_PCM_STATE_PREPARED) {
-			atomic_set(&cap_subs->state, STATE_STOPPED);
-			usx2y_urbs_release(cap_subs);
-		}
 	} else {
 		playback_subs = subs->usx2y->subs[SNDRV_PCM_STREAM_PLAYBACK];
 		if (atomic_read(&playback_subs->state) < STATE_PREPARED) {
-- 
2.34.1

