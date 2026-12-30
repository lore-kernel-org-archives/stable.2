Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653495;
	b=Zw5dqR0N50BEPvs0NaTURIkCsWimD4S1HMkWEEoS/3H2j1BwCY7WIg5+tvsxUqkWDITz
	 Gl/IsYrX1yVFXwe8Plkd5dZZIEact+WnXI+cHyLlnEq9oxJZ6QUinQeNvnaRQUVf04DaK
	 iFh2JsdppjtVYEIxNaH5EUFLfjFZR2DLC2GeTBRaYBBbxx5ATnFH5L0vAp9sQk7rmpgYM
	 tiYunchYK95QIqcvgwEE+NWyyGBzyQz6PJU3Jb0MqrYDLPxfncVlb1G+NyERfQqXOD3Xj
	 woOGJIeD7Aqo7HH0tTYKHmIyjpa1W/5nhNSXM1npNbPY8BztiscwUi4lQ77y8hWIK5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4c9n+iKlgp9TVNUL68tr3tMNfoBxlNfLnf/rpRn/tDo=;
	b=l5tg21RDOc9iG5elXRkWn1M8A02Pe338DQ6OTFZMO2MfCKJcDp2I/2rXMNzUCBoSf7/P
	 2uSbJzXFj3lQC1lrVFcijC8lj9I9OLu1G/CiBIIwdvsQaMvDYnU64pOSRYBRUgENGqVeF
	 OcBHkIMR4Wz3CnpI+WiYXrLptJPa9cvHWICqrwEbexeuEBFhrCiVAyuzsqhF2WNK30tMY
	 tJjOiVJCVn8OS8cuTV/JCz1ckIoF2hb0m8VWgc7DbW5uKNpeOHap/jAF8xnsVqk9r3hTB
	 drgi/QYo53L9bBos0ZM+5cDBvCOfrSn/FDsLRS2T2yjhIqFCJ1tSTLIHTHgFAM7BwcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iiHUZl/x";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 716D5606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 17:58:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 716D5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iiHUZl/x
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efb90d8790so4769193f8f.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 09:58:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798653494; x=1799258294; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4c9n+iKlgp9TVNUL68tr3tMNfoBxlNfLnf/rpRn/tDo=;
        b=iiHUZl/xBIfhzH+FsOtcTIm8+NtunWGTE/sZtxZ3Q92JA2Iu6y7nPxV2RtPFiaobUE
         QYN0awvAviugbHUHR1f/eOcVuTSf4NAT4VoKm9ZuImC4KDzX21BNl247LX8C8B3EZrlo
         tqx9yLGOeQ7DVOWAByxiQ3Zz2YiHtAIR4U0TSBSujucnhcy20IZ80Wt+AtkXYJ5Kj5OD
         7U1MsXtT039SUxghRVbtySXxJTj9N2LmUrGSZaoM4MYQCnpKcoGFNuZGF5t/eYfbFP+r
         eQjDbVSGCcJEtsQMFZOG3NCG1BzQSe1XYt45E99nZ7vLAd6Mu7FAlt5M7SIS9N0lrc6Q
         yTQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798653494; x=1799258294;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4c9n+iKlgp9TVNUL68tr3tMNfoBxlNfLnf/rpRn/tDo=;
        b=niMVvod7xfDvrUqCQe6Ar/Jb3qGyH1Flm9TiPLJJHIH7nMZbM4t1Q78/694SnhL1UO
         J2LRU8OmlnCe8pCdk4Q+OjBhrhMNSAATOK5EumnW9kzT6jEuyohKBm8Na+RBkp1GjEV+
         xwyouldluvSrrWVKfsAAGSnvXhcMtL/EYv6yv+MYwpOMTMnGsRl/lxAqdeRNyiCrvbLc
         Pup/p0QbGQvZJcHsqA+jWq2BYI3zpbInUzxxhba3N8Tj+tgpQJZEYNEDQiDNxHWcTPow
         pt6ZS87NyoWPwmcja14UKDwgeSdI4EjuXBe7ELVr9T7vBikXSgA42toqY6YRttMkPQ6E
         d9Wg==
X-Forwarded-Encrypted: i=1; AL+hErG8wIjcPItPvRW99myBsQVD6VMG5EmIzTQV3dqhRSN3TXi/5U6KbIakurjFgIwvFkSMKK1p3VM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFF0sNfGvQaUOCg5ohAsAMgFZa1ZGbgG3Jb6MSTQdrEDXB1f7V
	/9npIS+PYYkFjzFc1+jmX4GkJ6hLIaGblBVz37vjvApLW05GaWS6895X
X-Gm-Gg: AZFdTZcIsXiNVmowO+yViHYQKpJt3IlHT71HSmrfcizGAalnvw7IrCjeIwzIkCObsEy
	pwOOFOl4cenimkaWLguEGg4SmyjHYPDtHn4RtrBOfHqs//eQ9rX6HORm4K5dMv5gecRCf1HHYca
	yWlAhjpNrXmdt9UPVm0QiBknP8nnhK8W3nIESyNDOzUAX8OJglGYJf99RjF8vQlQMBCCYJhxikJ
	fzCxCIURTbfRnWvE6QHoUaMhw7UoG9X9Y+pawUuDog4A8R9D5wQlMgo1z3rO+PDXjHyUrJqC6T1
	gBhmIzHtdVVe3uNN0N9Ib10fvTLC4mRgMDGOKnH7JTPWG7nDKmo2Jt0kilQRppqYmOW8cqBpkon
	9QK9SQVPW4uAc5Mbq2Opyg3DmF95A04Lc9dwy1EAgCZNeUGl+b9BcAOLDhdPCleVkITfnVAY10Z
	OILplhZG1EtxVjqOBs9W55XqZtrqjuTnJc8bY+J/I9W9p3enHOhyZb/Gwqux1POSZhEaSCCC6hE
	UZkAdgrF7kZF+nG7Y85uP0ce9HYx5MlLqdxszQYg/qa3WzOXsQOrDUKNG2mCznTNkAflTIviJr/
	58LZwaamGcJj5QOlj3iUD/fveyA580hQm2+tjHUFwfPrEISW42mnbYrx933VihhNqjnvce6xNX4
	RyjwXX05MP8/6iTlATP/EjIbgHQtbdjlQRA==
X-Received: by 2002:a05:600c:c107:b0:4bd:ceae:96c1 with SMTP id 5b1f17b1804b1-4bdcf85bcfamr340277765e9.3.1798653493670;
        Wed, 30 Dec 2026 09:58:13 -0800 (PST)
Received: from sebokgyul (20014C4E32CDF6001DBA4CC705D27875.dsl.pool.telekom.hu. [2001:4c4e:32cd:f600:1dba:4cc7:5d2:7875])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm500428795e9.0.2026.12.30.09.58.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:58:13 -0800 (PST)
From: Gyula Sebok <gyula.sbk@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Philip Yang <Philip.Yang@amd.com>,
	Vitaly Prosyak <vitaly.prosyak@amd.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/3] drm/amdgpu: keep the hmm ranges in the CS parser
Date: Wed, 30 Dec 2026 18:57:36 +0100
Message-ID: <20261230175738.261074-2-gyula.sbk@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230175738.261074-1-gyula.sbk@gmail.com>
References: <20261230175738.261074-1-gyula.sbk@gmail.com>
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

The hmm range of each userptr BO is stored in the bo list. When two
threads submit with the same list they overwrite and free each other's
range, and we end up with a use-after-free or a NULL pointer dereference.

  BUG: KASAN: slab-use-after-free in hmm_vma_walk_pmd
   hmm_range_fault_locked
   amdgpu_hmm_range_get_pages
   amdgpu_ttm_tt_get_user_pages
   amdgpu_cs_ioctl
   drm_ioctl_kernel

  Freed by:
   kfree
   amdgpu_hmm_range_free
   amdgpu_cs_ioctl

Fixes: a300c90f0090 ("drm/amdgpu: Remove the bo list mutex")
Cc: stable@vger.kernel.org
Signed-off-by: Gyula Sebok <gyula.sbk@gmail.com>
---

Notes:
    v3: no changes.
    v2: keep the ranges in the parser instead of bringing back the mutex.
    user_invalidated stays in the bo list here, 2/3 removes it.
    
    Tested together with the other two, the results are in the cover letter.
    I also ran the -EFAULT and -EAGAIN paths with two threads on one bo list.

 drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h |  1 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c      | 83 +++++++++------------
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.h      |  4 +
 3 files changed, 41 insertions(+), 47 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h
index bde912150824..dcb2510742a0 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h
@@ -38,7 +38,6 @@ struct amdgpu_bo_list_entry {
 	struct amdgpu_bo		*bo;
 	struct amdgpu_bo_va		*bo_va;
 	uint32_t			priority;
-	struct amdgpu_hmm_range		*range;
 	bool				user_invalidated;
 };
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
index 71e2b83faa12..cc32f32b31e9 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
@@ -890,7 +890,7 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_parser *p,
 	struct amdgpu_vm *vm = &fpriv->vm;
 	struct amdgpu_bo_list_entry *e;
 	struct drm_gem_object *obj;
-	unsigned int i;
+	unsigned int i, j;
 	int r;
 
 	/* p->bo_list could already be assigned if AMDGPU_CHUNK_ID_BO_HANDLES is present */
@@ -911,27 +911,32 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_parser *p,
 	else
 		list = p->bo_list;
 
+	p->ranges = kvmalloc_objs(*p->ranges,
+				  list->num_entries - list->first_userptr);
+	if (!p->ranges)
+		return -ENOMEM;
+
 	/* Get userptr backing pages. If pages are updated after registered
 	 * in amdgpu_gem_userptr_ioctl(), amdgpu_cs_list_validate() will do
 	 * amdgpu_ttm_backend_bind() to flush and invalidate new pages
 	 */
 	amdgpu_bo_list_for_each_userptr_entry(e, list) {
 		bool userpage_invalidated = false;
+		struct amdgpu_hmm_range *range;
 		struct amdgpu_bo *bo = e->bo;
 
-		e->range = amdgpu_hmm_range_alloc(NULL);
-		if (unlikely(!e->range)) {
-			r = -ENOMEM;
-			goto out_free_user_pages;
-		}
+		range = amdgpu_hmm_range_alloc(NULL);
+		if (unlikely(!range))
+			return -ENOMEM;
+		p->ranges[p->num_ranges++] = range;
 
-		r = amdgpu_ttm_tt_get_user_pages(bo, e->range);
+		r = amdgpu_ttm_tt_get_user_pages(bo, range);
 		if (r)
-			goto out_free_user_pages;
+			return r;
 
 		for (i = 0; i < bo->tbo.ttm->num_pages; i++) {
 			if (bo->tbo.ttm->pages[i] !=
-				hmm_pfn_to_page(e->range->hmm_range.hmm_pfns[i])) {
+			    hmm_pfn_to_page(range->hmm_range.hmm_pfns[i])) {
 				userpage_invalidated = true;
 				break;
 			}
@@ -943,14 +948,14 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_parser *p,
 		r = amdgpu_vm_lock_pd(&fpriv->vm, &p->exec, 1 + p->gang_size);
 		drm_exec_retry_on_contention(&p->exec);
 		if (unlikely(r))
-			goto out_free_user_pages;
+			return r;
 
 		amdgpu_bo_list_for_each_entry(e, list) {
 			r = drm_exec_prepare_obj(&p->exec, &e->bo->tbo.base,
 						 TTM_NUM_MOVE_FENCES + p->gang_size);
 			drm_exec_retry_on_contention(&p->exec);
 			if (unlikely(r))
-				goto out_free_user_pages;
+				return r;
 
 			e->bo_va = amdgpu_vm_bo_find(vm, e->bo);
 		}
@@ -960,18 +965,18 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_parser *p,
 						 TTM_NUM_MOVE_FENCES + p->gang_size);
 			drm_exec_retry_on_contention(&p->exec);
 			if (unlikely(r))
-				goto out_free_user_pages;
+				return r;
 		}
 	}
 
+	j = 0;
 	amdgpu_bo_list_for_each_userptr_entry(e, list) {
+		struct amdgpu_hmm_range *range = p->ranges[j++];
 		struct mm_struct *usermm;
 
 		usermm = amdgpu_ttm_tt_get_usermm(e->bo->tbo.ttm);
-		if (usermm && usermm != current->mm) {
-			r = -EPERM;
-			goto out_free_user_pages;
-		}
+		if (usermm && usermm != current->mm)
+			return -EPERM;
 
 		if (amdgpu_ttm_tt_is_userptr(e->bo->tbo.ttm) &&
 		    e->user_invalidated) {
@@ -980,10 +985,9 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_parser *p,
 			r = ttm_bo_validate(&e->bo->tbo, &e->bo->placement,
 					    &ctx);
 			if (r)
-				goto out_free_user_pages;
+				return r;
 
-			amdgpu_ttm_tt_set_user_pages(e->bo->tbo.ttm,
-						     e->range);
+			amdgpu_ttm_tt_set_user_pages(e->bo->tbo.ttm, range);
 		}
 	}
 
@@ -996,19 +1000,19 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_parser *p,
 			       amdgpu_cs_bo_validate, p);
 	if (r) {
 		drm_err(adev_to_drm(p->adev), "amdgpu_vm_validate() failed.\n");
-		goto out_free_user_pages;
+		return r;
 	}
 
 	drm_exec_for_each_locked_object(&p->exec, obj) {
 		r = amdgpu_cs_bo_validate(p, gem_to_amdgpu_bo(obj));
 		if (unlikely(r))
-			goto out_free_user_pages;
+			return r;
 	}
 
 	if (p->uf_bo) {
 		r = amdgpu_ttm_alloc_gart(&p->uf_bo->tbo);
 		if (unlikely(r))
-			goto out_free_user_pages;
+			return r;
 
 		p->gang_leader->uf_addr += amdgpu_bo_gpu_offset(p->uf_bo);
 	}
@@ -1020,13 +1024,6 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_parser *p,
 		amdgpu_job_set_resources(p->jobs[i], list->gds_obj,
 					 list->gws_obj, list->oa_obj);
 	return 0;
-
-out_free_user_pages:
-	amdgpu_bo_list_for_each_userptr_entry(e, list) {
-		amdgpu_hmm_range_free(e->range);
-		e->range = NULL;
-	}
-	return r;
 }
 
 static void trace_amdgpu_cs_ibs(struct amdgpu_cs_parser *p)
@@ -1313,7 +1310,6 @@ static int amdgpu_cs_submit(struct amdgpu_cs_parser *p,
 	struct amdgpu_fpriv *fpriv = p->filp->driver_priv;
 	struct amdgpu_job *leader = p->gang_leader;
 	struct amdgpu_vm *vm = &fpriv->vm;
-	struct amdgpu_bo_list_entry *e;
 	struct drm_gem_object *gobj;
 	unsigned int i;
 	uint64_t seq;
@@ -1350,11 +1346,8 @@ static int amdgpu_cs_submit(struct amdgpu_cs_parser *p,
 	 * -EAGAIN, drmIoctl in libdrm will restart the amdgpu_cs_ioctl.
 	 */
 	r = 0;
-	amdgpu_bo_list_for_each_userptr_entry(e, p->bo_list) {
-		r |= !amdgpu_hmm_range_valid(e->range);
-		amdgpu_hmm_range_free(e->range);
-		e->range = NULL;
-	}
+	for (i = 0; i < p->num_ranges; ++i)
+		r |= !amdgpu_hmm_range_valid(p->ranges[i]);
 
 	if (r || !list_empty(&vm->individual.needs_update)) {
 		r = -EAGAIN;
@@ -1428,6 +1421,11 @@ static void amdgpu_cs_parser_fini(struct amdgpu_cs_parser *parser)
 
 	if (parser->ctx)
 		amdgpu_ctx_put(parser->ctx);
+
+	for (i = 0; i < parser->num_ranges; ++i)
+		amdgpu_hmm_range_free(parser->ranges[i]);
+	kvfree(parser->ranges);
+
 	if (parser->bo_list) {
 		if (adev->debug_vm) {
 			/* Invalidate all BOs to test for userspace bugs */
@@ -1457,7 +1455,6 @@ static void amdgpu_cs_parser_fini(struct amdgpu_cs_parser *parser)
 int amdgpu_cs_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
 {
 	struct amdgpu_device *adev = drm_to_adev(dev);
-	struct amdgpu_bo_list_entry *e;
 	struct amdgpu_cs_parser parser;
 	int r;
 
@@ -1498,31 +1495,25 @@ int amdgpu_cs_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
 
 	r = amdgpu_cs_patch_jobs(&parser);
 	if (r)
-		goto error_free_user_pages;
+		goto error_fini;
 
 	r = amdgpu_cs_vm_handling(&parser);
 	if (r)
-		goto error_free_user_pages;
+		goto error_fini;
 
 	r = amdgpu_cs_sync_rings(&parser);
 	if (r)
-		goto error_free_user_pages;
+		goto error_fini;
 
 	trace_amdgpu_cs_ibs(&parser);
 
 	r = amdgpu_cs_submit(&parser, data);
 	if (r)
-		goto error_free_user_pages;
+		goto error_fini;
 
 	amdgpu_cs_parser_fini(&parser);
 	return 0;
 
-error_free_user_pages:
-	/* amdgpu_cs_submit() only drops the ranges once it got that far. */
-	amdgpu_bo_list_for_each_userptr_entry(e, parser.bo_list) {
-		amdgpu_hmm_range_free(e->range);
-		e->range = NULL;
-	}
 error_fini:
 	amdgpu_cs_parser_fini(&parser);
 	return r;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.h
index 39c33ad100cb..973552564006 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.h
@@ -33,6 +33,7 @@
 #define AMDGPU_CS_GANG_SIZE	4
 
 struct amdgpu_bo_va_mapping;
+struct amdgpu_hmm_range;
 
 struct amdgpu_cs_chunk {
 	uint32_t		chunk_id;
@@ -65,6 +66,9 @@ struct amdgpu_cs_parser {
 	/* buffer objects */
 	struct drm_exec			exec;
 	struct amdgpu_bo_list		*bo_list;
+	/* one for each userptr BO in bo_list, in the same order */
+	struct amdgpu_hmm_range		**ranges;
+	unsigned int			num_ranges;
 	struct amdgpu_mn		*mn;
 	struct dma_fence		*fence;
 	uint64_t			bytes_moved_threshold;
-- 
2.56.1

