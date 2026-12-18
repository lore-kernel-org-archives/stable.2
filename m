Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600381;
	b=A3TF/AxOiaIfXibRGgVJDn3eeWFVriBzIuFUkW6M9JgSy9JnI4O32JSIrWJmItZcbLFK
	 VNPlL2IcwHzIVLcimwOVuWmfI4KH8YkzVxhjrEVjAV/C+FhdLyo6r0FqeKMFWK/Lt32tz
	 rAFKRf3d/WdtudiWomdGHPp2vMyvdO+wiOfiQRnELmG4Nn7a05nOPayxjmErh5v5ppTPj
	 xYnsOZIExEHtkpqPL4q/2Wg4araN5+P3hW1/I/oMiRXlE9bArJDWz8njs/JT/TIssTZTA
	 dPy2z3m+MGH+BQqADo0oez62v5e2LM0rfvyAmD2OPuQpr492Kj8TMvsVdqw6FZpbrTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=v0ufro9YyxHFxn/69kKDLJykhDukDvCbUMJCLrpk1OQ=;
	b=YNkrDC/AKuUoFq72ashp4I1bGuBS/1zIRrMWUy6sVoWl7q8Md4lQyPljU3qMYz/2uxjt
	 9/3KgG/0zKuj6DuHzn/gb4NnCjTTpGrsU1O+5R/VSJyf8leLgwEEQZcG9BSFilUxPC1yA
	 bBUMn2iz+2/jBpWs68wlGB+hmyGx2il92K3OCKdWTlwcX5yMo2i4py5qi7/All0qkrtNM
	 ZgmrnqN/v72Ucq61/whmRDAlZSFU6ptHRrT2eK8D7Qr3lpuXlvcCvKTqoAHut4cC+n/qc
	 usNW5cJB8EIgeYGOLc1vVJD+9MJidcgtp+7SS0Jqk1LJdIkVaaZjBrlFA0dkR0kNe7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o0NLPT7n;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59034606A682
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 13:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59034606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o0NLPT7n
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-49d05d51553so13247945e9.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 05:26:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797600380; x=1798205180; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=v0ufro9YyxHFxn/69kKDLJykhDukDvCbUMJCLrpk1OQ=;
        b=o0NLPT7nYZb68QQtLl/ADxQdjiyyls1xSb+Q0UjkPfP39HAzxax2JrO9KaPTMg1WyL
         ddFptaXDPzgs6rFYTiwNMNpdGf0KbIpizC7kKpqkZX0da7uBE/UEEvY2egaXp0+NeQBn
         C32kQt2bCVN9cXXYpsSWxKK/kfpUAkzXE6GcsPoMemlT7iAvFB/JVryhC5xFVwyYB8e1
         LJejZOIUBTl9WckKszWAZXY1E0o/Gt+DoT0IV48znWjqLihXxrIrTvfFoX6KlyY4ugr7
         63nh3rMe9If79RB15/6k6L12zsRSSr4ZejrTRXb2UMz5+fxhaiAyC18w1tBm/YGwfIk0
         q4/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600380; x=1798205180;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=v0ufro9YyxHFxn/69kKDLJykhDukDvCbUMJCLrpk1OQ=;
        b=cCHsMMODDrW7JVegLnMc3+IsU0zYg97ja8YZ3QW5Nz76BLURaPwREOwiwbtMS80nUF
         hqwRZZztbi9Xqshse+s7VQJAi2+VxfwhvhyP3GbwkTL727vwPHZv5oXnfKBJ5UMd1zFy
         ZyAFG+s0c3BuTxe5iQ81tJ8X01/9VFiOblhN0dyfI7Kj4iEtARLbkyj46a4J+bEYMZeY
         TzHn7FCewHRjnL9eU88Ch74R2N5U40CtV/c/yru3semshJYndO+4El6Ch8sav0izzZ5B
         PSrCh2qXERjeJ9yfXwLehZhLHEtpj56QdgHXReFEsBUeoMwW3tpUZf9IeUpwLjQsGvJ1
         p7cA==
X-Forwarded-Encrypted: i=1; AL+hErENVE2Nk+wx9Jg6Ff7dPHY7F0bjLBdYFwnFDzeRltgb6qdZd7pzvB6vjQE8dgyxaLofPoSY6sc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOl5LvfgjrI9Yg1Zyddr3nl3+LFyqwUTPcJ0/qXBrsK0cpVrzJ
	aJWPb9z8Z9WqmXMWI1FgMJr1r0dS8AAMSRQNPZEUbC40AIqwquTP2b0iq8zleg==
X-Gm-Gg: AZFdTZcgXOnpDPuvNBbGFlISQDHDC4Li6rT4lxYRrUJYInbqhVN3TXcTbButz3g6xUF
	9mvT3wmSd7qZ6Nfk/yoXQdCV9lZczV4cF4J73BNQXLeCFz+huw4C2/T6ZBKxiXC6pWTyXIwlDRQ
	8pjpRlJsrQffe8zeK4bwc5NQ7b1HHH+7mSVOKPrvz0uQYCROMaDuSFGRYAe4KQ0U73Sv/vDm25n
	Sc2JpPyRJ0wp7EHxAOkx/eQEovzt/o8CveTEku2h7rAgaLXGamLoQcxexgQ8GDJRGjAiv0QIhdQ
	G4WLKcuu55krjT2lMdRD6iLr78WpxdEopL/hUPY1CNlJH69qe6j2/xn+8gpK6sR2AA4LEorzN5F
	6F7/P5WNybY3X+MlTBRYqHIjMeLi4pAIMmhiPCPM3WRrWdA+6IzNZq8y5cV0UUsREiX+68h6awh
	NjORXkztf1FzvNDtkBSyIqrgGPPCRuy5Ebw525HlM/biwEEfk41jdyN07ifPurbB90uhnUApPlF
	DL41fr2F9hYAIes66T3XPQyuFDiK1wxeXiI+sZP6oCfVnmq2dANYdjevt/ykxkhPmaTrp3gA6Ag
	k75IrM+eaH57RBSwBigd/At0byaxA26bLrDqJdj6HQR4yVxwpkvPBk1s5SY=
X-Received: by 2002:a05:600c:3492:b0:4bd:9727:14a3 with SMTP id 5b1f17b1804b1-4bd9e0bb97cmr87954495e9.15.1797600379371;
        Fri, 18 Dec 2026 05:26:19 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e6asm20395300f8f.35.2026.12.18.05.26.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:26:18 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Fri, 18 Dec 2026 14:26:06 +0100
Subject: [PATCH v2] drm/vkms: fix CPU lockup when a commit spans two CRTCs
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
Message-Id: <20261218-vkms-lock-scope-v2-1-3b7cfe30f337@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNwQ6CMBBEf4Xs2TVsISCe/A/DAesWVoSSFhsN4
 d8tePb4MjNvFvDshD2ckwUcB/FixwjqkIDumrFllHtkUKkqSNEJQz94fFrdo9d2YixLU+ZGZRR
 TiKvJsZH3brzWP/av24P1vGm2Rid+tu6zXwbaev/tgZDQpJRVaVHlDalLOzTyPGo7QL2u6xePk
 rFQwAAAAA==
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

Hold vkms_output->lock across event handling and the composer_state
update in vkms_crtc_atomic_flush(), drop the now empty
vkms_crtc_atomic_begin() hook, and keep event_lock under the output
lock.  With two CRTCs in one commit this avoids the old begin/flush
split re-enabling interrupts while the second output lock was held and
deadlocking the vblank hrtimer.

Fixes: 64229b846a7e ("drm/vkms: Allow to attach connectors and encoders via configfs")
Cc: stable@vger.kernel.org # v6.19+
Reported-by: Joel Winarske <joel.winarske@gmail.com>
Link: https://lore.kernel.org/all/CABKMkP+JCX7V_WPM4u4bVFU4ZKxeQY3Ax7nnLrMk9E5V8jMf5Q@mail.gmail.com/
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
Joel's configfs two-CRTC reproducer triggers lockdep on
vkms_output->lock, or a CPU stall in the vblank hrtimer without lockdep.

Stable backport note: v6.19 uses struct drm_atomic_state * in
atomic_flush(), so context adaptation is needed there.
---
Changes in v2:
- Also hold vkms_output->lock across event handling in atomic_flush(),
  keeping event_lock under it.
- Link to v1: https://patch.msgid.link/20261218-vkms-lock-scope-v1-1-f01390694a12@gmail.com
---
 drivers/gpu/drm/vkms/vkms_crtc.c | 16 ++--------------
 1 file changed, 2 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_crtc.c b/drivers/gpu/drm/vkms/vkms_crtc.c
index ab8ef23d93c4..42c278760f4b 100644
--- a/drivers/gpu/drm/vkms/vkms_crtc.c
+++ b/drivers/gpu/drm/vkms/vkms_crtc.c
@@ -159,23 +159,13 @@ static int vkms_crtc_atomic_check(struct drm_crtc *crtc,
 	return 0;
 }
 
-static void vkms_crtc_atomic_begin(struct drm_crtc *crtc,
+static void vkms_crtc_atomic_flush(struct drm_crtc *crtc,
 				   struct drm_atomic_commit *state)
-	__acquires(&vkms_output->lock)
 {
 	struct vkms_output *vkms_output = drm_crtc_to_vkms_output(crtc);
 
-	/* This lock is held across the atomic commit to block vblank timer
-	 * from scheduling vkms_composer_worker until the composer is updated
-	 */
+	/* Keep event handling and composer_state update atomic for vblank. */
 	spin_lock_irq(&vkms_output->lock);
-}
-
-static void vkms_crtc_atomic_flush(struct drm_crtc *crtc,
-				   struct drm_atomic_commit *state)
-	__releases(&vkms_output->lock)
-{
-	struct vkms_output *vkms_output = drm_crtc_to_vkms_output(crtc);
 
 	if (crtc->state->event) {
 		spin_lock(&crtc->dev->event_lock);
@@ -191,13 +181,11 @@ static void vkms_crtc_atomic_flush(struct drm_crtc *crtc,
 	}
 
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

