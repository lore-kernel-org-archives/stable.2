Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797125728;
	b=siB1MeQTLpOSpU9FKHedF1CgbbNQB6RFro81XTopzLIUOnU+MgsKnmyqno4vemYkxrZc
	 lDwEAkcjqPDYZzafakAmJwbZauvm2jSIwm6an8RvXx2tMzpmWk8kmoUO9HpjOTRgYg8Cf
	 0oDwHLyK12cfHu9NRdVj35yXVwSkzicDtEwDVJ10Qb1ZdBGfVB4Wpe99o1+3QSejNURLC
	 DQbovS3P5dEQVGHUpRhKvCHFxqBaE4H66GnCSM4iPwofW0X9gJ2InxXovHfB7nhPP04/6
	 1Ad6g18bvNeW3tEP8YVV/K2jr0tK/XLJseFaMR3O+16Iw6O3VtApNJykjd6u9kuU0qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797125728;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qrp97J+CcwzDQ2KNbq8GHRYxQZkT4hCPYA2D252diV0=;
	b=x1YsNZSUDk5tp7F3YYN2EDAq/lQLts5AsUIjECJX770mwUxO1v8m3aResY/SYDEOEZDV
	 SGw8pyYrMt/pVrLG+84U3W3gxietyszMBYCQs34tOf8kP7qa064l1u45KU9ZJLhSpSZmE
	 P9Zbt6rObsxp5mBECYf93plgAmTBVbhY4gHuSeZmTmeO/fe+g/B7cn2m0qb4aQXSfNpUy
	 tqA8SEdEKLJXEG4YkQMQ0bByGFDZqpZP9wK0xCD54vwc3K5mnimPMDkPXcCi3Zl9stN1D
	 xc5MLirfIWMJ2i/kJbCEDwBnvhlXWQHeGDgabyIDF4M0KIUm2Nknx6DHLezLst+6v3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cpN4fOjM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 566DC606A31A;
	Sun, 13 Dec 2026 01:35:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cpN4fOjM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEDD71F01562;
	Sun, 13 Dec 2026 01:35:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797125727;
	bh=qrp97J+CcwzDQ2KNbq8GHRYxQZkT4hCPYA2D252diV0=;
	h=From:Date:Subject:To:Cc;
	b=cpN4fOjMq3bp7jRm+/iamliFa0feR7GsAW1GPdEozMVWHrTPkewjqikyPqAI23cG1
	 GhZjSNjmOd4A2QxH86wfRtqd1PVGMf0sIvnJSh0IrC3BpVIImYKgCnO25ny29ULQnu
	 qlUi1MoI6tmaGZMUjXSijRoana1dJ/9pA3jnwgNsssOkTqf+qa2sxWfU8T6+l6P+ML
	 SPWwqI9ZS5+Gk1dGf+vhEL999DNjieULpSe3zQUGMSLxatmQCT2etHeRqtJeXlvGrJ
	 KNQhDBgx9dVEqMLePDaFZWZ2L+FPuhb6TRMRCj0QxF0QOEz2ZY5fldZJrfj86GZnWE
	 JJtyPjDwYjrHQ==
From: bod@kernel.org
Date: Sun, 13 Dec 2026 01:35:22 +0000
Subject: [PATCH] media: qcom: camss: Revert to using sg buffers when IOMMU
 is available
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
Message-Id: <20261213-contig-buf-fix-v1-1-e9897aa25bad@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBCF4avIrE3SVhCuIhY6BmNR0iIScXfF8
 nvJ+y8I7IUD1MkFng8JsrgInSZAU+dGRumjwShTaKMzpMVtMqLdBxzkRCLuldJZbssK4mn1HOc
 v2LS/w25npu2twH0/AOKuD3IAAAA=
X-Change-ID: 20261213-contig-buf-fix-cced00135b79
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Allan Siriani <allan@fatecpompeia.edu.br>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4638; i=bod@kernel.org;
 h=from:subject:message-id; bh=3gGxIGPSzSRrLZDps3kzEf/k9UXWCGql3bAQRMEQlHo=;
 b=owEBbQKS/ZANAwAKASJxO7Ohjcg6AcsmYgBrHfZdkU1ZgQOCzpYlQS79l1lPbsJzEFfl+NwbI
 yJPbSTyI3mJAjMEAAEKAB0WIQTmk/sqq6Nt4Rerb7QicTuzoY3IOgUCax32XQAKCRAicTuzoY3I
 OpPZD/9/z3DdcK4rGiYClDhxsI9NdgWnH71KF3Y7uMJj8LKDExZ3l79520lXrz97OO7U80n/bx8
 s+6iORzPH7ZvVbd22Tg9i654Pw6/FlMhq5VKheUFCSAcEQVdiGkUJmVyMPlP4k1UhlfCoXVnbkT
 pm598Mj8vCPYaJekVKfdprU6eWfhxJIveA0VQVvoIVzFrYBDPtvS4fiCkTLNZPwPE1wVMUF8tdB
 XquPZTWvEd78QBrS7heBeMT/qAY5TH32CS3nvT/NomEVF01OcOH5b7ouOo6hsZcIOP+FKd0VrGZ
 q4eTLVhd33x0E3d6RuWUbGz/5ZYcaC3dZXWy8IXMqeQttkoktppZqQ9He1kHx26lEAr4kYbV+CJ
 5uDfmUHOogi2w7gJhe3heJJdSZM7PFJVRlQYvLs20GiOU2mrEA+3PuultX1QhCG6EZk4LWC++iV
 PGcT8YiciaDcW5rdQ8XChWGTyhYSE0sb4zMiW6TdarkBNGldU6hYMjzdNUebBGLt7ztiH/5A37u
 WcO18+/8joqlWnWfDTRBnmyFm96TQ8XpcjoCGwV7vTv3fBPiaOZyJDY7yIXBtDrsfo4SnrFAAKa
 U1b6B4/ocFhOk48Y3t1SWaYMqnsRRLbFZBzvBLeM+aTNEX6BaX1TuuMCzYgN7vQGxTeNePTIvuA
 rJsBqNYwutE9hSg==
X-Developer-Key: i=bod@kernel.org; a=openpgp;
 fpr=E693FB2AABA36DE117AB6FB422713BB3A18DC83A

From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

A previous commit moved all of CAMSS buffers to use contiguous buffers.
This was done because on systems without IOMMU we need to guarantee that
addresses supplied to the upstream writing bus-master are physically
contiguous.

The problem is contiguous buffers derived from vb2_dma_contig will also be
uncached. This causes a massive performance collapse on some older
platforms which wasn't immediately apparent on newer systems.

Revert to the previous method where IOMMU is available. We want to retain
the fix for non-IOMMU systems as the over-run is definitely a bug, but for
systems with an IOMMU which is literally every system since aarch64 we want
to keep the existing cached buffers since the IOMMU handles physically
discontiguous buffers.

Fixes: b54a4c8ebf61 ("media: qcom: camss: Use contiguous DMA buffers")
Cc: stable@vger.kernel.org
Reported-by: David Heidelberg <david@ixit.cz>
Closes: https://lore.kernel.org/r/03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ixit.cz
Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
---
 drivers/media/platform/qcom/camss/Kconfig       |  1 +
 drivers/media/platform/qcom/camss/camss-video.c | 20 +++++++++++++++++---
 drivers/media/platform/qcom/camss/camss.c       |  1 +
 drivers/media/platform/qcom/camss/camss.h       |  1 +
 4 files changed, 20 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/Kconfig b/drivers/media/platform/qcom/camss/Kconfig
index 0ba39ec7fac76..1a879c65ca70a 100644
--- a/drivers/media/platform/qcom/camss/Kconfig
+++ b/drivers/media/platform/qcom/camss/Kconfig
@@ -6,6 +6,7 @@ config VIDEO_QCOM_CAMSS
 	select MEDIA_CONTROLLER
 	select VIDEO_V4L2_SUBDEV_API
 	select VIDEOBUF2_DMA_CONTIG
+	select VIDEOBUF2_DMA_SG
 	select V4L2_FWNODE
 	select GENERIC_PHY_MIPI_DPHY
 	imply PHY_QCOM_MIPI_CSI2
diff --git a/drivers/media/platform/qcom/camss/camss-video.c b/drivers/media/platform/qcom/camss/camss-video.c
index 678d1cae8daec..8b0c20e4f8f82 100644
--- a/drivers/media/platform/qcom/camss/camss-video.c
+++ b/drivers/media/platform/qcom/camss/camss-video.c
@@ -14,6 +14,7 @@
 #include <media/v4l2-ioctl.h>
 #include <media/v4l2-mc.h>
 #include <media/videobuf2-dma-contig.h>
+#include <media/videobuf2-dma-sg.h>
 
 #include "camss-video.h"
 #include "camss.h"
@@ -154,10 +155,20 @@ static int video_buf_init(struct vb2_buffer *vb)
 						   vb);
 	const struct v4l2_pix_format_mplane *format =
 						&video->active_fmt.fmt.pix_mp;
+	struct sg_table *sgt;
 	unsigned int i;
 
-	for (i = 0; i < format->num_planes; i++)
-		buffer->addr[i] = vb2_dma_contig_plane_dma_addr(vb, i);
+	for (i = 0; i < format->num_planes; i++) {
+		if (video->camss->has_iommu) {
+			sgt = vb2_dma_sg_plane_desc(vb, i);
+			if (!sgt)
+				return -EFAULT;
+
+			buffer->addr[i] = sg_dma_address(sgt->sgl);
+		} else {
+			buffer->addr[i] = vb2_dma_contig_plane_dma_addr(vb, i);
+		}
+	}
 
 	if (format->pixelformat == V4L2_PIX_FMT_NV12 ||
 			format->pixelformat == V4L2_PIX_FMT_NV21 ||
@@ -712,7 +723,10 @@ int msm_video_register(struct camss_video *video, struct v4l2_device *v4l2_dev,
 
 	q = &video->vb2_q;
 	q->drv_priv = video;
-	q->mem_ops = &vb2_dma_contig_memops;
+	if (video->camss->has_iommu)
+		q->mem_ops = &vb2_dma_sg_memops;
+	else
+		q->mem_ops = &vb2_dma_contig_memops;
 	q->ops = &msm_video_vb2_q_ops;
 	q->type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
 	q->io_modes = VB2_DMABUF | VB2_MMAP | VB2_READ;
diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index ddf85e1b8ceac..3c47136da246e 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -6026,6 +6026,7 @@ static int camss_probe(struct platform_device *pdev)
 
 	atomic_set(&camss->ref_count, 0);
 	camss->dev = dev;
+	camss->has_iommu = of_property_present(dev->of_node, "iommus");
 	platform_set_drvdata(pdev, camss);
 
 	camss->csiphy = devm_kcalloc(dev, camss->res->csiphy_num,
diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/platform/qcom/camss/camss.h
index 734023839abe9..bf823b2bbd8a8 100644
--- a/drivers/media/platform/qcom/camss/camss.h
+++ b/drivers/media/platform/qcom/camss/camss.h
@@ -145,6 +145,7 @@ struct camss {
 	const struct camss_resources *res;
 	bool legacy_phy;
 	struct pm_qos_request cpu_latency;
+	bool has_iommu;
 };
 
 struct camss_camera_interface {

---
base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
change-id: 20261213-contig-buf-fix-cced00135b79

Best regards,
--  
Bryan O'Donoghue <bod@kernel.org>

