Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795624;
	b=Nv0cR3u3JPLsb55ojag/1MBNebs0uFldkGylvvNflvs6HaX0yfms09WOCV8ESnRwpX69
	 yEheO8fZ30F8UpSS2NF+7XlqV2Er6tynAJuaYUWIynFw32HO3is3heYzL55dJxdtW/noo
	 /7fLWjzfLh8LF+hCY7cJ+HKz1UsQHkQC+GeZTR1KCjLTNUVfAEQJiKZqrllRuQ6QRTcFl
	 oDzK2xApHTA+okUBqAWwCBL+mI9Mzx+WtJEG1PUMStug3qTGjECRABEnVOFpTr58RGlLe
	 4cY2Gr/+W5TRjzY9EBBQ1RWjibj3akocYePkcYbyaDf66ftF8bTUa7Cczt7R28Jfa/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795624;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=miCJmYH/XDwf950wts/H2Qx8zjDdONCs+B/BKezlyRY=;
	b=skV0SrpC3WTOhn/h2o359TDf3hCnAcY8q2mIeXPUldtf0oMry9UMAmWei5bBkY/GbMvV
	 o8ICW8UMuPZcSD00WRxvbTx2jPt23wWSVjfbX0Cbb2PCRsgk3nqS5XjHr3A02Mn0YaseN
	 yWlwjP05NneE89itFM+pkmExLtD9ugLLuX3/WARs4autYdNuaaWrgQbHZt3DHv69ATqNC
	 4OkQPL9TESlbte1cM7eFcrITMp8l+GIVN6anhd1SWCurFthsTmFao366iSzZTVCMw574G
	 IYO2tElxOMX5T/16ghLh2TqLL05FjizImfHmLINiKV3Td3bubGNKei0IKAacqJ+IZYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dctL4r1v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F09606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 19:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dctL4r1v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16D011F000DD;
	Sun, 20 Dec 2026 19:40:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797795623;
	bh=miCJmYH/XDwf950wts/H2Qx8zjDdONCs+B/BKezlyRY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dctL4r1vnKJ5uJLjli2rQlYqGPwjKUh6TUmiRLzCHyJGwJviSQZHNxvpYiq4FK6Kf
	 gzoeI68kdfOyTLX54V1Gftimh5h5++7xmtnkgW2RkU7Mw8770vwfX6cySOibfs7MD7
	 EY/GkupoutNRUZpZNXve/xoLU8uPDq1+HoiRq/CLNb5kYOxWcw8z7U8ulQSGp4jL36
	 8H1/L3AgON4qeTaIhpGM26mv7mkhTFv2992dGwj+HoSH3oHNA/uPYg5SJjIDxqpBHN
	 LLa16t17v6a9Nb1LDr62VgpW9mLMK/zLYzxsISbA0jYOdVl9/Jhh2HEsOHq7LuFk4/
	 GANiUwVRXhNjw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Frank Li <Frank.Li@nxp.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 4/4] i2c: imx: unmap the DMA buffer when a transfer is terminated
Date: Sun, 20 Dec 2026 14:40:19 -0500
Message-ID: <20261220193943.534030-4-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220193943.534030-1-sashal@kernel.org>
References: <2026122014-mashing-esophagus-7c9c@gregkh>
 <20261220193943.534030-1-sashal@kernel.org>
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
index c44b413c16f0e..47761c22106c4 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -437,8 +437,6 @@ static void i2c_imx_dma_callback(void *arg)
 	struct imx_i2c_struct *i2c_imx = (struct imx_i2c_struct *)arg;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
 
-	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
-			dma->dma_len, dma->dma_data_dir);
 	complete(&dma->cmd_complete);
 }
 
@@ -499,6 +497,8 @@ static int i2c_imx_dma_xfer(struct imx_i2c_struct *i2c_imx,
 
 	if (result)
 		dmaengine_terminate_sync(dma->chan_using);
+	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
+			 dma->dma_len, dma->dma_data_dir);
 
 	return result;
 }
-- 
2.53.0

