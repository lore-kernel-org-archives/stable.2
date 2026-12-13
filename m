Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797202769;
	b=pOuJr+VND0TfZYMFT/864s35Q+NIvFwfUiy9/eXjjougvpS3fgJow6lTymHq9RSUvMyf
	 eIuNIfbLvQl0kL99Jj7OAIa2cVCJISSpuAPOyFnaAG9e6qrShjE6HszyjyrGI/p5zvIJ2
	 iJIiKNz5aTqXmv4NStkxjGOYXGVZTehNdbsw0w9AGchR9zk0TXLlo5Z3yaEKvKs+pvnnL
	 kxlA2en//ABVAY/q5I1BNJi2E9885iTa437fUgCYMTxuN2/rBo5XqGZsxrBSu++pg5tQm
	 MGQPDwWlkOs8xtMbJrbPoQzHDzepAmWaPLYbP3UO5dXpwc+tqMaOSgBsTsvVwmLCGPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202769;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wNjqxUNHICVcMN9ipK2j98XLw2aZvveGUH0fcRe99t8=;
	b=vel7x1j/K6CTqi0c4eD8WjhiZXGGi9es6y7JHsNBQVE27rdiDHXu3QQydNDXHTyV6Kpm
	 TpS7iFwKtOtBybmc/MhKZcwjNutIJFRpb1RxCSsUDvM0ixc0E4tU+wYnwgxO71E4FBXIm
	 uMsmEUbpQ8l2Nr0odXmeeA/SMrJ0eKbm/dknIlk5Y1EjFI+zSuI84tLXi+g7IojwcFNxi
	 jAG/AC3Daf/RvwkapgiFGqeshYjUZVumHhrZNMEbUr0bjk7613fwQhm70hhsZvaY+NHA2
	 55e4fqSelb7ok8mtSKitm7Y8Emvr5dCyCqXua2u8MVMHy6rwtWHAaxeqfLlpIx7RmVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QRdm2uJP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38272606A6A2;
	Sun, 13 Dec 2026 22:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QRdm2uJP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797202768;
	b=OwtzPGquwJBgxqYSHM/bb9hNavPrbOYTTTI2u4kh4crbeQ6zlZdl/vdhBS1j26TbzSYk
	 KkNk6Kh85r0CA4Cvzr28fQJkG8xvtBAQV1tkcKcz7CdcGpIqRHxx0A/x6h3JrPZsCqsSr
	 cNdSPmIb3LccbTQtGdDWloEpvgIPafK1gwDyLpUuVOv/RrVodBcyLHkoMbjGMKHWg9G3C
	 i3g3G1Nyfik1Vflqniit3UPqYk35wBzEXzuZmidTbiiuJ7Du+v5/DvVFV0LsBouXMN9GV
	 qkd4wkmw/V/3tEIVK5rQiJTSQxOZvCEUajl+gsGykGpnQFPdmCPSrvwM9uwcxmJMhYw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797202768;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wNjqxUNHICVcMN9ipK2j98XLw2aZvveGUH0fcRe99t8=;
	b=LoIce9yTi9W5t5+LpX897ujz5gf1oQ+jdz0d8uxAf458vTCmfr4MptrVrbt3M02RdoNU
	 Cvl8OxQ8aaFcrRzNghguYuUcCl8GicFJfmZL4gtUCKj02C6q7fxHwQ7d21TG0y4GBe+FL
	 Hg0tvIYXt4KjrTRAGUVut4eJPq6MDN0x/fkNQsK47y+Fhvgl+Z5xrHhGIwAIcbbB64dWw
	 MIcsq852oRQWB+t3fo05PURBvX6P/9BDkKhlcGCedWEUjEpNkqWmwiElWpJlXz66y0MNR
	 HQ8KkIcxl9ymZLvih97IPfIL58fqvHDXNHJcVv8h2lpksxm/4cQ11GcmpwcJOwvzfAw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 664DA1F0156A;
	Sun, 13 Dec 2026 22:59:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202768;
	bh=wNjqxUNHICVcMN9ipK2j98XLw2aZvveGUH0fcRe99t8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QRdm2uJPPZb0S0Bll8G4V4zxlmjkAnlvehoXyDJ5RUBlefYNCsy66zBT3M9Q3Uk01
	 d24F9/BkJMO5jAFne9jKUK0+OpR5YdD3ObOtYkqZv4BpZWSVzD9nMkDhKbEce1MRzM
	 0oIDCAIbxE6D8x6q0OgrVGSU6z4IkWC5ARRuguqEQDxzW/ih25sw4SxfNPNLxLRf83
	 JPJLVCGUmIK3PhD/H3o/+C3RDMN4dfNtetBursbCURLyialOAGgUmLGpmgHJKHq7sd
	 7X1NdG8kLAJbjD3b1w7YC+VUX3ewibKp9yKSuyt/tPZKX6Edx2QoCKkpnWtFDs9A4a
	 Y5UqZYEJ0NNHw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E99205375B;
	Sun, 13 Dec 2026 22:59:26 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 23:59:28 +0100
Subject: [PATCH 3/4] media: qcom: iris: Fix IRQ deadlock and race with VPU
 power-off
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
Message-Id: <20261213-iris-pm-irq-fixes-v1-3-f056af12509f@gmail.com>
References: <20261213-iris-pm-irq-fixes-v1-0-f056af12509f@gmail.com>
In-Reply-To: <20261213-iris-pm-irq-fixes-v1-0-f056af12509f@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, Hungyu Lin <dennylin0707@gmail.com>, 
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797202765; l=6793;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=iQxe4ISd8De7BZo4/jaT5FbBT2hQuD6hXlDZ9aknhpU=;
 b=HcYnn61mzWaUWt80u3DU46eY83MhPBdZmCMhG5KYppGDBaR7+5hxeS5snDsyWgB8R+dSp+s0Q
 5F/SY17FHx1BndqvPrX7PpHq1rTPJiSBXHD+g6+vSCRJPdKNdo8RUpm
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Reply-To: gollusciolorenzo@gmail.com
Content-Transfer-Encoding: 7bit

From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

Commit b9c2215bdedc ("media: qcom: iris: use disable_irq() during
power-off") replaced disable_irq_nosync() with disable_irq() in
iris_vpu_power_off() to keep the threaded IRQ handler from accessing VPU
registers after power-off.

Because every caller of iris_vpu_power_off() holds core->lock while
iris_hfi_isr_handler() also acquires core->lock, an IRQ firing right
before power-off deadlocks:

  CPU0 (power-off)                   CPU1 (IRQ thread)
  ----------------                   -----------------
  mutex_lock(&core->lock)
                                     iris_hfi_isr() -> disable_irq_nosync()
                                     iris_hfi_isr_handler()
                                       mutex_lock(&core->lock)  <- blocks
  iris_vpu_power_off()
    disable_irq(core->irq)           <- waits for CPU1 -> deadlock

Fix both the deadlock and the power-off race cleanly:
- Mark core->powered = false and mask the IRQ with disable_irq_nosync()
  under core->lock before powering down the VPU, and mark
  core->powered = true before enable_irq() in iris_vpu_power_on().
- In iris_hfi_isr_handler(), check core->powered under core->lock; if
  already powered off, balance the hard IRQ's disable_irq_nosync() with
  enable_irq() and return without touching hardware registers. Snapshot
  the watchdog status under core->lock as well.
- Track core->handling_response while sys_hfi_response_handler() runs and
  return -EAGAIN from iris_hfi_pm_suspend() so runtime autosuspend cannot
  power off the VPU mid-response.
- Drain IRQs synchronously with disable_irq() in iris_remove() (without
  holding core->lock) before cancelling sys_error_handler and calling
  iris_core_deinit().

Fixes: b9c2215bdedc ("media: qcom: iris: use disable_irq() during power-off")
Cc: stable@vger.kernel.org
Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
---
 drivers/media/platform/qcom/iris/iris_core.h       |  4 ++++
 drivers/media/platform/qcom/iris/iris_hfi_common.c | 20 +++++++++++++++++++-
 drivers/media/platform/qcom/iris/iris_probe.c      |  5 +++++
 drivers/media/platform/qcom/iris/iris_vpu_common.c | 11 ++++++++---
 4 files changed, 36 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_core.h b/drivers/media/platform/qcom/iris/iris_core.h
index 3e4cf652b..e7785706e 100644
--- a/drivers/media/platform/qcom/iris/iris_core.h
+++ b/drivers/media/platform/qcom/iris/iris_core.h
@@ -77,6 +77,8 @@ struct qcom_ubwc_cfg_data;
  * @hfi_sys_ops: iris HFI system ops
  * @core_init_done: structure of signal completion for system response
  * @intr_status: interrupt status
+ * @powered: VPU registers can be accessed under @lock
+ * @handling_response: threaded IRQ is processing firmware responses
  * @sys_error_handler: a delayed work for handling system fatal error
  * @instances: a list_head of all instances
  * @inst_fw_caps_dec: an array of supported instance capabilities by decoder
@@ -123,6 +125,8 @@ struct iris_core {
 	const struct iris_hfi_sys_ops		*hfi_sys_ops;
 	struct completion			core_init_done;
 	u32					intr_status;
+	bool					powered;
+	bool					handling_response;
 	struct delayed_work			sys_error_handler;
 	struct list_head			instances;
 	/* encoder and decoder have overlapping caps, so two different arrays are required */
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_common.c b/drivers/media/platform/qcom/iris/iris_hfi_common.c
index dad906d03..8c8f5c34a 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_common.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_common.c
@@ -100,19 +100,32 @@ irqreturn_t iris_hfi_isr(int irq, void *data)
 irqreturn_t iris_hfi_isr_handler(int irq, void *data)
 {
 	struct iris_core *core = data;
+	bool watchdog;
 
 	if (!core)
 		return IRQ_NONE;
 
 	mutex_lock(&core->lock);
+	if (!core->powered) {
+		mutex_unlock(&core->lock);
+		/* Balance the hard IRQ's mask, leaving the power-off mask. */
+		enable_irq(irq);
+		return IRQ_HANDLED;
+	}
+	core->handling_response = true;
 	pm_runtime_mark_last_busy(core->dev);
 	iris_vpu_clear_interrupt(core);
+	watchdog = iris_vpu_watchdog(core, core->intr_status);
 	mutex_unlock(&core->lock);
 
 	if (core->hfi_sys_ops)
 		core->hfi_sys_ops->sys_hfi_response_handler(core);
 
-	if (!iris_vpu_watchdog(core, core->intr_status))
+	mutex_lock(&core->lock);
+	core->handling_response = false;
+	mutex_unlock(&core->lock);
+
+	if (!watchdog)
 		enable_irq(irq);
 
 	return IRQ_HANDLED;
@@ -122,6 +135,11 @@ int iris_hfi_pm_suspend(struct iris_core *core)
 {
 	int ret;
 
+	if (core->handling_response) {
+		pm_runtime_mark_last_busy(core->dev);
+		return -EAGAIN;
+	}
+
 	ret = iris_vpu_prepare_pc(core);
 	if (ret) {
 		pm_runtime_mark_last_busy(core->dev);
diff --git a/drivers/media/platform/qcom/iris/iris_probe.c b/drivers/media/platform/qcom/iris/iris_probe.c
index ea8c08c5b..7b98b145d 100644
--- a/drivers/media/platform/qcom/iris/iris_probe.c
+++ b/drivers/media/platform/qcom/iris/iris_probe.c
@@ -251,6 +251,11 @@ static void iris_remove(struct platform_device *pdev)
 	if (!core)
 		return;
 
+	/*
+	 * Drain IRQs before cancelling recovery and tearing down the queues;
+	 * keep this extra disable depth until devres frees the IRQ.
+	 */
+	disable_irq(core->irq);
 	cancel_delayed_work_sync(&core->sys_error_handler);
 
 	iris_core_deinit(core);
diff --git a/drivers/media/platform/qcom/iris/iris_vpu_common.c b/drivers/media/platform/qcom/iris/iris_vpu_common.c
index 243bd8453..8c7ba398c 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_common.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_common.c
@@ -4,6 +4,7 @@
  */
 
 #include <linux/iopoll.h>
+#include <linux/lockdep.h>
 #include <linux/pm_opp.h>
 #include <linux/reset.h>
 
@@ -234,13 +235,16 @@ void iris_vpu_power_off_hw(struct iris_core *core)
 
 void iris_vpu_power_off(struct iris_core *core)
 {
+	/* The IRQ thread needs core->lock before touching the VPU. */
+	lockdep_assert_held(&core->lock);
+	core->powered = false;
+	if (!iris_vpu_watchdog(core, core->intr_status))
+		disable_irq_nosync(core->irq);
+
 	iris_opp_set_rate(core->dev, 0);
 	core->iris_platform_data->vpu_ops->power_off_hw(core);
 	core->iris_platform_data->vpu_ops->power_off_controller(core);
 	iris_unset_icc_bw(core);
-
-	if (!iris_vpu_watchdog(core, core->intr_status))
-		disable_irq(core->irq);
 }
 
 int iris_vpu_power_on_controller(struct iris_core *core)
@@ -521,6 +525,7 @@ int iris_vpu_power_on(struct iris_core *core)
 
 	core->iris_platform_data->vpu_ops->interrupt_init(core);
 	core->intr_status = 0;
+	core->powered = true;
 	enable_irq(core->irq);
 
 	return 0;

-- 
2.56.1


