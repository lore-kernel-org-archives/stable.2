Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650856;
	b=vVsKxAsHUjrge5y1R+ZU9qX9umlelYgzrxiGAf5mkPF9XiIbPHtruvbtfYMnUrpNH9g2
	 C4Z/ZTbHgI9Dtx5RsrgaQmvBt45UVaKC0PYabW6KkjmZyPyfwnkRCa+3ma1D7iLeSZPpv
	 FP2+D5AmBJqYv+qwwNBH6YJ6v/yn0rEGwk3PaMKxUkjSBIAQofjnsIWs2vnQf3eXzFUiw
	 7lcA5Y7TKtFTXB4Q6ekhMlzAJKALxapX/LstIv/2y0ieRl6nMxcHgnLm45QBrLVIv1T2e
	 Vsm2AgEeje4jEZ3egtmIRiv9ogiMCajArJJqc5SMVYFHnemV2T9PtxsSEhkcOQp8dBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650856;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cEuwPwG6rsrQywvmKX6oGkftxjWdKrkK7G4PIdxWcF4=;
	b=uTxuD/ZKgKuoNLpYUx8HaKI8sA3SdWQQn/dq7wJE46VGvGCYTM+gVbhtCUQLyJKvk8c1
	 AVB8aCfFls5NvzpHqWWGdp/VeiCTky3outmqeSYrDx619e4HSDl/yn/cO2LbLOKhILWSH
	 Pi6yQdn7Tvw84hycPNkZCrQO6Nr0y/Bzz5CPyhgq+dxjxysmPYcTx+XpLdxWRpCYd4NIb
	 mn7OEPH9/y+cqwJm6DV1ngQGMH5St8Mww5Kt2B/QHVhZaq12aXZF4bTnNiWjC4H4mBhz/
	 Y+VLdhSLROVqcNd8t6/F39dy0hqp3glowWeSsFnbEz/ae3DTRA6LcNgtC3l8wjQIKyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lPirjG+W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2839F606A68A;
	Mon,  7 Dec 2026 13:40:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lPirjG+W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AE851F00A11;
	Mon,  7 Dec 2026 13:40:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650856;
	bh=cEuwPwG6rsrQywvmKX6oGkftxjWdKrkK7G4PIdxWcF4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lPirjG+WL0DbUjOFI5qf1famqL0NISfQRaDCETTzHVFbKOpn4H2TtTHWR72ky+p8m
	 LS1SP1XoVSbSwWnEg5MqNvH6EXjNO2W4gxLFp6J6dmakrmOj9YiFjfF99IeuHcKrUq
	 IXSvW0zNd4VDu/xrpDwnIbfFO6vNAyxgGdv3N2RPAVPxN4IwM+JrOgRS/RoLdRS1AD
	 1VHeHsRIgpbbxohvp/pARoL73WUD+fBBYFHncDqTRtVamShneb8uyFHIkQ3EFsO645
	 byuyrlVg0AedVpP60bLKGGhloyLoLNntL+avf6hg6mUgIP2TfYcZEt6dRQVezkiF5V
	 0OxandY85TKsQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Vipin Kumar <vipin.kumar@st.com>,
	Viresh Kumar <vireshk@kernel.org>,
	Artem Bityutskiy <artem.bityutskiy@linux.intel.com>,
	David Woodhouse <David.Woodhouse@intel.com>,
	linux-mtd@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 09/10] mtd: rawnand: fsmc: Reinitialise completion and sync DMA on timeout
Date: Mon,  7 Dec 2026 13:39:02 +0000
Message-ID: <20261207133948.3527519-10-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207133948.3527519-1-lee@kernel.org>
References: <20261207133948.3527519-1-lee@kernel.org>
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

host->dma_access_complete is initialised once during probe and never
reinitialised in dma_xfer(), and timeouts call the asynchronous
dmaengine_terminate_all().  A late completion callback after a timeout
can leave dma_access_complete signalled so the next dma_xfer() returns
immediately and unmaps an active DMA buffer.

Call reinit_completion(&host->dma_access_complete) before preparing each
transfer and use dmaengine_terminate_sync() on timeout.

Fixes: 4774fb0a48aa ("mtd: nand/fsmc: Add DMA support")
Closes: https://sashiko.dev/#/bug/linux-836e69de-023a-4bd2-8b41-03e05feb8137
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/mtd/nand/raw/fsmc_nand.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/nand/raw/fsmc_nand.c b/drivers/mtd/nand/raw/fsmc_nand.c
index 31db23593ff2..4d58ed7ad809 100644
--- a/drivers/mtd/nand/raw/fsmc_nand.c
+++ b/drivers/mtd/nand/raw/fsmc_nand.c
@@ -514,6 +514,8 @@ static int dma_xfer(struct fsmc_nand_data *host, void *buffer, int len,
 		dma_dst = dma_addr;
 	}
 
+	reinit_completion(&host->dma_access_complete);
+
 	tx = dmaengine_prep_dma_memcpy(chan, dma_dst, dma_src, len, flags);
 	if (!tx) {
 		dev_err(host->dev, "device_prep_dma_memcpy error\n");
@@ -537,7 +539,7 @@ static int dma_xfer(struct fsmc_nand_data *host, void *buffer, int len,
 	wait_for_completion_timeout(&host->dma_access_complete,
 				    msecs_to_jiffies(3000));
 	if (time_left == 0) {
-		dmaengine_terminate_all(chan);
+		dmaengine_terminate_sync(chan);
 		dev_err(host->dev, "wait_for_completion_timeout\n");
 		ret = -ETIMEDOUT;
 		goto unmap_dma;
-- 
2.56.1.915.g69d5ec7298-goog

