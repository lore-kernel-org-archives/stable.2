Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970849;
	b=DbaJVUiVB+9LHXAdB/XEJDYCECOBfKBh6oqZ3hwkRlb86EEjqlxslMKcRIehSxhSeK7d
	 Nrc35KhKW/kXRkdRg7nqeuGPtezlvjAJVZq5/Y89JPzZKlQO8beSEB7+Ihf/uXDwBxAmm
	 VswCuG1foosawmlFv/jfB6W8C4XBnIOlRZrHEvpNYo/JLx+3sxCCezyw2HON4KPt5FcVT
	 OfeGUkHSzaQ22IQsqPrG3j/v7VfzBo8VuMHq0zLqItJOZO23RsFT4yp8HXx2n5R5J0xiG
	 +zQb9RQFSxbIPmBExi2FktaBHSRpwUuXkPqGRZg/BPD5NARrRoO+w+yaJmt6re1tWfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jILNGTegPoJ+pQ2Rqd1YwYtY7GjAfOCxLlXwJjxTgQA=;
	b=HldtUNJQ6lbC9RRhWjltlvE6e0mr9BNRHF5xyZsq+0mqeoAUluFWKH6umkpU+Dv7jO26
	 RGrrRMXLl+GEue9qawTY5V0YPekEirIdATJL2MoLYSu+xrExotuv9r+HOvSdku2NYUDC1
	 3l+RPZsDSYwJek/h3bdT9RxfgomB5igXb5HVYb0/rTaRHxn8NCsMaFSiFLJfCYGUtjvDo
	 h5ZPIfQctfdIKqhXiN44F0DRcbV0IhBSHiXvQ/bA5UQK8BfVOp7iytt4ELQkZ0k4jpgvs
	 Z9i0gu3P/p1VSMZW8iwMWKZouqwl+s8fjdbn60jMzaWrMsM2Cdd1AJwCkAyWGWh2cJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cSx7y52i;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0417C606A693
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 20:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0417C606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cSx7y52i
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b8fcc245baso11605807b3.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 12:20:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970848; x=1798575648; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jILNGTegPoJ+pQ2Rqd1YwYtY7GjAfOCxLlXwJjxTgQA=;
        b=cSx7y52imONq5+vgWv1ckWKD2IdonJ6PZiqD7InG9nBtiv93pE+zHvzZbZ6MAxnaNM
         CeVHZLJXF0VtCvY90Netfuh2YEXF978OaxbH0xdw4crAo9bkE9FvY9iE9DrTp2kVaEi9
         nbA4IawYCnV5F/cbtbUkHA3dBFbps/1pEuQ77k5XcuDpFk7SYMjqymKdDxZSoaZqbIAx
         fQtq8QKr62IrZxl2Z305kWGXiz68W8gmR1mBPCjUdbZzwKZBmMpqGQ7es2gq3GB459Ix
         ePU5yYKrhNaPF1kHB5PuNmG75qBHEUTyi2BW8riThjMQz012L4O1I1b5x/Vqmzcj0mqW
         N1cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970848; x=1798575648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jILNGTegPoJ+pQ2Rqd1YwYtY7GjAfOCxLlXwJjxTgQA=;
        b=sE/j1LAwdc/Xb8dxnsH8cx773ouU61wY2LoGv3iqC16wECe6dzYd42WyJsThniWSR7
         3Unb9ILYpeVEla3fo+A+YriWd9S+t5VNvePGxzxCh/XFSBe11qJMmqKHy6WCjfsdlCgu
         FTsbosHPJgLJahYBcKpkw5JkcxfFwYSwivVjvzPrJptkrzfeSfz6PEHOxqgzW6DYCtpu
         vIRH6/CBKW2a5dDMeN3PlNQCA0m4KekUbB9wYVHGtd7ygWmiQS5HF2ZfzqbrcV2hy2Tm
         uRQZ2f8Q6bLCQNI5gORQudroek4tLEvPGF87lUxLxXaapT6asllp6oblrU9WA29B3P0W
         q6og==
X-Forwarded-Encrypted: i=1; AL+hErFB5x+Dk8F+lGvPFF88iYXEXuThSWH2anVMWtWUal2UKN9fFtL6BnGyy8Mx1d7LdstWezdo2fU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmZOuko+VkdcnwcTwgMLerEd8rrNmR1PBO5ycsBzkm3qOXE91V
	iFy+wKcdReDnjoqXg/wwrUjbDq274ZVXx/+7m0zoz+bfPEy2M2I9BF6Q
X-Gm-Gg: AZFdTZdkagHpzUraE/hrZCsCP8xZ1vIOo06ieoBBHveD6xHwZKJamtQhqTa6HYNDAGb
	wqgMyscHjxT7Qct/2Hr8vxaJXnugTc1E/jRaxoVU8yuyWVsEd1TDtFMWdjUjUUNBBjDdSdwIvIv
	kgt3nAQmRk3tilfEhmPEkyEMXUPktqm5TqTcKaqBLPpJts/wo4m2bTopnwBfGhhmY06mq3955+I
	Mk1HRiluo2bRPq/5gjo47GO5ehlOKiUntWAXcnsOjmuSgxmOx0dSzNx7vFjiShmBkAwOrp9iOAC
	qF7y239LthqUo0cUdwG2zIyy/q4Lhlh4TPrJiYE8SNRqZexbXOkKFAI8pXj9QqMeCSULxQQRWbR
	6BNgxxYCj7ECWcIp2Qhs1NoDX8mJ602UncHLTsCeO74iFad8dNAFE8g1NtVn45YFALdPKrq6Upa
	z/aw6x8Dbcgiz7Eoe7cJujL4CoGyE1I73Myedp3qEF0hdYFWinbL6oL0ufVzIZRQieHmESEFHRw
	j3IXi1y9gR4D7cwRuVRrttxNqo/LMf7BCAQ8iAbiJG9+9qbzPJ1VI2zEzNDjj9bZD5fO40JuZHS
	Ke2lLK6S9HL+6JuEL5yEcHvEdUvTuG8IvNGXH1AHKyPd44vnD9hi+rtXy9vSNloLBKvtgkOj47b
	XjdqUAspi4sXR9nA4GiDNzC0OhLkPFCBVtSJeNpmFMbFatN4hmlPatkhebm+qSSM=
X-Received: by 2002:a05:690c:6f85:b0:8b7:ca68:899b with SMTP id 00721157ae682-8b9192cf745mr13317957b3.56.1797970847941;
        Tue, 22 Dec 2026 12:20:47 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fdcesm52126317b3.4.2026.12.22.12.20.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:20:47 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:20:46 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:43 -0500
Subject: [PATCH 2/6] drm/radeon: reset the GPU when a lockup blocks
 suballocation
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
Message-Id: <20261222-b4-radeon-reset-v1-2-7ad648958880@gmail.com>
References: <20261222-b4-radeon-reset-v1-0-7ad648958880@gmail.com>
In-Reply-To: <20261222-b4-radeon-reset-v1-0-7ad648958880@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5100; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=KHoXvu4u1C4jW6Q0CEACcM4O2/InOACHDL9PusZbyQA=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bs/iW7x00ZTgukNq3edWLZtroXbeRM1BUiI43/L3o
 rVyW9eLdUxkYRDjYrAUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDx4iBi1MAplq1j+E3e77sz9I+DTWZnRVfTxovlxeIqdnLWijmt+CW3uTfu1LvMPzP/tfb1Bf
 t9vqK3ePu9zsX1xd/k1r+13C6ectrzzrOEn12AA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

When the GPU hangs, the lockup work sets rdev->needs_reset and wakes
the fence queue. A waiter then returns -EDEADLK, and the ioctl that
caught it calls radeon_gpu_reset() after dropping exclusive_lock.

Before the conversion to the drm suballocation helper, radeon_sa_bo_new()
waited with radeon_fence_wait_any(), which returned -EDEADLK this way.
drm_suballoc_new() waits with dma_fence_wait_any_timeout() and
MAX_SCHEDULE_TIMEOUT instead, and that wait never sees needs_reset. A
hang that fills the IB pool therefore leaves every CS ioctl blocked
in radeon_ib_get() while holding exclusive_lock for reading, and the
GPU is never reset:

  radeon 0000:80:00.0: ring 0 stalled for more than 1049480msec
  radeon 0000:80:00.0: GPU lockup (current fence id 0x00000000000198d1 last fence id 0x00000000000198e1 on ring 0)
  INFO: task tex-miple:rcs0:7878 blocked for more than 368 seconds.
   dma_fence_wait_any_timeout+0x254/0x360
   drm_suballoc_insert+0x610/0x880 [drm_suballoc_helper]
   drm_suballoc_new+0xb4/0x7bc [drm_suballoc_helper]
   radeon_sa_bo_new+0x34/0x84 [radeon]
   radeon_ib_get+0x5c/0x10c [radeon]
   radeon_cs_ioctl+0x1ac/0xa20 [radeon]

Wait with drm_suballoc_insert_timeout() in steps of
RADEON_FENCE_JIFFIES_TIMEOUT, the period of the lockup check, and
return -EDEADLK once needs_reset is set, as before.

Fixes: 254986e324ad ("drm/radeon: Use the drm suballocation manager implementation.")
Cc: stable@vger.kernel.org # 7.1+
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/radeon/radeon_ib.c        |  2 +-
 drivers/gpu/drm/radeon/radeon_object.h    |  3 ++-
 drivers/gpu/drm/radeon/radeon_sa.c        | 31 ++++++++++++++++++++++++++-----
 drivers/gpu/drm/radeon/radeon_semaphore.c |  2 +-
 4 files changed, 30 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/radeon/radeon_ib.c b/drivers/gpu/drm/radeon/radeon_ib.c
index 1aa41cc3f991..09e4d8451f49 100644
--- a/drivers/gpu/drm/radeon/radeon_ib.c
+++ b/drivers/gpu/drm/radeon/radeon_ib.c
@@ -63,7 +63,7 @@ int radeon_ib_get(struct radeon_device *rdev, int ring,
 {
 	int r;
 
-	r = radeon_sa_bo_new(&rdev->ring_tmp_bo, &ib->sa_bo, size, 256);
+	r = radeon_sa_bo_new(rdev, &rdev->ring_tmp_bo, &ib->sa_bo, size, 256);
 	if (r) {
 		dev_err(rdev->dev, "failed to get a new IB (%d)\n", r);
 		return r;
diff --git a/drivers/gpu/drm/radeon/radeon_object.h b/drivers/gpu/drm/radeon/radeon_object.h
index d7bbb52db546..32b32e74b1dd 100644
--- a/drivers/gpu/drm/radeon/radeon_object.h
+++ b/drivers/gpu/drm/radeon/radeon_object.h
@@ -197,7 +197,8 @@ extern int radeon_sa_bo_manager_start(struct radeon_device *rdev,
 				      struct radeon_sa_manager *sa_manager);
 extern int radeon_sa_bo_manager_suspend(struct radeon_device *rdev,
 					struct radeon_sa_manager *sa_manager);
-extern int radeon_sa_bo_new(struct radeon_sa_manager *sa_manager,
+extern int radeon_sa_bo_new(struct radeon_device *rdev,
+			    struct radeon_sa_manager *sa_manager,
 			    struct drm_suballoc **sa_bo,
 			    unsigned int size, unsigned int align);
 extern void radeon_sa_bo_free(struct drm_suballoc **sa_bo,
diff --git a/drivers/gpu/drm/radeon/radeon_sa.c b/drivers/gpu/drm/radeon/radeon_sa.c
index 22dd8b445685..a4e22c3c0c98 100644
--- a/drivers/gpu/drm/radeon/radeon_sa.c
+++ b/drivers/gpu/drm/radeon/radeon_sa.c
@@ -118,16 +118,37 @@ int radeon_sa_bo_manager_suspend(struct radeon_device *rdev,
 	return r;
 }
 
-int radeon_sa_bo_new(struct radeon_sa_manager *sa_manager,
+int radeon_sa_bo_new(struct radeon_device *rdev,
+		     struct radeon_sa_manager *sa_manager,
 		     struct drm_suballoc **sa_bo,
 		     unsigned int size, unsigned int align)
 {
-	struct drm_suballoc *sa = drm_suballoc_new(&sa_manager->base, size,
-						   GFP_KERNEL, false, align);
+	struct drm_suballoc *sa;
+	int r;
 
-	if (IS_ERR(sa)) {
-		*sa_bo = NULL;
+	*sa_bo = NULL;
+
+	sa = drm_suballoc_alloc(GFP_KERNEL);
+	if (IS_ERR(sa))
 		return PTR_ERR(sa);
+
+	/*
+	 * After a GPU lockup the fences of earlier suballocations never
+	 * signal, so wait in steps and give up once the lockup check has
+	 * flagged a reset. The caller then resets the GPU on -EDEADLK.
+	 */
+	do {
+		r = drm_suballoc_insert_timeout(&sa_manager->base, sa, size,
+						false, align,
+						RADEON_FENCE_JIFFIES_TIMEOUT);
+	} while (r == -ETIMEDOUT && !rdev->needs_reset);
+
+	if (r == -ETIMEDOUT)
+		r = -EDEADLK;
+
+	if (r) {
+		drm_suballoc_free(sa, NULL);
+		return r;
 	}
 
 	*sa_bo = sa;
diff --git a/drivers/gpu/drm/radeon/radeon_semaphore.c b/drivers/gpu/drm/radeon/radeon_semaphore.c
index da0a0b28f2b8..743110624d09 100644
--- a/drivers/gpu/drm/radeon/radeon_semaphore.c
+++ b/drivers/gpu/drm/radeon/radeon_semaphore.c
@@ -40,7 +40,7 @@ int radeon_semaphore_create(struct radeon_device *rdev,
 	if (*semaphore == NULL) {
 		return -ENOMEM;
 	}
-	r = radeon_sa_bo_new(&rdev->ring_tmp_bo,
+	r = radeon_sa_bo_new(rdev, &rdev->ring_tmp_bo,
 			     &(*semaphore)->sa_bo, 8, 8);
 	if (r) {
 		kfree(*semaphore);

-- 
2.56.1

