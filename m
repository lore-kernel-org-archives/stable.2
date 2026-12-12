Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081552;
	b=dr4zi+zt655dMZec9qLHs32YLpHbNmqGF+azcJ/ilBqe6ec6C7QEAWwvYo5/o8Uf3Ewn
	 miDvGd0hno3blXKd1hFTp00xzIdQtiSDxRATlCYJrtX8w0ZPC6iEevlOFYjrjlrsJp+NZ
	 iUPP0qlh6iMbQKncB+8z0uftvIOFBP6izyOh6+lK1Nf8qhGmbsjCHkCvWQJUvkbudpys6
	 unV5GthYI9RSeR4GSwz/pWF/cz05iz2B8LsQ8M24J2dL8hnuyuAkWaeNeIEWO7dZnAG8B
	 A2xzjrJhjhBgMtfa+ZsRBWLv/WsR/H8LYrdIVojfJKdCTDrpC2QQH6NC/MjhAbcBK6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=ZjPvYXXhxeDbVsf5Du5on57QGGkyiBy7gTbaWR5kXzo=;
	b=tbDdQnAEMKupbriVA2LddwPqMDW+kMo62/T0h6UtGDrO3MroPbriUETr+wSYQ+t6lMDr
	 e5HNQSrg61JAZmvR0HtrmbLlMWq+6HxA9Zq19tvB8ZvU6G/pqKU+NVlZIHQaUezLr6yn6
	 a8TonOGBTT4yYMf7Eze7zQdaJLYs1+jnJH9A5AF1NhozsL6Igzf28G4XVm5Ma9d+Vg2Km
	 JBuC7IoO1X8HHaqkAOiVmM9kcZ7GInLPlpcsLdovijcQSSCVAfDmLYoxxBnY2WMfCY9dW
	 9Edj73PSRzf/Lv+2LS8O/eEBXMJZxQHqT/uk3BqEPjzAcrxvXdrTpwSKg6WsLrtIPFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0zLUs/+j";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A86EC606A31D
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 13:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A86EC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0zLUs/+j
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3866a784546so2410907eec.0
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 05:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797081551; x=1797686351; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZjPvYXXhxeDbVsf5Du5on57QGGkyiBy7gTbaWR5kXzo=;
        b=0zLUs/+jY/7jW8uQUs1OwZNocI9GOKuBgHeFXH012ZtZFtKwLYVu4ZYhcFVx2mbcp7
         wAIGyrxzbQVReZOT7bGF92qak22Ql+kyaCalVNtzVym8XRzgdCAsj37k+uKMx81eeBUU
         6a7LhzJD5u8Nbr/je26xaq48ce5CKxQsbhDixGP8Vpuv/BKwy03XhOONAoyjiDL+K1ZU
         vtzVqGzC8saiYkwTVgfAYqJw6cfpbuGY78sjn1RFlc6E/bwvn/RhiBiUmJzvmMnD+VsM
         UF59iPBaXC9R48YawWOLiKih1AKBs3AXqyqzmG6A2Qh3snsg13kJC7uYYF6doYxDpXIh
         igeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797081551; x=1797686351;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZjPvYXXhxeDbVsf5Du5on57QGGkyiBy7gTbaWR5kXzo=;
        b=XqNT5IAnXOlw61zGkV0X7CHnqUD2xCwlNPS11MDScvAxmw6I5/rdzWiachkSJexb9J
         VxV8iDKZdv+aml+C3gSDKaati+miORqkeXpVdD3+llxJRfMJ4voWBsGgFTD6mxQ/HiK3
         LuKarDj8u0403cDK64Bpe2mdoOz9cSMEc+lwxnXHuJe0AuyGGB42zKqsOilV1TB4PHs0
         a1hQ0DFL6uQ91V9EIRDhp23+1Edaz8Q0fGtiw0Crzv+xdpFi9uDAGwfcDSgnv5w4lgBl
         kd4JBd4N8Z0An3Hwo+cDb5nvU0auXx2XUIV1KGcqi+aUGSQgG9gK7Z0W4SinBvCnPu38
         YbIw==
X-Forwarded-Encrypted: i=1; AL+hErEl2JkCRXlVxqn9VJ6sAZW994MUtDU3iHxbkZF7EjL9ckkOEZtHX03EFTlgZ9V6bFLtv3QPm84=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtEhn7IJDrlAiAgYmqSZ/joORRzF3FrsCug1zZCAIDpf+Kak2M
	pbjwH93NV9PPi4fzfWs5D13GQZ58rKCFYCHtyMJ0J3H3lNWcFXYsZDsN
X-Gm-Gg: AZFdTZe8L++RfoCN8Ciqcb0+rIn25dWZ45fSxWKMJWj6Coa2GZ45PCOr121EoQcBOG8
	z1UF1QT/eCYyIRyY0PNiHrUI0/4A19ACxciToGekf9KeWR7DvnMSOUJJ9ydQwAFw3UVf+YSlZoq
	Oor/LP5yZm6Dapd9I++JRMvtVg5pR/K7t+pOdrnFFKjuTbrwkGrnRrjSR+PQvl1o7msQu9Cs495
	Z0z38RfX9GXbOVCuwe4Dq50q+Pr60oyl+r3whIuHjekHfI3jQxQhE2SBFka0WQlC2hSxKa7p8BY
	3eukMhsOADWHUdjsFSBMKBXvto3U2SCK+lLX5IXb4tl7CzROOwk6r2EYkLX8gL6pMcPphi7GjJK
	IgUhInIhUWLWLdRfcqGGsljvuaGOC4VBR/rmmeS62FcAs2UUNJikxOAptjr/B63dnj0cb06avux
	W93j4f8JQj67dkg0Iim5czz3Hb/JdMcsUEW89w6rhxfPOkdqRaL5CH5dhmHroLDOtZ3IV/pWKbD
	bkXP+AdPtS7q3IuI0j6Y3AlwW5kxRU4B78ueFpBJrcqxytNWuI4J30savGAPPCdQKmph0lAaqBG
	FdkY+qQUKdu8dkW+FOPtA+JImQ==
X-Received: by 2002:a05:7300:fb8a:b0:387:4e5c:397d with SMTP id 5a478bee46e88-389f6315e6bmr2167857eec.11.1797081550562;
        Sat, 12 Dec 2026 05:19:10 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7aesm12177929eec.6.2026.12.12.05.19.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:19:10 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 12 Dec 2026 22:18:34 +0900
Subject: [PATCH v2] drm/imagination: Don't retry a failed unmap in
 pvr_vm_unmap_all()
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
Message-Id: <20261212-pvr-unmap-all-loop-v2-1-e1a86e3d491e@gmail.com>
X-B4-Tracking: v=1; b=H4sIAKlJHWsC/23OSw6CMBCA4auYrh2lFUpw5T2MizK0UNNXWiAmh
 LtLJcaNu/mTmS+zkCSjlolcDwuJctZJe7cFOx4IDsL1EnS3NWEF45RRCmGOMDkrAghjwHgfoOB
 4qVTdYI2KbIchSqVfH/T+2DtN7VPimKW8oaK3MA5Rih9e0OofPlOgUJXIa96VlPHm1luhzQm9z
 VIrkoQ2CodDlrpoweqE5+8A+yfr+gbEAtZ16gAAAA==
X-Change-ID: 20261211-pvr-unmap-all-loop-06c35f79c7cf
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Matt Coster <opensource@mtcoster.net>, 
 Brendan King <Brendan.King@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org, Alexandru Dadu <alexandru.dadu@imgtec.com>, 
 Gyeyoung Baek <gye976@gmail.com>
X-Mailer: b4 0.15.1

pvr_vm_unmap_all() repeatedly looks up the first VA and unmaps it. If
the unmap fails before drm_gpuva_unmap() removes the VA from the tree,
the same VA is found again. If the failure persists (e.g. memory
allocation failure under memory pressure), the loop never terminates
and the task hangs.

Advance to the next VA whether or not the unmap succeeded. On failure,
warn and drop the VA in software so that the VA and its GEM reference
are not leaked.

The device mapping (PTEs and page tables) is left in place in that
case. Cleaning it up needs an unmap path that cannot fail, which is out
of scope here and left for a follow-up.

Fixes: a5c4c3ba95a5 ("drm/imagination: Hold drm_gem_gpuva lock for unmap")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-167146@kernel.org/
Cc: stable@vger.kernel.org
Reviewed-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
---
Changes in v2:
- Drop the VA in software when the unmap fails, as suggested by Alessio,
  so that it and its GEM reference are not leaked. The device mapping is
  left in place; fixing that is left for a follow-up.
- Kept Alexandru's R-b as the change is limited to the error path.
- Link to v1: https://lore.kernel.org/r/20261015-pvr-unmap-all-loop-v1-1-54c676d41269@gmail.com
---
 drivers/gpu/drm/imagination/pvr_vm.c | 41 ++++++++++++++++++++++++++++++------
 1 file changed, 34 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_vm.c b/drivers/gpu/drm/imagination/pvr_vm.c
index cbdd15ed74f..b90926bfcb6 100644
--- a/drivers/gpu/drm/imagination/pvr_vm.c
+++ b/drivers/gpu/drm/imagination/pvr_vm.c
@@ -887,22 +887,49 @@ pvr_vm_unmap(struct pvr_vm_context *vm_ctx, u64 device_addr, u64 size)
 void
 pvr_vm_unmap_all(struct pvr_vm_context *vm_ctx)
 {
+	u64 addr = vm_ctx->gpuvm_mgr.mm_start;
+	u64 end = vm_ctx->gpuvm_mgr.mm_start + vm_ctx->gpuvm_mgr.mm_range;
+	u64 va_addr, va_range;
+
 	mutex_lock(&vm_ctx->lock);
 
-	for (;;) {
+	for (; addr < end; addr = va_addr + va_range) {
 		struct pvr_gem_object *pvr_obj;
 		struct drm_gpuva *va;
 
-		va = drm_gpuva_find_first(&vm_ctx->gpuvm_mgr,
-					  vm_ctx->gpuvm_mgr.mm_start,
-					  vm_ctx->gpuvm_mgr.mm_range);
+		va = drm_gpuva_find_first(&vm_ctx->gpuvm_mgr, addr, end - addr);
 		if (!va)
 			break;
 
 		pvr_obj = gem_to_pvr_gem(va->gem.obj);
-
-		WARN_ON(pvr_vm_unmap_obj_locked(vm_ctx, pvr_obj,
-						va->va.addr, va->va.range));
+		va_addr = va->va.addr;
+		va_range = va->va.range;
+
+		if (WARN_ON(pvr_vm_unmap_obj_locked(vm_ctx, pvr_obj, va_addr,
+						    va_range))) {
+			struct drm_gem_object *obj = va->gem.obj;
+
+			/*
+			 * Unmap failed, so only do the SW cleanup for now.
+			 * TODO: PTE/page table cleanup needs an unmap path
+			 * that cannot fail (e.g. allocation failure or an
+			 * interrupted lock wait).
+			 */
+			drm_gpuva_remove(va);
+
+			/*
+			 * drm_gpuva_unlink() may drop the last reference to obj
+			 * through the vm_bo. Since obj->resv lives inside obj,
+			 * keep obj alive until obj->resv is unlocked.
+			 */
+			drm_gem_object_get(obj);
+			dma_resv_lock(obj->resv, NULL);
+			drm_gpuva_unlink(va);
+			dma_resv_unlock(obj->resv);
+			drm_gem_object_put(obj);
+
+			kfree(to_pvr_vm_gpuva(va));
+		}
 	}
 
 	mutex_unlock(&vm_ctx->lock);

---
base-commit: 255ee011cba95e035e7184d4d1c212913f490788
change-id: 20261211-pvr-unmap-all-loop-06c35f79c7cf

Best regards,
--  
Gyeyoung Baek <gye976@gmail.com>

