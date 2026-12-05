Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435799;
	b=QDzLEUylFxQXLhNnlpAX6udwA7Vs/+6ZfxYNEr392vb3+6YwV46G1o2SabjE/4qD/aqz
	 gnAe8geN2CN8tJdD0ena/Q3UKcUkgRM+3ZxZVdQKcF/PJ7qcNS5CJi4wb+Z7BtK1fX7vU
	 rFjzLXBqds+Ws+ZmJFo0gyX60yMdQB7YWOnI2M5yF9JdBSorDCd/D1bjF1zyuhYgBVuII
	 caOyqPR8B9wu9MVKdOoL5RzK8WRV+KNpSLxjuSFUNxSpOahQ6C6Wej7Pgd10advlJPsGI
	 FeNGGca0dEmAj+7tuanYG6jUcibUMd74e8Z9Ss5ehXJlxq2ZeiMp/dncH+PjHH8U9iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E5xL6f8cEPskyReXLV7UpVCsM/OWROtXCD2SJXmC/yQ=;
	b=js80AanGpXBbUttMuFPxodyGoQ0Pjom3U/lS0ZH+jABniszXh0jWGO0M2Be29nXC9A4Z
	 pf6Q9HDJ5Ht+q4gS7u0ZWeLU5E2DWgfIoFUopekc2sL/DOcXNvmHqy4p1+I5PT4pDGnST
	 6M9c+aX/GQNkYhFtRVIKpzye+1OsGHhh3aXuNMzTCGXqlQ7sLRYzMNNlnoSDApLVJJ2bV
	 gHMoawFkSHnR5kgS98hwyMhwZJg6uIAAxYvWvzJPVZe6SZdojZcIqlHZI5Kh0vzNKiBaZ
	 ZyOumdQc97pGEiVJ+p1yKVcXgxMiFI25+UeI1xGRs8D53NMVw1loNJjRd9behOy47Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E01L9pjs;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 788D3606A32D
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 01:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 788D3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E01L9pjs
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f07a960666so15588985ad.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 17:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796435799; x=1797040599; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E5xL6f8cEPskyReXLV7UpVCsM/OWROtXCD2SJXmC/yQ=;
        b=E01L9pjsJo3oF5Gf8qHRjbHYhrmlhwjG2H1KghfCTJKzeBkw9C0mD4Qcd+YiIdBqep
         wMN1I+zKsUfmRvrOU1x+jkoUB/AeGaDizq4HbrUOHjdqfGRODi2aUrin8QpJHDwYELRM
         kGV6n1+hr7P+DUDC5yLH46vHnMVJd2Y14tBOIO/VPv46+BKubA5L8dXe5uduOOLE+Z7R
         hvmhkSVPZb87cc6jD6rvEeMRScWUAWnmONaRXnCyIHkle/V5P/tDyApwFgNBpaLqu/Xq
         GtVghLdVZuez8dvHCAxJ1r3i/xHSBeVDvZTtVCU2FJd4l16LRUJtEkGyLodHqgwegZaa
         uyag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796435799; x=1797040599;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E5xL6f8cEPskyReXLV7UpVCsM/OWROtXCD2SJXmC/yQ=;
        b=Lz10bgQZaAX+7qlQ33k87DS/JxbPg6jAvY/DWMn6RnythfGk7hiAKVAIpOVzCBZFQv
         r3lUaWsbklY5StY7Wvb5iUSxtoeKHNA3xucCjw1o7Irzy7De/sIPkZ4t21kQuH856gqr
         pEbI0L7Cv2yUT27gpCDJoKq/PtX1fR8nNTRf2qgQuNNENcICGmj/mUtrb3FrWrJZB14M
         tZxs6JIMeuwgW68ZgWlOAqlZPdAFkDEbUyVn/jUGiaffYDn7kZHyyptl4eWXx72Tsg3l
         UkaTYPqi4XW4BeRryo43WlLf3pRMfu+3xYQuGpqNTYOrs+D2xREYvGG0r+eRs30NJtSH
         zXug==
X-Forwarded-Encrypted: i=1; AL+hErHZwRgXDdNino/eu5N0XHvghkpiK5S1Y5eQIMBV6IOxjuwoGml5HIuEbLoxBO3npTu+5o7oU0g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqIXXlH5+eV1ZkCHW4WsyqpdS3wczpOptzd8o8HWXI0h2I91y2
	RVY+0kSKTl5BWg0jegUGs+kE68kYg7poF6YEmw+jHn4aUnA0iVC4tp8u
X-Gm-Gg: AZFdTZdFdvIfmVRhfL/EMFafH1qK4Ym3BGE5FcGgEWoiGVAC3loIFxgJEdf21MmaZ2R
	iHIqCKrWjz4UT9YZ0uhvBYg8E0ZzbGQVZKgYTfSKBHpFYkxImaKbsqWm14tPUqriuJNpR/i31H6
	Hw4D7bXwms0zsbAPlLOV2zR9Kwgji1gDae/JvG3eqLLR/zuEZwVx5ymEu6W0Q1IZGnK2yj4SECT
	q1/KIj6abxJwehIqQ1x9bSauqNkHDttCOBTDhejjvlCo8QVcvFGz50xCuhGdrpniNSmeAM1dG+4
	oZi8v7AbKPVkDNviJAfIoZPGBoRjrzFc7lYqP2HfXv33z2nPLeMCm7/n+uvbRsWc0PCC2BDjlOx
	bKTjW2Gb9/Tfn5LgQSJO7nJXdFNqirIwz9FyAGLU8FWhPvVrLq+S9WMTjGt8JYHh2BDt60Bvob4
	fahDg4xGlTcGb+wNnalUX574Z+qAqYu1o0D3RfqXSXGjnLyatkbdCl7iOEY5gWWBXP5wTa8up8G
	is9mErtm8lCdPtgGyvVGjzMSPHovWu+dPsnqRdLYm22dSa+eBh/nF28NUleR+CfwkPieeP8PVSr
	XEX1JaYlrFfOJePzt4a8DStr2i0zQj/liRncXb9+L7DCU8s+OqwYEw==
X-Received: by 2002:a17:90b:4c4d:b0:3a8:59d3:5317 with SMTP id 98e67ed59e1d1-3b5e067af58mr3229544a91.32.1796435798468;
        Fri, 04 Dec 2026 17:56:38 -0800 (PST)
Received: from dell (pdf8686c5.kngwnt01.ap.so-net.ne.jp. [223.134.134.197])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm12056097a91.0.2026.12.04.17.56.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 17:56:38 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] crypto: crypto4xx - fix double-free in crypto4xx_destroy_pdr()
Date: Sat,  5 Dec 2026 09:56:33 +0800
Message-ID: <20261205015633.1478657-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

In crypto4xx_build_pdr(), if kzalloc_objs() fails for dev->pdr_uinfo,
the error path frees dev->pdr via dma_free_coherent() and returns
-ENOMEM without clearing dev->pdr to NULL.

Its sole caller, crypto4xx_probe(), jumps to err_build_sdr: on error
and invokes crypto4xx_destroy_pdr(), which checks if (dev->pdr) and
frees the same coherent DMA buffer a second time:

  DMA-API: crypto4xx: device driver tries to free DMA memory it has not allocated
  Call Trace:
   check_unmap
   debug_dma_free_coherent
   dma_free_attrs
   crypto4xx_destroy_pdr
   crypto4xx_probe

  Trying to vunmap() nonexistent vm area
  Call Trace:
   vunmap
   dma_direct_free
   crypto4xx_destroy_pdr
   crypto4xx_probe

Remove the redundant dma_free_coherent() call in crypto4xx_build_pdr()
so all PDR cleanup is handled uniformly by crypto4xx_destroy_pdr() on
probe error, matching commit 746c908c4d72 ("crypto: crypto4xx - fix
double-free in crypto4xx_destroy_sdr").

Fixes: 5d59ad6eea82 ("crypto: crypto4xx - fix crypto4xx_build_pdr, crypto4xx_build_sdr leak")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Cross-compiled for PowerPC 44x (ARCH=powerpc) with W=1 (0 warnings) and
verified on v7.4-rc5 in QEMU sam460ex (canyonlands.dtb) with
CONFIG_KASAN=y, CONFIG_DMA_API_DEBUG=y, and fail_page_alloc injected on
dev->pdr_uinfo allocation: before the fix, probing fails with DMA-API
and vunmap double-free warnings in crypto4xx_destroy_pdr(); after the
fix, 10/10 failed probe iterations return -ENOMEM cleanly with 0 errors
or warnings.

 drivers/crypto/amcc/crypto4xx_core.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/crypto/amcc/crypto4xx_core.c b/drivers/crypto/amcc/crypto4xx_core.c
index 5b5b76882..83f9938e7 100644
--- a/drivers/crypto/amcc/crypto4xx_core.c
+++ b/drivers/crypto/amcc/crypto4xx_core.c
@@ -172,13 +172,8 @@ static u32 crypto4xx_build_pdr(struct crypto4xx_device *dev)
 		return -ENOMEM;
 
 	dev->pdr_uinfo = kzalloc_objs(struct pd_uinfo, PPC4XX_NUM_PD);
-	if (!dev->pdr_uinfo) {
-		dma_free_coherent(dev->core_dev->device,
-				  sizeof(struct ce_pd) * PPC4XX_NUM_PD,
-				  dev->pdr,
-				  dev->pdr_pa);
+	if (!dev->pdr_uinfo)
 		return -ENOMEM;
-	}
 	dev->shadow_sa_pool = dma_alloc_coherent(dev->core_dev->device,
 				   sizeof(union shadow_sa_buf) * PPC4XX_NUM_PD,
 				   &dev->shadow_sa_pool_pa,
-- 
2.53.0
