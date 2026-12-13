Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181005;
	b=kE/godaAa4yH2aFH5NtakHm9JBdIt1mAV7KZpw5sJF7xyBI4b9qYtZhvfkAmwvLa0fMg
	 4NwnBTd7cpB2Jc3+k4+f8v7SpHVx1POTHxeek9rD0L/EsEBe+jCzlhU49gD1AQCurMK1H
	 QwNvuq5F1+YnPK2GgbSr4jPWj6tWh4EL0cSRE3+0ULQh6/exhzZwMhhVRT9BIGyO9VVTl
	 ZM8FuwZrSSEx0r0VzBvvivmf9tPmQNGhi/08QH9FqQ20fjR1Pu1NLep2s3IOu3GH86EZJ
	 N6qH5JCY0kBeuJbmsf0y4XZD+GRSagAdHb80/PAUO3o6HJztvS35GrXmenOjX0Qehbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181005;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7W2EquCYb4EBk6qkZxxsWv9T+ysXuwYEpOmRHA0GLGI=;
	b=tAWoiim1gCLY5OQIQBGjEGc3rNur+u1a7jPi0U6JWvgOaJTlTdxXWo9BE2BhZlGW0VMy
	 4B2VCqQfjH5apIAa+cNSxIkQ8ZsP1Bx+fweAbioAXsC/ZVGK5tY1X4C64JBAp9wS9Z8Qd
	 VoeW2/Ifct6EQfrXR2dfwzaYhWL3cRSKbs4q+eVhXhWmSM0FF3zETo3FNDxZFzlCGpfBS
	 IGiEPxS6cIXuQ6QGtAcoNoPiSuI/EUjiB3VuIfKszTJflSKxcaebNxeTx8T7hZfRuCQFe
	 PmyReI71XC/5DRefESoRP6ZvkA8kvnSyW8tTRWY1ujKAs2V/PeY86F29zzixyLzC9Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BZ5ffO1/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC86606A32C;
	Sun, 13 Dec 2026 16:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BZ5ffO1/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7E741F00936;
	Sun, 13 Dec 2026 16:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181005;
	bh=7W2EquCYb4EBk6qkZxxsWv9T+ysXuwYEpOmRHA0GLGI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BZ5ffO1/8K7z7F/yg0rj2QPA7Z0m5FCPnNIMKh0JR18sfzpczM3dfpkUzceVOkNKz
	 6zL56BQdRT6CStoxFRGBGplKHFC+AIJcVlgPo8gfnDpo6HSqlIOM8EyZkOXkCOEYUl
	 ovU97Lc6SyClw7yhY64501S1QVAr3HFwK6VLXPX8q2uvX/NTY7LMLwTxB7zKWNbamA
	 C7ZMfGN0e0kAN5tXM34CKrboXctyMzdwIDDqHOnAzkRmoti9haywNQqyB82aDPkH09
	 19+o8iWncXQbiPcu6Y2orlq0kgOaVZml41DDK4ysaLYp5E0qn8xoKJUkMj4Kf1JAIC
	 rVbl5B42TkIVw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Rosen Penev <rosenp@gmail.com>,
	Sylvain Munaut <tnt@246tNt.com>,
	Andrey Volkov <avolkov@varma-el.com>,
	Dale Farnsworth <dfarnsworth@mvista.com>,
	Grant Likely <grant.likely@secretlab.ca>,
	dmaengine@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 6/9] dmaengine: bestcomm: Defer publishing bcom_eng until initialisation completes
Date: Sun, 13 Dec 2026 16:54:46 +0000
Message-ID: <20261213165545.3432049-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213165545.3432049-1-lee@kernel.org>
References: <20261213165545.3432049-1-lee@kernel.org>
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

mpc52xx_bcom_probe() assigns the newly allocated struct bcom_engine to
the global bcom_eng pointer before calling bcom_engine_init().  A
concurrent call to bcom_task_alloc() can observe a non-NULL bcom_eng
pointer before its spinlock, prefetch control, and task descriptor
table are initialised.

Initialise the engine via a local pointer (disabling prefetch directly
on eng->regs), publish bcom_eng with smp_store_release() only once
initialisation has completed, and pair it with smp_load_acquire() in
bcom_task_alloc().

Fixes: 2f9ea1bde0d1 ("[POWERPC] bestcomm: core bestcomm support for Freescale MPC5200")
Closes: https://sashiko.dev/#/bug/linux-0a202799-4946-44bf-b035-fbb2e329e666
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Disable prefetch directly through eng->regs->PtdCntrl before
   smp_store_release(&bcom_eng, eng) instead of calling
   bcom_disable_prefetch() afterwards
 - Pair with smp_load_acquire(&bcom_eng) in bcom_task_alloc()
 - Drop Frank Li's v2 Reviewed-by following the code change

 drivers/dma/bestcomm/bestcomm.c | 91 ++++++++++++++++++---------------
 1 file changed, 51 insertions(+), 40 deletions(-)

diff --git a/drivers/dma/bestcomm/bestcomm.c b/drivers/dma/bestcomm/bestcomm.c
index 310792ccd748..1573679e75df 100644
--- a/drivers/dma/bestcomm/bestcomm.c
+++ b/drivers/dma/bestcomm/bestcomm.c
@@ -45,30 +45,37 @@ EXPORT_SYMBOL_GPL(bcom_eng);	/* needed for inline functions */
 struct bcom_task *
 bcom_task_alloc(int bd_count, int bd_size, int priv_size)
 {
+	struct bcom_engine *eng;
 	int i, tasknum = -1;
 	struct bcom_task *tsk;
 	int irq;
 
+	/*
+	 * Pairs with smp_store_release() in bcom_engine_init() to ensure
+	 * engine fields are visible before accessing them.
+	 */
+	eng = smp_load_acquire(&bcom_eng);
+
 	/* Don't try to do anything if bestcomm init failed */
-	if (!bcom_eng)
+	if (!eng)
 		return NULL;
 
 	/* Get and reserve a task num */
-	spin_lock(&bcom_eng->lock);
+	spin_lock(&eng->lock);
 
 	for (i=0; i<BCOM_MAX_TASKS; i++)
-		if (!bcom_eng->tdt[i].stop) {	/* we use stop as a marker */
-			bcom_eng->tdt[i].stop = 0xfffffffful; /* dummy addr */
+		if (!eng->tdt[i].stop) {	/* we use stop as a marker */
+			eng->tdt[i].stop = 0xfffffffful; /* dummy addr */
 			tasknum = i;
 			break;
 		}
 
-	spin_unlock(&bcom_eng->lock);
+	spin_unlock(&eng->lock);
 
 	if (tasknum < 0)
 		return NULL;
 
-	irq = platform_get_irq(bcom_eng->pdev, tasknum);
+	irq = platform_get_irq(eng->pdev, tasknum);
 	if (irq < 0)
 		goto err1;
 
@@ -107,7 +114,7 @@ bcom_task_alloc(int bd_count, int bd_size, int priv_size)
 err2:
 	kfree(tsk);
 err1:
-	bcom_eng->tdt[tasknum].stop = 0;
+	eng->tdt[tasknum].stop = 0;
 
 	return NULL;
 }
@@ -268,7 +275,7 @@ static u32 fdt_ops[] = {
 };
 
 
-static int bcom_engine_init(void)
+static int bcom_engine_init(struct bcom_engine *eng)
 {
 	int task;
 	phys_addr_t tdt_pa, ctx_pa, var_pa, fdt_pa;
@@ -280,55 +287,59 @@ static int bcom_engine_init(void)
 	var_size = BCOM_MAX_TASKS * (BCOM_VAR_SIZE + BCOM_INC_SIZE);
 	fdt_size = BCOM_FDT_SIZE;
 
-	bcom_eng->tdt = bcom_sram_alloc(tdt_size, sizeof(u32), &tdt_pa);
-	bcom_eng->ctx = bcom_sram_alloc(ctx_size, BCOM_CTX_ALIGN, &ctx_pa);
-	bcom_eng->var = bcom_sram_alloc(var_size, BCOM_VAR_ALIGN, &var_pa);
-	bcom_eng->fdt = bcom_sram_alloc(fdt_size, BCOM_FDT_ALIGN, &fdt_pa);
+	eng->tdt = bcom_sram_alloc(tdt_size, sizeof(u32), &tdt_pa);
+	eng->ctx = bcom_sram_alloc(ctx_size, BCOM_CTX_ALIGN, &ctx_pa);
+	eng->var = bcom_sram_alloc(var_size, BCOM_VAR_ALIGN, &var_pa);
+	eng->fdt = bcom_sram_alloc(fdt_size, BCOM_FDT_ALIGN, &fdt_pa);
 
-	if (!bcom_eng->tdt || !bcom_eng->ctx || !bcom_eng->var || !bcom_eng->fdt) {
+	if (!eng->tdt || !eng->ctx || !eng->var || !eng->fdt) {
 		printk(KERN_ERR "DMA: SRAM alloc failed in engine init !\n");
 
-		bcom_sram_free(bcom_eng->tdt);
-		bcom_sram_free(bcom_eng->ctx);
-		bcom_sram_free(bcom_eng->var);
-		bcom_sram_free(bcom_eng->fdt);
+		bcom_sram_free(eng->tdt);
+		bcom_sram_free(eng->ctx);
+		bcom_sram_free(eng->var);
+		bcom_sram_free(eng->fdt);
 
 		return -ENOMEM;
 	}
 
-	memset_io(bcom_eng->tdt, 0x00, tdt_size);
-	memset_io(bcom_eng->ctx, 0x00, ctx_size);
-	memset_io(bcom_eng->var, 0x00, var_size);
-	memset_io(bcom_eng->fdt, 0x00, fdt_size);
+	memset_io(eng->tdt, 0x00, tdt_size);
+	memset_io(eng->ctx, 0x00, ctx_size);
+	memset_io(eng->var, 0x00, var_size);
+	memset_io(eng->fdt, 0x00, fdt_size);
 
 	/* Copy the FDT for the EU#3 */
-	memcpy_toio(&bcom_eng->fdt[48], fdt_ops, sizeof(fdt_ops));
+	memcpy_toio(&eng->fdt[48], fdt_ops, sizeof(fdt_ops));
 
 	/* Initialize Task base structure */
 	for (task=0; task<BCOM_MAX_TASKS; task++)
 	{
-		out_be16(&bcom_eng->regs->tcr[task], 0);
-		out_8(&bcom_eng->regs->ipr[task], 0);
+		out_be16(&eng->regs->tcr[task], 0);
+		out_8(&eng->regs->ipr[task], 0);
 
-		bcom_eng->tdt[task].context	= ctx_pa;
-		bcom_eng->tdt[task].var	= var_pa;
-		bcom_eng->tdt[task].fdt	= fdt_pa;
+		eng->tdt[task].context	= ctx_pa;
+		eng->tdt[task].var	= var_pa;
+		eng->tdt[task].fdt	= fdt_pa;
 
 		var_pa += BCOM_VAR_SIZE + BCOM_INC_SIZE;
 		ctx_pa += BCOM_CTX_SIZE;
 	}
 
-	out_be32(&bcom_eng->regs->taskBar, tdt_pa);
+	out_be32(&eng->regs->taskBar, tdt_pa);
 
 	/* Init 'always' initiator */
-	out_8(&bcom_eng->regs->ipr[BCOM_INITIATOR_ALWAYS], BCOM_IPR_ALWAYS);
+	out_8(&eng->regs->ipr[BCOM_INITIATOR_ALWAYS], BCOM_IPR_ALWAYS);
 
 	/* Disable COMM Bus Prefetch on the original 5200; it's broken */
 	if ((mfspr(SPRN_SVR) & MPC5200_SVR_MASK) == MPC5200_SVR)
-		bcom_disable_prefetch();
+		out_be16(&eng->regs->PtdCntrl,
+			 in_be16(&eng->regs->PtdCntrl) | 1);
 
 	/* Init lock */
-	spin_lock_init(&bcom_eng->lock);
+	spin_lock_init(&eng->lock);
+
+	/* Ensure all engine fields are visible before publishing bcom_eng */
+	smp_store_release(&bcom_eng, eng);
 
 	return 0;
 }
@@ -361,6 +372,7 @@ bcom_engine_cleanup(void)
 
 static int mpc52xx_bcom_probe(struct platform_device *op)
 {
+	struct bcom_engine *eng;
 	struct device_node *ofn_sram;
 	struct resource *res_bcom;
 	void __iomem *regs;
@@ -392,32 +404,31 @@ static int mpc52xx_bcom_probe(struct platform_device *op)
 	}
 
 	/* Get a clean struct */
-	bcom_eng = kzalloc_obj(struct bcom_engine);
-	if (!bcom_eng) {
+	eng = kzalloc_obj(struct bcom_engine);
+	if (!eng) {
 		rv = -ENOMEM;
 		goto error_sramclean;
 	}
 
 	/* Save the node */
-	bcom_eng->pdev = op;
-	bcom_eng->regs = regs;
-	bcom_eng->regs_base = res_bcom->start;
+	eng->pdev = op;
+	eng->regs = regs;
+	eng->regs_base = res_bcom->start;
 
 	/* Now, do the real init */
-	rv = bcom_engine_init();
+	rv = bcom_engine_init(eng);
 	if (rv)
 		goto error_sramclean;
 
 	/* Done ! */
 	printk(KERN_INFO "DMA: MPC52xx BestComm engine @%08lx ok !\n",
-		(long)bcom_eng->regs_base);
+		(long)eng->regs_base);
 
 	return 0;
 
 	/* Error path */
 error_sramclean:
-	kfree(bcom_eng);
-	bcom_eng = NULL;
+	kfree(eng);
 	bcom_sram_cleanup();
 
 	printk(KERN_ERR "DMA: MPC52xx BestComm init failed !\n");
-- 
2.56.1.987.g2ec0ab4260-goog

