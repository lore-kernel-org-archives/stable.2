Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380259;
	b=f0r0GkGiJTjTQpE44QsVEI/RIzMMVqm2RwQmh7W7tAu32RvFrgCMJKsIAu/DY2/oUxcw
	 XXnKiPoMZkGxtCoOi5xJxlBKuINw6XJ8Dj2kCT/Jmz/hAhuoSFq8DgySOCrEj/fnKHihB
	 rsf+308xV412aDX1EB9cBSfkqLevppDlG99L1z47Z2tHNMbnS1K6q0qKszAx18Xc4v5GL
	 BHLQD0vk3fdyumDAypKi/eU3RxMDUncM0GR/jRtfXPKjTArZ+Xsrh3pMKD1jY/hFKWocF
	 PmPAerTAfuMMglDydRsu44aMtrLBznx5y3aRIX9zD9bceNpBh5zf194RHPbsDtpPEiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380259;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7K2P4vS+CqZJOMJzYd77i/KFdBrqUg+fxoCY3tvU/2M=;
	b=mWKJMKHF4FsDMVn2tsEjrv3totXUqU6+0CHwrCm+kVOrCLnAthQR/P9XVLdA2/xWPFHf
	 Wjjbzq74zwu2zv6lT/vLnArywqOqBEJw00DxUGYyZhKF8igM1YqtfaEXr9J+28C34kGGX
	 0pLYThk4qLasqijFCgzmuVgwyJXlCp2cZCWOlUcvs0RZEYuzVYSwHFQHK0F2R3pRss/1I
	 cS1MjjMfxRpkjQrVy/Wn0/wmGD5a2ZSDMN4tfvLpaxuuA7RC7Zu4fdfuh80Rs8dVK8CtL
	 pjSIsllTHyqBfYtqAStwEfSCkPsXbxEiNiam1zNm9qKL9xdE4h3b48rUbLNDABjMqig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="B4L/1MDb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 703C8606A31F
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:17:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4L/1MDb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 928C11F00936;
	Wed, 16 Dec 2026 00:17:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797380259;
	bh=7K2P4vS+CqZJOMJzYd77i/KFdBrqUg+fxoCY3tvU/2M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B4L/1MDbwOpK6DjQAeYzgmq4zDvwt7CNy948nifQrsOslQvPAVpY8t0zeHoBZ6T1Z
	 si9VsUP0qBMf6Evm1S5Xz1pJflK+XUJAuVKA3iCriP9vzfjSXCBSa0JEaUkF9XRvxB
	 qAPvlz3DL38YrURw9RVU5Ux+uS7pgHxnj6RVGupA1H+nyk+Buny0Bn4FKF2iez6wEO
	 g14XtMXTUIqg593piIcV7lp2QHAIlq/V+nGG5SxOnNDn1ioNVXCBK03U+0WYENFFip
	 2pLRftTj+Gr+MPmR88qaaWWa02rXZAlwv+kBp9tXt8Js5vT2eztFENFfEK4mBBQXwa
	 YaS5XsyJtQa9w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Matthew Auld <matthew.auld@intel.com>,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] drm/xe/sa: allow callers to specify interruptible suballocator waits
Date: Tue, 15 Dec 2026 19:17:37 -0500
Message-ID: <20261216001705.771814-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121557-lasso-skittle-c8c4@gregkh>
References: <2026121557-lasso-skittle-c8c4@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Matthew Auld <matthew.auld@intel.com>

[ Upstream commit e825028ae19d6cf6af47ee2105c6a7611fc68bf9 ]

__xe_sa_bo_new() currently hardcodes intr=true when calling
drm_suballoc_new(), making every suballocator wait interruptible even
when the caller cannot tolerate -ERESTARTSYS.

Plumb a bool intr parameter through __xe_sa_bo_new(), xe_sa_bo_new(),
and __xe_bb_new(), while defaulting xe_bb_new() to false for
kernel-internal callers.

v2:
  - Add Fixes/stable tags (Thomas)

Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Cc: stable@vger.kernel.org # v6.12+
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Reviewed-by: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Link: https://patch.msgid.link/20261127-migrate-bb-optimise-v2-1-808d0d520ddb@intel.com
Signed-off-by: Matthew Auld <matthew.auld@intel.com>
(cherry picked from commit b4f12bf43927241e8e1fa406e8322c18009f8256)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
[ sashal: Added intr directly to xe_sa_bo_new() because the helper for custom allocation flags is missing. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_bb.c | 4 ++--
 drivers/gpu/drm/xe/xe_bb.h | 6 +++++-
 drivers/gpu/drm/xe/xe_sa.c | 4 ++--
 drivers/gpu/drm/xe/xe_sa.h | 2 +-
 4 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_bb.c b/drivers/gpu/drm/xe/xe_bb.c
index ef777dbdf4ecc..d1b75dcd56a7c 100644
--- a/drivers/gpu/drm/xe/xe_bb.c
+++ b/drivers/gpu/drm/xe/xe_bb.c
@@ -29,7 +29,7 @@ static int bb_prefetch(struct xe_gt *gt)
 		return SZ_512;
 }
 
-struct xe_bb *xe_bb_new(struct xe_gt *gt, u32 dwords, bool usm)
+struct xe_bb *__xe_bb_new(struct xe_gt *gt, u32 dwords, bool usm, bool intr)
 {
 	struct xe_tile *tile = gt_to_tile(gt);
 	struct xe_bb *bb = kmalloc(sizeof(*bb), GFP_KERNEL);
@@ -45,7 +45,7 @@ struct xe_bb *xe_bb_new(struct xe_gt *gt, u32 dwords, bool usm)
 	 * requirements.
 	 */
 	bb->bo = xe_sa_bo_new(!usm ? tile->mem.kernel_bb_pool : gt->usm.bb_pool,
-			      4 * (dwords + 1) + bb_prefetch(gt));
+			      4 * (dwords + 1) + bb_prefetch(gt), intr);
 	if (IS_ERR(bb->bo)) {
 		err = PTR_ERR(bb->bo);
 		goto err;
diff --git a/drivers/gpu/drm/xe/xe_bb.h b/drivers/gpu/drm/xe/xe_bb.h
index fafacd73dcc38..867d0580cf21f 100644
--- a/drivers/gpu/drm/xe/xe_bb.h
+++ b/drivers/gpu/drm/xe/xe_bb.h
@@ -6,6 +6,8 @@
 #ifndef _XE_BB_H_
 #define _XE_BB_H_
 
+#include <linux/types.h>
+
 #include "xe_bb_types.h"
 
 struct dma_fence;
@@ -14,7 +16,9 @@ struct xe_gt;
 struct xe_exec_queue;
 struct xe_sched_job;
 
-struct xe_bb *xe_bb_new(struct xe_gt *gt, u32 size, bool usm);
+struct xe_bb *__xe_bb_new(struct xe_gt *gt, u32 dwords, bool usm, bool intr);
+#define xe_bb_new(gt, dwords, usm) __xe_bb_new((gt), (dwords), (usm), false)
+
 struct xe_sched_job *xe_bb_create_job(struct xe_exec_queue *q,
 				      struct xe_bb *bb);
 struct xe_sched_job *xe_bb_create_migration_job(struct xe_exec_queue *q,
diff --git a/drivers/gpu/drm/xe/xe_sa.c b/drivers/gpu/drm/xe/xe_sa.c
index 1d42547590067..d31320182e597 100644
--- a/drivers/gpu/drm/xe/xe_sa.c
+++ b/drivers/gpu/drm/xe/xe_sa.c
@@ -80,7 +80,7 @@ struct xe_sa_manager *xe_sa_bo_manager_init(struct xe_tile *tile, u32 size, u32
 }
 
 struct drm_suballoc *xe_sa_bo_new(struct xe_sa_manager *sa_manager,
-				  unsigned int size)
+				  unsigned int size, bool intr)
 {
 	/*
 	 * BB to large, return -ENOBUFS indicating user should split
@@ -89,7 +89,7 @@ struct drm_suballoc *xe_sa_bo_new(struct xe_sa_manager *sa_manager,
 	if (size > sa_manager->base.size)
 		return ERR_PTR(-ENOBUFS);
 
-	return drm_suballoc_new(&sa_manager->base, size, GFP_KERNEL, true, 0);
+	return drm_suballoc_new(&sa_manager->base, size, GFP_KERNEL, intr, 0);
 }
 
 void xe_sa_bo_flush_write(struct drm_suballoc *sa_bo)
diff --git a/drivers/gpu/drm/xe/xe_sa.h b/drivers/gpu/drm/xe/xe_sa.h
index 4e96483057d70..3f71562102707 100644
--- a/drivers/gpu/drm/xe/xe_sa.h
+++ b/drivers/gpu/drm/xe/xe_sa.h
@@ -14,7 +14,7 @@ struct xe_tile;
 struct xe_sa_manager *xe_sa_bo_manager_init(struct xe_tile *tile, u32 size, u32 align);
 
 struct drm_suballoc *xe_sa_bo_new(struct xe_sa_manager *sa_manager,
-				  u32 size);
+				  u32 size, bool intr);
 void xe_sa_bo_flush_write(struct drm_suballoc *sa_bo);
 void xe_sa_bo_free(struct drm_suballoc *sa_bo,
 		   struct dma_fence *fence);
-- 
2.53.0

