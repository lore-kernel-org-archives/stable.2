Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798707553;
	b=H+Lh6YJZaKy7uT5qkShW3YTKTGOg5JXzjjnydVU2HtOUd102QmqIUZH9KJhy8fcQ6EO6
	 ZLKyyn5DDuh0pJCLUV7TiWwqHFnZSrG3sd68Tj4fvKV1P5ytyl+ljfAnF4Z2LE3XDA4Qe
	 uddcri811w38jbQox213xUez3O+7Y0GbPlH00NCKB9/M29kWq0o7MSOu9HzdfRfALxnib
	 BZBmbfdCUWeAP3S1dzqnEs/gxJIUnIGY1izr0duzOOgNcapMTKhde/pG33oDgkbDwBbLR
	 XVRPiV1Yu6FWc8deWahq/9WP8JanjL/VIdrVUUvwhwz1s7wCSwgldXcCMlA/PefFZXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798707553;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=NOULqic9ul9fGZjAUbrjh2PNiXCPJBpA8oWgPzBmkuE=;
	b=x/IPAx+MKXusTFSD5fvBnG5mJoYVkzuQoNw4bmGII+VomFWtOWF2ivldYK7jzte6eL/B
	 joNiqxQyIedSpvKKrojScLsb3NoWrFgFVjAv73FuncMIKx0AizVaZFSPU+qAjwCyJnI8i
	 r02IkiHuYAmWDDhQhSZh0L9+HL9SfuJZCtnJwVXYWl8eXowykChSVuniuEcF9w6ML8H49
	 lkeNgPae5Wco808cgXsnfRIDpWhcPXKjRiUvO3qs/PbE0TQtxfgFalaRguUTWk2jYZ6Xf
	 kWXPvjANiUVvw4NpoFplBYOza9352oFr+cOpHwkcocNJdaoP1LlZOucbn+Rwpx+KpiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ev5DzRYT;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B036606A31F;
	Thu, 31 Dec 2026 08:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B036606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ev5DzRYT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=NO
	ULqic9ul9fGZjAUbrjh2PNiXCPJBpA8oWgPzBmkuE=; b=Ev5DzRYTFiJWj9PhUf
	jeCWzr30MBCu3hVVSEKmBRSE6Ac9+DvSZE9zfR/ftAdPt1SZfGFD+H+ydkP2LGgY
	Jjs8U1ejjY23/PPfWkMrjMfHhlZeZcRrxk+GOazy+2Ol1E26TGM+P7b5ICFaHi5u
	cvpxY1W9oauzoBnceG+7ayH5I=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDX3yRAGTZrnD0OSg--.24693S2;
	Thu, 31 Dec 2026 16:58:41 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Felix Kuehling <Felix.Kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] drm/amdkfd: fix race freeing process_info on VM destroy
Date: Thu, 31 Dec 2026 16:58:40 +0800
Message-ID: <20261231085840.2924636-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wDX3yRAGTZrnD0OSg--.24693S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZFy8Kw45Kw4fCF18ZF45Awb_yoWrCFyDpF
	sa9ryUJr4ruF40kr9rAay8ZFWSy3WxWa1fGr9FgryS9w13AryFq3sxJryj9343ArZakay2
	qrsrX3yUAFsFvrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jjApnUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QG+D2s2GUFQJQAA3t

amdgpu_amdkfd_gpuvm_destroy_cb() decrements process_info->n_vms under
process_info->lock, unlocks, and re-reads n_vms without the lock.

On multi-GPU systems, two compute VMs sharing one amdkfd_process_info
can be destroyed concurrently (from amdgpu_vm_fini() on separate render
fds, or against kfd_process_device_init_vm() error cleanup). Both
threads can drop n_vms to 0, unlock, and observe n_vms == 0, freeing
process_info and its eviction fence, pid, and mutexes twice (or reading
n_vms after free).

Even capturing (--n_vms == 0) in a local bool under process_info->lock
is not enough. Once the first thread clears lock->owner inside
__mutex_unlock_slowpath(), the second thread can acquire and release
the lock, call mutex_destroy(), and free process_info while the first
thread still touches lock->wait_lock.

Convert process_info->n_vms to refcount_t. Initialize or increment it
in init_kfd_vm() and call refcount_dec_and_test() after mutex_unlock()
returns so process_info stays alive until every unlocker finishes.

This bug started in amdgpu_amdkfd_gpuvm_destroy_process_vm() and was
moved into amdgpu_amdkfd_gpuvm_destroy_cb() by commit ede0dd86f45a
("drm/amdgpu: Add kfd2kgd interface to acquire an existing VM").

Found by LLM-assisted static analysis.
Compile-tested on x86_64; not tested on real hardware.

Fixes: a46a2cd103a8 ("drm/amdgpu: Add GPUVM memory management functions for KFD")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v1 -> v2:
- Convert process_info->n_vms to refcount_t and drop the reference after
  mutex_unlock() returns, fixing the __mutex_unlock_slowpath() UAF
  flagged by Sashiko AI review.
- v1: https://lore.kernel.org/r/20261230065329.2567307-1-zihengw03@163.com

 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h       | 5 +++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c | 8 +++++---
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
index 9890b64362e7..17cf8e4240b2 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
@@ -32,6 +32,7 @@
 #include <linux/workqueue.h>
 #include <linux/mmu_notifier.h>
 #include <linux/memremap.h>
+#include <linux/refcount.h>
 #include <kgd_kfd_interface.h>
 #include <drm/drm_client.h>
 #include "amdgpu_sync.h"
@@ -152,8 +153,8 @@ struct amdkfd_process_info {
 	/* Lock to protect kfd_bo_list */
 	struct mutex lock;
 
-	/* Number of VMs */
-	unsigned int n_vms;
+	/* Reference count of attached VMs */
+	refcount_t n_vms;
 	/* Eviction Fence */
 	struct amdgpu_amdkfd_fence *eviction_fence;
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
index 694ef0722ae6..dbd7d7a62eee 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
@@ -1495,7 +1495,10 @@ static int init_kfd_vm(struct amdgpu_vm *vm, void **process_info,
 	mutex_lock(&vm->process_info->lock);
 	list_add_tail(&vm->vm_list_node,
 			&(vm->process_info->vm_list_head));
-	vm->process_info->n_vms++;
+	if (info)
+		refcount_set(&info->n_vms, 1);
+	else
+		refcount_inc(&vm->process_info->n_vms);
 	if (ef)
 		*ef = dma_fence_get(&vm->process_info->eviction_fence->base);
 	mutex_unlock(&vm->process_info->lock);
@@ -1625,14 +1628,13 @@ void amdgpu_amdkfd_gpuvm_destroy_cb(struct amdgpu_device *adev,
 
 	/* Update process info */
 	mutex_lock(&process_info->lock);
-	process_info->n_vms--;
 	list_del(&vm->vm_list_node);
 	mutex_unlock(&process_info->lock);
 
 	vm->process_info = NULL;
 
 	/* Release per-process resources when last compute VM is destroyed */
-	if (!process_info->n_vms) {
+	if (refcount_dec_and_test(&process_info->n_vms)) {
 		WARN_ON(!list_empty(&process_info->kfd_bo_list));
 		WARN_ON(!list_empty(&process_info->userptr_valid_list));
 		WARN_ON(!list_empty(&process_info->userptr_inval_list));

base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
-- 
2.43.0

