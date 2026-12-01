Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796121058;
	b=RBh68j4AeVzzepDGvJ+RRk9VC7wUVmdjxuQKDvwoIEjK+bTDyqnI96W1woeaFfSUlWOq
	 dcNOp6pzmOqbYzlqSNYMWKJi9QaHQDc+kfAD2vYrD1RUI0kZeHWbabEaFNvJKfAsTK5gy
	 bgj8TqoiwUY2QUzqYDGE/bTt0H1MRs5+kfcKKl0AYYkq0dBvMqEpERiS9vocs7jMCSKIL
	 kFtsk4p0mOyoBW2GDWlhEyUHJjtbKLWmbIJli58Kl2Cuiyt9REmTUZXL0rpk+LiwLt9Pf
	 st5a9PktzqKa7zNOcIMHV19Vzr1/p+SSXsjnm5s1WS0JYK6F/RUks9ByYbaXiVRyk6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121058;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zrRtivMJsCxjevk5ZdSN1TnjIdNU4+eQBpRn3II0uec=;
	b=XFCD7IxXjsjau4oOM4MMJfLdica15D56QoyXhePp3WzqDolYRUf8gYDiwj/t0yz1WUDC
	 cxMjlo7e06C0/ijv0Jx3+b2YtL1Z+H4i7EdgvKaYfXIffck8oRa1zM3zI/90hIaF052H+
	 UHeHtE7HIh8xcR88eh6+aDm3Pd0QrANamC9pkkmNbflnnewYkvsGaU0IGnAQm/Mvf+xh4
	 RKJL13FETxXnYISQbEvp94TW2VW25M4/4gjRuqWscZ7db+iwov0BjDDEw3WfALGbYI4fB
	 vDL2vBGmc/Go0FCfJSAyIH+eaw19OWj53t5h6C1wwJvfsCxe1QOUjrYBn/AUHSrQUSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H6/wnl2I";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B7DE606A331;
	Tue,  1 Dec 2026 10:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H6/wnl2I
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796121058;
	b=pGrZwSc71ww8hr6hEX2Dc6LQ/oPFquL6BxxLzI0KVlra33jsYRZga2XnsQuZTzArnN4O
	 6j+s6R+SnyH1kbzYjTHQNVzhrK78FV1R3GxmJTIo3LGOJ0lVnbGduo2aJE+EFR4ku9psZ
	 mLrSkYmbCPv3z3EQp0H0JYA9TLnTYSPsPVCjrIU1LUdDvEkD0f2IuvG2tXq4Lsepooc3W
	 0l2l2R5k+kES3oNeUDYaQpGSoyBZ5nL+dS0GDzlHbthqis6zbXNlDf0pFXb2HFyw+YpZX
	 XPRl7S8onIC81CwGg0yz/pXw8cqgttSxCk0eISLH33bFUKuGhFaQVLietYyHV6+Il1g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796121058;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zrRtivMJsCxjevk5ZdSN1TnjIdNU4+eQBpRn3II0uec=;
	b=P1D40CJWfLrsF93K6eEVChFGFLSllwESJsFYeovhjY29ClkJIEu5wr4HlWvaCscvHHrc
	 mhGXieNrqw3AL/2YqVwqaf0pM5K3gIaByXfyyqiaQ5RtOaPhRAu820vcMbDE6vWwZZ/A2
	 4X/q3D28p4+eIysOvpOCiDgCslwZU8iPbkKa+Q7KHsLlcI/ubqi8MF+uSCsv6UGUXtanr
	 fVGzWhfd8Jv4ugKsfqpMbMKhd8pZT4jDIHygfvT1OomrNhSbefnA4Jz4vg5irjYBlnyE6
	 +EU/N0HzvBZLx9KUTkg/ZdFfuUXiPchZG2vY2+BWh1LroT3msq8H3NeEYAUzOAcirxA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5C1391F00897;
	Tue,  1 Dec 2026 10:30:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796121058;
	bh=zrRtivMJsCxjevk5ZdSN1TnjIdNU4+eQBpRn3II0uec=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=H6/wnl2INVcQNycSb160FrE/EmCAkD1OTsfjZOo6RqqMq3LMuIk0ofvPhkIu+6szL
	 VxVBK4b172HEfXXngn6QLBZHPwBmnx9q4JajSSr4Q6StpU9pd72jqeCg1+0BbT0gOd
	 oU5CRt1iQpk6+Nh+kD2TeeOe0CzAzXdwstbMP5cAOck80jOm8qFcOTAt2d26xf9wHa
	 vhuHwhalXk207T7p7MF9CiTueum9apBAkkMQrvLjFrw9NDMqq/QSItGPw2p0hCGDpO
	 HeWFKYSD0NKMtVyJmJWDlStTOR/X2bbd2mpGh5tKFaYm3NJ8twgys07PjxawP8bCs7
	 GgklXb+bkD+dQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DCD624ED1C;
	Tue,  1 Dec 2026 10:30:53 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 10:30:53 +0000
Subject: [PATCH v2 1/2] media: rkvdec: Stop the VDPU381 core on timeout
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
Message-Id: <20261201-rkvdec-wdt-stop-v2-1-0f2662ea15e8@gmail.com>
References: <20261201-rkvdec-wdt-stop-v2-0-0f2662ea15e8@gmail.com>
In-Reply-To: <20261201-rkvdec-wdt-stop-v2-0-0f2662ea15e8@gmail.com>
To: Detlev Casanova <detlev.casanova@collabora.com>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Alex Kazinsky <a.kazinsky@ideco.ru>, stable@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796121053; l=6966;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=Dss3yFAdwkNs94iNQFFIUVU+h6lb0Atxdv7BpSKn60I=;
 b=wp/gH8hN/ZoyVPUCtwnpM3XXomVf8wWmo1bE+l5nqAs9yLVSPxDPx9pLoxPgEdQaG1JJBc6GC
 Iq2E7SVPeh6BvkK2v7chYxi1rtEFzbWwivFTdquFJ3ziSMTOagUhc0N
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

On a timeout, rkvdec_watchdog_func() writes RKVDEC_IRQ_DIS to
RKVDEC_REG_INTERRUPT, an RK3399 register. On VDPU381 that offset is
another register, so the core keeps running after the job completes
and its IOMMU and power domain are suspended. On RK3588:

  Kernel panic - not syncing: stack-protector: Kernel stack is corrupted in: cpu_suspend+0x380/0x3d0

Add a ->stop() variant op, called with the IRQ disabled. VDPU381 soft
resets the core as the Rockchip BSP does, with the reset lines as a
fallback, and reprograms the IOMMU, which the reset leaves in bypass.
VDPU383 is fixed separately.

Fixes: e5aa698ea659 ("media: rkvdec: Add H264 support for the VDPU381 variant")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 .../platform/rockchip/rkvdec/rkvdec-vdpu381-regs.h |  4 ++
 drivers/media/platform/rockchip/rkvdec/rkvdec.c    | 64 +++++++++++++++++++++-
 drivers/media/platform/rockchip/rkvdec/rkvdec.h    |  3 +
 3 files changed, 70 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu381-regs.h b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu381-regs.h
index 6da36031df2dc..57ab23d76d736 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu381-regs.h
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu381-regs.h
@@ -34,6 +34,7 @@
 
 #define VDPU381_REG_IMPORTANT_EN	0x02c
 #define VDPU381_DEC_IRQ_DISABLE	BIT(4)
+#define VDPU381_SOFT_RESET_EN		BIT(20)
 
 #define VDPU381_REG_STA_INT		0x380
 #define VDPU381_STA_INT_DEC_RDY_STA	BIT(2)
@@ -41,6 +42,9 @@
 #define VDPU381_STA_INT_TIMEOUT		BIT(5)
 #define VDPU381_STA_INT_SOFTRESET_RDY	BIT(9)
 
+#define VDPU381_REG_DEBUG_INT		0x440
+#define VDPU381_DEBUG_INT_BUS_IDLE	BIT(0)
+
 /* base: OFFSET_COMMON_REGS */
 struct rkvdec_vdpu381_regs_common {
 	struct {
diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.c b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
index 6cd7445b18c45..3d40f5f059c33 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
@@ -14,12 +14,14 @@
 #include <linux/genalloc.h>
 #include <linux/interrupt.h>
 #include <linux/iommu.h>
+#include <linux/iopoll.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/of_device.h>
 #include <linux/platform_device.h>
 #include <linux/pm.h>
 #include <linux/pm_runtime.h>
+#include <linux/reset.h>
 #include <linux/slab.h>
 #include <linux/videodev2.h>
 #include <linux/workqueue.h>
@@ -1615,6 +1617,56 @@ static void vdpu383_flatten_matrices(u8 *output, const u8 *input, int matrices,
 	}
 }
 
+static int rkvdec_pulse_resets(struct rkvdec_dev *rkvdec)
+{
+	int ret;
+
+	if (!rkvdec->resets)
+		return -ENODEV;
+
+	ret = reset_control_assert(rkvdec->resets);
+	if (ret)
+		return ret;
+	udelay(5);
+	return reset_control_deassert(rkvdec->resets);
+}
+
+static void rk3399_stop(struct rkvdec_dev *rkvdec)
+{
+	writel(RKVDEC_IRQ_DIS, rkvdec->regs + RKVDEC_REG_INTERRUPT);
+}
+
+static void vdpu381_stop(struct rkvdec_dev *rkvdec)
+{
+	void __iomem *regs = rkvdec->regs;
+	u32 status;
+	int ret;
+
+	/* Soft reset needs an idle bus: let a busy core finish first. */
+	readl_poll_timeout(regs + VDPU381_REG_STA_INT, status, status,
+			   100, 100 * USEC_PER_MSEC);
+
+	writel(VDPU381_DEC_IRQ_DISABLE | VDPU381_SOFT_RESET_EN,
+	       regs + VDPU381_REG_IMPORTANT_EN);
+	ret = readl_poll_timeout_atomic(regs + VDPU381_REG_STA_INT, status,
+					status & VDPU381_STA_INT_SOFTRESET_RDY,
+					1, 100);
+	writel(0, regs + VDPU381_REG_STA_INT);
+	if (!ret)
+		ret = readl_poll_timeout(regs + VDPU381_REG_DEBUG_INT, status,
+					 status & VDPU381_DEBUG_INT_BUS_IDLE, 1, 1000);
+
+	if (ret) {
+		dev_warn(rkvdec->dev, "soft reset failed\n");
+		if (rkvdec_pulse_resets(rkvdec)) {
+			dev_err(rkvdec->dev, "cannot reset the core\n");
+			return;
+		}
+	}
+
+	rkvdec_iommu_restore(rkvdec);
+}
+
 static void rkvdec_watchdog_func(struct work_struct *work)
 {
 	struct rkvdec_dev *rkvdec;
@@ -1625,7 +1677,9 @@ static void rkvdec_watchdog_func(struct work_struct *work)
 	ctx = v4l2_m2m_get_curr_priv(rkvdec->m2m_dev);
 	if (ctx) {
 		dev_err(rkvdec->dev, "Frame processing timed out!\n");
-		writel(RKVDEC_IRQ_DIS, rkvdec->regs + RKVDEC_REG_INTERRUPT);
+		disable_irq(rkvdec->irq);
+		rkvdec->variant->ops->stop(rkvdec);
+		enable_irq(rkvdec->irq);
 		rkvdec_job_finish(rkvdec, VB2_BUF_STATE_ERROR);
 	}
 }
@@ -1675,6 +1729,7 @@ static int rkvdec_disable_multicore(struct rkvdec_dev *rkvdec)
 
 static const struct rkvdec_variant_ops rk3399_variant_ops = {
 	.irq_handler = rk3399_irq_handler,
+	.stop = rk3399_stop,
 	.colmv_size = rkvdec_colmv_size,
 	.flatten_matrices = transpose_and_flatten_matrices,
 };
@@ -1719,6 +1774,7 @@ static const struct rcb_size_info vdpu381_rcb_sizes[] = {
 
 static const struct rkvdec_variant_ops vdpu381_variant_ops = {
 	.irq_handler = vdpu381_irq_handler,
+	.stop = vdpu381_stop,
 	.colmv_size = rkvdec_colmv_size,
 	.flatten_matrices = transpose_and_flatten_matrices,
 };
@@ -1746,6 +1802,7 @@ static const struct rcb_size_info vdpu383_rcb_sizes[] = {
 
 static const struct rkvdec_variant_ops vdpu383_variant_ops = {
 	.irq_handler = vdpu383_irq_handler,
+	.stop = rk3399_stop,
 	.colmv_size = vdpu383_colmv_size,
 	.flatten_matrices = vdpu383_flatten_matrices,
 	.config_cache = rkvdec_vdpu383_config_cache,
@@ -1850,9 +1907,14 @@ static int rkvdec_probe(struct platform_device *pdev)
 
 	vb2_dma_contig_set_max_seg_size(&pdev->dev, DMA_BIT_MASK(32));
 
+	rkvdec->resets = devm_reset_control_array_get_optional_exclusive(&pdev->dev);
+	if (IS_ERR(rkvdec->resets))
+		return PTR_ERR(rkvdec->resets);
+
 	irq = platform_get_irq(pdev, 0);
 	if (irq < 0)
 		return irq;
+	rkvdec->irq = irq;
 
 	ret = devm_request_threaded_irq(&pdev->dev, irq, NULL,
 					rkvdec_irq_handler, IRQF_ONESHOT,
diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.h b/drivers/media/platform/rockchip/rkvdec/rkvdec.h
index 42f33b12c2301..54bac85bb36bd 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.h
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.h
@@ -74,6 +74,7 @@ vb2_to_rkvdec_decoded_buf(struct vb2_buffer *buf)
 
 struct rkvdec_variant_ops {
 	irqreturn_t (*irq_handler)(struct rkvdec_dev *rkvdec);
+	void (*stop)(struct rkvdec_dev *rkvdec);
 	u32 (*colmv_size)(u16 width, u16 height);
 	void (*flatten_matrices)(u8 *output, const u8 *input, int matrices, int row_length);
 	void (*config_cache)(struct rkvdec_dev *rkvdec);
@@ -141,6 +142,8 @@ struct rkvdec_dev {
 	void __iomem *cache;
 	struct mutex vdev_lock; /* serializes ioctls */
 	struct delayed_work watchdog_work;
+	struct reset_control *resets;
+	int irq;
 	struct gen_pool *sram_pool;
 	struct iommu_domain *iommu_domain;
 	struct iommu_domain *empty_domain;

-- 
2.55.0


