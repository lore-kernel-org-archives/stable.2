Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796428320;
	b=vcJ7VYjz0tLiAq/3xpkDQGRfG/uXJWPuRzS2j0BDRpaQotiESJ77SLB9X+LeGM+oiqK8
	 GdeGy4CRpYGjwPDkCU/vWI2DIPE5SVj3mwSU/nF443gVjhoU02Sj64r/aaPyIk0jy/QW1
	 DJAJlcn/IBVg5jM8FygXmlJWdEYLeQSTXFfRj++bgkpCoOLwsSV7IWMEjstNmf5aKywR4
	 wJqS4HPQEe/QPdY4mQOZveyjJjnsfWArQa3IKSzFEEkRP7au7GaTTPubpKvOhIrXQSQA9
	 SBepVH7sJczQ1VpKTqIjjkOH/aWSymlIUcG2UZ9jLUHiOF/0oIDYDOQnIj5zoCLxMAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=58UvdGmdXZoajy25B0gzxvsYJhl+xpbjRnp6FOdpOAg=;
	b=18EqbevSoOTHWC6lFJS15Bk9WW/zdPsPBrUf1FLdjFsqV8PLYpMa8jzD04BGtzwNKOnq
	 ZhPNP0NEm7HOrIL+yPCyAulac7mhvbk8EvnWmLhSnDqnvloMIMbGpiGvdlOReN1vVUjEp
	 ohY3RH4CQOoSSGxScaKnxEayEBByUM7032JfaxIW6ZD9ttyNFltsEcREZ1jWVOlMnjl/1
	 rDFfdrmuMGXVtUc+QPfNV9AgZrhRriPmE2/OJPAlizHdQb2jT3IfPZQ0C5zS7rtPD8iWo
	 q8Kgzam1vbV5FQ5hZ3vFV++AlHdGNc6TPZ633tVoaRceZmRAxTdDcAlW3yOpYz1AYfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AUhnaakR;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A214C606A336
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 23:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A214C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AUhnaakR
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3282db206d3so887324eec.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 15:51:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796428319; x=1797033119; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=58UvdGmdXZoajy25B0gzxvsYJhl+xpbjRnp6FOdpOAg=;
        b=AUhnaakRGGtu/HnOvJjQih16+xbzu43KiPBk5J3/FFIPeAJ98wTIABCVOCr/zsb+ig
         tX77f+i3HxswwhfcibI4yGi3ucUtzSOcf9oAGs9PXdUq+g7vgz/QBnDm5KMXoxDk/XbP
         6aBY5CaLJHgr0Xyv2QW4FcaW1Mf+c5goZ3GadiQhjf+nnkafECFs2BudPj2veNiheHFv
         Y8TwFzg0N6aKKXvtienIghBLkR3Wf1oAVy63271N5b1fKb8GzAfa9CNHnRQXq32kYpBZ
         S1rr3iyYkgVupDaQioz9/8y9JAed+7FiE9GpiGSn8u1yl6FJFZ3hoAnM8i9OMbdGq9hq
         SJyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796428319; x=1797033119;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=58UvdGmdXZoajy25B0gzxvsYJhl+xpbjRnp6FOdpOAg=;
        b=beBTlxdG5piYHhjsSKeDu8QAYXnZHI8a7MJlKKqetC/HJwLNmwzTP/NwBfbD3lDL25
         mUUFxEbYQ6NemUm/MgGk0uh1Q1QWJB1MC85v4y5fT3YpEndi2d//y9ZMoNLD3yE9bW9S
         CQOodK7Kg/Ey9LYVJvbMTjg9X3T8FE0S/WNkS5KsLfvlCBGmjztY+QKODVjbtQiXdagj
         7Qvv5Vq1un9QgqAEWLhAASf5NAsZpqj3EaeGzKgNBsy9+JlJmSvcNmoodSUPmLf93KcJ
         dQUvB2Z1hov2+Nok2eamElFa0J8HEYrEmdXxE08DUeuarj9lInxud1I1S/dEFMvkSh3T
         5zfQ==
X-Forwarded-Encrypted: i=1; AL+hErG8bStyiQNdz79eNT46MlJJql0/BdvBxBliXq6zqPZ7g+GhTKJCO8DD+M3J3zCWmBjeEMIPHWk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJeUbLS7fu0MT7+X7ZjfsGKDMhszp358G+5A3ONx4GXnXvVH2O
	BDVoi+xBm5UhdPDN91iY+hpfu4yTbM963O2ZFv3yrersRwvHZGZrCoJs
X-Gm-Gg: AZFdTZeC8yIHKnG7hM0wk3zRe31PWljO/mdZqgMIoMYlv/CYlK0zjlZSUgLhSziWT8N
	mKGhPOTWknxkHhy8k8ghGinSZBJ6C22aCQi9xgzQz76aoS3Q4jDZOWguE3KDCi20Gb7UhBdlnqF
	D0QvOotrDxMNliZRUTmz0E13NMb/IqMIf85UzWJ2dNETZpyNEUK2k+8yOU+D1Qwi1XgnMDjGzw3
	E/MQvxjxJ5E+TN98ScLPxS2lbVscFiBMyrf6snwf6GGXXclfkp4WgbQqyOTG+EvLKvfIG3mOEKk
	5l7tFZyiinarwaT25CPKmKAs8XlDT1Iid4b22uBC9pgY1LlRWJTZgvBwWvMbR8ZH+Ky353RQSqK
	f2oUL2TlgVjWuWA5IepR8QqkUe+5Cqixs2VGHZccCrDVMT/ORkUmqLDrhlMpL0APaRZFjFQ5vvg
	XwAkw/zZuQSn475u8RK0Mj9WAZuM1nwaA721NDZultuQ/d5TLtnqSnSBwCctk5jZzf8Wu158E2x
	A1/eXJlt5wBN/P/sVQ3B6xlpHB61dFLV+lnBR4CQxUQaTeOCHzyTvwv0Onb+DxWn549Qyf2vLvU
	VKSF3SIec8Oo2czgzJie7x6bDGOPcax/YwFangSZpex7qe0Q4RDzMxraD8TpxqM8ceernslFXNx
	EATA2
X-Received: by 2002:a05:693c:83ce:20b0:385:ce95:2e14 with SMTP id 5a478bee46e88-3875216af6amr3321933eec.30.1796428318632;
        Fri, 04 Dec 2026 15:51:58 -0800 (PST)
Received: from flipper.lan (2403-580b-35b2-8--9d8.ip6.aussiebb.net. [2403:580b:35b2:8::9d8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm11499796eec.15.2026.12.04.15.51.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:51:58 -0800 (PST)
From: Kel Modderman <kelvmod@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Kel Modderman <kelvmod@gmail.com>,
	Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] media: iris: Skip the IOVA reservation when the range is already reserved
Date: Sat,  5 Dec 2026 09:51:38 +1000
Message-ID: <20261204235141.1264368-2-kelvmod@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204235141.1264368-1-kelvmod@gmail.com>
References: <20261204235141.1264368-1-kelvmod@gmail.com>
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

iris_reserve_iova_region() allocates IOVA 0 to 0x25800000 with
dma_iova_try_alloc() and fails the probe if it can't. A device tree
can already reserve that range for the video codec with an
"iommu-addresses" reserved-memory node, as the firmware device tree of
the Radxa Dragon Q6A does. dma-iommu then keeps the range out of the
IOVA allocator, so dma_iova_try_alloc() fails and Iris does not probe:

  qcom-iris aa00000.video-codec: probe with driver qcom-iris failed with error -12

The range can't be used for DMA mappings either way, so skip the
reservation when an IOMMU_RESV_RESERVED region already covers it.

Claude Code (Claude Opus 5.5) found the cause, and wrote this change
and its changelog, after being asked why Iris stopped probing on the
board after a stable update. I reviewed the change and tested it on a
Radxa Dragon Q6A with v7.3.5 stable: Iris probes again, and H.264,
HEVC and VP9 decode with no SMMU faults.

Fixes: 200473c198b2 ("media: iris: Fix iova allocation from restrict region")
Cc: stable@vger.kernel.org
Signed-off-by: Kel Modderman <kelvmod@gmail.com>
---
 drivers/media/platform/qcom/iris/iris_probe.c | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_probe.c b/drivers/media/platform/qcom/iris/iris_probe.c
index 41dec90f3e2..65fd5e993ab 100644
--- a/drivers/media/platform/qcom/iris/iris_probe.c
+++ b/drivers/media/platform/qcom/iris/iris_probe.c
@@ -5,6 +5,7 @@
 
 #include <linux/clk.h>
 #include <linux/interconnect.h>
+#include <linux/iommu.h>
 #include <linux/module.h>
 #include <linux/pm_domain.h>
 #include <linux/pm_opp.h>
@@ -158,6 +159,26 @@ static void iris_unreserve_iova_region(struct device *dev, struct dma_iova_state
 		dma_iova_free(dev, &iova_state[i]);
 }
 
+static bool iris_iova_region_reserved(struct device *dev, unsigned long start,
+				      unsigned long size)
+{
+	struct iommu_resv_region *region;
+	LIST_HEAD(resv_regions);
+	bool reserved = false;
+
+	iommu_get_resv_regions(dev, &resv_regions);
+	list_for_each_entry(region, &resv_regions, list) {
+		if (region->type == IOMMU_RESV_RESERVED && region->start <= start &&
+		    region->start + region->length >= start + size) {
+			reserved = true;
+			break;
+		}
+	}
+	iommu_put_resv_regions(dev, &resv_regions);
+
+	return reserved;
+}
+
 static int iris_reserve_iova_region(struct device *dev, struct dma_iova_state **iova_state,
 				    unsigned long start, unsigned long size)
 {
@@ -171,6 +192,11 @@ static int iris_reserve_iova_region(struct device *dev, struct dma_iova_state **
 	if (!state)
 		return ret;
 
+	if (iris_iova_region_reserved(dev, start, size)) {
+		*iova_state = state;
+		return 0;
+	}
+
 	end = start + size;
 	rem = end - max(start, PAGE_SIZE);
 	dev->bus_dma_limit = end - 1;
-- 
2.55.0

