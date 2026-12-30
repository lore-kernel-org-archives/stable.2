Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613092;
	b=4B/AepgrmOwYZoq2MGjEYGB90Q6ZHHPJNqtBf3i3N9/v/rNurKL4h5D+i8ZLiAQtvFie
	 vLVaovJwKZ1EEoovumVQiu2LEB6I5fn+Rik7eCf0fbquGflhAVEdGq8+d2qMKY1icktAe
	 hVlNP0ckT769WtYoUbU04N22QZ3H4VEshv8dMyx7InVlRqybjY/E0RzwY71x0l6dn7TuP
	 wUcZ1/MCy9N12AJR9kMwNmxJBsAGpMhfDEK3V9PsGvA5hc6Ba2FIVAVqidvMfDT40qD8j
	 ZGr6rqMg39GxmcM5AH0WeKco+f6uFmrEIUiqRwmJTKgZJWZ72keQ8uRU5I+tzuc+T1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ksd3G8AuDUIxepGwGGRj87B8YtB7DYlwV5n5n7mvlg4=;
	b=d3q6GZSE+gADnQEWzcDQFhlvLVekaDaWre2+aBgMEHqrr+TviK/7MgzDQpehwdij03RI
	 U0Gp6wCuf5cEnGv7Knp+ByHHD6lsT4msc0WfIlp8b62/xEMuYQBKMBI2NJYsgNgDaBw5X
	 mCxmiUEnYAD99lLxw6db00h5w0EKZKulzaJienurwU5N5lULqqcBRfP+r9C6lsIqpaSL5
	 nzKEWD08H30bfG6y+/H+jN6cKyOqgMWSisFJNC2sBvcnYybtnS2dX4XMVNC17DvU6BuT2
	 LZLEkaxDozWCnH5rKnywP0JKZ8Qp1HFteDv/UAlcz5XbIqZ/BnnK4cysvOK1/67Y76Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQlYKVOS;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB8E606A685
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 06:44:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBB8E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQlYKVOS
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f86bf51a28so3867595ad.3
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 22:44:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798613091; x=1799217891; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ksd3G8AuDUIxepGwGGRj87B8YtB7DYlwV5n5n7mvlg4=;
        b=vQlYKVOS8/XMgoXBAysFSnCGso652TVQ4gJNF1NGZvLQ+pTbRodItd9267vMwYOqqf
         76CcWxqYosq9PFzCDph4nd/dzaBDpy8LLiT745W0U5Nrgo8IYrYfzIrGmRpC+/+TqSK+
         ViWFlV3SOpxeGSxNEWitT+mg66ATNP/PAtjgEI8M7/xhmK7794GXu+AK+yHWhRYn2OGy
         040iC66OWs3MyODsDunc8UeBiAx2jP7HYgHEgvHj4zEljBc48jFIbbHtzjs3JA9xmyiV
         i7cgXovsC3bflLwRhA/7sesJ3zdZgsQTMj59t/eU1L3d7QxxqnrutjedaFZwEoQDwkH4
         6Siw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613091; x=1799217891;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ksd3G8AuDUIxepGwGGRj87B8YtB7DYlwV5n5n7mvlg4=;
        b=CMxkQ4d9tqdXrWTy+9oHNEkLCIPs69oOmsH0P7MjHOGcFqADv6Y2HCqpYgMIO54BaL
         YrNQF0Te9y7GBahjl4pAZ4iytE6Sv8WqYKFNbCHOP6CE3N+emGGwRp0CpBMS5+1b/xi6
         Cj7g/x7MChIEybZ3ifjNbuhWdf++zihOgF3vkyCdUIFpMQVXrXWzHzmw31J8tDn/LuAF
         Dsj4lqiexYtFYFIFLDvU+IGP5TkObS1r/q7psKj/Uh+du5IG76Afuyb4y0DIoZ4+w5KM
         uu6ebRzxOUxvvjysy5fWMt5AL6IaYVKx4Srh3uZvfo27xwX6YBKiLTuoNpLJkE4SlB47
         Do0w==
X-Forwarded-Encrypted: i=1; AL+hErHj5My5+lbAJbPiJ/+zgouBYlSFIjiRRWnK/lK54D931CVQ07TOV3NcIQf9O2ZrSbQDGDC07F4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyQkqHgJCaru+6pBFYAlqvLn+quPg7PaBYNcwzPV297SyI+aLJ
	ApzT4Bm1CFNX/300/V2dUeKb6j0OMAZtQXsBHJ4xt9txGlvV+5WbBBoR
X-Gm-Gg: AZFdTZc+ry9wdFdY8LUlHKLYJByigztz51DJ2a6Rn/AfSLUPcBDRy2DPPKLdlfHFIu8
	LP0oodBxG5ieFeYc0VizrOxBCsmpXjAVgnhDSrv/doBW97Q23HqVvTwtcQhVKEygZMewC5FHEwe
	SYvgQC2RdyrCQ3Bz9icSqb3TzxPGkp3mCwhpcNM7jRwGc0iUzLzswCCT/6MmB95fIVTznRn9Eu0
	KXM3JsyWjhBeS6Hujp+Sb+gue0e1663e0zEeh7QuJNt/4JS/Mvqhc/XA7x0vualuXhLBWyY11mK
	Cy/GemkH0zZVo4HcER/Jm5ZxLq9f4pYdyRZDS1fIwkM+T5tYJClw9nMbWEcx2U3fGsbLEEIykld
	8eIZFa8ialj/u0Iq8BtYfoMkolIMunza+lvB7GknH/QMXxmAqlY9vrSaM+dcgQ2NbDHuZoLq/K3
	QR5NDwIWpMrYbfznANEp65DaYerQdA6cUGyOA0QQJ1HBD6Nnn3Ru2XFWfEjTQvp70pNyJNvSLUL
	gk3BT2dlay0KEn4EXWqLcA5NqcgVVwYeH6OQZpS0RZRENSYq4GrOS68X/hvKLJJnGv/Lqm9G9gl
	E3PXImmwd8fr5khl5TvsWcZZZoTgs0SF+Yw=
X-Received: by 2002:a17:90b:1b02:b0:3ac:a521:95e with SMTP id 98e67ed59e1d1-3bbbb7c3b32mr20849070a91.47.1798613091282;
        Tue, 29 Dec 2026 22:44:51 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm52351470a91.17.2026.12.29.22.44.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:44:50 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Hugues Fruchet <hugues.fruchet@foss.st.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] media: sti: delta: unregister video device before releasing m2m_dev
Date: Wed, 30 Dec 2026 14:44:46 +0800
Message-ID: <20261230064446.1396012-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

delta_unregister_device() calls v4l2_m2m_release(delta->m2m_dev) before
video_unregister_device(delta->vdev) and without holding delta->lock. A
concurrent open() can enter delta_open() and pass the freed m2m_dev to
v4l2_m2m_ctx_init(), causing a use-after-free when subsequent m2m
operations (such as v4l2_m2m_ctx_release() on close) access m2m_dev:

  BUG: KASAN: slab-use-after-free in do_raw_spin_lock
  v4l2_m2m_cancel_job
  v4l2_m2m_ctx_release
  delta_release

Unregister the video device before tearing down delta->m2m_dev, detach
and clear delta->m2m_dev under delta->lock, and check
video_is_registered() and delta->m2m_dev under delta->lock in
delta_open() so in-flight open() calls past v4l2_open() cannot bind to a
released m2m_dev.

Note that file descriptors already opened before unregistration (or an
open() thread delayed until after remove frees the devm-allocated
delta_dev) still require converting driver state to a reference-counted
V4L2 release callback.

Fixes: f386509e4959 ("[media] st-delta: STiH4xx multi-format video decoder v4l2 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Detach and clear delta->m2m_dev under delta->lock in
  delta_unregister_device(), and check video_is_registered() and
  delta->m2m_dev under delta->lock in delta_open() to close the race
  with in-flight v4l2_open() calls.
- Clarify the remaining devm lifetime limitation in the commit message.
- v1: https://lore.kernel.org/r/20261229044934.2618673-1-0xbeac@gmail.com

Notes:
  Compile-tested with W=1 (`drivers/media/platform/st/sti/delta/delta-v4l2.o`,
  0 warnings). Reproduced the slab-use-after-free in an x86_64 KASAN
  QEMU guest using an out-of-tree test module, and verified 10/10
  iterations pass cleanly with this patch applied. Not tested on
  physical STi hardware.

 .../media/platform/st/sti/delta/delta-v4l2.c    | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/st/sti/delta/delta-v4l2.c b/drivers/media/platform/st/sti/delta/delta-v4l2.c
index f1aeed6..78e82b2 100644
--- a/drivers/media/platform/st/sti/delta/delta-v4l2.c
+++ b/drivers/media/platform/st/sti/delta/delta-v4l2.c
@@ -1628,6 +1628,10 @@ static int delta_open(struct file *file)
 	int ret = 0;
 
 	mutex_lock(&delta->lock);
+	if (!video_is_registered(video_devdata(file)) || !delta->m2m_dev) {
+		ret = -ENODEV;
+		goto err;
+	}
 
 	ctx = kzalloc_obj(*ctx);
 	if (!ctx) {
@@ -1796,13 +1800,20 @@ err:
 
 static void delta_unregister_device(struct delta_dev *delta)
 {
+	struct v4l2_m2m_dev *m2m_dev;
+
 	if (!delta)
 		return;
 
-	if (delta->m2m_dev)
-		v4l2_m2m_release(delta->m2m_dev);
-
 	video_unregister_device(delta->vdev);
+
+	mutex_lock(&delta->lock);
+	m2m_dev = delta->m2m_dev;
+	delta->m2m_dev = NULL;
+	mutex_unlock(&delta->lock);
+
+	if (m2m_dev)
+		v4l2_m2m_release(m2m_dev);
 }
 
 static int delta_probe(struct platform_device *pdev)
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

