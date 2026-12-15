Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363188;
	b=X2OX27rGn4NKenaiWURm9wPRpMzHrZ2E4UicXZFo7dugcBhi8SAK+7VbPPVR1PnHNbCW
	 zTyJt2ZtJNgH6Ux+fuv0+JuF4N+oMeDW2JAIyrC0tsVj87faV8/YjCfTlZjyrwXUQCVws
	 DKwura+gizf2wRDF5Fd/w5cYXLq4NuwM/D2UNBOqCb6oSCnOk761yUSfh9j5IhDFmDOi2
	 jbfbA3L97/Fl2r8FjirLs4+5FtbDlDU2P/pRwpMLxC218PWQEwQ7UdfHlPXzWAvH/2ZS7
	 QdjNoX85C980EXPMO/SauL9XWEDjogGsR/R1HG1PwDoUYi7Mx+c2A4KI8c7ImXLoiyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DgXmSGb87yNAAPaW4sKwKwht6slHif57U36tSoHcDs4=;
	b=R3C77s7TwoQUrdq5UsuHC0I+xb4GcdIZqm0iK1lZn2besF3DMDILz7Y2CQ7bY3JeJ/RO
	 AnKHPRwExZLBl7E51lYh9lKqhZayyue9jwWJoYDudYnQeFqufJHA9mNwpsgJw/rBuxLZL
	 nrYJT4CjMBS56sH4lzSaaMnvBW1HWcihKLQDtdfOIYwq0sscY6IR0dOYE2IFBCemR0631
	 uHk0abbHOLUU2Tb8z5RC4Q9RhKXoCmnAl7yrGjC3u5SuTsqy0zqhq5ENwEHwRhvLPZ/NY
	 GH7/OQCR6jyRYgHDPMh/KwAC1mbDoM79wjtff4LrdC6hZMLSoWysqGdvEn92dAFqUlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XYqIE22v;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A95606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 19:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74A95606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XYqIE22v
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-492690dd5daso943403f8f.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 11:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797363187; x=1797967987; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DgXmSGb87yNAAPaW4sKwKwht6slHif57U36tSoHcDs4=;
        b=XYqIE22vfNT+tTOc1sV5lACCDUFH4YHZtEnfVcLuXLR0LnjrLqR+ttTBRfKPyJFEbm
         rKx+nryO0R5XJ1g5yb0IoMCSG3x/l7rKVDwzupji1e3Kw3OBee3kYW2vvFA2kZJU8WIF
         N4B5qLvURqyO+uAITDxKVvwRO105kHlImV9Y87v0+IuIihwGKrYE6umMoHy/P3HhL9TN
         f6t7gE10RThovJaPaAlLMHY4zvpOaG3F0FpIZ1ruIxbHly/23Ul7kDd+kZLBPjLRbQ6u
         /xXF9qQ3TbdtWXVYgm/OZBD372Fh0+7Fb7/Ns1twEcJJuqvcXnzbw9t3BKpaFY5kcLmv
         yEJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363187; x=1797967987;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DgXmSGb87yNAAPaW4sKwKwht6slHif57U36tSoHcDs4=;
        b=SSz4Q6PWuB/gw7F+FVArXYs6YLD4tbhWxgS8QQ8AAArFXCrMs5mJs+0CfGVZ+S2vxA
         gNVBS629AhvjZRl7R+5Pwv3zz+OdZFsgx5nobnU9M77mHUWDq+OjC54ESjaSkR+uvqd7
         KiYRFFpIXROWn1IMUWsBNfWIcbjhgE7TUtxEnBGzxbQxqaddC02cACwAADCZ5dl9KAzd
         COZwVKrnGnCwAg/GIuZ/tqhHJfy6JhAOk9Kdy92h0y1oDIlBwQnn269hB5GDYLNLu5h1
         1271CDJtNze9Ftovt60WYM08Tx/dvO9MWIZVr07wpXKgWiicuFJN5riwlDiUtGr3O7eY
         y7Kw==
X-Forwarded-Encrypted: i=1; AL+hErGq2H6ARpxPZDq+7VyixXv3QepPuWvexKSG7Dwp8xvLuJ/a9mHkvy5hHpx2EpuNiJHYLjFAMyI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtbLlQpHd8gSN1QVnwTJFcYY+Jcoz4d4cLCMwGfZhhldZHvhc6
	jGp8FNGxBQSKzlkztw5BOtwDo3EfP98BH23TwkMJIeTZJOmBOKlVR+s7
X-Gm-Gg: AZFdTZcN1YWQMLi4O71zL8XCb9+fyy1NrQHpXL9P2x8jTGBHZIKoGYGdOLiJI/7A08n
	aUnBRwmVgYsmF3Hd1lSE1MHM2ZijOX900+CZoVTsdNC+oBYch9I8MMeNq5Dy/nCd+mml976mlw6
	MmxspHsIWY9ITXf1NWEcpHA8HHBla8GrIYdIdV0dYv1Vf67L3bi5m7j4SvYJG2aFGObyRDq7LIX
	5yae7jmJ6XQzT/7Ow3Q2IQl5acLkDM5Tv2dr4DP2NHFrHICXUHeiJrMJuJdby9K2I7qr7KeqzjX
	P8hbKhCRR23JO3qtyE0qiquAzbTXpG8HiQECjGyYdoi53iNABHImRaCIMXno8ywnnv/dSTNy8KN
	67yvEmGfqPovv3iUjZ48eH4RS+0womYWuyCogJT0BlfnYjFLPcOvJ6qCLUSxdlBq9PxF05hHBj6
	4+mFcRKs9VEwCUL/Zv3LYxBh/aBz299MKchyPbBG+Qfei3Q08kWtQ8NLABq6HUYEmpbXm+DQt4P
	hfUeLfs+GEhLhTis3bmM6qwe0A2pQw4QugJriWrGGE/fWYqnWFHHW7ar9blc1VDREpOZ1iItfHY
	fIOGNbUJHIJ/eUT/o1hhmKCecrOrQJ0+W+NoXuckuK5sEsS7peHsAafaoGSMRL66ig==
X-Received: by 2002:a05:6000:2086:b0:4bc:5a78:9d9 with SMTP id ffacd0b85a97d-4ea5ec77dd2mr440494f8f.55.1797363186732;
        Tue, 15 Dec 2026 11:33:06 -0800 (PST)
Received: from alienfox ([87.201.31.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm424652f8f.31.2026.12.15.11.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:33:06 -0800 (PST)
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
Subject: [PATCH v2 1/3] drm/nouveau/mmu: sparsify bootstrapped BAR2 VMM
Date: Tue, 15 Dec 2026 23:32:25 +0400
Message-ID: <20261215193227.60877-2-mohamedahmedegypt2001@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215193227.60877-1-mohamedahmedegypt2001@gmail.com>
References: <20261215193227.60877-1-mohamedahmedegypt2001@gmail.com>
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

Commit 4ffab70118f8 ("drm/nouveau/bar: take the GSP-RM flush pointer
from the BAR2 io_mapping") removed the overlapping UC- ioremap() on
BAR2 page 0 so the BAR2 io_mapping is now write-combining.

WC memory allows speculative CPU reads such as hardware prefetching
across page boundaries, which can now happen during runtime suspend.
Because nvkm_vmm_boot() leaves unmapped BAR2 PTEs invalid and unmapping
restores them to invalid, reads into adjacent unmapped BAR2 pages trigger
fatal BAR2 PRI MMU faults on GSP-RM.

Match OpenRM's virtual BAR2 setup by initializing bootstrapped BAR2 PTEs
as sparse on MMUs supporting NVKM_VMM_PAGE_SPARSE (GM200+) and restoring
unmapped BAR2 PTEs to sparse instead of invalid.

Fixes: 4ffab70118f8 ("drm/nouveau/bar: take the GSP-RM flush pointer from the BAR2 io_mapping")
Reported-by: Ramon Meireles da Silva <ramon.meireles32@gmail.com>
Closes: https://lore.kernel.org/nouveau/CAN-h+BK7BQqChriPBuq4dwcYq3wiSLLRTTcyuvnLZZT4LjT=Sw@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c b/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c
index 190c082b12c8..ac1e612d1ae1 100644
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
@@ -1948,13 +1954,19 @@ nvkm_vmm_boot(struct nvkm_vmm *vmm)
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
 
+	vmm->bootstrapped = true;
 	nvkm_vmm_iter(vmm, page, vmm->start, limit, "bootstrap", false, false,
 		      nvkm_vmm_boot_ptes, NULL, NULL, NULL);
-	vmm->bootstrapped = true;
 	return 0;
 }
 
-- 
2.56.1

