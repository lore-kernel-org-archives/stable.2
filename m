Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797772925;
	b=5Djz3e+EKm4I6IbxJSRxZTJqTcorgfBzbacGRVc5xW3zD7y2BudwhgyZezudNjRc1Wyu
	 U1KDxfdriXK0rq864JTvaS72L/ySr35kODPFvejD00aoiCRJpVr6IbiUoyfjO3wEqFsl1
	 0o14SEBSE7xvOnihV1jmJV841UqWGrSiTOEBZLeyilH+0jEdFEmb1wnMuaK68V0p9M1wh
	 6TKgk9KEljegKEC1veX08xvQuO8Yi9hmlL9QHfX1GTS5/NISxAh257dfkUgazlbg2vv9O
	 6jhZKFqI0N6VeX24fvbMZUdml2ardwIvnphAMPE+FAcyFTebfs+GFT7rJeUxXQwU4/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797772925;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=nv1UyU8NrTZZCJ5z9k6nYY7EJEezRuAUTffPnF/TDcQ=;
	b=UZFz5aUBQ6haLE4v0u9EtgaUHL8g7DLcIGVzyNRS4O5kL2ZzugjUm+JtunR8GBfZA0GW
	 dfMtZZP1Jy2AK9wFUlkxXxonVMbFXFk4/hO1aFycXU5qQRpinbTc3WKRZqAxt6R/ghdYu
	 FLOcl+/xrIXrFtnw45esy3cgrcvyOhOBjjlbrfqy1WK2owv6tCM9a1G2HDKGH3qot0lr0
	 Bs8KB/hJinpeNjPgtrxC3zCdLqfbXdP/1ipBo4joy+MmAXBb/MXHiCo2rwGO3RIs9kWdB
	 8YSAJIYYNEHqi2FjEn0XnzlYrpohrfWhTERrQWU1x7415E/auSswfhnvHvEc0DA/+xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=Y2JDaQFW;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66440606A325;
	Sun, 20 Dec 2026 13:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66440606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=Y2JDaQFW
Received: from PC-202605011814.localdomain (unknown [222.191.246.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71923733a;
	Sun, 20 Dec 2026 21:21:57 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Vinod Koul <vkoul@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2] dmaengine: qcom: gpi: Split IEOB masking and quiesce IRQs across registration
Date: Sun, 20 Dec 2026 22:21:12 +0900
Message-Id: <20261220132112.4162379-1-runyu.xiao@seu.edu.cn>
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
X-HM-Tid: 0aa2939dba6003a1kunm5cd190a9b3f2c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaT0sZVk4fTktCGRlCS0xKTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkJKVUlPTVVJT0lZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pPSExVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=Y2JDaQFW16cCjuPaoVPT3uwDlfYpXq7eLYX1aCZQiYewF28dA1KgX1iAHo6JUU/2ZcKvXp8fZfNodFpxR21zFbqD2/u5GXviUvoZ9KWbMKlL4m2BO4cZbGFYyzSBAHMsaMfAGIKu/fpjjen5d4+b5340P+uutFM3MPnMr7RlYxI=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=nv1UyU8NrTZZCJ5z9k6nYY7EJEezRuAUTffPnF/TDcQ=;
	h=date:mime-version:subject:message-id:from;

gpi_config_interrupts() calls devm_request_irq() and enables hardware
interrupts before setting gpii->configured_irq = true and initializing
gpii->cntxt_type_irq_msk. Both the hardirq handler gpi_handle_irq() (via
gpi_process_ieob()) and gpi_ev_tasklet() call gpi_config_interrupts()
with MASK_IEOB_SETTINGS. If an interrupt fires before
gpii->configured_irq is set, the IRQ or tasklet path re-enters
devm_request_irq() in atomic context and updates GPII_n_CNTXT_TYPE_IRQ_MSK
with an uninitialized cntxt_type_irq_msk.

Split IEOB masking out into a dedicated gpi_enable_ieob_irq() helper
that never touches IRQ registration, and drop the now-unused enum
gpii_irq_settings. In gpi_config_interrupts(), mask all interrupt
enable/mask registers while keeping wired IRQ mode (CNTXT_INTSET = 1)
and flush the posted MMIO writes with a readback before calling
devm_request_irq(). After IRQ registration succeeds, enable the
individual interrupt sources, publish gpii->cntxt_type_irq_msk with a
wmb(), and unmask GPII_n_CNTXT_TYPE_IRQ_MSK last.

An LLM assisted with this patch. Our static analysis tool flagged this
issue.

Compile-tested only (ARCH=arm64 defconfig + CONFIG_QCOM_GPI_DMA=m W=1
build of drivers/dma/qcom/gpi.o with Clang 21.1.8, zero warnings);
runtime behavior was not tested.

Fixes: 5d0c3533a19f ("dmaengine: qcom: Add GPI dma driver")
Cc: stable@vger.kernel.org
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
Changes in v2:
- Split MASK_IEOB_SETTINGS out into gpi_enable_ieob_irq() and remove
  enum gpii_irq_settings.
- Keep GPII_n_CNTXT_INTSET set to 1 (wired IRQ mode) instead of writing
  0 (MSI mode), and mask the actual IRQ mask/enable registers plus flush
  posted writes with a readback across devm_request_irq().
- Publish gpii->cntxt_type_irq_msk with wmb() before unmasking
  GPII_n_CNTXT_TYPE_IRQ_MSK last.
- Link to v1: https://lore.kernel.org/all/20261220102716.4083259-1-runyu.xiao@seu.edu.cn/

 drivers/dma/qcom/gpi.c | 119 +++++++++++++++++++++++------------------
 1 file changed, 67 insertions(+), 52 deletions(-)

diff --git a/drivers/dma/qcom/gpi.c b/drivers/dma/qcom/gpi.c
index d3c3d0f35afbe..9468e8e677a5c 100644
--- a/drivers/dma/qcom/gpi.c
+++ b/drivers/dma/qcom/gpi.c
@@ -287,11 +287,6 @@ union __packed gpi_event {
 	struct __packed gpi_ere gpi_ere;
 };
 
-enum gpii_irq_settings {
-	DEFAULT_IRQ_SETTINGS,
-	MASK_IEOB_SETTINGS,
-};
-
 enum gpi_ev_state {
 	DEFAULT_EV_CH_STATE = 0,
 	EV_STATE_NOT_ALLOCATED = DEFAULT_EV_CH_STATE,
@@ -603,16 +598,54 @@ static void gpi_disable_interrupts(struct gpii *gpii)
 	gpii->configured_irq = false;
 }
 
+/*
+ * GPII only uses one EV ring per gpii so we can globally
+ * enable/disable the IEOB interrupt.
+ */
+static void gpi_enable_ieob_irq(struct gpii *gpii, bool enable)
+{
+	if (enable)
+		gpii->cntxt_type_irq_msk |= GPII_n_CNTXT_TYPE_IRQ_MSK_IEOB;
+	else
+		gpii->cntxt_type_irq_msk &= ~GPII_n_CNTXT_TYPE_IRQ_MSK_IEOB;
+
+	gpi_update_reg(gpii, GPII_n_CNTXT_TYPE_IRQ_MSK_OFFS(gpii->gpii_id),
+		       GPII_n_CNTXT_TYPE_IRQ_MSK_BMSK, gpii->cntxt_type_irq_msk);
+}
+
 /* configure and enable interrupts */
-static int gpi_config_interrupts(struct gpii *gpii, enum gpii_irq_settings settings, bool mask)
+static int gpi_config_interrupts(struct gpii *gpii)
 {
 	const u32 enable = (GPII_n_CNTXT_TYPE_IRQ_MSK_GENERAL |
-			      GPII_n_CNTXT_TYPE_IRQ_MSK_IEOB |
-			      GPII_n_CNTXT_TYPE_IRQ_MSK_GLOB |
-			      GPII_n_CNTXT_TYPE_IRQ_MSK_EV_CTRL |
-			      GPII_n_CNTXT_TYPE_IRQ_MSK_CH_CTRL);
+			    GPII_n_CNTXT_TYPE_IRQ_MSK_IEOB |
+			    GPII_n_CNTXT_TYPE_IRQ_MSK_GLOB |
+			    GPII_n_CNTXT_TYPE_IRQ_MSK_EV_CTRL |
+			    GPII_n_CNTXT_TYPE_IRQ_MSK_CH_CTRL);
 	int ret;
 
+	/* Keep interrupts masked in wired IRQ mode across devm_request_irq() */
+	gpi_update_reg(gpii, GPII_n_CNTXT_TYPE_IRQ_MSK_OFFS(gpii->gpii_id),
+		       GPII_n_CNTXT_TYPE_IRQ_MSK_BMSK, 0);
+	gpi_update_reg(gpii, GPII_n_CNTXT_SRC_IEOB_IRQ_MSK_OFFS(gpii->gpii_id),
+		       GPII_n_CNTXT_SRC_IEOB_IRQ_MSK_BMSK, 0);
+	gpi_update_reg(gpii, GPII_n_CNTXT_SRC_CH_IRQ_MSK_OFFS(gpii->gpii_id),
+		       GPII_n_CNTXT_SRC_CH_IRQ_MSK_BMSK, 0);
+	gpi_update_reg(gpii, GPII_n_CNTXT_SRC_EV_CH_IRQ_MSK_OFFS(gpii->gpii_id),
+		       GPII_n_CNTXT_SRC_EV_CH_IRQ_MSK_BMSK, 0);
+	gpi_update_reg(gpii, GPII_n_CNTXT_GLOB_IRQ_EN_OFFS(gpii->gpii_id),
+		       GPII_n_CNTXT_GPII_IRQ_EN_BMSK, 0);
+	gpi_update_reg(gpii, GPII_n_CNTXT_GPII_IRQ_EN_OFFS(gpii->gpii_id),
+		       GPII_n_CNTXT_GPII_IRQ_EN_BMSK, 0);
+	gpi_update_reg(gpii, GPII_n_CNTXT_MSI_BASE_LSB_OFFS(gpii->gpii_id), U32_MAX, 0);
+	gpi_update_reg(gpii, GPII_n_CNTXT_MSI_BASE_MSB_OFFS(gpii->gpii_id), U32_MAX, 0);
+	gpi_update_reg(gpii, GPII_n_CNTXT_SCRATCH_0_OFFS(gpii->gpii_id), U32_MAX, 0);
+	gpi_update_reg(gpii, GPII_n_CNTXT_SCRATCH_1_OFFS(gpii->gpii_id), U32_MAX, 0);
+	gpi_update_reg(gpii, GPII_n_CNTXT_INTSET_OFFS(gpii->gpii_id),
+		       GPII_n_CNTXT_INTSET_BMSK, 1);
+	gpi_update_reg(gpii, GPII_n_ERROR_LOG_OFFS(gpii->gpii_id), U32_MAX, 0);
+	gpi_read_reg(gpii, gpii->regs + GPII_n_CNTXT_TYPE_IRQ_MSK_OFFS(gpii->gpii_id));
+	gpii->cntxt_type_irq_msk = 0;
+
 	if (!gpii->configured_irq) {
 		ret = devm_request_irq(gpii->gpi_dev->dev, gpii->irq,
 				       gpi_handle_irq, IRQF_TRIGGER_HIGH,
@@ -622,48 +655,30 @@ static int gpi_config_interrupts(struct gpii *gpii, enum gpii_irq_settings setti
 				gpii->irq, ret);
 			return ret;
 		}
+		gpii->configured_irq = true;
 	}
 
-	if (settings == MASK_IEOB_SETTINGS) {
-		/*
-		 * GPII only uses one EV ring per gpii so we can globally
-		 * enable/disable IEOB interrupt
-		 */
-		if (mask)
-			gpii->cntxt_type_irq_msk |= GPII_n_CNTXT_TYPE_IRQ_MSK_IEOB;
-		else
-			gpii->cntxt_type_irq_msk &= ~(GPII_n_CNTXT_TYPE_IRQ_MSK_IEOB);
-		gpi_update_reg(gpii, GPII_n_CNTXT_TYPE_IRQ_MSK_OFFS(gpii->gpii_id),
-			       GPII_n_CNTXT_TYPE_IRQ_MSK_BMSK, gpii->cntxt_type_irq_msk);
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
-	}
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
+
+	gpii->cntxt_type_irq_msk = enable;
+	/* Ensure cntxt_type_irq_msk is visible before unmasking interrupts */
+	wmb();
+	gpi_update_reg(gpii, GPII_n_CNTXT_TYPE_IRQ_MSK_OFFS(gpii->gpii_id),
+		       GPII_n_CNTXT_TYPE_IRQ_MSK_BMSK, enable);
 
-	gpii->configured_irq = true;
 	return 0;
 }
 
@@ -739,7 +754,7 @@ static void gpi_process_ieob(struct gpii *gpii)
 {
 	gpi_write_reg(gpii, gpii->ieob_clr_reg, BIT(0));
 
-	gpi_config_interrupts(gpii, MASK_IEOB_SETTINGS, 0);
+	gpi_enable_ieob_irq(gpii, false);
 	tasklet_hi_schedule(&gpii->ev_task);
 }
 
@@ -1147,7 +1162,7 @@ static void gpi_ev_tasklet(unsigned long data)
 	gpi_process_events(gpii);
 
 	/* enable IEOB, switching back to interrupts */
-	gpi_config_interrupts(gpii, MASK_IEOB_SETTINGS, 1);
+	gpi_enable_ieob_irq(gpii, true);
 	read_unlock(&gpii->pm_lock);
 }
 
@@ -1930,7 +1945,7 @@ static int gpi_ch_init(struct gchan *gchan)
 	write_lock_irq(&gpii->pm_lock);
 	gpii->pm_state = PREPARE_HARDWARE;
 	write_unlock_irq(&gpii->pm_lock);
-	ret = gpi_config_interrupts(gpii, DEFAULT_IRQ_SETTINGS, 0);
+	ret = gpi_config_interrupts(gpii);
 	if (ret) {
 		dev_err(gpii->gpi_dev->dev, "error config. interrupts, ret:%d\n", ret);
 		goto error_config_int;
-- 
2.34.1

