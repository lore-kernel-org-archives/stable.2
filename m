Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375877;
	b=cejAfghuIQamxGrtFLbMZRotBDeGdERqcm2aCILOonqixli+SY5IGgLUwDIIzV8TSsqy
	 GMAjeXw1zuxRJNwmmRxK67vb6FRYLcfQCt3Q/XAuyNVBNqFyUPCWNukbbCDBzilyydjb9
	 6ty52efw36D5wgoID5kmERpcPpqsjcFQpDra6p+HVoxKIxD3uAcFvJ6kw3khSFEngYf0x
	 8jc+VJ+3RiFwyjKYz69fNMMs6YAUOrePSMrC6G7kmuk4ue+ZzQ77O5TDNhiZYSrk931PB
	 xWioRUkyTivX1szGU1W3W4yxuRGIbfIC5lBzAbhv+clVp8Hl44zJULOb6ALrUDGerPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375877;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7wMuRPD9RLkX/Tl5Poiw695n7OTg5RJFF5UjSMnPa1I=;
	b=nVfb+JXvSJB83CeuGMEZB3bZ64Hq/2R9vnql71bPO1UAYNKn1vM/SvJry/0aSRfX+N5E
	 6NKRgxABAP0t1p3JcUgFcBaSrxA3nGI+sjPHg3ehU1XBF3XU8qj7fOGqW/jHe5ZqVF9xX
	 jLA2Kt9LzY1Ki+IqjiHtwfKqoAqbFHRCutqlQfl+TFa7P3dLc8qU9/35ETGM7TmJMTAUF
	 u4kZF0nQ3LspPu+QP4LxzwVv6Dhgd4YigX8UOb1RgonLeWp04K+ZxDIV8HzSjUQ217npD
	 UQy2BqPtpgDdOjoG6aOgIP/E77sQ0lp20iG5Z9lsLqivnL6+EpDKZL/4PvJdneasHrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGU5F7rv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6129C606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGU5F7rv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4EBD1F00936;
	Tue, 15 Dec 2026 23:04:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797375877;
	bh=7wMuRPD9RLkX/Tl5Poiw695n7OTg5RJFF5UjSMnPa1I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KGU5F7rvyT6bjnaoGTPbzJ56cq4wla9OHYEMftISK7JIdLVb5DX/yfLLbebdPZgKP
	 0iHvuldxxS+EVjB4lin4YjfB3XqZ9E2lCV6H9hPPrtxUY4LpK5X/lTwGUCL14VH325
	 rFSHCYzxPQcG2d86MGkciC/K7wTxosknJIZLpHJa/JtxS7cmNxzfQkb8/8TrDdM0fW
	 ENnyHXOBnGMw5N1XKV8HtyMI5QW3W7h87FjaciF3sBI8nrDQ7koQfDylYlloSfOIC0
	 /Ibcf1lcbWlPkv6ZmwsR4U/n6Qick0mPKWC0VcxOuKc4QaflpHPtYNi2KEmyxwaCsN
	 UO9Uo9SnyIsGw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Kevin Wang <kevin.wang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] drm/amdgpu: preserve userqueue WPTR BO relative offset
Date: Tue, 15 Dec 2026 18:04:35 -0500
Message-ID: <20261215230336.3984049-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121533-puma-baggie-105f@gregkh>
References: <2026121533-puma-baggie-105f@gregkh>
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

From: Kevin Wang <kevin.wang@amd.com>

[ Upstream commit e78ada799a1bb8b459054c0337e874cfcae80318 ]

The WPTR producer word may live at a non-zero offset inside its backing BO,
e.g. when the user shares the BO with RPTR or the queue buffers.
MES polled the start of the BO instead of the actual producer word,
so pending work incorrectly appeared idle.

Track the offset of the producer word in the queue and apply it
when computing the WPTR GPU address at mapping and restore time.

Fixes: 5fb2f7fc21a3 ("drm/amdgpu: map wptr BO into GART")
Signed-off-by: Kevin Wang <kevin.wang@amd.com>
Reviewed-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 1e3f8ba397302173d1642805b2da535fe0717856)
Cc: stable@vger.kernel.org
[ sashal: Adapted the WPTR mapping lookup to use GPU page units. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h  | 2 ++
 drivers/gpu/drm/amd/amdgpu/mes_userqueue.c | 8 +++++---
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
index d78532f9d507b..c21bed8daa83b 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
@@ -65,6 +65,8 @@ struct amdgpu_usermode_queue {
 	struct amdgpu_userq_obj	db_obj;
 	struct amdgpu_userq_obj fw_obj;
 	struct amdgpu_userq_obj wptr_obj;
+	/* Byte offset of the producer word in the retained WPTR BO. */
+	u64 wptr_offset;
 	struct xarray		fence_drv_xa;
 	struct amdgpu_userq_fence_driver *fence_drv;
 	struct dma_fence	*last_fence;
diff --git a/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c b/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c
index 15bcbe9118e5f..2f82a8de30e5c 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c
@@ -51,7 +51,7 @@ mes_userq_create_wptr_mapping(struct amdgpu_userq_mgr *uq_mgr,
 		if (unlikely(ret))
 			goto fail_lock;
 
-		wptr_mapping = amdgpu_vm_bo_lookup_mapping(vm, wptr >> PAGE_SHIFT);
+		wptr_mapping = amdgpu_vm_bo_lookup_mapping(vm, wptr >> AMDGPU_GPU_PAGE_SHIFT);
 		if (!wptr_mapping) {
 			ret = -EINVAL;
 			goto fail_lock;
@@ -65,10 +65,12 @@ mes_userq_create_wptr_mapping(struct amdgpu_userq_mgr *uq_mgr,
 	}
 
 	wptr_obj->obj = amdgpu_bo_ref(wptr_mapping->bo_va->base.bo);
-	if (wptr_obj->obj->tbo.base.size > PAGE_SIZE) {
+	if (wptr_obj->obj->tbo.base.size > PAGE_SIZE || !IS_ALIGNED(wptr, sizeof(u64))) {
 		ret = -EINVAL;
 		goto fail_map;
 	}
+	queue->wptr_offset = wptr - (wptr_mapping->start << AMDGPU_GPU_PAGE_SHIFT);
+	queue->wptr_offset += wptr_mapping->offset;
 
 	ret = amdgpu_ttm_alloc_gart(&wptr_obj->obj->tbo);
 	if (ret) {
@@ -76,7 +78,7 @@ mes_userq_create_wptr_mapping(struct amdgpu_userq_mgr *uq_mgr,
 		goto fail_map;
 	}
 
-	queue->wptr_obj.gpu_addr = amdgpu_bo_gpu_offset_no_check(wptr_obj->obj);
+	wptr_obj->gpu_addr = amdgpu_bo_gpu_offset_no_check(wptr_obj->obj) + queue->wptr_offset;
 
 	drm_exec_fini(&exec);
 	return 0;
-- 
2.53.0

