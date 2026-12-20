Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762447;
	b=INx+5aE/OfDubLhzocpK1LmNgHwi77bD0FlQ2KVKMHgechHIAMRTtfrL07M6V5qojUyN
	 83S2Q6gtfdixeefqmIr5rT2S8rQYE47gFT0QUFxs2dz6cIEYm3dRLXfXM+Tsdw3mF/AG7
	 Use4pptVgs25aouH4IDL49HKtSGGkRsOhtOdE3qE+RRzm91juKsKhqOUkhUY8aUK4oqlx
	 KqC+2iIuF41Btea2vftnaakxjCnWCoYfxzXO9iDmgM25Qa6pzh8iBCSbximhqe9zAuZrY
	 dLBwJmAadxSxfWKTeOSqEI145DTnps+o5cvFeVmvKnjgBYhLKeNAbjBCA4+h+kDzuwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762447;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=QPO5/wK7jCS7FqvSzNE3w4a9EAk2W7UB552XMDIesic=;
	b=mc/52Ss/GbIMZnQqHIxEWd+nbqRCfjtC+ewYjS0kN5Vm1qJlNVM+MWaRQlv8iue5M7Nb
	 bOVJvKWZ55FVfOKu523ujlnBEtuiyJMx/OZ/LNzDZumm1yuSeADzue2lPQXuQaAJOAaLp
	 5vKt36lYDEn+psQZO89zKcaFKV1vZg7vOv+K+xsCnDa8WFDxUk6QTF4FmdnkMtKheOwsW
	 CFxNgFHQwzbKPiKs0R/Fx8KVuv1Sme3SpaR65ZLGLY9oCkLO6UQ5GSk2XSwYl3EhW22c3
	 5TEo9v//nQNTLCTvPtxiaP/9omPgsiQW7jFw7PkYkYdZ8JZf2FyG431oTXw8RgvZjRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=BIEYiUFK;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08A13606A31A;
	Sun, 20 Dec 2026 10:27:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08A13606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=BIEYiUFK
Received: from PC-202605011814.localdomain (unknown [223.112.146.162])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7190e7c84;
	Sun, 20 Dec 2026 18:27:16 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Vinod Koul <vkoul@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] dmaengine: qcom: gpi: Avoid devm_request_irq() in IRQ/tasklet context
Date: Sun, 20 Dec 2026 19:27:16 +0900
Message-Id: <20261220102716.4083259-1-runyu.xiao@seu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa292fdce1103a1kunmd5aa4751abbd7
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTxgfVkJKShhKShgYTkoZHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSkpJVUpPTVVKTUlZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pPSExVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=BIEYiUFKTvH2ExLxwN1aNBNx1VEHQ7UezACWc69dSc68+OtVOfZE2ztq7LapVNr5b5tMRvDYfqtLklvbSZKazppvqpOv4iaY/t0K5cqPA2N+ju0xlP+IxGBVWAnmYFJSv9Xkc59VzZ6sJhG/kcFxO34UoLoITKvIPgMw9hwARDY=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=QPO5/wK7jCS7FqvSzNE3w4a9EAk2W7UB552XMDIesic=;
	h=date:mime-version:subject:message-id:from;

gpi_config_interrupts() calls devm_request_irq() and enables hardware
interrupts before setting gpii->configured_irq = true and initializing
gpii->cntxt_type_irq_msk. Both the hardirq handler gpi_handle_irq() (via
gpi_process_ieob()) and gpi_ev_tasklet() call gpi_config_interrupts()
with MASK_IEOB_SETTINGS. If an interrupt fires before
gpii->configured_irq is set, the IRQ or tasklet path re-enters
devm_request_irq() in atomic context and uses a stale
cntxt_type_irq_msk.

Handle MASK_IEOB_SETTINGS first without touching IRQ registration. In
the default initialization path, keep hardware interrupt assertion
disabled across devm_request_irq(), initialize gpii->cntxt_type_irq_msk
and set gpii->configured_irq = true before programming the interrupt
masks, and enable GPII_n_CNTXT_INTSET last.

An LLM assisted with this patch. Our static analysis tool flagged this
issue.

Compile-tested only (ARCH=arm64 defconfig + CONFIG_QCOM_GPI_DMA=m W=1
build of drivers/dma/qcom/gpi.o with Clang 21.1.8, zero warnings);
runtime behavior was not tested.

Fixes: 5d0c3533a19f ("dmaengine: qcom: Add GPI dma driver")
Cc: stable@vger.kernel.org
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
 drivers/dma/qcom/gpi.c | 79 ++++++++++++++++++++++--------------------
 1 file changed, 41 insertions(+), 38 deletions(-)

diff --git a/drivers/dma/qcom/gpi.c b/drivers/dma/qcom/gpi.c
index d3c3d0f35afbe..1d3d241f1bb2a 100644
--- a/drivers/dma/qcom/gpi.c
+++ b/drivers/dma/qcom/gpi.c
@@ -613,17 +613,6 @@ static int gpi_config_interrupts(struct gpii *gpii, enum gpii_irq_settings setti
 			      GPII_n_CNTXT_TYPE_IRQ_MSK_CH_CTRL);
 	int ret;
 
-	if (!gpii->configured_irq) {
-		ret = devm_request_irq(gpii->gpi_dev->dev, gpii->irq,
-				       gpi_handle_irq, IRQF_TRIGGER_HIGH,
-				       "gpi-dma", gpii);
-		if (ret < 0) {
-			dev_err(gpii->gpi_dev->dev, "error request irq:%d ret:%d\n",
-				gpii->irq, ret);
-			return ret;
-		}
-	}
-
 	if (settings == MASK_IEOB_SETTINGS) {
 		/*
 		 * GPII only uses one EV ring per gpii so we can globally
@@ -635,35 +624,49 @@ static int gpi_config_interrupts(struct gpii *gpii, enum gpii_irq_settings setti
 			gpii->cntxt_type_irq_msk &= ~(GPII_n_CNTXT_TYPE_IRQ_MSK_IEOB);
 		gpi_update_reg(gpii, GPII_n_CNTXT_TYPE_IRQ_MSK_OFFS(gpii->gpii_id),
 			       GPII_n_CNTXT_TYPE_IRQ_MSK_BMSK, gpii->cntxt_type_irq_msk);
-	} else {
-		gpi_update_reg(gpii, GPII_n_CNTXT_TYPE_IRQ_MSK_OFFS(gpii->gpii_id),
-			       GPII_n_CNTXT_TYPE_IRQ_MSK_BMSK, enable);
-		gpi_update_reg(gpii, GPII_n_CNTXT_SRC_IEOB_IRQ_MSK_OFFS(gpii->gpii_id),
-			       GPII_n_CNTXT_SRC_IEOB_IRQ_MSK_BMSK,
-			       GPII_n_CNTXT_SRC_IEOB_IRQ_MSK_BMSK);
-		gpi_update_reg(gpii, GPII_n_CNTXT_SRC_CH_IRQ_MSK_OFFS(gpii->gpii_id),
-			       GPII_n_CNTXT_SRC_CH_IRQ_MSK_BMSK,
-			       GPII_n_CNTXT_SRC_CH_IRQ_MSK_BMSK);
-		gpi_update_reg(gpii, GPII_n_CNTXT_SRC_EV_CH_IRQ_MSK_OFFS(gpii->gpii_id),
-			       GPII_n_CNTXT_SRC_EV_CH_IRQ_MSK_BMSK,
-			       GPII_n_CNTXT_SRC_EV_CH_IRQ_MSK_BMSK);
-		gpi_update_reg(gpii, GPII_n_CNTXT_GLOB_IRQ_EN_OFFS(gpii->gpii_id),
-			       GPII_n_CNTXT_GPII_IRQ_EN_BMSK,
-			       GPII_n_CNTXT_GPII_IRQ_EN_BMSK);
-		gpi_update_reg(gpii, GPII_n_CNTXT_GPII_IRQ_EN_OFFS(gpii->gpii_id),
-			       GPII_n_CNTXT_GPII_IRQ_EN_BMSK, GPII_n_CNTXT_GPII_IRQ_EN_BMSK);
-		gpi_update_reg(gpii, GPII_n_CNTXT_MSI_BASE_LSB_OFFS(gpii->gpii_id), U32_MAX, 0);
-		gpi_update_reg(gpii, GPII_n_CNTXT_MSI_BASE_MSB_OFFS(gpii->gpii_id), U32_MAX, 0);
-		gpi_update_reg(gpii, GPII_n_CNTXT_SCRATCH_0_OFFS(gpii->gpii_id), U32_MAX, 0);
-		gpi_update_reg(gpii, GPII_n_CNTXT_SCRATCH_1_OFFS(gpii->gpii_id), U32_MAX, 0);
-		gpi_update_reg(gpii, GPII_n_CNTXT_INTSET_OFFS(gpii->gpii_id),
-			       GPII_n_CNTXT_INTSET_BMSK, 1);
-		gpi_update_reg(gpii, GPII_n_ERROR_LOG_OFFS(gpii->gpii_id), U32_MAX, 0);
-
-		gpii->cntxt_type_irq_msk = enable;
+		return 0;
+	}
+
+	gpi_update_reg(gpii, GPII_n_CNTXT_INTSET_OFFS(gpii->gpii_id),
+		       GPII_n_CNTXT_INTSET_BMSK, 0);
+	gpii->cntxt_type_irq_msk = enable;
+
+	if (!gpii->configured_irq) {
+		ret = devm_request_irq(gpii->gpi_dev->dev, gpii->irq,
+				       gpi_handle_irq, IRQF_TRIGGER_HIGH,
+				       "gpi-dma", gpii);
+		if (ret < 0) {
+			dev_err(gpii->gpi_dev->dev, "error request irq:%d ret:%d\n",
+				gpii->irq, ret);
+			return ret;
+		}
+		gpii->configured_irq = true;
 	}
 
-	gpii->configured_irq = true;
+	gpi_update_reg(gpii, GPII_n_CNTXT_TYPE_IRQ_MSK_OFFS(gpii->gpii_id),
+		       GPII_n_CNTXT_TYPE_IRQ_MSK_BMSK, enable);
+	gpi_update_reg(gpii, GPII_n_CNTXT_SRC_IEOB_IRQ_MSK_OFFS(gpii->gpii_id),
+		       GPII_n_CNTXT_SRC_IEOB_IRQ_MSK_BMSK,
+		       GPII_n_CNTXT_SRC_IEOB_IRQ_MSK_BMSK);
+	gpi_update_reg(gpii, GPII_n_CNTXT_SRC_CH_IRQ_MSK_OFFS(gpii->gpii_id),
+		       GPII_n_CNTXT_SRC_CH_IRQ_MSK_BMSK,
+		       GPII_n_CNTXT_SRC_CH_IRQ_MSK_BMSK);
+	gpi_update_reg(gpii, GPII_n_CNTXT_SRC_EV_CH_IRQ_MSK_OFFS(gpii->gpii_id),
+		       GPII_n_CNTXT_SRC_EV_CH_IRQ_MSK_BMSK,
+		       GPII_n_CNTXT_SRC_EV_CH_IRQ_MSK_BMSK);
+	gpi_update_reg(gpii, GPII_n_CNTXT_GLOB_IRQ_EN_OFFS(gpii->gpii_id),
+		       GPII_n_CNTXT_GPII_IRQ_EN_BMSK,
+		       GPII_n_CNTXT_GPII_IRQ_EN_BMSK);
+	gpi_update_reg(gpii, GPII_n_CNTXT_GPII_IRQ_EN_OFFS(gpii->gpii_id),
+		       GPII_n_CNTXT_GPII_IRQ_EN_BMSK, GPII_n_CNTXT_GPII_IRQ_EN_BMSK);
+	gpi_update_reg(gpii, GPII_n_CNTXT_MSI_BASE_LSB_OFFS(gpii->gpii_id), U32_MAX, 0);
+	gpi_update_reg(gpii, GPII_n_CNTXT_MSI_BASE_MSB_OFFS(gpii->gpii_id), U32_MAX, 0);
+	gpi_update_reg(gpii, GPII_n_CNTXT_SCRATCH_0_OFFS(gpii->gpii_id), U32_MAX, 0);
+	gpi_update_reg(gpii, GPII_n_CNTXT_SCRATCH_1_OFFS(gpii->gpii_id), U32_MAX, 0);
+	gpi_update_reg(gpii, GPII_n_ERROR_LOG_OFFS(gpii->gpii_id), U32_MAX, 0);
+	gpi_update_reg(gpii, GPII_n_CNTXT_INTSET_OFFS(gpii->gpii_id),
+		       GPII_n_CNTXT_INTSET_BMSK, 1);
+
 	return 0;
 }
 
-- 
2.34.1

