Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798592157;
	b=IcDOZH6GQHZHm6MxoMuqzScbGsMqCepllc+g4r0YrrONSid61goOMlDA/m4PyU5u5lq5
	 vONG7dl1yyyzzW2TONxSwtx/MA8KKyNOyGAPOKKQPUf5AFFEgr1ysC4qU1oeinrlp33r3
	 /cJC4IuhAx+kFYvy2XP9mJ8KJHEC/zMQIs+ranvTwVCiVOp6kgHgGbSitbhGtBrfJuvWY
	 w8PP/VyD800JJ6+ZudXPFr1Cg8Vr62QEMD9eIf3/Fs9VTXB7u9WPOkX9H2Pv0nhNRNgI9
	 rr6k4h2sEc51939Ee+a1/EClWxDPIELprf9zGld6+QJfHXe+fg0yPe5wFcgBrNE+vDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798592157;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qqN/xO7zLCXOsKzC6j2nepR3+FsQAoRrW+DzYOXArno=;
	b=MlKV8EJid6KCXuNDWWZPFyg11mW9GXKD99TNz29rA9LH6GCYe6apB458fEYXV7heq/ay
	 uFjgFSpzV9O4PPvELsHTz9ZJT0j6xzOkyPcFHy5GrUdGrzmXogVDb6QMo4kKd5WY1aR4s
	 cBq2sIS0Wtt61Qc6VVu4CDeElVM9FD/sKVzCTbYTlCzMVC9RS8Nt6gpNdJxSYDmjQoEYy
	 B651peLZqegI88s6CBUseUPVsA0IYtWtuRB2Vm5eFAqLLJCEhIH/30si8KhR52r1y+Nek
	 6jMjiG5gnRndCxNfKGDrp6iy1LHUm73NBzzoHFri4ayYnG/wfX0mrTgyW7C98TmDXFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WUd/oB8x";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FF10606A31F;
	Wed, 30 Dec 2026 00:55:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WUd/oB8x
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798592157;
	b=EIC2MIB4MOnsVi8QUgraqWQC7qsVNaKGWHzdAgkFVrFUrJ7+v2/D+4sSdta+2nhrsQcS
	 eX8BepgElcFstnmddCKIWSR2aqaez9J6EJJknGJuOnthvT80sA3COWf49JgNLK39aEzMk
	 cjsBGxpDRpSAexEoWHOKlzNRSegHWW7jRiaTEU7i+g+xP60lY0noNqAHcSMNacKkPKguS
	 IWCRDw+nmWJL6X9o7VGDooJ+y3s/J09znal3zqFm5zLBn21OR//6I3obUMH3IQ8NzBb/9
	 DlYYHr2FFWa3w1w8LL3J/FWXHMHN6mbPI3hLyrGr+DcDb37AW/+KGe1G2X8KyaU5wjg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798592157;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qqN/xO7zLCXOsKzC6j2nepR3+FsQAoRrW+DzYOXArno=;
	b=0kjbS3hGyZkZM0mZ2oivUX39yNhyOlBs7H33oVF1PF2TKUfBF7sCSBRfJRqDXBHHeXbJ
	 0QLuYQojZA4N8qCgZE+MzzZGELvj/HyOjJFzcpF3XheuRL8eCx+OjG4c28Fa8Z+2kv3mb
	 CxW2uJuIhbwmGNBLUqEqHSHQ1Skj1TNAGXChSHeD20GtynSdRXoAxeS2wlhMwkxJvl8nT
	 jUgXIFazO0300f9z4acYbxcnPi/oWx0Oqdfq+QrihhopAkGOpCh6lmV0cwo73dgvV01FE
	 n8o0EBck89rhivzUOCWUeR8jMNE9GLx1FW0ilZ3iW6Pd0OvvSYPWjGhuockYwG1mEvw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 54BF71F000DA;
	Wed, 30 Dec 2026 00:55:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798592157;
	bh=qqN/xO7zLCXOsKzC6j2nepR3+FsQAoRrW+DzYOXArno=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=WUd/oB8xCGERYpaouplGFHtQe9+qTgNdvchdjAesD3A8C2aYODBUCgECM4E4ARghg
	 UOTgHz2vV6+5UtzWR00mvCkLJmY+riAostOcHFjk7zd3JVxszvd/c7XwQGTpDukWoM
	 ZZfzZUhrCk5ABHzoEvtZunjHe1OIxA+3/j8U8S0d5mbAwethge8w2C36Ycw5VuWAuB
	 ABcd/RjC5zUlc+vn8njh8JcrXl98KT5aGnpl1rKxkDWmJSgc5ssu/pSNCDpaH7CKNQ
	 4PbkI6uHrKGUL0ANmZ8ceedYdrbIDnGt8SjHZelvZ27H6h5LK0Xjav3KkoCgyxTfcQ
	 +juX68DjFE9TA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C5C4958948;
	Wed, 30 Dec 2026 00:55:55 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Tue, 29 Dec 2026 18:55:55 -0600
Subject: [PATCH] media: go7007: only copy audio while the PCM stream is
 running
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-kbug-v058-v1-1-4c3eceab6953@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAJpWNGsC/yXM0QpAMBSA4VfRubaaU4RXkQvbjjkU2kxqeXfD5
 Vd/fwRPjslDm0VwdLLnbU0o8gz0NKyWBJtkQIlVgdiIRQUrTlnWwihjJKLWo0RI/e5o5Ot7df1
 vH9RM+ngHcN8PG8Z0+G0AAAA=
X-Change-ID: 20261229-kbug-v058-dbdd022ccf02
To: Hans Verkuil <hverkuil@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Takashi Iwai <tiwai@suse.de>, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798592154; l=6689;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=oNhnqpXhNUYziaeL9sWgEPIyN88e7z8Mk/FfSO6Wbg0=;
 b=+1rLK4LgZJw7OvWuxru03VU8ghEi2e8eqUHrcIcjCdtwo8ZbZysXxJcrcSqwyZJZLjADhMstM
 aDPHom4N6l/CzHuuc6dY7pQu45To+KnXclh7KRO1HuEZ0b1/Ei4RZUK
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

parse_audio_stream_data() is installed by hw_params and copies every
audio URB into the PCM buffer, whether or not the stream is running.
w_idx is only reset on STOP, so after hw_params with a smaller buffer
the wrap path passes a negative length to memcpy(). The completion can
also run while hw_params, hw_free or close reallocates or frees the
buffer, and before frame_bits is set, causing a use-after-free write
or a division by zero.

Copy only while the stream is running, checked under the PCM stream
lock, as the PCM core does not change the buffer of a running stream.
Make close wait for a completion in progress.

Found by a formal verification tool (CN) and AI-assisted code review.

Fixes: 866b8695d67e ("Staging: add the go7007 video driver")
Cc: stable@vger.kernel.org
Cc: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code),
then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/media/usb/go7007/go7007-usb.o
  drivers/media/usb/go7007/snd-go7007.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/media/usb/go7007/go7007-usb.c |  6 +++--
 drivers/media/usb/go7007/snd-go7007.c | 46 ++++++++++++++++++++---------------
 2 files changed, 31 insertions(+), 21 deletions(-)

diff --git a/drivers/media/usb/go7007/go7007-usb.c b/drivers/media/usb/go7007/go7007-usb.c
index dc5b8750a110..f6548807e932 100644
--- a/drivers/media/usb/go7007/go7007-usb.c
+++ b/drivers/media/usb/go7007/go7007-usb.c
@@ -808,6 +808,7 @@ static void go7007_usb_read_video_pipe_complete(struct urb *urb)
 static void go7007_usb_read_audio_pipe_complete(struct urb *urb)
 {
 	struct go7007 *go = (struct go7007 *)urb->context;
+	void (*audio_deliver)(struct go7007 *go, u8 *buf, int length);
 	int r, status = urb->status;
 
 	if (!vb2_is_streaming(&go->vidq))
@@ -821,8 +822,9 @@ static void go7007_usb_read_audio_pipe_complete(struct urb *urb)
 		dev_err(go->dev, "short read in audio pipe!\n");
 		return;
 	}
-	if (go->audio_deliver != NULL)
-		go->audio_deliver(go, urb->transfer_buffer, urb->actual_length);
+	audio_deliver = READ_ONCE(go->audio_deliver);
+	if (audio_deliver)
+		audio_deliver(go, urb->transfer_buffer, urb->actual_length);
 	r = usb_submit_urb(urb, GFP_ATOMIC);
 	if (r < 0)
 		dev_err(go->dev, "error in audio pipe: %d\n", r);
diff --git a/drivers/media/usb/go7007/snd-go7007.c b/drivers/media/usb/go7007/snd-go7007.c
index 01d547ad678d..5118c3886d60 100644
--- a/drivers/media/usb/go7007/snd-go7007.c
+++ b/drivers/media/usb/go7007/snd-go7007.c
@@ -40,7 +40,6 @@ struct go7007_snd {
 	int w_idx;
 	int hw_ptr;
 	int avail;
-	int capturing;
 };
 
 static const struct snd_pcm_hardware go7007_snd_capture_hw = {
@@ -64,16 +63,25 @@ static const struct snd_pcm_hardware go7007_snd_capture_hw = {
 static void parse_audio_stream_data(struct go7007 *go, u8 *buf, int length)
 {
 	struct go7007_snd *gosnd = go->snd_context;
-	struct snd_pcm_runtime *runtime = gosnd->substream->runtime;
-	int frames = bytes_to_frames(runtime, length);
+	struct snd_pcm_substream *substream;
+	struct snd_pcm_runtime *runtime;
 	unsigned long flags;
+	int frames;
 
 	spin_lock_irqsave(&gosnd->lock, flags);
+	substream = gosnd->substream;
+	if (!substream)
+		goto unlock;
+	snd_pcm_stream_lock(substream);
+	spin_unlock(&gosnd->lock);
+	if (!snd_pcm_running(substream))
+		goto unlock_stream;
+	runtime = substream->runtime;
+	frames = bytes_to_frames(runtime, length);
 	gosnd->hw_ptr += frames;
 	if (gosnd->hw_ptr >= runtime->buffer_size)
 		gosnd->hw_ptr -= runtime->buffer_size;
 	gosnd->avail += frames;
-	spin_unlock_irqrestore(&gosnd->lock, flags);
 	if (gosnd->w_idx + length > runtime->dma_bytes) {
 		int cpy = runtime->dma_bytes - gosnd->w_idx;
 
@@ -84,15 +92,15 @@ static void parse_audio_stream_data(struct go7007 *go, u8 *buf, int length)
 	}
 	memcpy(runtime->dma_area + gosnd->w_idx, buf, length);
 	gosnd->w_idx += length;
-	spin_lock_irqsave(&gosnd->lock, flags);
-	if (gosnd->avail < runtime->period_size) {
-		spin_unlock_irqrestore(&gosnd->lock, flags);
-		return;
+	if (gosnd->avail >= runtime->period_size) {
+		gosnd->avail -= runtime->period_size;
+		snd_pcm_period_elapsed_under_stream_lock(substream);
 	}
-	gosnd->avail -= runtime->period_size;
+unlock_stream:
+	snd_pcm_stream_unlock_irqrestore(substream, flags);
+	return;
+unlock:
 	spin_unlock_irqrestore(&gosnd->lock, flags);
-	if (gosnd->capturing)
-		snd_pcm_period_elapsed(gosnd->substream);
 }
 
 static int go7007_snd_hw_params(struct snd_pcm_substream *substream,
@@ -100,7 +108,7 @@ static int go7007_snd_hw_params(struct snd_pcm_substream *substream,
 {
 	struct go7007 *go = snd_pcm_substream_chip(substream);
 
-	go->audio_deliver = parse_audio_stream_data;
+	WRITE_ONCE(go->audio_deliver, parse_audio_stream_data);
 	return 0;
 }
 
@@ -108,7 +116,7 @@ static int go7007_snd_hw_free(struct snd_pcm_substream *substream)
 {
 	struct go7007 *go = snd_pcm_substream_chip(substream);
 
-	go->audio_deliver = NULL;
+	WRITE_ONCE(go->audio_deliver, NULL);
 	return 0;
 }
 
@@ -134,8 +142,14 @@ static int go7007_snd_capture_close(struct snd_pcm_substream *substream)
 {
 	struct go7007 *go = snd_pcm_substream_chip(substream);
 	struct go7007_snd *gosnd = go->snd_context;
+	unsigned long flags;
 
+	spin_lock_irqsave(&gosnd->lock, flags);
 	gosnd->substream = NULL;
+	spin_unlock_irqrestore(&gosnd->lock, flags);
+	/* Wait for a completion that still uses the substream */
+	snd_pcm_stream_lock_irq(substream);
+	snd_pcm_stream_unlock_irq(substream);
 	return 0;
 }
 
@@ -151,13 +165,8 @@ static int go7007_snd_pcm_trigger(struct snd_pcm_substream *substream, int cmd)
 
 	switch (cmd) {
 	case SNDRV_PCM_TRIGGER_START:
-		/* Just set a flag to indicate we should signal ALSA when
-		 * sound comes in */
-		gosnd->capturing = 1;
-		return 0;
 	case SNDRV_PCM_TRIGGER_STOP:
 		gosnd->hw_ptr = gosnd->w_idx = gosnd->avail = 0;
-		gosnd->capturing = 0;
 		return 0;
 	default:
 		return -EINVAL;
@@ -219,7 +228,6 @@ int go7007_snd_init(struct go7007 *go)
 		return -ENOMEM;
 	spin_lock_init(&gosnd->lock);
 	gosnd->hw_ptr = gosnd->w_idx = gosnd->avail = 0;
-	gosnd->capturing = 0;
 	ret = snd_card_new(go->dev, index[dev], id[dev], THIS_MODULE, 0,
 			   &gosnd->card);
 	if (ret < 0)

---
base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
change-id: 20261229-kbug-v058-dbdd022ccf02

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


