Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859879;
	b=MeHSRhr/KGYSRpheWRlXRo3q95/TvoDQQRZh4ATBCtXJLIQBbmm3rEgGMjBOcyhSbJU9
	 YoxxQgkXHtBbBuvl6i5OcFLJU7EyP5wDJ+JYBLJM9v1I0zCTShpX8Jt4XXU+P1+paRXes
	 wpehvclrgna7IPKntSm0kqQuwiZw1AP2eYtuCmkXHKJFc9AkkwQ+ls+6cgE2awIY4hTmR
	 t2uZOpxm7o8jDpsCM+GZTOn1OzBj4l5LKDwqlreogeaNjV1XXAYUbLbXmBUBohLlfERS7
	 Nz95lVAhmow4d7NBmWpoo57j22ueZd36fsSxoLgfBczlNLSJyOKloUJQeZwF7488p0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859879;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=v1BVAIokr1unCFoPYdGVzqB/z+GRgthNRl7vBuJMdyk=;
	b=aXGa8rNoneH5dfc1zjgq0KYR/IY4sI10uhwUVzJGTQRDi8LPDAw3BpY2ieaP5BFldHtn
	 pn8KT0DWTP9825XHNDZoRTGZQz5FRdRto19A52E7l6qwOzPxykKaK33jlNtRsuWbkDYrk
	 ekjJ0Kw9qW+U0HvBuYhQZ3+zs0lL11Gipq36OJJRh9+XlR3vfocdMdjiOb67TGuDqyItc
	 z854RVZXR4PeSq+ePNZtI3jKojmlAqE7+W+FFGNJ3RDiTKrf8giljO95Lq5S05Hokey38
	 TUOV5unlprbG2O6lHY0aS9KoodySdgRAnJ4ihvRk2R0jORK3BhMwHywGuD0J7RuZgRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=IjBd5huy;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA911606A31A;
	Mon, 21 Dec 2026 13:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA911606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=IjBd5huy
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71b41575b;
	Mon, 21 Dec 2026 21:31:13 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: srini@kernel.org,
	gregkh@linuxfoundation.org
Cc: fabricioakio@gmail.com,
	bjorn.andersson@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH] slimbus: qcom-ngd-ctrl: Guard TX buffer access across DMA teardown
Date: Mon, 21 Dec 2026 21:31:13 +0800
Message-ID: <20261221133113.1013146-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa298cc939003a1kunmbf3aa785fd291
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHkoZVh9PS0lKSEJMSkgdH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=IjBd5huy/TMZBah2zGfzCYBhbNKS8Wz+dCm6dXn5kovxNlAgN2X1abVKEfnyKyTPdmlDd4pDN4LE2lQc89wfV1dNqc5rj5WYkr2Ha8MNhcLbrJF/carYOkIgZdVFiOy/pls12hXPdvJjwKp2D54Ic1P+UVdSppFjVh4C/U5zF/8=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=v1BVAIokr1unCFoPYdGVzqB/z+GRgthNRl7vBuJMdyk=;
	h=date:mime-version:subject:message-id:from;

Commit 177918ccb90a ("slimbus: qcom-ngd-ctrl: Fix potential DMA buffer
leaks on teardown") frees ctrl->tx_base and sets it to NULL in
qcom_slim_ngd_exit_dma(), but qcom_slim_ngd_tx_msg_get() computes
ctrl->tx_base + ctrl->tx_tail * SLIM_MSGQ_BUF_LEN without checking
whether ctrl->tx_base is NULL.

When ctrl->tx_base is NULL and ctrl->tx_tail is non-zero,
qcom_slim_ngd_tx_msg_get() returns a small non-NULL offset pointer that
qcom_slim_ngd_xfer_msg() immediately dereferences. Fabricio Akio hit
this NULL pointer dereference on a Motorola Moto X4 (SDM630) during an
ADSP crash while the controller was runtime-suspended:
qcom_slim_ngd_ssr_pdr_notify() tore down QMI and unregistered the SLIM
controller, a child driver disabled its stream in remove(),
qcom_slim_ngd_runtime_resume() returned 0 early on !ctrl->qmi.handle
without reallocating DMA buffers, and qcom_slim_ngd_xfer_msg() faulted
writing to 0xa0. The same state is also reachable if
qcom_slim_ngd_runtime_suspend() aborts after qcom_slim_ngd_exit_dma() or
if qcom_slim_ngd_power_up() fails during runtime resume.

In addition, qcom_slim_ngd_xfer_msg() obtained and populated pbuf before
acquiring ctrl->tx_lock, allowing qcom_slim_ngd_exit_dma() to free
ctrl->tx_base concurrently while a message was still being formatted.

Return NULL from qcom_slim_ngd_tx_msg_get() when ctrl->tx_base is NULL,
hold ctrl->tx_lock across buffer acquisition and message formatting in
qcom_slim_ngd_xfer_msg(), and serialize TX buffer teardown in
qcom_slim_ngd_exit_dma() under ctrl->tx_lock and ctrl->tx_buf_lock. Note
that all callers invoke qcom_slim_ngd_exit_dma() outside ctrl->ctrl.lock,
preserving the lock ordering established in commit 55f2ea9ff83c
("slimbus: qcom-ngd-ctrl: Avoid ABBA on tx_lock/ctrl->lock").

Fixes: 177918ccb90a ("slimbus: qcom-ngd-ctrl: Fix potential DMA buffer leaks on teardown")
Reported-by: Fabricio Akio <fabricioakio@gmail.com>
Closes: https://lore.kernel.org/r/20261212105538.1061143-1-fabricioakio@gmail.com
Cc: stable@vger.kernel.org
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
Compile-tested with W=1 (CONFIG_SLIM_QCOM_NGD_CTRL=m on arm64); not
tested on Qualcomm SLIMBus hardware.
 drivers/slimbus/qcom-ngd-ctrl.c | 26 ++++++++++++++++++++------
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/drivers/slimbus/qcom-ngd-ctrl.c b/drivers/slimbus/qcom-ngd-ctrl.c
index a29e57303046..8db8e03fe1af 100644
--- a/drivers/slimbus/qcom-ngd-ctrl.c
+++ b/drivers/slimbus/qcom-ngd-ctrl.c
@@ -537,7 +537,8 @@ static u32 *qcom_slim_ngd_tx_msg_get(struct qcom_slim_ngd_ctrl *ctrl, int len,
 
 	spin_lock_irqsave(&ctrl->tx_buf_lock, flags);
 
-	if ((ctrl->tx_tail + 1) % QCOM_SLIM_NGD_DESC_NUM == ctrl->tx_head) {
+	if (!ctrl->tx_base ||
+	    (ctrl->tx_tail + 1) % QCOM_SLIM_NGD_DESC_NUM == ctrl->tx_head) {
 		spin_unlock_irqrestore(&ctrl->tx_buf_lock, flags);
 		return NULL;
 	}
@@ -820,8 +821,10 @@ static int qcom_slim_ngd_xfer_msg(struct slim_controller *sctrl,
 		return -EINVAL;
 	}
 
+	mutex_lock(&ctrl->tx_lock);
 	pbuf = qcom_slim_ngd_tx_msg_get(ctrl, txn->rl, &tx_sent);
 	if (!pbuf) {
+		mutex_unlock(&ctrl->tx_lock);
 		dev_err(ctrl->dev, "Message buffer unavailable\n");
 		return -ENOMEM;
 	}
@@ -842,6 +845,7 @@ static int qcom_slim_ngd_xfer_msg(struct slim_controller *sctrl,
 			txn->mc = SLIM_USR_MC_DISCONNECT_PORT;
 			break;
 		default:
+			mutex_unlock(&ctrl->tx_lock);
 			return -EINVAL;
 		}
 
@@ -856,6 +860,7 @@ static int qcom_slim_ngd_xfer_msg(struct slim_controller *sctrl,
 		txn->comp = &done;
 		ret = slim_alloc_txn_tid(sctrl, txn);
 		if (ret) {
+			mutex_unlock(&ctrl->tx_lock);
 			dev_err(ctrl->dev, "Unable to allocate TID\n");
 			return ret;
 		}
@@ -893,7 +898,6 @@ static int qcom_slim_ngd_xfer_msg(struct slim_controller *sctrl,
 	if (txn->msg && txn->msg->wbuf)
 		memcpy(puc, txn->msg->wbuf, txn->msg->num_bytes);
 
-	mutex_lock(&ctrl->tx_lock);
 	ret = qcom_slim_ngd_tx_msg_post(ctrl, pbuf, txn->rl);
 	if (ret) {
 		mutex_unlock(&ctrl->tx_lock);
@@ -1219,18 +1223,28 @@ static int qcom_slim_ngd_exit_dma(struct qcom_slim_ngd_ctrl *ctrl)
 				  ctrl->rx_base, ctrl->rx_phys_base);
 		ctrl->rx_base = NULL;
 		dma_release_channel(ctrl->dma_rx_channel);
+		ctrl->dma_rx_channel = NULL;
 	}
 
+	mutex_lock(&ctrl->tx_lock);
 	if (ctrl->dma_tx_channel) {
+		unsigned long flags;
+		void *tx_base;
+
 		dmaengine_terminate_sync(ctrl->dma_tx_channel);
+		spin_lock_irqsave(&ctrl->tx_buf_lock, flags);
+		tx_base = ctrl->tx_base;
+		ctrl->tx_base = NULL;
+		ctrl->tx_tail = 0;
+		ctrl->tx_head = 0;
+		spin_unlock_irqrestore(&ctrl->tx_buf_lock, flags);
 		dma_free_coherent(ctrl->dev,
 				  (QCOM_SLIM_NGD_DESC_NUM + 1) * SLIM_MSGQ_BUF_LEN,
-				  ctrl->tx_base, ctrl->tx_phys_base);
-		ctrl->tx_base = NULL;
+				  tx_base, ctrl->tx_phys_base);
 		dma_release_channel(ctrl->dma_tx_channel);
+		ctrl->dma_tx_channel = NULL;
 	}
-
-	ctrl->dma_tx_channel = ctrl->dma_rx_channel = NULL;
+	mutex_unlock(&ctrl->tx_lock);
 
 	return 0;
 }

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

