Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287070;
	b=yG1SRfuBdKgyI2sWcuMozMISSR5nE1Yjird19Pa9Sm+3jIKda44peYKOa4Myy43KoVS+
	 7vp47J2M1dDpToTHqb+D7Lw9Xj/oz2xXS6r7P0y/2QDiivncxfFQGVKsDW/M6pcd9iNv4
	 qPp0aO2RqX5dQDzHBRJilugwx2FOcKyZ7m6exHpclc/LLl4gP0cFpgPUG47LRD5gHRwOS
	 pOJ++mgvY9GZYDfEhZ+A6O5YQtw6F8KHmV4yIHHP5jqy/0oNvbdeGe3C53+6N0yvgaH5m
	 Nub96dZUXRI8EwFijkpQLjPoKzXCZY+DIiKfaciiWGnPnNOEB+qCHV5kcmLrA+Q6JsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=71HXQfUBdoUaYOkWv0igT/pUx29wV2LP++K3BlYZnDQ=;
	b=bWqcWEAun7t/s0cIZJwHZwhTvLilGWV5mNe+Wxz3P5Ytgs45CDhAkdaEetaNiFnSB1G4
	 4Wxpz1TodD1ISyKD7SgFkI5p4c/iL/NWjj9DfhlzCNgGEeZEtbcIRUosW8GRMpqzc2bLU
	 sWrZV96caS605+yYY22mXnDX1LEZ5h/OXqAbDbEGhLZ701Ln+Q0mJhet80IWBU8wQFAi4
	 uisO/oDGpOe1owJCWo3lDChV/SM0ubtBv/weJkXJbvmT28eSd4sgiCjhM0OmGDLkeGq/c
	 2iIIanJtWgk51gNE7l8DEhKdJmR8AVc6xPFyhtRjZvsyQF3134zB0Qzh8Dg/VnbQ1AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GCY0HihD;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11552606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 22:24:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11552606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GCY0HihD
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc28257948so1273945e9.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:24:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797287068; x=1797891868; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=71HXQfUBdoUaYOkWv0igT/pUx29wV2LP++K3BlYZnDQ=;
        b=GCY0HihDkZEK7XOTxlgDlkMg9jpFdtBd8GKyW+s0AMu/uM432asNlmPWod3zvYyTjS
         C7J6TTJJrih/DmkTyqE/STNTQ+NOpeMe8oXhFyrNGKHCskZQvAu/lDNIwigpkM+cM1Zg
         l9F6NvwG5y7KoxiOLDGt7s8/BkGYJ+ztk2lEKCIpzqJ0WX++i1OE1Fc/Nf1/S1BIq39y
         SM+zpArhdKf8j+cV+Om2KO4KPP15P1TBkuLwiQVvbYVHB56d9TVrzFrNEl+fxCBYEV/g
         P6bCu2lvQC5oFdJE6pYHjozgSF30FqzfrzAmlwvjOh+ZtHURgMRHKFa3JvHLqb01Txfl
         V+wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287068; x=1797891868;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=71HXQfUBdoUaYOkWv0igT/pUx29wV2LP++K3BlYZnDQ=;
        b=HQVIMGG31JqRgpIbJY0CRocaGgK5CUcImwWQA3SVBGlxcw2gpyy7zwclMHSNqxFcz5
         hbHhFv4KvHraRGJgvQImnFrDd0+BPu+Fn/EZqfDSQ/Szw9IbyQmMGieefr2ZmkbVsPam
         BB606ijG7oWKIChOI6216p1Z2dKe5teCOitcoSzOakQZOzxBAU1h2zbmo8Yr7CCFcjrY
         FwFtKVqpB0n1FVgOxDM+zGszZi37Y6oBvVu29E1gh+nJY9GjGNzqOl2RHOv66MOjEfhw
         PXzzQj7eCVGHjI11Xg7owzLpdRLnMDOFYJsIFP0onNiPC222oR8EbArf304egpoKtx2Q
         9pcQ==
X-Forwarded-Encrypted: i=1; AL+hErEcLyh8ir+2cojBE13ELEgYDVQUGmGKbKwMu7h61jgsggZfnVWSRUNQQXriZqORytrYEy1UKxA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hMkR81OoswZlygnoKETo0iJ+UAyIarmqTWF20b5SJv/F65sAt
	qJqstf4mg/+imeV135gwd1i5LODUdjcpVxS9oXwosTVxbmPPM7lmE18b
X-Gm-Gg: AZFdTZd7IhgBFi2D5F0XA+xx5TAqj41+KYrwyyyV5OjW8GsgOnOYbDkhzOiva7F9Ofu
	5F7G2qt7QhVAwpH8ek5AEDydvHYy4XpcX8UrJdYtzrqRmq2IYUXufIi7NGRDHJEAwVD5qZ5NGTr
	3MtlCngsPgB+l+kVq0ErEIvZTJ6tLbcEBnbVnzzJBxhzpnMKy/FzLU32jqAZrvO+QksH8RinejP
	z7Pc8SME2r324P6ctxwOMdpSpgTG+kVPhRH6nwablqGuYt0KOoSjQgMKkeBXVcClbPf9ls1CnkB
	Fsyng2gnkLXjfGU+iJz+RdUbBhXXyQqeyQ4jeXltu1VaKsTRPP3vZ9cgWJI9lvcUGVMSY989u3/
	DScG9iE/zzgrO51/NYeKm0a/Yp/rVKVSgwWniLDlRrMZumU2g+yfM0xcViU8E0VM793Iyn1S2HE
	q8Wb8UhucX/rhQM88pR8aYEwh8BIcZQ3cHPRlX6zJO4w+A1bSR7DBufIG3/ybulCGuATj7hSCBN
	lnKADtpKVjnhb0jN0BdWqMLOD10clxk/6nB1Prf42z7S5+2qXw7hXqUj2aOW73CHM93JbAgeJiV
	V685cQhrCyU1TAnynJka9eCpI6ln4se3a8mpMn8vAqMxBfoLp2BUoQDgv77c8t8tF/5A2mxq2tU
	tg2Fv4A==
X-Received: by 2002:a05:600c:540e:b0:4bc:39f8:eaee with SMTP id 5b1f17b1804b1-4bd8c100c77mr1572195e9.3.1797287068374;
        Mon, 14 Dec 2026 14:24:28 -0800 (PST)
Received: from alienfox ([2a00:f29:260:a91:a2ac:c1db:ffac:4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm38855475e9.15.2026.12.14.14.24.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 14:24:28 -0800 (PST)
From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org,
	Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Mary Guillemard <mary@mary.zone>,
	nouveau@lists.freedesktop.org,
	Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>,
	Ramon Meireles da Silva <ramon.meireles32@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] drm/nouveau/mmu: sparsify bootstrapped BAR2 VMM
Date: Tue, 15 Dec 2026 02:23:17 +0400
Message-ID: <20261214222318.17420-2-mohamedahmedegypt2001@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214222318.17420-1-mohamedahmedegypt2001@gmail.com>
References: <20261214222318.17420-1-mohamedahmedegypt2001@gmail.com>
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

Commit 4ffab70118f removed the overlapping UC- ioremap() on BAR2 page 0
so the BAR2 io_mapping is now write-combining.

WC memory allows speculative CPU reads such as hardware prefetching
across page boundaries, which can now happen during runtime suspend.
Because nvkm_vmm_boot() leaves unmapped BAR2 PTEs invalid and unmapping
restores them to invalid, reads into adjacent unmapped BAR2 pages trigger
fatal BAR2 PRI MMU faults on GSP-RM.

Match OpenRM's virtual BAR2 setup by initializing bootstrapped BAR2 PTEs
as sparse on MMUs supporting NVKM_VMM_PAGE_SPARSE (GM200+) and restoring
unmapped BAR2 PTEs to sparse instead of invalid.

Fixes: 4ffab70118f ("drm/nouveau/bar: take the GSP-RM flush pointer from the BAR2 io_mapping")
Reported-by: Ramon Meireles da Silva <ramon.meireles32@gmail.com>
Closes: https://lore.kernel.org/nouveau/CAN-h+BK7BQqChriPBuq4dwcYq3wiSLLRTTcyuvnLZZT4LjT=Sw@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c b/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c
index 190c082b12c8..ac4625936ec7 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c
@@ -704,6 +704,9 @@ nvkm_vmm_ptes_unmap(struct nvkm_vmm *vmm, const struct nvkm_vmm_page *page,
 {
 	const struct nvkm_vmm_desc_func *func = page->desc->func;
 
+	if (vmm->bootstrapped && (page->type & NVKM_VMM_PAGE_SPARSE))
+		sparse = true;
+
 	mutex_lock(&vmm->mutex.map);
 	nvkm_vmm_iter(vmm, page, addr, size, "unmap", false, pfn,
 		      NULL, NULL, NULL,
@@ -765,6 +768,9 @@ __nvkm_vmm_ptes_unmap_put(struct nvkm_vmm *vmm, const struct nvkm_vmm_page *page
 {
 	const struct nvkm_vmm_desc_func *func = page->desc->func;
 
+	if (vmm->bootstrapped && (page->type & NVKM_VMM_PAGE_SPARSE))
+		sparse = true;
+
 	nvkm_vmm_iter(vmm, page, addr, size, "unmap + unref",
 		      false, pfn, nvkm_vmm_unref_ptes, NULL, NULL,
 		      sparse ? func->sparse : func->invalid ? func->invalid :
@@ -1948,7 +1954,13 @@ nvkm_vmm_boot(struct nvkm_vmm *vmm)
 	while (page[1].shift)
 		page++;
 
-	ret = nvkm_vmm_ptes_get(vmm, page, vmm->start, limit);
+	if (page->type & NVKM_VMM_PAGE_SPARSE) {
+		mutex_lock(&vmm->mutex.ref);
+		ret = nvkm_vmm_ptes_sparse_get(vmm, page, vmm->start, limit);
+		mutex_unlock(&vmm->mutex.ref);
+	} else {
+		ret = nvkm_vmm_ptes_get(vmm, page, vmm->start, limit);
+	}
 	if (ret)
 		return ret;
 
-- 
2.56.1

