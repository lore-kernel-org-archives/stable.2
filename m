Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757601;
	b=m9ys08pK+5kisyCKKDS1kDgDbTgzqEuFieasWHiqMoIufsGWTXxjxmv5Av7EMH0tWwJD
	 rEMrg7dWWDK0OsOzv/sk1agmdQeDf3PmBQQ53G3nHZm13myYRjZB6Oq07dvEFabgmFuF+
	 9/8NZ3UKnF6LCjDbdOKBypf8yg4Pk4b3NZk44Vr8KwopxyYuAXwNbP2CFvm8SZFT9BxtR
	 NhRYn9moxZ7EcJLRLZgw86Xj9i8ahc60QaEqRjajFfEHupSX9rg9VciNU7Wu1Ks/+ejEy
	 vrUhfwD7OmtxINMc6HC3gaHLxihZcpnrhkBg+HADXgX7ehtq05B75OzUYsNgG9yTOAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ciFZCpwOSjZCCQsa8wmtgfMXFoAvglkoZ5jeLvInTzw=;
	b=hgrFCR2UYpGZufF/UdU46HGUOTNNjfKca8JD496ZwCIKDWAfGkfBvbdCQTMnWC9aRx2r
	 SL9OYXv8hG242aT/2dpRJr8yonhefq59+2Wm2tTb6OP2Qwo6A0TJ0k0DzlI/xXKi1guYz
	 Z8HfpVOoVprqXr8+a2rapxIXn/hZ8I4ZK548l5bTcJ+5VfFA3XnzcG+JMIIGTW/vfHdOY
	 TMyptmOXnvOxgpJypSQYbYtazSknsUnSuxhwCsLZnY5TW4X9A6wzocmGGkVGWIdaayhdJ
	 cl1e9hpqaqjn81P3RrcaKZJLqWks1YeNjv2N11z733nfPGIRYhHWMTVA92ZozZZi55A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="o2/e2qpg";
	arc=none smtp.remote-ip=209.85.210.198
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9DD8606A335
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 19:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9DD8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o2/e2qpg
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0bd3dbdd1so89341b3a.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 11:20:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796757600; x=1797362400; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ciFZCpwOSjZCCQsa8wmtgfMXFoAvglkoZ5jeLvInTzw=;
        b=o2/e2qpgkxsGFjGATLVBryBg4fLu5sPLHZuByD1GDGip/pz25OcFVOBy2SmBVVfHvT
         57EWnOv3qozz0xe3u2mmkH+5UWSm7ZrhBKuQIhQb62JHp/0iLtq1nUW0e1YsTaKxkBY/
         t6I5xLXYxxOmbeAIzmWQ08iPIW/MXvVT7M8V2kFHTYp8gIX35iZgquAhozo2mDEkV8Qu
         e79XcM6ayCnCLX+JyMcPPudDui93SZGNKMpvPvl+bFENcGTS/8uoE0lFs0D8e/pdnjYj
         x/DXzx/V07GmvKmQpgGhEfCmgma1zd77g5HuXbo7nsyTrZxm+PxwVtBxVekCHcch7+hj
         As2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796757600; x=1797362400;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ciFZCpwOSjZCCQsa8wmtgfMXFoAvglkoZ5jeLvInTzw=;
        b=Kk++qmUHze8AbRg3CZy3T7r8N8NdxQCoJvs30S6drW5MUf5OYAb79fgijqBLfspDRI
         0NHbougc14BmFajGAT9pVTWF64mn48aiIT8/o5HI3n0NZq4NTEWDyb10sy+SFuXQsi8P
         dD619VbdWEkxmZ2dtDdPWjT1UONjf7VHv67JZWaShDklyVEB2uR73C3psW2F8gc04mkv
         WPFE3rKWC1QxSNM8+Aqm5sxuWyPHi/sK4q1QuGGNbMjUkC/8xeIx/S3LiTuxBt8nnao/
         7FADb0OXJhVLiD+XD3j/IqbH7VDDkEF06bbemnMDYXmgpUlYjjeD6W5rsO5/VdGAll+A
         dizw==
X-Forwarded-Encrypted: i=1; AL+hErFEUZ/7bldfg4t3kUJ9BaYfrEUX0GjkZIu3Ls14uGFcyL1eo59hDoSn9DYocTz7I52b2C9sc+o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEioezIeXArTzCBTu04On7FU47cwozwgQzYbbO9FpMjJLGSAq3
	Ujpun0Mm25GpElB8D/lD8ryi0TKmNkOVeI4GeWFEByNf8cr0iQAzTyVlv77oynG0FDpO5FZmOs8
	09X1NoxPTSie7me4qXDib8Q==
X-Received: from pfbfb41.prod.google.com ([2002:a05:6a00:2da9:b0:8a0:ecf:f0fa])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:9290:b0:8e1:899b:ebf8 with SMTP id d2e1a72fcca58-8e4fb4c02e1mr578790b3a.5.1796757599780;
 Tue, 08 Dec 2026 11:19:59 -0800 (PST)
Date: Tue,  8 Dec 2026 19:19:43 +0000
In-Reply-To: <20261208191945.2481980-1-jthoughton@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208191945.2481980-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208191945.2481980-2-jthoughton@google.com>
Subject: [PATCH 1/3] vfio/type1: Don't unpin pages on iommu_unmap() failure in vfio_iommu_replay()
From: James Houghton <jthoughton@google.com>
To: Alex Williamson <alex@shazbot.org>
Cc: Cornelia Huck <cohuck@redhat.com>, Samiullah Khawaja <skhawaja@google.com>, 
	James Houghton <jthoughton@google.com>, kvm@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In vfio_iommu_replay()'s error unwind path, iommu_unmap()'s return value
is ignored before calling vfio_unpin_pages_remote(). If iommu_unmap()
fails or only partially unmaps the range, pages that are still mapped in
the IOMMU get unpinned (risking DMA UAF), and because pos is not
advanced when iommu_iova_to_phys() remains non-zero, the unwind loop
spins indefinitely and repeatedly unpins the same pages.

Only unpin the pages that were actually unmapped, and WARN_ON_ONCE and
break out of the unwind loop if unmapped != size, matching the error
handling pattern used in unmap_unpin_slow().

Fixes: aae7a75a821a ("vfio/type1: Add proper error unwind for vfio_iommu_replay()")
Cc: stable@vger.kernel.org
Signed-off-by: James Houghton <jthoughton@google.com>
---
 drivers/vfio/vfio_iommu_type1.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/vfio/vfio_iommu_type1.c b/drivers/vfio/vfio_iommu_type1.c
index f7addfbe1aab..00d4d2a6e977 100644
--- a/drivers/vfio/vfio_iommu_type1.c
+++ b/drivers/vfio/vfio_iommu_type1.c
@@ -1919,7 +1919,7 @@ static int vfio_iommu_replay(struct vfio_iommu *iommu,
 		while (pos < dma->size) {
 			dma_addr_t iova = dma->iova + pos;
 			phys_addr_t phys, p;
-			size_t size;
+			size_t size, unmapped;
 			dma_addr_t i;
 
 			phys = iommu_iova_to_phys(domain->domain, iova);
@@ -1938,9 +1938,14 @@ static int vfio_iommu_replay(struct vfio_iommu *iommu,
 				i += PAGE_SIZE;
 			}
 
-			iommu_unmap(domain->domain, iova, size);
-			vfio_unpin_pages_remote(dma, iova, phys >> PAGE_SHIFT,
-						size >> PAGE_SHIFT, true);
+			unmapped = iommu_unmap(domain->domain, iova, size);
+			if (unmapped)
+				vfio_unpin_pages_remote(dma, iova,
+							phys >> PAGE_SHIFT,
+							unmapped >> PAGE_SHIFT,
+							true);
+			if (WARN_ON_ONCE(unmapped != size))
+				break;
 		}
 	}
 
-- 
2.56.1.987.g2ec0ab4260-goog

