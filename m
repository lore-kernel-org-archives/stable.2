Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354032;
	b=ZRfJdBY5FkbgOOeG1grJRXyWNtiTAs/OftbNTuzKGREqy2ZCVdedUYxWDGN1vjHKwMPz
	 LDTak3EettjNiGAgHT/8U7uvopFlvz9djhDcgQ2sM97DoZEjMNEEk5IzZg270u+QxhZu1
	 fY576h//gBIMGecRmxN6l60S5Koc2hC9f1zHqKmr95kJM6872Chdm68R+ADZHj5ypOCkn
	 udY0HBqDnss94N7UynoZNpLuTrA3YwAd+WVkDxU/ztSwJa9xVafMGYgQ6Snudk33j4AaL
	 ZyGFeoGS100gvH6j6f2aNYmBmYWSAK9hHKbsXOU01/KhdTrDe8mwwCCftsELMziIMaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354032;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KNuHHZJWq7QbHA0CdNT4FYXcrhxDSWe8WjZeBaOJ2EQ=;
	b=KlMyzzAtaksNQg5WSaRsK864SIWFxbBI9iQd341Jv3tQy2oMPVpKcx+6eU7NOI0xaAS+
	 bQmDhjMLNo0gMviiJ+9hn+ZzTrVpCslth9xu1QqNjBgbQqRsKD9z5AMU+vtGlOkdC1PnT
	 Rir1H37LCdNNCPkXaQiWJYvQWiQb2hQbDItV6vrYvQGyloSF2CgcBSpMwgrDPwN9VbKXW
	 jiS217ZUgJxDGNdrUIZ51EJ5cPVzWKIPxw4SEBWiQrfvFLQ8TPHquaZm5YKFVIKnygHQ7
	 XdO31DCm7jDWJ5spTOIuu8Ohmdj60/9ABdtFNVvVYhZbCvTkm2tmT16+VJnWRbcZN5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BJGQ9j03;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE54606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 03:13:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BJGQ9j03
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 649391F00931;
	Fri,  4 Dec 2026 03:13:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796354032;
	bh=KNuHHZJWq7QbHA0CdNT4FYXcrhxDSWe8WjZeBaOJ2EQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BJGQ9j039ELIDDuwZCMR39b/+AecGgqEygci+bUWSWcDJgfXdCO9RCT2B7kTNuhkd
	 NyqE+goP0k62RN4kn+cLBCpti1V8cZfbZy8G7F0RYc9/QjGmamt7jlam4CYV7Z+irG
	 szKoS82EwqnDUE+L9nwxO8zc+EyKK/X9Vmp7Q84PqdDItqyYpsm+ESlnoFa16+iUMc
	 iPnYJ5gqqUFGN2pdTe6rw4wPePGgLSVIphgQjdENRbxNPwfffM6qgmRHSlZgF4s5uJ
	 0yiuIHNY5rRR8LBZGgVkZBwTX9wiCaSJXa4a8vuzFgN63d6JdYdiXcyikhSn5ttrHD
	 3Itl+qHakjmhQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Chen, Junjia" <junjia.chen@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Dave Airlie <airlied@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] drm/xe: Unwrap sync fences before adding them as job dependencies
Date: Thu,  3 Dec 2026 22:13:50 -0500
Message-ID: <20261204031247.2310532-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120232-quartet-sandlot-73e6@gregkh>
References: <2026120232-quartet-sandlot-73e6@gregkh>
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

From: "Chen, Junjia" <junjia.chen@intel.com>

[ Upstream commit e2cdad51ec53dd0f48e7f767cc1390dec69d54d4 ]

A timeline syncobj point is a dma_fence_chain node that carries its own
fence context, separate from the contexts of the fences it wraps.
xe_sync_entry_add_deps() passed that container straight to
drm_sched_job_add_dependency().

drm_sched_entity_add_dependency_cb() only drops a dependency when the
fence context is one of the entity's own (fence_context or
fence_context + 1). A chain node never matches, so a wait on a point
whose inner fence is the finished fence of an earlier job on the same
exec queue is treated like a cross-queue dependency: the job is held
until the previous job has completed on the GPU. Every job queued
behind it waits too, and the ring drains before the next batch of jobs
is released.

Unwrap the fence with dma_fence_unwrap_for_each() and add each
unsignaled underlying fence as a dependency, so drm_sched sees the real
fence contexts and ignores same-entity fences. Dependencies on other
exec queues still wait for completion. drm_sched_job_add_dependency()
keeps only the latest fence per context, so the dependency array does
not grow with the length of the chain.

Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Cc: stable@vger.kernel.org
Signed-off-by: Chen, Junjia <junjia.chen@intel.com>
Reviewed-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Link: https://lore.kernel.org/intel-xe/20261028161358.1917359-1-junjia.chen@intel.com/
(cherry picked from commit 3b8860fe2581a8db796150728687ba1c6b78ddab)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Dave Airlie <airlied@redhat.com>
[ sashal: Adjusted include-list context: the file lacks the error-injection.h include and the next function has no kernel-doc comment, while the changed function body matches upstream. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_sync.c | 33 +++++++++++++++++++++++++++++----
 1 file changed, 29 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_sync.c b/drivers/gpu/drm/xe/xe_sync.c
index 90944218a5906..a0ba07a7bb187 100644
--- a/drivers/gpu/drm/xe/xe_sync.c
+++ b/drivers/gpu/drm/xe/xe_sync.c
@@ -6,6 +6,7 @@
 #include "xe_sync.h"
 
 #include <linux/dma-fence-array.h>
+#include <linux/dma-fence-unwrap.h>
 #include <linux/kthread.h>
 #include <linux/sched/mm.h>
 #include <linux/uaccess.h>
@@ -233,11 +234,35 @@ ALLOW_ERROR_INJECTION(xe_sync_entry_parse, ERRNO);
 
 int xe_sync_entry_add_deps(struct xe_sync_entry *sync, struct xe_sched_job *job)
 {
-	if (sync->fence)
-		return  drm_sched_job_add_dependency(&job->drm,
-						     dma_fence_get(sync->fence));
+	struct dma_fence_unwrap iter;
+	struct dma_fence *fence;
+	int err = 0;
 
-	return 0;
+	if (!sync->fence)
+		return 0;
+
+	/*
+	 * Unwrap fence containers (e.g. dma_fence_chain from a timeline
+	 * syncobj) so the scheduler sees the underlying fences. That lets it
+	 * drop dependencies on jobs from the same entity and only wait for
+	 * jobs on the same scheduler to be scheduled, rather than waiting for
+	 * the container, which forces a full GPU completion wait and drains
+	 * the queue.
+	 */
+	dma_fence_unwrap_for_each(fence, &iter, sync->fence) {
+		/*
+		 * There is no dma_fence_unwrap_stop() helper to drop the
+		 * reference the iterator holds, so keep iterating without
+		 * doing anything once an error has occurred.
+		 */
+		if (err || dma_fence_is_signaled(fence))
+			continue;
+
+		err = drm_sched_job_add_dependency(&job->drm,
+						   dma_fence_get(fence));
+	}
+
+	return err;
 }
 
 void xe_sync_entry_signal(struct xe_sync_entry *sync, struct dma_fence *fence)
-- 
2.53.0

