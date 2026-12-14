Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274299;
	b=r0cr1WA51xApELNjaal8Shm6ltKVEO2ks4jzGsh97beJKVOl49u+b0Np1gL8aNSXx+6b
	 dkvtdxEqDGF0hcuak9Zzij574mSw6zkvKf/LeyLWVN6i12k9ZsIxJcn0FVjsiJchCmvDM
	 UgS53C8PcXSwBC+oG+XcQPjwwgvPmvH9rzzUrvEYq34WD05XznV4/pAHETwzp6k3t8tOr
	 C4ppS9396WwpLBCY0X0zMoUdYzVkuLIEYQlwkPXAv+e1tR6xv/IBMydoJl8ygyGkz5HLQ
	 l16jguyCx+rCF+nq5uh0ozergpsdnIqXca46uz69380lfgzeneT5RMR5ZeI7Qbs1W1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LFlGYTjkzmEVY95ZFJqD9J3CYtzDygsDzEjawRYMDqg=;
	b=DkrMSiOYFjv1EZ9eMRtM7pAc4U0vRt/+N74v8RM7Alro6q5285NnuA5sK2EqiW/zu67i
	 QuHJ3hQTACEmHNYYloXoJ9SZCzbW+KPLKJMyv9Gp+P61SmFoo1pf0tTtMyLUjMn2BGOSw
	 U4NFsLkcgOLMxvQq4sMEOf6T3fRBYLVG7uFNFg/IKGQYwSrHCGS2o8Ypt2YzdR7LHW8M/
	 gnm3q2yF6162pjG8+S6wZv07D6yera7qioIeG4diBmfRpTZH3xqGDtOjwK9I7xJIFvPeo
	 2YOQNahTlA9ud0Axb2lttl/6H9vnKo0+QWqMMrCePbKWRhsYNxn7ZNlddNAjcKImmpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PpCXvgVh;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5B14606A321
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 18:51:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5B14606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PpCXvgVh
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-923d573f6cbso26854356d6.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274298; x=1797879098; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LFlGYTjkzmEVY95ZFJqD9J3CYtzDygsDzEjawRYMDqg=;
        b=PpCXvgVh0pCxsfrTFgG3eC3hKJKmP0MpJCbGpSXKTm60Jt8TkpDFJs63QV47iH6oMq
         BLJkP2tIerCwqAlkzSilB2A3lrku2YzdX3H/lW/bpIYxegq1ElzC3pu5KHvysY/hsi/a
         xqP0ydbB93knyfNBBTSLgHws7KTC8/LCE173XEexhTEsqDHGpaAdKg/zC7ZT7kd4aYZh
         WH8sSzQ9ZYceODV/vZ02y2Rac4iryJQs0rb+D0JOWbY4knR2czzUNaCAW28cDIv5wBzq
         cWPRT0egmwNhYFTe9i3qAxibq4nVO1aqepyPhj0yW4v4x7/t+Ti9VKkV+Rl7hYQ+MamF
         wD9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274298; x=1797879098;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LFlGYTjkzmEVY95ZFJqD9J3CYtzDygsDzEjawRYMDqg=;
        b=C0oS1FP1Kc2MyupqVSsm5R//9Rye9BjDTA2a9F4CraxtbxbCNmsj1bRvw+66SKFFUy
         64sPHAl7WL8G/nY3JbtGCAvS7XQ51AIwxBaUTO3q8L5MpOluPKGKOVj0fkDT0zM1pyYW
         wLbJQziFVeaqzmdn3Fx0O+xp6HfZb80P9YXfQrf5ZWcOO4LHSMFlyKjXMaltAuRslotJ
         C1J1aFw4hJoiN5E1aOHpAJ0v/EU263e0iB6b+nttOFysbZnhfNhs7Pn7WZpJIb3ganR4
         nz4vyybEjB77c/sbltgJTktGEGGaSAf6Ws3Qr2DaGbYauiP2YNLyzImVQumWIWnh/VsT
         WnjA==
X-Forwarded-Encrypted: i=1; AL+hErEf44JfhxcGlk50jX40LhEzFmjVepDDZ6lIMLTievnr+iW/wM6St3zQmK2gnBf4tcA3JumteGA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYO4AiurHoF2G5hKmOdHXzu8lxu/iXKrrtbhWuOmfbkpdOGbOz
	vTG5rABvY2YVW3xO7/mjBstsWTB1IKixoFtZ+ohnPp4d4eGe5wA9MWHV
X-Gm-Gg: AZFdTZcX++TUQk8OxxmMggkAhHMQATX0578f4JVo8YPc7zWFSWTy8CRvskNPZVUyGWi
	o1YD9zZywfLMI8bKrnNrdq6UN5/trE2l6Rnz2HQPjSyPivIjOl4Svy3aOAuJHgaEGkHrWHS+Suy
	LMjGW16QW49WNVXzv+XUg11WbhzI1Tp11THlHpk1cy4HLk1GJN7ikklkEpTb8YfwQKYLN9sERLG
	omNoHjX3we14yEIyvxHqzePukL9AlpOUQF8hxWZccSgvgs02JiodQFx+1JTG7jBUP73gUKD16UB
	gcrhVh+uEPNEHUm7ageJ5B9n+4syYOh1Prt7Am+N1GCFMovRFYICWBDfSbe6h6DpUoOi7Pm1fbh
	t+NWHAp5WaVcfgqKC+zWv1tIy+Y9fMeL2YyzZgWVwbkT6MJTRkAFJrCckvzG22zcm8cSRAaG15c
	E8jlfzRTTJ3ae7pk+6wCQ321VGQyX9x2N8wg+AMwnr54PWxFTRX1MoUGiYYpeVOPUynjWZD3967
	61plJBq9nlns8Xs8HZ3C1iiFlNefreKbOAaBqd1VR8rLfXXnvxjRck26Hq14JmeSHaZ4Kb3cXXL
	4GKqmglAU05dgp695LWS896upsbX5wGFAhOV9pttX69mK6jSDKAeDFHTLeh1D6WO4MtXZ+PLDPu
	ZWwcivuxWISHs
X-Received: by 2002:a05:6214:4882:b0:923:b679:718c with SMTP id 6a1803df08f44-923fc110ed1mr132375366d6.26.1797274297490;
        Mon, 14 Dec 2026 10:51:37 -0800 (PST)
Received: from localhost.localdomain ([2601:197:80:4a36:74c4:4f9d:76ae:108b])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9240795af58sm41755226d6.2.2026.12.14.10.51.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 10:51:37 -0800 (PST)
From: Bryan DiMaio <bryan.dimaio@gmail.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bryan DiMaio <bryan.dimaio@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: dwc2: gadget: fix isochronous target frame check at frame number wrap
Date: Mon, 14 Dec 2026 13:51:19 -0500
Message-ID: <20261214185119.58929-1-bryan.dimaio@gmail.com>
X-Mailer: git-send-email 2.54.0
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

dwc2_gadget_target_frame_elapsed() decides whether an isochronous
request's target (micro)frame has passed using hs_ep->frame_overrun,
which dwc2_gadget_incr_frame_num() sets only on the one increment that
wraps target_frame past DSTS_SOFFN_LIMIT. The next increment clears it
again.

When requests are queued ahead of the bus, target_frame wraps before
the bus frame number does. With bInterval 1 at high speed and the bus
at, say, 0x3ffe, the target goes 0x3fff, then 0 (frame_overrun set),
then 1 (frame_overrun cleared). For target 1 the check becomes
"current_frame >= target_frame", 0x3ffe >= 1, so the request is taken
as elapsed and given back with -ENODATA although its frame is still
ahead. The same happens to every target until the bus frame number
wraps too.

Compare modulo the frame number range instead: the target has elapsed
when the current frame is at it or less than half the range past it,
which is what the frame_overrun branch already meant. frame_overrun
then has no reader, so remove it.

Seen with the UAC2 function on a Raspberry Pi 5 (BCM2712, dwc2 in
buffer DMA mode) running high-bandwidth isochronous endpoints (two
624-byte transactions per microframe: 32 channels at 88.2 and 96 kHz).
A trace of u_audio's completions showed one pair of -ENODATA givebacks
on the OUT endpoint and, within 6 us, one on the IN endpoint, at the
first frame number wrap after each stream start, at the same two target
frames every time; the next pairs came at multiples of 2.048 s (the
microframe number's period). In a USB audio round trip this is an
8-sample step at 96 kHz during the first seconds of every stream.

With this change, on the same hardware (Raspberry Pi kernel 6.18.34,
where this function and dwc2_gadget_incr_frame_num() are identical to
mainline), 40 stream starts each at 96 and 88.2 kHz read one round-trip
level throughout every start, where the unpatched kernel stepped on
most of them. A userspace model of both versions of the function, fed
targets ahead of and behind the bus across a wrap, shows the old one
misjudging targets one ahead of a wrapped bus and the new one none,
with identical results away from the wrap.

The bug was located, and this change written, with the help of an AI
coding assistant (Anthropic's Claude), working from traces and
measurements taken on the hardware above; the submitter reviewed and
tested it.

Fixes: 381fc8f82289 ("usb: dwc2: gadget: Add Incomplete ISO IN/OUT Interrupt handlers")
Cc: stable@vger.kernel.org
Signed-off-by: Bryan DiMaio <bryan.dimaio@gmail.com>
---
 drivers/usb/dwc2/core.h   |  2 --
 drivers/usb/dwc2/gadget.c | 24 ++++++++++--------------
 2 files changed, 10 insertions(+), 16 deletions(-)

diff --git a/drivers/usb/dwc2/core.h b/drivers/usb/dwc2/core.h
index 54c040da0..859311553 100644
--- a/drivers/usb/dwc2/core.h
+++ b/drivers/usb/dwc2/core.h
@@ -106,7 +106,6 @@ struct dwc2_hsotg_req;
  * @last_load: The offset of data for the last start of request.
  * @size_loaded: The last loaded size for DxEPTSIZE for periodic IN
  * @target_frame: Targeted frame num to setup next ISOC transfer
- * @frame_overrun: Indicates SOF number overrun in DSTS
  *
  * This is the driver's state for each registered endpoint, allowing it
  * to keep track of transactions that need doing. Each endpoint has a
@@ -147,7 +146,6 @@ struct dwc2_hsotg_ep {
 	unsigned int            wedged:1;
 	unsigned int            target_frame;
 #define TARGET_FRAME_INITIAL   0xFFFFFFFF
-	bool			frame_overrun;
 
 	dma_addr_t		desc_list_dma;
 	struct dwc2_dma_desc	*desc_list;
diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index adc3df0ca..de7d604d0 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -110,7 +110,7 @@ static inline bool using_desc_dma(struct dwc2_hsotg *hsotg)
  * @hs_ep: The endpoint
  *
  * This function will also check if the frame number overruns DSTS_SOFFN_LIMIT.
- * If an overrun occurs it will wrap the value and set the frame_overrun flag.
+ * If an overrun occurs it will wrap the value.
  */
 static inline void dwc2_gadget_incr_frame_num(struct dwc2_hsotg_ep *hs_ep)
 {
@@ -121,12 +121,8 @@ static inline void dwc2_gadget_incr_frame_num(struct dwc2_hsotg_ep *hs_ep)
 		limit >>= 3;
 
 	hs_ep->target_frame += hs_ep->interval;
-	if (hs_ep->target_frame > limit) {
-		hs_ep->frame_overrun = true;
+	if (hs_ep->target_frame > limit)
 		hs_ep->target_frame &= limit;
-	} else {
-		hs_ep->frame_overrun = false;
-	}
 }
 
 /**
@@ -1348,20 +1344,20 @@ static bool dwc2_gadget_target_frame_elapsed(struct dwc2_hsotg_ep *hs_ep)
 	struct dwc2_hsotg *hsotg = hs_ep->parent;
 	u32 target_frame = hs_ep->target_frame;
 	u32 current_frame = hsotg->frame_number;
-	bool frame_overrun = hs_ep->frame_overrun;
 	u16 limit = DSTS_SOFFN_LIMIT;
 
 	if (hsotg->gadget.speed != USB_SPEED_HIGH)
 		limit >>= 3;
 
-	if (!frame_overrun && current_frame >= target_frame)
-		return true;
-
-	if (frame_overrun && current_frame >= target_frame &&
-	    ((current_frame - target_frame) < limit / 2))
-		return true;
+	if (target_frame == TARGET_FRAME_INITIAL)
+		return false;
 
-	return false;
+	/*
+	 * Frame numbers wrap at limit, so compare modulo the frame number
+	 * range: the target has elapsed when the current frame is at it or
+	 * less than half the range past it.
+	 */
+	return ((current_frame - target_frame) & limit) < (limit + 1) / 2;
 }
 
 /*
-- 
2.54.0 (Apple Git-157)

