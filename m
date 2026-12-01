Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167710;
	b=KgfmPjnsx8QOxBX9s2po/UQzeo8IdDSZLs6jKp4zemumkvrFUdVfoMyknsTPgHqnwFsX
	 KEd0r2IoDSVwriuJ+iWRTkcv9PKdTpbfC4vAuMEGeeKmO0oqCnYwQxPrg7RDErRAtC8XC
	 y8913cXIFIHgSKMBs94PaYHpWjIfSbXR6fsT3tAgKmQWZu7yG6VUboPvJeBrVCsIIYWAa
	 Tsw3hH4qJAnMdSRtBs1RgeCSSAHoc+nNHenozZQ40c4YpnZjQfMUy4ens2RQWBC7hQ8SK
	 J0v4ftOyg6oL7FE5KkZTEcVOqPLEtcQbm7MaaPLtYnOrSpknNR+uMGcfhV5gYV0e2xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167710;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=10LpoH1oskq8qFuE3DgyPy+mCD4E1uzrbDPqzJibHZc=;
	b=LEnu6Xsaw9inlQ57d31cBIc27QTGeYjSVLoNAufm+7i5hO7hDW6XOFL5amRBDjwLyhj9
	 ru8RCEZSFduYqQM/SBYE5Zyci7u7hlvPr6juS3HnvcT35gTe/Jj/m9ejRPCMSyFYjRCQl
	 rmuWZx0vQy3TKobK3tRR/hBJEPeVb8rRVDA5yScI6zyE+U8ycCaNok206s4NmLfoOAWmi
	 zS54i3XCyxqGdhVTGwGDj1SdXqKET3vdgTF0N5oWCHngG/XHUUnriieavHQpIB8RaLEZe
	 FdGcvOJWDZB686yuD9teDOAvnBBDBMqV3/CeuR+ZpGRYpA+FsJkmwBdthoK4rG2DkCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VnuJhRlX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 750B6606A680;
	Tue,  1 Dec 2026 23:28:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VnuJhRlX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1352A1F00893;
	Tue,  1 Dec 2026 23:28:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167710;
	bh=10LpoH1oskq8qFuE3DgyPy+mCD4E1uzrbDPqzJibHZc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VnuJhRlXfae0WR8KTDPjljSpuX/UuKT6BJ1DQaNgNUPzJahxr70D+0ygPbJAykUci
	 MDtL7dGFbnnPxWJreatSKJgZI5Al/G/i7t8PAS9UrW56M/zSDMdS4OmX4x4WGv5565
	 Nk6gxypDJS8Hh1E+pwW8MStca7tcGMfWXfgYFhJYPzKf3vHnM4XnEdbL5TIVep1j+a
	 lTcvW2hPwtmoc0PooOeWwP1Q/dWPdJ1GUBXbRx/n69znvP/Qhg8XWDw244ce+3GL7c
	 c7T/ztVaL9ss2B7+H14iuUdMaN/YQ0QenQ3nRArVTNDOxM8dcjb8klbyqcZghf9fP0
	 ZSTD7z/GT2MIA==
From: srini@kernel.org
To: gregkh@linuxfoundation.org
Cc: linux-kernel@vger.kernel.org,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
	stable@vger.kernel.org,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 2/2] slimbus: qcom-ngd-ctrl: Fix potential DMA buffer leaks on teardown
Date: Tue,  1 Dec 2026 23:28:15 +0000
Message-ID: <20261201232815.537957-3-srini@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201232815.537957-1-srini@kernel.org>
References: <20261201232815.537957-1-srini@kernel.org>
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

From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

DMA teardown terminates transfers and releases the channels but leaves
the coherent message buffers allocated. A subsequent initialization
overwrites their addresses, and removal loses them permanently.

Free the buffers after terminating DMA. Clear channels released during
initialization failure so teardown cannot free the same resources again.

This issue was found by our static analysis tool under development.

Fixes: 917809e2280b ("slimbus: ngd: Add qcom SLIMBus NGD driver")
Cc: stable@vger.kernel.org
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
---
 drivers/slimbus/qcom-ngd-ctrl.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/slimbus/qcom-ngd-ctrl.c b/drivers/slimbus/qcom-ngd-ctrl.c
index 8da75c4b50e5..a29e57303046 100644
--- a/drivers/slimbus/qcom-ngd-ctrl.c
+++ b/drivers/slimbus/qcom-ngd-ctrl.c
@@ -706,9 +706,12 @@ static int qcom_slim_ngd_init_rx_msgq(struct qcom_slim_ngd_ctrl *ctrl)
 	return 0;
 
 rx_post_err:
+	dmaengine_terminate_sync(ctrl->dma_rx_channel);
 	dma_free_coherent(dev, size, ctrl->rx_base, ctrl->rx_phys_base);
+	ctrl->rx_base = NULL;
 rel_rx:
 	dma_release_channel(ctrl->dma_rx_channel);
+	ctrl->dma_rx_channel = NULL;
 	return ret;
 }
 
@@ -743,6 +746,7 @@ static int qcom_slim_ngd_init_tx_msgq(struct qcom_slim_ngd_ctrl *ctrl)
 	return 0;
 rel_tx:
 	dma_release_channel(ctrl->dma_tx_channel);
+	ctrl->dma_tx_channel = NULL;
 	return ret;
 }
 
@@ -1210,11 +1214,19 @@ static int qcom_slim_ngd_exit_dma(struct qcom_slim_ngd_ctrl *ctrl)
 {
 	if (ctrl->dma_rx_channel) {
 		dmaengine_terminate_sync(ctrl->dma_rx_channel);
+		dma_free_coherent(ctrl->dev,
+				  QCOM_SLIM_NGD_DESC_NUM * SLIM_MSGQ_BUF_LEN,
+				  ctrl->rx_base, ctrl->rx_phys_base);
+		ctrl->rx_base = NULL;
 		dma_release_channel(ctrl->dma_rx_channel);
 	}
 
 	if (ctrl->dma_tx_channel) {
 		dmaengine_terminate_sync(ctrl->dma_tx_channel);
+		dma_free_coherent(ctrl->dev,
+				  (QCOM_SLIM_NGD_DESC_NUM + 1) * SLIM_MSGQ_BUF_LEN,
+				  ctrl->tx_base, ctrl->tx_phys_base);
+		ctrl->tx_base = NULL;
 		dma_release_channel(ctrl->dma_tx_channel);
 	}
 
-- 
2.53.0

