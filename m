Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636201;
	b=EdWbTRrGUu5Lxme/gOOCHUc4TZUGAMa+8N1KPcv/RL63QO9YvFw68TcF+4SRN13B3rl+
	 QpJ0aUg4OmBKtqiF23/9DpYz3HopnprlwBs+ghDsq2GxbBRnQ9/DFUcv6FkVhvjzh+kqd
	 4ego8jPNNwcQNc5EBvwzjz9EruCSu8PD+OVWBWKuk6zg8ON0GPg1L4tbBMp+xSnlc8M8h
	 3/SFL78KNj7gk3BH5UwIyMuMHPb4bVoyBB2SuIZqYbzpGoOBUQABXfu04ST5j+Vf+i+L/
	 zOrbyQ06pdmZRySRFMSKiPePdaxCiCH0SX4YqIAdrloD5nteD21otYjUlc0fkIgeinA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636201;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fVEFFKtFA7LNNd1zwGgnfosS5tt7z/eGHX3z5b+U+XY=;
	b=MMjnkjkQi7vpwCNehQ667vnlJvY0jF8w3+1IS5iKOKEmXf8eOzRonBczAJO3/BIc6bPX
	 klUma1zhk6CO6roIxYMsOEx3PFTA9vVOHZYv91Msg9HHf172pON3KchxxHKLFXVEwgoG9
	 PWW8pXFsg4Tv4xWNwW5rsQaG6cR9Dvus+AyxPWvY+24I0g0PuMh9/YkRMzksrU7PxhZnd
	 lZ4OJv2bXYEOE4jekOulIs0QSYEYuzSjX4SS9jlxckZvyl2CYD6eCFp2A3oj7dlzvb7Wp
	 46WmgZf6xU15CnLIzHsL45Nu/Vu85qPjOQwluljblVJVGKJjeG9na0ioC7WSgbxkHpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i0EaI5j1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21DB8606A31F;
	Wed, 30 Dec 2026 13:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i0EaI5j1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EFB31F000DA;
	Wed, 30 Dec 2026 13:09:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798636199;
	bh=fVEFFKtFA7LNNd1zwGgnfosS5tt7z/eGHX3z5b+U+XY=;
	h=From:Date:Subject:To:Cc;
	b=i0EaI5j1TNDj17wDU+oEHxhdjxo+iVre6d6ULk8xAFUo0AWvmtrM47hg9Rk/yKpoW
	 Xc7Pi8uoyRqmjz/uzUH6VSHgSSGN0dDisRdmwfzKS6GAiaMvOtLo6CeMNh7lI34DhA
	 uji3rxkxOOa5ssgJ9ROMIkAQeZztxIClRNrsNkcc3ydo9xENiL1yXezP++k7curYkN
	 mD/fApV/flEEJ6iECd3Z8gene5leOEcxDQyUDsRGtCPV9/hE3iAKFQHueTL0nN2IXS
	 9d7595M2fHsgdlz/xhiUPY076CwwySCml6fVjQuk6ceEYa8MMC3nGRHaHejZGPq71k
	 I6i9mIVW6cVrw==
From: Joshua Crofts <crofts@kernel.org>
Date: Wed, 30 Dec 2026 14:09:55 +0100
Subject: [PATCH v2] usb: gadget: u_audio: fix use-after-free and leaks in
 stream start path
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-usb-gadget-audio-fix-v2-1-3be97d5fadd8@kernel.org>
X-B4-Tracking: v=1; b=H4sIAKICNWsC/4WNTQ6CMBCFr0Jm7RhaEcWV9zAs+jOUUdOaFoiGc
 HcLHsDl9/Le+2ZIFJkSXIoZIk2cOPgMcleA6ZV3hGwzgyxlLaQ445g0OmUdDahGywE7fqOtSFb
 dwVBtDeTpK1KOt9tb++M06juZYf1aGz2nIcTP5p3E2vujmAQKtFo3Zdkdm5PS1wdFT899iA7aZ
 Vm+RP5NOMsAAAA=
X-Change-ID: 20261218-usb-gadget-audio-fix-d4e24f3ce6dc
To: Neill Kapron <nkapron@google.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Ruslan Bilovol <ruslan.bilovol@gmail.com>, 
 Felipe Balbi <felipe.balbi@linux.intel.com>, 
 Jerome Brunet <jbrunet@baylibre.com>
Cc: linux-usb@vger.kernel.org, stable@vger.kernel.org, 
 Joshua Crofts <crofts@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798636198; l=6110;
 i=crofts@kernel.org; s=20260422; h=from:subject:message-id;
 bh=wf9z+O9hqKUHwhiEDgPA7wnf9L50tci9yPNk+ICl9GQ=;
 b=mVAAVH4wLs8n+lvQTT6BulAW7AS5zEsZf8Opvm6Iw/fnCRp+GyXJcqSEHcsqFPlYXLYKAVBsK
 mECOLarszT/ALGpxNvu+x9z/DkvWTE4R590NfJSdgoOiKgBe7YwTuLa
X-Developer-Key: i=crofts@kernel.org; a=ed25519;
 pk=Xd+UVoRPiiI0K3LHQ2XIcXmO0jvVuFTv9eTx3lgBphI=

u_audio_start_capture() and u_audio_start_playback() can be entered
while the stream endpoint is already enabled, either when the USB host
sends SET_INTERFACE(alt=1) twice in a row without an intervening alt=0,
or after a prior allocation failure left the endpoint enabled and its
requests queued.

Because usb_ep_enable() returns 0 immediately when the endpoint is
already enabled, the request loop re-queues requests that are already on
the UDC's request queue, corrupting the request list (and overwriting
prm->req_fback, leaking the previously allocated feedback request).
On the subsequent SET_INTERFACE(alt=0), disabling the endpoint hits a
slab-use-after-free and RCU stall:

BUG: KASAN: slab-use-after-free in vep_disable+0x28b/0x2d0
Read of size 8 at addr ffff888010f31b68
Call Trace:
 vep_disable+0x28b/0x2d0
 usb_ep_disable+0x8e/0x1e0
 u_audio_stop_capture+0x400/0x690
 afunc_set_alt+0x281/0x330
 composite_setup+0x1236/0x7e60

In addition, both stream start paths have incomplete error handling:
- prm->ep_enabled is set before usb_ep_enable() succeeds.
- Allocation failures in usb_ep_alloc_request() return -ENOMEM without
  freeing previously allocated requests or disabling the endpoint.
- Feedback request/buffer allocation failures in u_audio_start_capture()
  return -ENOMEM without cleaning up the feedback or capture endpoints.

Fix this by stopping the active stream first if prm->ep_enabled is
already set, setting prm->ep_enabled only after usb_ep_enable()
succeeds, and unwinding the feedback and data endpoints on all
allocation failures.

Fixes: eb9fecb9e69b ("usb: gadget: f_uac2: split out audio core")
Fixes: 24f779dac8f3 ("usb: gadget: f_uac2/u_audio: add feedback endpoint support")
Cc: stable@vger.kernel.org
Signed-off-by: Joshua Crofts <crofts@kernel.org>
---
Verified on x86_64 with usbip-vudc, vhci-hcd, KASAN, kmemleak and
failslab: both duplicate SET_INTERFACE(alt=1) -> alt=0 (with
req_number=1) and injected feedback buffer allocation failures now
complete cleanly without KASAN reports, RCU stalls, or memory leaks.
---
Changes in v2:
- Allocate req_fback->buf before assigning prm->req_fback and free
  req_fback directly on kzalloc() failure to avoid calling usb_ep_dequeue()
  on an unqueued request
- Link to v1: https://patch.msgid.link/20261218-usb-gadget-audio-fix-v1-1-dbb900f597ab@kernel.org

To: Neill Kapron <nkapron@google.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Ruslan Bilovol <ruslan.bilovol@gmail.com>
To: Felipe Balbi <felipe.balbi@linux.intel.com>
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: linux-usb@vger.kernel.org
---
 drivers/usb/gadget/function/u_audio.c | 41 +++++++++++++++++++++++++----------
 1 file changed, 30 insertions(+), 11 deletions(-)

diff --git a/drivers/usb/gadget/function/u_audio.c b/drivers/usb/gadget/function/u_audio.c
index 9459e8e11384..f87cfb958a57 100644
--- a/drivers/usb/gadget/function/u_audio.c
+++ b/drivers/usb/gadget/function/u_audio.c
@@ -599,6 +599,9 @@ int u_audio_start_capture(struct g_audio *audio_dev)
 	int req_len, i, ret;
 
 	prm = &uac->c_prm;
+	if (prm->ep_enabled)
+		u_audio_stop_capture(audio_dev);
+
 	dev_dbg(dev, "start capture with rate %d\n", prm->srate);
 	ep = audio_dev->out_ep;
 	ret = config_ep_by_speed(gadget, &audio_dev->func, ep);
@@ -609,18 +612,21 @@ int u_audio_start_capture(struct g_audio *audio_dev)
 
 	req_len = ep->maxpacket;
 
-	prm->ep_enabled = true;
 	ret = usb_ep_enable(ep);
 	if (ret < 0) {
 		dev_err(dev, "usb_ep_enable failed for out_ep (%d)\n", ret);
 		return ret;
 	}
 
+	prm->ep_enabled = true;
+
 	for (i = 0; i < params->req_number; i++) {
 		if (!prm->reqs[i]) {
 			req = usb_ep_alloc_request(ep, GFP_ATOMIC);
-			if (req == NULL)
-				return -ENOMEM;
+			if (!req) {
+				ret = -ENOMEM;
+				goto err_out_ep;
+			}
 
 			prm->reqs[i] = req;
 
@@ -657,8 +663,17 @@ int u_audio_start_capture(struct g_audio *audio_dev)
 	req_len = ep_fback->maxpacket;
 
 	req_fback = usb_ep_alloc_request(ep_fback, GFP_ATOMIC);
-	if (req_fback == NULL)
-		return -ENOMEM;
+	if (!req_fback) {
+		ret = -ENOMEM;
+		goto err_fback_ep;
+	}
+
+	req_fback->buf = kzalloc(req_len, GFP_ATOMIC);
+	if (!req_fback->buf) {
+		usb_ep_free_request(ep_fback, req_fback);
+		ret = -ENOMEM;
+		goto err_fback_ep;
+	}
 
 	prm->req_fback = req_fback;
 	req_fback->zero = 0;
@@ -666,10 +681,6 @@ int u_audio_start_capture(struct g_audio *audio_dev)
 	req_fback->length = req_len;
 	req_fback->complete = u_audio_iso_fback_complete;
 
-	req_fback->buf = kzalloc(req_len, GFP_ATOMIC);
-	if (!req_fback->buf)
-		return -ENOMEM;
-
 	/*
 	 * Configure the feedback endpoint's reported frequency.
 	 * Always start with original frequency since its deviation can't
@@ -685,6 +696,8 @@ int u_audio_start_capture(struct g_audio *audio_dev)
 
 	return 0;
 
+err_fback_ep:
+	free_ep_fback(prm, ep_fback);
 err_out_ep:
 	set_active(prm, false);
 	free_ep(prm, ep);
@@ -719,6 +732,9 @@ int u_audio_start_playback(struct g_audio *audio_dev)
 	unsigned int p_pktsize;
 
 	prm = &uac->p_prm;
+	if (prm->ep_enabled)
+		u_audio_stop_playback(audio_dev);
+
 	dev_dbg(dev, "start playback with rate %d\n", prm->srate);
 	ep = audio_dev->in_ep;
 	ret = config_ep_by_speed(gadget, &audio_dev->func, ep);
@@ -750,18 +766,21 @@ int u_audio_start_playback(struct g_audio *audio_dev)
 	req_len = p_pktsize;
 	uac->p_residue_mil = 0;
 
-	prm->ep_enabled = true;
 	ret = usb_ep_enable(ep);
 	if (ret < 0) {
 		dev_err(dev, "usb_ep_enable failed for in_ep (%d)\n", ret);
 		return ret;
 	}
 
+	prm->ep_enabled = true;
+
 	for (i = 0; i < params->req_number; i++) {
 		if (!prm->reqs[i]) {
 			req = usb_ep_alloc_request(ep, GFP_ATOMIC);
-			if (req == NULL)
+			if (!req) {
+				free_ep(prm, ep);
 				return -ENOMEM;
+			}
 
 			prm->reqs[i] = req;
 

---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
change-id: 20261218-usb-gadget-audio-fix-d4e24f3ce6dc

Best regards,
--  
Joshua Crofts <crofts@kernel.org>

