Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596352;
	b=z8nmTQUlsTbFwqD7F/vDdlya8/ZmJm8pba8whiaL+zQjDGyDUTnHMtr4WBJ+zvOx1uPS
	 nrSirOgGQkblqWj9TknmnIVazrHIlvSkh+irFncX4I5jlvGGeqd4ZOCvVkb5eWM5wsSgy
	 6oTQe4Gm+tqkZBfqvHQ+dRus8Fz8Od7XtcGnzCgQOIym5L5BZ4dZKtLcL1GSQ+8QMjTvd
	 7EQymL52zO3D+h06bGBUJ4+PT6lUOJxew4KMOCvZYgXqpueYvSbr9FGJ7WdyiS7H73RFO
	 GWgVenCknfOjNzIM60cXoql7+NKjFa/EkaiBdrNGNpGoLE3n/b/m7ycabxWfQB7740A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596352;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=86XXmwzIueokZU3TATxxxxPsxqRogGjPvm19AG4wjIw=;
	b=x830UTZ8oy7mhplf/0ug2bXXA1lm/JKmLJWQpLJFhMWZwb9az/XRfYKgVLpdk9u4UyPj
	 QSOgjCOwZunVjxYqkK3d0/6QJ+xW3qRrTRhRInK0PtlbpUh2HrYRS1KrtOdPZpcSms9hB
	 HzmNvqv5dGP8acfOr3KMEyz2Uqi2dgKj2m2nWVhenlFxRvBYPE07Z7uSW5es2pe8XXrGW
	 xNYen9pgr2iTHZ7OHRcgUL7jNPSmp24KS6k9W2a7lmtZtNsZyRQd6nJDEClC/25wU2fxM
	 aFliaGxn608BN1uH6JBowVH6SHWxMHVBrrkPQ4m/FbkRMvZpLYQlaiJ0HQ8zR28s0DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M0KmhAZ4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 421F6606A32D;
	Fri, 18 Dec 2026 12:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M0KmhAZ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 478011F000D9;
	Fri, 18 Dec 2026 12:19:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797596351;
	bh=86XXmwzIueokZU3TATxxxxPsxqRogGjPvm19AG4wjIw=;
	h=From:Date:Subject:To:Cc;
	b=M0KmhAZ4q2C3oTMzRyM8clOSbkYCzq01JKzb38eFrlqAU73DnuvPYjW5GV6bRMh7l
	 VA1Zs7T8DCSkhkQd2DSxso+uWOK4ksMDweXTD0SF6ubQgM335laCc5uTtEI1Dj7JoC
	 lWg7wH87xCk3gAiRf/RL2Iq1+BOmLJdMwHSCyKB9MMc54iFSlRQ7NojExgs3F9XS7G
	 zdxqRwXoogqsc4yxMHBpQONfha2ANyO8GEEknwl7pAArEtVVx6ToLlRLdRQ/RhD5a3
	 lHmTEkI0VOWqYtAFZbnYEa3a3MVKMju3pn85pMu0+4MbDkYzWA7rGUjyr8Mz3h14RI
	 1KMk2xTorIC3w==
From: Joshua Crofts <crofts@kernel.org>
Date: Fri, 18 Dec 2026 13:18:56 +0100
Subject: [PATCH] usb: gadget: u_audio: fix use-after-free and leaks in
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
Message-Id: <20261218-usb-gadget-audio-fix-v1-1-dbb900f597ab@kernel.org>
X-B4-Tracking: v=1; b=H4sIAK8kJWsC/yXMwQqDMBCE4VeRPXfBpCLiq5QeYnZM14OWrCkF8
 d2btsdvYP6DDFlhNDYHZbzUdFsr3KWh+AhrAqtUk29977wbuNjEKUjCzqGIbjzrm6WD7+ZrRC+
 R6vWZUedf9nb/28q0IO7fFp3nBzP/kU94AAAA
X-Change-ID: 20261218-usb-gadget-audio-fix-d4e24f3ce6dc
To: Neill Kapron <nkapron@google.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Ruslan Bilovol <ruslan.bilovol@gmail.com>, 
 Felipe Balbi <felipe.balbi@linux.intel.com>, 
 Jerome Brunet <jbrunet@baylibre.com>
Cc: linux-usb@vger.kernel.org, stable@vger.kernel.org, 
 Joshua Crofts <crofts@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797596350; l=5355;
 i=crofts@kernel.org; s=20260422; h=from:subject:message-id;
 bh=gbcdRBuViKExmw1FnmoqfE6u6GVr6X1AG0EspsaA7eE=;
 b=7vxKmNfv+x+8RyAGUAqwUuQNLivf2bYClHbMoaKisuli1N0/4Z71ya4nMVG4hZ1G+1HXqQsgv
 Nj8vAQ/Bqt7ApYeNGcSMsU8mrDdJlT2CT92Xec2t3V8BeTEoJt2ZvMJ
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
 drivers/usb/gadget/function/u_audio.c | 36 ++++++++++++++++++++++++++---------
 1 file changed, 27 insertions(+), 9 deletions(-)

diff --git a/drivers/usb/gadget/function/u_audio.c b/drivers/usb/gadget/function/u_audio.c
index 83019d359c8d..d01d843376f8 100644
--- a/drivers/usb/gadget/function/u_audio.c
+++ b/drivers/usb/gadget/function/u_audio.c
@@ -602,6 +602,9 @@ int u_audio_start_capture(struct g_audio *audio_dev)
 	int req_len, i, ret;
 
 	prm = &uac->c_prm;
+	if (prm->ep_enabled)
+		u_audio_stop_capture(audio_dev);
+
 	dev_dbg(dev, "start capture with rate %d\n", prm->srate);
 	ep = audio_dev->out_ep;
 	ret = config_ep_by_speed(gadget, &audio_dev->func, ep);
@@ -612,18 +615,21 @@ int u_audio_start_capture(struct g_audio *audio_dev)
 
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
 
@@ -660,8 +666,10 @@ int u_audio_start_capture(struct g_audio *audio_dev)
 	req_len = ep_fback->maxpacket;
 
 	req_fback = usb_ep_alloc_request(ep_fback, GFP_ATOMIC);
-	if (req_fback == NULL)
-		return -ENOMEM;
+	if (!req_fback) {
+		ret = -ENOMEM;
+		goto err_fback_ep;
+	}
 
 	prm->req_fback = req_fback;
 	req_fback->zero = 0;
@@ -670,8 +678,10 @@ int u_audio_start_capture(struct g_audio *audio_dev)
 	req_fback->complete = u_audio_iso_fback_complete;
 
 	req_fback->buf = kzalloc(req_len, GFP_ATOMIC);
-	if (!req_fback->buf)
-		return -ENOMEM;
+	if (!req_fback->buf) {
+		ret = -ENOMEM;
+		goto err_fback_ep;
+	}
 
 	/*
 	 * Configure the feedback endpoint's reported frequency.
@@ -688,6 +698,8 @@ int u_audio_start_capture(struct g_audio *audio_dev)
 
 	return 0;
 
+err_fback_ep:
+	free_ep_fback(prm, ep_fback);
 err_out_ep:
 	set_active(prm, false);
 	free_ep(prm, ep);
@@ -722,6 +734,9 @@ int u_audio_start_playback(struct g_audio *audio_dev)
 	unsigned int p_pktsize;
 
 	prm = &uac->p_prm;
+	if (prm->ep_enabled)
+		u_audio_stop_playback(audio_dev);
+
 	dev_dbg(dev, "start playback with rate %d\n", prm->srate);
 	ep = audio_dev->in_ep;
 	ret = config_ep_by_speed(gadget, &audio_dev->func, ep);
@@ -754,18 +769,21 @@ int u_audio_start_playback(struct g_audio *audio_dev)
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
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261218-usb-gadget-audio-fix-d4e24f3ce6dc

Best regards,
--  
Joshua Crofts <crofts@kernel.org>

