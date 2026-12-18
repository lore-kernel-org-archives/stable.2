Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588790;
	b=E27P6Eo89ldMFoAzN+BXas9hr8pZgWi9RFxGVw9tTQUE9uqPNj+uOYWRXrPTypwun7vS
	 oY6aeo8+A1AosXio0PMKDFUERCcyQYPPrLRM9KdhwNPV0mcy6Vwb+w0IzxjnSNa9YpKK8
	 L/60Dt69YESRXAunks6uy5T2af7ozDK+aKZZTZqK3Q8duHaXhXzFba0c+0d6X7Pxk5HUs
	 9AjxYwaf8Mm15nHFCRxpxbHmDamxcZEMGVLKhIBmEyX6FkMjQkMGzbd+iEBMdYi5U5Ftf
	 AXFmABEJxyOQVUZQHuaFBpn6VZ9+oZrGEe+P/xJyy+vmDu4E192xw4RZXyj7sUxVLzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=6q5B+GbFGSpQWJHHB3vn3dl7DLpLZOWIynVKVisIBhY=;
	b=zwtGFCP+6pSjUuJ1tzg5dW6zkYPdeOL7C/QKDEvsCqFU5kFFG+1uM4SgUGJZXmG9MuXV
	 jDYZl0U9Omgt0FQ/mv02co79t3a9tL6kTwCs3ctv3KxHI2O1PzOQnlk2w5uJBcE+Nh252
	 YYaLX7Xhrj/8fb8UMcJeRztUyxUpozMrd9fNr8PLsFbtMyJFa4GCNk0sLHIR0g3oMeTVM
	 wfFWYmtivLRVvfRGyXaGtXs/x3/OLBYb8wnoXq9KQlxI1c3tt07jbC+ME3u4Pn6otuFUY
	 iWtG2zTj+7XU4IZ2eivh/NlkBKcnZu41Y0L0zDh8BXvtnlVEigBkPybHJ+70tojFskQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lE1HVi1K;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9854606A32E
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 10:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9854606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lE1HVi1K
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c4d28f75d62so264592966b.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 02:13:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588788; x=1798193588; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6q5B+GbFGSpQWJHHB3vn3dl7DLpLZOWIynVKVisIBhY=;
        b=lE1HVi1KvZHW3gOo0nLlZ8Q/45eVxTic9gi6d9bYkqZoGw6kqMpc6v9bBnmoOHKkg7
         REw9ZHzemMvpbC7bbPRoKlUBXBWWh80i9LozfDumoMLEPTV2B2EB8xsH8bXV/3VQbMZl
         KU/sj1RGxFiAHalE47Qjhru7KMUoOiFZdLZsQkxXneDgY4ycltqAEw0CMcSRRQIcvKBn
         x5ixgVhf8guypjT97tpz7rddd2bDHPKn2gWGQ7siRdD6qOsFeRv3v485V9n0waCF0DxH
         RunzkIAPCrseJzAcanWOKiNIhXEBW28R/ZpxFuO5eK+17frbGBbAVfnn8M2wH1CltWLj
         PzYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588788; x=1798193588;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6q5B+GbFGSpQWJHHB3vn3dl7DLpLZOWIynVKVisIBhY=;
        b=2wl49qd2d46RyxbEalnmwjWcT5cbw1WSvxnBjn4zstothnHCFtlH3VCHvwsJQdFoJI
         57neKo/+fuwlrUSsyLZuQHdBUkyuPnoCXioKuqawhchRZ02vi/At+i1cxgwcBOiF44hH
         4BBJN2yEtgeAwhVqXdcFMnjhsNZhaZIVVh+pXuCTprh1tTym3MJzEcYHeAF4OCWBE5w4
         BaxMeFPBgbW/3FbMSj+8uBt8otRPiS4f5fwl7ET54/xkU5/C5fw0W9T9dvuCkwtrOW95
         022Dm6MuGPN/gQIdxTx/Db6OSQHx9+V5r3+UA9VptpRfL5APMgJ0fo08JmNYlorfHP4l
         vsNg==
X-Forwarded-Encrypted: i=1; AL+hErH2QAhKPzqBFuzSnZy6iA1tHRw0wItbZ9BA6k7qanY5BfeAjwOQ+tPiQlF2BEMlBFBXv/SLumw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXBuL+t4H2Jg+ZRSBKbMZPOU+A+vjjOH5GW2WrdSBz3iO/zSDW
	eM646fy9GZ24b9EyAHoA4JFezR6A0PSAH6TJvKDP3h7BreN3Quk2Ylli
X-Gm-Gg: AZFdTZfPezNiMot3owwBOOOQA3Ddp+PkJ7faQG9mKhx56vMCHzST1yqkJk9maFr4sgL
	L9JSTCuHMm2d24jodi3TEYBQNGa9D7Nk407RSRU+9fIA5SEO4/Fbkj74geLJZ8xUOpjixDuL6TY
	y+B4hEU/NZQVRzPrYIqTqOSINEUf7/5zi9dPjWGCCYcyKj1Q/i562mY+BMHI8+scbYH57nrgS3x
	JwHDDHsXTt0JtmI1KogPFHmgdY2u2xg8WgpdzOsH7vk1L7NWO0ZJ6e9B0SFAwSwxv45T5NdI43W
	TaMpixV277cU+4COrqWIqitOh6iBq5qKfjxIwuX3f7Nr5VDLcxZ/4S+QCJG6bESF2OBPi7qYyP+
	17LTz9itNQri4IPnDtJyK2+0u0Udqs7PoOQq63DweUCJJcAU+GXJj030xnbCF0w1AEVnsGnCEFq
	kWNHf4xEeaQJoW+TPI8XTm4HtLNaljIqpBVhqifVSCm0ZpC9jT6523zD4EVKeNp2nRnK1gWKCJQ
	QQmInWIYWSoEEcnbbEskXjHZTaK+dMFxTiB4p4Q96uWKhf1CKAaq14iQrgjPSvYxt1ARHR3Tm1u
	/4Wt/m6/BZTn+/MriaIDYHOXP7F3S8iGOQYslIHmHOIaIrsb68rov6Dyr3Q=
X-Received: by 2002:a17:907:3f1e:b0:c56:7855:1f42 with SMTP id a640c23a62f3a-c56a3532fcamr331578566b.14.1797588787511;
        Fri, 18 Dec 2026 02:13:07 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb84ef5ae2sm13568852f8f.34.2026.12.18.02.13.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:13:06 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Fri, 18 Dec 2026 11:12:55 +0100
Subject: [PATCH] drm/vkms: fix CPU lockup when a commit spans two CRTCs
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
Message-Id: <20261218-vkms-lock-scope-v1-1-f01390694a12@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBCF4avIrDtgopjiVaSLGic6Wo1kqgji3
 Y26/Hi8fwehwCRQJjsEWlnYTxHqlYDtvlNLyE006FQXSqs3rsMo+PN2QLF+JjTGmdzpTMUV4ms
 O5Hi7i9XnsSx1T/Z/ZeA4TpBLbzJzAAAA
X-Change-ID: 20261218-vkms-lock-scope-77f74f231121
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 =?utf-8?q?Jos=C3=A9_Exp=C3=B3sito?= <jose.exposito89@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Joel Winarske <joel.winarske@gmail.com>, 
 Oarora Etimis <oaroraetimis@gmail.com>
X-Mailer: b4 0.15.2

Move vkms_output->lock from vkms_crtc_atomic_begin() to the
composer_state update in vkms_crtc_atomic_flush(), and drop the now
empty atomic_begin hook.  With two CRTCs in one commit, the old
begin/flush pairing re-enabled interrupts while the second output lock
was still held and the vblank hrtimer could deadlock on it.

Also take event_lock with spin_lock_irq()/spin_unlock_irq() in
atomic_flush(), as it is no longer acquired with interrupts disabled.

Fixes: 64229b846a7e ("drm/vkms: Allow to attach connectors and encoders via configfs")
Cc: stable@vger.kernel.org # v6.19+
Reported-by: Joel Winarske <joel.winarske@gmail.com>
Link: https://lore.kernel.org/all/CABKMkP+JCX7V_WPM4u4bVFU4ZKxeQY3Ax7nnLrMk9E5V8jMf5Q@mail.gmail.com/
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
Joel's reproducer creates a two-CRTC vkms device through configfs.
Lockdep reports the nested vkms_output->lock acquisition as possible
recursive locking; without lockdep the CPU stalls in the vblank hrtimer
interrupt.

Stable backport note: v6.19 uses struct drm_atomic_state * in
atomic_flush(), so context adaptation is needed there.
---
 drivers/gpu/drm/vkms/vkms_crtc.c | 21 ++++-----------------
 1 file changed, 4 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_crtc.c b/drivers/gpu/drm/vkms/vkms_crtc.c
index ab8ef23d93c4..3aa6d4f59bda 100644
--- a/drivers/gpu/drm/vkms/vkms_crtc.c
+++ b/drivers/gpu/drm/vkms/vkms_crtc.c
@@ -159,45 +159,32 @@ static int vkms_crtc_atomic_check(struct drm_crtc *crtc,
 	return 0;
 }
 
-static void vkms_crtc_atomic_begin(struct drm_crtc *crtc,
-				   struct drm_atomic_commit *state)
-	__acquires(&vkms_output->lock)
-{
-	struct vkms_output *vkms_output = drm_crtc_to_vkms_output(crtc);
-
-	/* This lock is held across the atomic commit to block vblank timer
-	 * from scheduling vkms_composer_worker until the composer is updated
-	 */
-	spin_lock_irq(&vkms_output->lock);
-}
-
 static void vkms_crtc_atomic_flush(struct drm_crtc *crtc,
 				   struct drm_atomic_commit *state)
-	__releases(&vkms_output->lock)
 {
 	struct vkms_output *vkms_output = drm_crtc_to_vkms_output(crtc);
 
 	if (crtc->state->event) {
-		spin_lock(&crtc->dev->event_lock);
+		spin_lock_irq(&crtc->dev->event_lock);
 
 		if (drm_crtc_vblank_get(crtc) != 0)
 			drm_crtc_send_vblank_event(crtc, crtc->state->event);
 		else
 			drm_crtc_arm_vblank_event(crtc, crtc->state->event);
 
-		spin_unlock(&crtc->dev->event_lock);
+		spin_unlock_irq(&crtc->dev->event_lock);
 
 		crtc->state->event = NULL;
 	}
 
+	/* Publish composer_state under the same lock the vblank timer takes. */
+	spin_lock_irq(&vkms_output->lock);
 	vkms_output->composer_state = to_vkms_crtc_state(crtc->state);
-
 	spin_unlock_irq(&vkms_output->lock);
 }
 
 static const struct drm_crtc_helper_funcs vkms_crtc_helper_funcs = {
 	.atomic_check	= vkms_crtc_atomic_check,
-	.atomic_begin	= vkms_crtc_atomic_begin,
 	.atomic_flush	= vkms_crtc_atomic_flush,
 	.atomic_enable	= drm_crtc_vblank_atomic_enable,
 	.atomic_disable	= drm_crtc_vblank_atomic_disable,

---
base-commit: 9d3951739d71e676a1be144df83b6e3fcb6ef78a
change-id: 20261218-vkms-lock-scope-77f74f231121

Best regards,
--  
Oarora Etimis <oaroraetimis@gmail.com>

