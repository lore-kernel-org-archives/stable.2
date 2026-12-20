Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795019;
	b=KC+N+LUL+XrpD9RZvdpFUSJ/cikFtOkMJhVQQ2okKdrNBIVU599TBczDEtUC0eM7rT56
	 muRLlOmw2qSdiZeLVRjgwoS5re3hftGcNuGFbxSgW7pdSjMKw7Ru1HktgqA0DdDRsu8ys
	 HZ2+xZ+U9j/EF1y+PHFRunBuilxfInkUYC5PcXclPfxu5s/oe6fSDiwtBfZ5uWKNAJb3g
	 6mC3K1ZWgb/esy9euhnYaWHNeVLrUWhhK+tTTwq5MU2PjMcHbKFDVuuqrls1D+Znm0HLy
	 SNP4IOnDOATcrpW25SEnucEJ3XI+SkcCMq/wOgMd9QWz4g0VqQs3VBDtqLnGHFR9rMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795019;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8V0WJ7DDId6XVOTRWF8X/CtQSpPmP5zR/6vDLiRicao=;
	b=ES3lBJOEzbN3rAM+HNq/3iIc6CpoXdYORii+tmbnfT4Vrv0be4z/Y19pTZcgbGt6z/H+
	 GvL73D6p1I/66/NTSi+7datzl4trVES/R3ZDJ1pLb8HR0iyezlduYv5e1gGFsjpantAPb
	 7N/XbJtPaOEFXi6A+y/2D4S9jCLqQxFmqCwK84mbYk5MKGEFCXKd3HzGrNENQz7uUeGYb
	 u4m39a24Fk57tpJtkmOPUn0CiR95ArTx80TPAdR2NZiCppV+yXiA8m7tuFAn62rnhhU8L
	 D7oi873wR5W3P7/dfMftG7EujK6BWjfzi5mgvpMUqTxNgdyAiwiMoDIsYGBtUjTxImg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a7NiHxrN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D69EB606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 19:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a7NiHxrN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2499F1F000DA;
	Sun, 20 Dec 2026 19:30:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797795019;
	bh=8V0WJ7DDId6XVOTRWF8X/CtQSpPmP5zR/6vDLiRicao=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a7NiHxrNTGa3ERBiyx4X7rwouVviNk6tnaO6zxPklZ0vwlxE+sNb5zsbKlPMERfRW
	 Ez64MVFM2yYJ0qTp8qyewLI3QHExEUI0oz14ovHIqEmjCqePv4PhfqPfYvdGNYUNHO
	 NSQwn/0nISyexWEt2pm+UnZMRoRdlu9dQyZk+kkWyiK193Na14b4uIN3VstsxQjag0
	 N8ecehyTa5/lhNzA1cPRB7v8ED5I9L0ooAZ0n83TVDxJb3owOHz5chHTkwE4x4aq9G
	 bQJlPu2Kzb0Krq6W4aXIOpkXpH2elfuFfcBnFDVdQeaBpG9rYV9nZPW7W0CF3cbeQ4
	 Cgddwrh6lTSNQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Frank Li <Frank.Li@nxp.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 4/4] i2c: imx: unmap the DMA buffer when a transfer is terminated
Date: Sun, 20 Dec 2026 14:30:15 -0500
Message-ID: <20261220192953.499987-4-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220192953.499987-1-sashal@kernel.org>
References: <2026122014-smoky-twiddling-36da@gregkh>
 <20261220192953.499987-1-sashal@kernel.org>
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
index de2b68bdf8e87..c0f586744d4e4 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -436,8 +436,6 @@ static void i2c_imx_dma_callback(void *arg)
 	struct imx_i2c_struct *i2c_imx = (struct imx_i2c_struct *)arg;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
 
-	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
-			dma->dma_len, dma->dma_data_dir);
 	complete(&dma->cmd_complete);
 }
 
@@ -452,6 +450,8 @@ static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
 
 	if (result)
 		dmaengine_terminate_sync(dma->chan_using);
+	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
+			 dma->dma_len, dma->dma_data_dir);
 
 	return result;
 }
-- 
2.53.0

