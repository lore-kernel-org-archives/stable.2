Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548159;
	b=RxznAd5iz8Uy+xYKKeOVFJwCU5IUmOK1Bc/n0J2/f3B8cVxOCn3edRxGb1qPwhf3GqNp
	 gHw6mYiMWehnBCd0dLe4VW/ZOb7EcT3iVSeJGUKN1HbkHlNVhwkrkJNYu8W03tCPi2OxH
	 nBpEHmR5IcerUXNGfwbrwv6jmYFuQjXnnd97imQty9W/5VH2ysbM+KoOHj7sSnZCl+QV8
	 hN9KyUUjQ5yNydgp1/FN8TQzsEqXKphwiKnJTHlEoU3HX+Kp3UuskgBJd/w8HLm/8gGqG
	 WgQOMVcbma4FJKJmhwdoVkgECOQjsEFuh4jf/2GBJOco8SE7sKeHiZjB6dVionCaw6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XI7TKpp9UXdgPpJBJixOPdbCYt4L8PHJtBUdux4IcQQ=;
	b=04P2JdS8o2LKBvxgXAHSBJainv7cml5hN/a9rEC3uld189YwaenY+jerfevhCqzQP5qI
	 Z8C348pzoVRk4TETktnkLA1nNyJqA8swbgkKs69g6FtGZOwKy4RkM9LYQQxqPgpf/BXN9
	 NfHmqScxML8WtB5/04ctd1x5ky7ANCQt+MShIQc/55Z9/42Nfrg9PULdqKrdMFcNbkPSQ
	 X43biiBvb2Mc3cJDJntg6FnqioINGnocFzVcoBFs06xyxKhnT+c/GxCygALy4k8TWDu0V
	 NeCxh/c2YUXi3EMCaqft2y8BpiMW09OnsWtZlKVp7AQT+2iV9iclh9T3UwVMupsBVTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vt0eW2wS;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26994606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 12:42:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26994606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vt0eW2wS
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so53014255e9.2
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 04:42:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798548157; x=1799152957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XI7TKpp9UXdgPpJBJixOPdbCYt4L8PHJtBUdux4IcQQ=;
        b=Vt0eW2wSM6lYBzLw7Krh/zz7Mli1f7dgTOe+JLbv+B785sbAZJOsY+dBQ9dp7uwsU6
         kOy2AhUS3XAmBpjbmiYn/yknl5AJPMNVct94gGfo21u0BMbjdFnIlL/sd10wV0HvD3eW
         N5KZ3oACJruIHAqhrHQOasDso7je2lgZeTsYz7tjzM1s9DakDZwnJwhgi0YebssTMIoQ
         0Y5NPqc3kEKoASc88Zv08X+NgfH6iek6f4e2iqZOyFjCXEdEna+b8H4OQCK7FdDt3ycH
         FRN2B7LCebdM67TGIDPFWFDk39pnnq3v69gvQjqDgm3+l7NzQKsxfh44ZxTem05tyVDA
         2bsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548157; x=1799152957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XI7TKpp9UXdgPpJBJixOPdbCYt4L8PHJtBUdux4IcQQ=;
        b=vpADft9qqr+Rcu6WzICngQ3LZx7u+9/YjOR2ZIm9Oqhg1QcXTnRQqEs2SDDGdfdeWh
         5h6jNqIib1K/DG/HUT1EwiICpJXjrUvDfLkyYq/FUHpgwAO1J7CWjFaPTHlvhbzlmYPN
         mgaNE2LmdKfdw+rHf0qQFttyxoi2fUQ0wRlnXIIhNrSoLjpkF15K4ZbCw4w3krldpZje
         nvpvI/+OqaKOGtK1InZ2ln4CAfFXw2p303EmM584By5hkX+CQnvA4Zhw0WVi8rmwwpos
         An4aEt0dihm2/yefHU5wOcss29Wc6LQaPl+NgJ+/UHE1FUp9kvhi8qgwmVXPwP0Yd4hf
         Dngg==
X-Forwarded-Encrypted: i=1; AL+hErEuWychiBICk4XifeKbH8e7cybkmGT625hO1OwLZmyPew8fvt44/01qBJyIehf+bLl9CIS7SO4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUU1MWyeG7J2Th11QMMBomskYp1fkohXH6ZxXjZKsbqfwUqedr
	0SDZ/5jcS+ufuWw7K+AdtPP6N3Js5thQ++qEGTrtVlR5gkEDGGlusEWB
X-Gm-Gg: AZFdTZf2UX70jurB3TllA60yFK/dqzRbvFksGpgkG+4zgvrooDwPhwvT9Q9f6x8GUa0
	HfwPZ2C8NOJVPOD0mWoT9USMo+mB6cL4ePLEONz7azAmWQFJArU5IjkCf3t9ENaKYhAW4jI6gI6
	OHQ/4JeHNsmCbtWiUfPAivhy2sojCxJw+WT5Enk+Gv0jWShpwI6dsvRDLcKy7bC/o06S+q7c8it
	GOMUieRuAFANoDI0ESkIk7RHaaiF65745+rDONieAzyu5FgLr8Zxk+Af5Cb8Ud9DbkkfT4smSo/
	gmGevIBMi4N81G+GhiN2iytTOtjQUBfkzG5YBsDFetsuohLYE0iGxHd7gNPHnNjyhuhBvDbf2FW
	8NStNV7Q5QY7Qo43dQJcu6CfQRkRSP+KOht3g63ItYXAoR172iQS48JSvx49dkht7NSD6+hSdKI
	HOqGGmtn8Ru+BuMCvaU+rqh0g/tuTC6vZiJ+t7g4bDlD4a88OeoBrgyXIczCe81fcov27evkb+2
	EKsWb9WKNv4QySgoLPiUyqiSL7NngcbbCBj15qXBnSJFQq/A3xpVWXJ42Gc69Bh+izzxcPNPIKO
	AdZ4H2i6gXHz1LPjbglmS1cZ16e2XU1b6t/c8DGstpWpJRQ1LKDmvOShwG1wV3STb2Oal/ZJdlW
	btaZfwGYe8Y5I2Rrz5Ktcv2K0TKkTRsu+yg==
X-Received: by 2002:a05:600c:3e0e:b0:4bd:d23e:5aa3 with SMTP id 5b1f17b1804b1-4bdd23e5ed3mr348574605e9.15.1798548157471;
        Tue, 29 Dec 2026 04:42:37 -0800 (PST)
Received: from sebokgyul (20014C4E32CDF6001DBA4CC705D27875.dsl.pool.telekom.hu. [2001:4c4e:32cd:f600:1dba:4cc7:5d2:7875])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcebd9c2csm466849505e9.2.2026.12.29.04.42.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:42:37 -0800 (PST)
From: Gyula Sebok <gyula.sbk@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	=?UTF-8?q?Timur=20Krist=C3=B3f?= <timur.kristof@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] drm/amdgpu: don't set the valid bit for doorbell PTEs
Date: Tue, 29 Dec 2026 13:40:42 +0100
Message-ID: <20261229124042.63203-3-gyula.sbk@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229124042.63203-1-gyula.sbk@gmail.com>
References: <20261229124042.63203-1-gyula.sbk@gmail.com>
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

A doorbell BO mapped into the VM gets a valid system PTE, but the
address in the PTE is the BO's offset in the doorbell BAR and not a bus
address, so the GPU accesses low system memory instead of the doorbell.

Nothing can depend on doorbell BO mappings since the address was never
right. Leave the valid bit off like for GDS/GWS/OA. Don't set the system
bit either, otherwise a 2 MiB doorbell mapping on GFX12.1 gets a PDE
with the no-retry encoding.

Fixes: 5f2f78314c5c ("Revert "drm/amdgpu: don't allow userspace to create a doorbell BO"")
Cc: stable@vger.kernel.org
Signed-off-by: Gyula Sebok <gyula.sbk@gmail.com>
---

Notes:
    v2: also drop AMDGPU_PL_DOORBELL from the system check.
    
    I tested v1 on an RX 6900 XT in a VM. The change in v2 is only build
    tested.

 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
index 91b43c3a8815..e1f52609ac04 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
@@ -1451,15 +1451,15 @@ uint64_t amdgpu_ttm_tt_pde_flags(struct ttm_tt *ttm, struct ttm_resource *mem)
 {
 	uint64_t flags = 0;
 
-	/* GDS, GWS and OA offsets are not memory addresses */
+	/* GDS, GWS, OA and doorbell offsets are not memory addresses */
 	if (mem && mem->mem_type != TTM_PL_SYSTEM &&
 	    mem->mem_type != AMDGPU_PL_GDS &&
 	    mem->mem_type != AMDGPU_PL_GWS &&
-	    mem->mem_type != AMDGPU_PL_OA)
+	    mem->mem_type != AMDGPU_PL_OA &&
+	    mem->mem_type != AMDGPU_PL_DOORBELL)
 		flags |= AMDGPU_PTE_VALID;
 
 	if (mem && (mem->mem_type == TTM_PL_TT ||
-		    mem->mem_type == AMDGPU_PL_DOORBELL ||
 		    mem->mem_type == AMDGPU_PL_PREEMPT ||
 		    mem->mem_type == AMDGPU_PL_MMIO_REMAP)) {
 		flags |= AMDGPU_PTE_SYSTEM;
-- 
2.56.1

