Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644498;
	b=av7WlsvmJzTbnPGlM9HhDFrGw0uUE82bjiSzW43u4fx7fDHk3KGiM1Zm0agCH4xpLmCv
	 AKbNXypafeNmzLDFGi5pMjaFaNBBK4h2DM345Y9MC5OIoSpRsCK06Oc6UxQAuXvUY8lTB
	 zj2z13rK11g4NclvJCBQBb9ZQ0J93S5mPXQhekyvC9YvdPBXYkvG1UnhMlKbX/Q4nLK4q
	 lakk19SUYuGZmwlxCbL7f9XLHhLKSvejpwOmicktqcUQfvZeM0uYB85Yhx+kpUo82lw2R
	 dEjs+ReN1W1CUy0C8zjzE4Y2RWPBkjqnJqmgItOF/0orLyb0qNIYTKPOyUfC4swtFuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4CLrampIeJAHTAxApvjzit4Q/u/YmOW+AidJ3yja37s=;
	b=bOWiiBKesDAJzn+oD3W02YQgBgoAkUWRGGvUCccRn4B0ZFxbVXTf61NmDy2xDrmy8O1l
	 4u+D0nLJ50QSYfvBF+Js8Sqp/I+o594+kBpQa3B47U5ngfgEBas9mKrBWGL3K8t8WIn6v
	 lJMuPDNLdNrPFmGAbEiWv9S+9nJvYExhVRfbFAZPOkSSORjbod6/6IGvIpJ9zSJ4BDd4p
	 bTCk+md1inPY+/DVuuq2qckEBiODBzUHw7w+Rqus68aChx9eKISxkd84xCIkHx9L8MeDf
	 AFQi0Jj+USrI0Ovh5fUcY3Vytopb804szhzp34KF+lYKGZCmz5wkflHBF/wbTMUkamQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vopQDF99;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D92606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 15:28:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42D92606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vopQDF99
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso6514178f8f.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 07:28:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798644496; x=1799249296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4CLrampIeJAHTAxApvjzit4Q/u/YmOW+AidJ3yja37s=;
        b=vopQDF99RzmUEQoEyZO21ffVgN+rpa8fgEtofpUUmRDeZCC5rHyGwC+ytAWJO9BfyT
         u/YH6iLlAH/BgUyyjDxUCdscwkjUtGIoZgTUX9HE34c1jPGMHo1ZWMDxSsILvHYoZ27I
         kEL51u6rAKiCTv92On0Nd4ORMKU1iGlNMKlbaAOLceAbluG1h/EU8gk9ClW1zeUILfXG
         GszV6R6TMu2vhtwXuvHVEeja20e0JZBNcSH1wH9fb1CIyr/mzdFFcaGuU5RXEgu8luzi
         xM2+7N24uLzRR+186pUm274YBLGSt2rvpkKsktNlCEcVDuishlm74B1EFtgBfntiYh+x
         kw1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798644496; x=1799249296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4CLrampIeJAHTAxApvjzit4Q/u/YmOW+AidJ3yja37s=;
        b=heBw/qvn5Jh7z+dzbZlLRX5TORxGbK7Fr4zZxdsrJPN2FyASpZwVlZOD6YCBiBQ1u2
         TvzNHQDoiyteFzD1x3yMyzdJmtYbPJJjm85hOe+h4rBKLKXcrF9/vG1uI6h2KPNW415F
         ddqrDlDPg3eh//4uyLk1sC3VSVn6FK1F0v4Hd5o6M+Q6kXUgJ2uj8xcbBZ8mWiNk2GWf
         Q0ScDvbP4hS6v0yn1QTMx+LR/pz7wWguq5O1g1eZv5/kDEWPjHzN/CbqnHdNEP+0jHt9
         kiCg+AvVIt/xJ+l4DPekZoAkulmFa7lo7BvvlW5HhHFgn9qKRfvJ+ZQtenlMccTWXts4
         lhZQ==
X-Forwarded-Encrypted: i=1; AL+hErG9tM5sNSbrAtc1LN+qat+WuomIVx9ywiuwnTewxOG9kKzVlgTDnGYBm0zRXNbMedayDobY1ss=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfL66+An1sjdlpudMdjY6x8u3duVZVB+2rueA79zmyIdzVKz1f
	Sif/51G3BWncJn3c6fhPwuOPoLgsBMmvKVW2cGwaDSgG2P+YKHpPPfJg
X-Gm-Gg: AZFdTZfXgP/OYEG0+9afEVIzELtG/WMzHDCda/zzewsElxaLjLMAbMX2z/9cD2iGsmb
	B6HhMDCWRZmn2Tu9Ir3fpXgYeZVLRIQaL0mUS9rTB8BIrM8ghzYay0xT0sqMGfIgoeQqYcze9yT
	4uCHeZsMo4a6d8W665/IIjd7koAZQE9vi3xVyVr5Oia3OwDSfLCimZSM698jNIJcm2AL01ylkfp
	k28TYAZu2gXjCFCIEaw7O2doxr59UoiQdMlnr57DYR66zOVffIB6sBLDTntk4V1bRNeSMCxd9DK
	rCKnFTttct9UAMDl6GRF+WktPcSQTgVUk0Cdpt86nQh9BUwdmIpPZ5JpqnWnNJH3kzFx30keZCi
	91a0rTTF+PA+F5j8fIdEOBM1yAF2TzrzK6843YjrD/aFyw0iTMk0C7A/hTZ/cvRp0n1aThD27a2
	xT6dlKTeeiEddFQvpSSUzpmBoDOBn3BcY/LZxA20oimzGddXU0CkibWWn6aF0jSDXtEouDicN13
	uimt0RALO7b474bQFTBDyhGGnRxmtbuTszA6fV73VxakiuYj3sV9/Xoik1SY4LL/fM6mE7bkru1
	gQ98eqL1eKb8vsRgsK7C4HhtqNw9VRCkcRiZT7lqx44n7OMP2rG3BH5Ko1IRVBtrCaRfpY8Xzxb
	eODC0dNT41M2vak1Yp9/C6FuvGLVnGFvau+xVzqxTQYz9nMeHm8wVPXim
X-Received: by 2002:a05:6000:2886:b0:4f1:515c:6e8b with SMTP id ffacd0b85a97d-4f1515c7304mr29437527f8f.41.1798644496221;
        Wed, 30 Dec 2026 07:28:16 -0800 (PST)
Received: from sebokgyul (20014C4E32CDF6001DBA4CC705D27875.dsl.pool.telekom.hu. [2001:4c4e:32cd:f600:1dba:4cc7:5d2:7875])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f15dfa20e7sm31192220f8f.4.2026.12.30.07.28.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:28:15 -0800 (PST)
From: Gyula Sebok <gyula.sbk@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] drm/amdgpu: keep the hmm ranges in the CS parser
Date: Wed, 30 Dec 2026 16:27:53 +0100
Message-ID: <20261230152754.8294-2-gyula.sbk@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230152754.8294-1-gyula.sbk@gmail.com>
References: <20261230152754.8294-1-gyula.sbk@gmail.com>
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
    v2: keep the ranges in the parser instead of bringing back the mutex.
    user_invalidated stays in the bo list here, 2/2 removes it.
    
    Tested together with 2/2, the results are in the cover letter. I also ran
    the -EFAULT and -EAGAIN paths with two threads on one bo list.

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

