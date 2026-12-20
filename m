Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797793003;
	b=PCVCb/bCphuayohlJdY0AOduJDxD4+fqd37tyyeNasEkwOaZjQwtZqcktyH39706Lnzw
	 Zt0wkla78pVLQoTDxz6VbIEsr2Crzdl3Qh2n0C8ved/XxRM+cOM4DeEDeDngOmJ0HYCZF
	 6H+ESiy5s8PykTAOXZ5/NRz39/t5Xs5tilz+2YyxsMyrFBhkWMI6iJx6lHuMj+ExloJp5
	 M1Mb1vnzNTz94D5hxnFoNWaNiIBpQBAg7YYpLDT/btZ4ZRe6QQCcRY2sejLDXFsR+E8A2
	 BVn37+p70UqL8Svj3Jh3qekfnYQ1lAxhAbpFvEoGFe3CJMBrCsr1BdAVhjPPkV6QHgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793003;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BdfgPfzmF6C5tObgRuRVVf3YCzx/5p4dKrvYK7VcJks=;
	b=TACU3U/0G87P4QW+17dpZWS7Cm8oWBG3A1JOoRKc4DU0oEk0bF14UVJod7viJvpynKZA
	 wQylRKpRQukwrb1tQ75QSdD1dVWsoNebF3saJysZYuN15s84dAIifngkF6xB4KgyqUwy7
	 wnP0tfOcCtr8wVabCqnxbiWtbi1sXm1mKC7kCfYPMVyqEhXYMxr5wKBAHX2Jj1rZAxRDJ
	 HacrZliBHDtpBiXqOZcHFAtgHw7XMNmpa7YzBqdDSMgZ8qBvLqjs88GcrUoA5vSfr4oQO
	 AsuqBg5aYI2heWvmv38qzO0f3+RMp5r06ean662e7mb7XGVFbwMElMWpHVdfTkoq6wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iEpqWYEl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA475606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 18:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iEpqWYEl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 259651F000DB;
	Sun, 20 Dec 2026 18:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797793003;
	bh=BdfgPfzmF6C5tObgRuRVVf3YCzx/5p4dKrvYK7VcJks=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iEpqWYEldXQfkZVyM7RRuwA2l8Vm5e75Tu2vKMawMbBLMVYg5nJYwqNu3iISQkAJk
	 +Vn4THIT4FyC8mV14tfzPcSeDrrH5Upk/+cP5w3bmH8/dRIh5maV9LJm8epsgm71De
	 dhQjTiO8FwQrabNY91/6EaektZ6jrNpaLMzrKGeeS++cJG1PKC02cuwGL+7DJs5Agy
	 7Z/boBfP//O0HJusFrUcBgGDhNuvzdmJT4juGZ5EeyD0yjxS54JvjeMIMeXLOdSybX
	 vzQ6EOWDYDdrW8tol9DTgsJ2PkOqh7ibeXCUxl/sB06xXZp/yr2AKMjSEz8PkVwh7C
	 b04c6AX50ubsQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Frank Li <Frank.Li@nxp.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 2/2] i2c: imx: unmap the DMA buffer when a transfer is terminated
Date: Sun, 20 Dec 2026 13:56:41 -0500
Message-ID: <20261220185635.134826-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220185635.134826-1-sashal@kernel.org>
References: <2026122012-utensil-exert-d9e1@gregkh>
 <20261220185635.134826-1-sashal@kernel.org>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

[ Upstream commit 603d50c9660e3a1ea29c97183c4ea48e1582ac73 ]

The buffer of a DMA transfer is unmapped in the DMA completion callback
only. When the wait for the completion times out the transfer is
terminated, the callback does not run and the mapping is never released.

Unmap the buffer in i2c_imx_dma_wait(), after the transfer has completed
or has been terminated.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Requires: 2c5dc3ef342c ("i2c: imx: wait for a DMA transfer in one helper")
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Cc: <stable@vger.kernel.org> # v3.19+
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Andi Shyti <andi.shyti@kernel.org>
Link: https://patch.msgid.link/20261208181036.1795541-4-mehmet.fide@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/i2c/busses/i2c-imx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index 6b2dd0706a46f..ba31d3866abca 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -469,8 +469,6 @@ static void i2c_imx_dma_callback(void *arg)
 	struct imx_i2c_struct *i2c_imx = (struct imx_i2c_struct *)arg;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
 
-	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
-			dma->dma_len, dma->dma_data_dir);
 	complete(&dma->cmd_complete);
 }
 
@@ -485,6 +483,8 @@ static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
 
 	if (result)
 		dmaengine_terminate_sync(dma->chan_using);
+	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
+			 dma->dma_len, dma->dma_data_dir);
 
 	return result;
 }
-- 
2.53.0

