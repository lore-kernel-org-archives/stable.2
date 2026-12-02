Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217244;
	b=nuY0PZ6VqXdMEgTq23bRaC3HvCkxCMn+PR5xR2MPcXOei9fBG996IKUJt0KHs/8tZday
	 9elGgH91L14P20Ulnf8KNp9eSTZcwWGDZblrLmiF2yG9142oZ8m02dG8QsAq2DxMrIM7U
	 0AfxrInL4cmwelJC88FS3rZ4CGI8QS+VZdOj0mzht3nN1BosYzeEUEqAY/eaNAblcw9UU
	 TYADj1SRVhzOCGsamXRatI6nRRO8qnsKuhCz1+vjIL7J+YMIXHurOlbpkwZhWU20dDNlA
	 +pOvruqv0TneclQ4J9E7DrzXWp1IiFi4wcQJhkGblxkNriolWTDj/bWrtOb8ApUehUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LHSn70XKHzfoghlNo92jZP1E2+Qh1QaF1BAJinyVqp0=;
	b=3p57mHtxRdpDzJbch5AmPJBwxgxlxcXRXOiLBSRqww1CmBvTMjJoXyM3ylqRfYTQgl5x
	 JgSpHc4eNUSdDiz9em5Y8RAYaqNcVY9jP7MENc+6oRs/rLi8Me47irp3ryBdF/0DjJrnT
	 4CS/PsTtA88wvNs77B4nunJz+tWmyLig9SSqjE9mXOO7lfms5zsUeJoc6q6xQjodaZOEz
	 zSOm7uEO2aVdtslOtkTYxhlcVC+j2tAyD8gN2ZzlZEwbAHFT4r10Pf+pfkW1RH2Td5T0i
	 bEydCw3gG/kCQ0BEV2eHCUK4qzoaGuThx6M3Pil9JZ7JsG60ZLAD89wiSenwT5MbCHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tGL2052O;
	arc=none smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A43606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 13:14:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36A43606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tGL2052O
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67ea52372f7so1720835d50.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 05:14:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217242; x=1796822042; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LHSn70XKHzfoghlNo92jZP1E2+Qh1QaF1BAJinyVqp0=;
        b=tGL2052OI4gJe3Jz2EriJoRse0/2xOsjQ2c823mZva3V/EuoPSX++G0s3d2o075geS
         KBjIzvICuM3Y3mCvbNEqeB631+AnhLoBv0SHfAR1VpZ1twqwNYkAUIa1xA5Pd74TaOvK
         iejCBvzZ8ByYJFitjxF/j6/yn9XVqAG8zX67XPX9xq/f6rNK1ALlqbHRfCDUPMUj00/q
         JPLYOOuUZIxm0vrm7QVZmuAhjJTmI9f4Ej/iV7kWUfHEFAq/8iIUv/dGg/bMyo8esKZg
         1TrxNF6QFPcZHJBFS1IyPA9zEPDoDpIl+I+LsaNlMBzrY9cTAXHXoQZbN3L4nk9YO7VZ
         6NYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217242; x=1796822042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LHSn70XKHzfoghlNo92jZP1E2+Qh1QaF1BAJinyVqp0=;
        b=WdG9qfCVgy8hFhW9W5mCZg8O1irANvtNLN10JtdtZV4BQ35ZkkXmWVPBYbexoB+nkE
         7YYn6cB0XBBsj7pXGrM1YrNoMzfhX2ajw1EuFRwPG7AdVw/lVvgxtferheqLXYsacUdV
         mQXWLVraPlfywbDl3lQRGQhoEAfG0C/f1LkV5z0rf7spe46Yn3jxo0bzdzPPcNLXtch1
         AYitVMBOoxunL5+WTqBO0fBV0chCtPIMlo5GaNMA7CAXWXXsx7xJHpF/Oa3k8vFK0z1a
         In2f37r0MuA5OggEoUBP2+wmQA7Pi+H8qFwbRD1H3f2/JkIfpP9ubLxbRlMb6IOh85wy
         78BA==
X-Forwarded-Encrypted: i=1; AL+hErFfkNmrMjmSmE8d0+vYQxAB98iLZz62d9/OClkAuAtFUZfCEhGC57t9tNnXEcal79M4k80m35Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BhHMal1KFZEyziwvY5MKw1VFWKLcrcQUBUNqVPccX3XmfAKF3
	9JEVPKU4JzldgBwVIeVUfUV953Rbnjak7PxcfxamElc77QAGCEns62u+
X-Gm-Gg: AZFdTZcq/vSaUoDSNW3kbWtQDblVsvRpUPXD6t+2NxAj5R1VLpMnZiVgETKJM7Z5HAd
	LCncCUhLatcsTcs/TaeouDVIH5nfB5XM8hGuNXBqHW+KG5fmeKevVVJY25W/h/9Xs5IvcE0BN3b
	3mSOpHLzbRKLmWWFBVFH3rhn6BZ/eh7mkcFgIdmDRTqU2AnoKNledx2whbRSs6MY4fX8NmYmIMa
	7imD+f9SXe+6WdnM+zHIr5Oyrqy9YqQ8x1MQouU8Dd1IK+MDzXzx1GY5gUJlnkP7xjodnjuqUO+
	VTpOLbY2rMRi1Ii7Hu1LYj7HG5lCbQvCAyrbrgMeCP/eY7+4FekV3k69gmywwmPyakh/WLj0RYy
	qxihBn+vlqEy50Ij3YcWSpnrAW3REqO6+Y15g6W1pyNTFLhm8wHRnZeqk1nuHidV+gyved3HMSO
	QPMK6AL8SLAYNiEguX6U3p+ODWZ2JbMSWHn4kgpAOFBcIN1b6R8WOrmqDdIt5TljhqdcLacLegM
	7qO8zwhmy20BmybLmY4EsKklCJaaSq3qu96030FFiMXVR1CrFhApkIT0XNV3O56cIyBnIe+nTFX
	sQH15y9S2i6MsWx813imTSGKQ/i9VqJrvCTF8M5IA032mq+X1nL0a6/IR6bBNhrYs22f1798Ed8
	5Ly20Siyw7rZ7wyj6BUOxOXPkMMWc
X-Received: by 2002:a05:690e:108a:20b0:67d:f3eb:9e71 with SMTP id 956f58d0204a3-67df4407373mr11053312d50.13.1796217241944;
        Wed, 02 Dec 2026 05:14:01 -0800 (PST)
Received: from mm-saas.. (h37.29.184.173.dynamic.ip.windstream.net. [173.184.29.37])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67e507c2e8asm9970723d50.19.2026.12.02.05.14.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:14:01 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>
Cc: James Widner <jameswidner2@gmail.com>,
	Samiullah Khawaja <skhawaja@google.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	iommu@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] iommufd: avoid unsigned wrap at the top of the address space
Date: Wed,  2 Dec 2026 13:14:00 +0000
Message-ID: <20261202131400.2295591-1-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <aw-G094ik8fz3XSO@google.com>
References: <aw-G094ik8fz3XSO@google.com>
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

batch_to_domain() computes a PFN run's exclusive IOVA end using
last_iova + 1 even though last_iova is the inclusive area end. When an
area ends at ULONG_MAX this wraps to zero. The first PFN run can then be
extended over the remaining area while later runs are submitted with a
zero length. On paths that accept the zero-length continuation, the map
succeeds with translations that do not match the pinned PFN runs.

Teardown reads PFNs back from the domain. It may consequently put the
unintended page installed by the extended first run while retaining the
pin on the intended later page.

Compute each run size from the remaining inclusive distance instead. Stop
after mapping the terminal byte so the IOVA cursor is never advanced past
ULONG_MAX.

The final change passed an instrumented current-source mock-domain A/B. A
semantically equivalent Linux 6.12 backport passed a separate emulated
device-DMA A/B. One million randomized arithmetic-model cases also passed.

This finding, its tests, this fix, and this changelog were prepared with
substantial assistance from language-model-based coding tools.

Fixes: f394576eb11d ("iommufd: PFN handling for iopt_pages")
Cc: stable@vger.kernel.org
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
 drivers/iommu/iommufd/pages.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/drivers/iommu/iommufd/pages.c b/drivers/iommu/iommufd/pages.c
index fcdbde007a9a..e867cb824164 100644
--- a/drivers/iommu/iommufd/pages.c
+++ b/drivers/iommu/iommufd/pages.c
@@ -512,7 +512,7 @@ static int batch_to_domain(struct pfn_batch *batch, struct iommu_domain *domain,
 	int iommu_prot = area->iommu_prot;
 	unsigned int page_offset = 0;
 	unsigned long start_iova;
-	unsigned long next_iova;
+	unsigned long size;
 	unsigned int cur = 0;
 	unsigned long iova;
 	int rc;
@@ -525,25 +525,27 @@ static int batch_to_domain(struct pfn_batch *batch, struct iommu_domain *domain,
 	/* The first index might be a partial page */
 	if (start_index == iopt_area_index(area))
 		page_offset = area->page_offset;
-	next_iova = iova = start_iova =
-		iopt_area_index_to_iova(area, start_index);
+	start_iova = iopt_area_index_to_iova(area, start_index);
+	iova = start_iova;
 	while (cur < batch->end) {
-		next_iova = min(last_iova + 1,
-				next_iova + batch->npfns[cur] * PAGE_SIZE -
-					page_offset);
+		size = batch->npfns[cur] * PAGE_SIZE - page_offset;
+		/* Avoid representing ULONG_MAX + 1 as an exclusive end. */
+		size = min(size - 1, last_iova - iova) + 1;
 		if (disable_large_pages)
 			rc = batch_iommu_map_small(
 				domain, iova,
 				PFN_PHYS(batch->pfns[cur]) + page_offset,
-				next_iova - iova, iommu_prot);
+				size, iommu_prot);
 		else
 			rc = iommu_map(domain, iova,
 				       PFN_PHYS(batch->pfns[cur]) + page_offset,
-				       next_iova - iova, iommu_prot,
+				       size, iommu_prot,
 				       GFP_KERNEL_ACCOUNT);
 		if (rc)
 			goto err_unmap;
-		iova = next_iova;
+		if (size - 1 == last_iova - iova)
+			return 0;
+		iova += size;
 		page_offset = 0;
 		cur++;
 	}
-- 
2.43.0

