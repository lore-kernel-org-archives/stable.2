Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322790;
	b=1LRJqGSMa6ag34WdNbMD9UuCVaBq8XmTgvEGtnn8lSnyXZQ1FtqeW8Unxv17Z13Um0+H
	 ioGZPPa0zhvsRm2zdrx2CZqLzFJ8touM1MTOVpCzl2msEQzixis211EkAi5LR8W0YuRES
	 Tm6Xf07J4uIoia2Qa/TWM9UvDF974X4OaVfgr3gSyesQeLcdqmLyOh6cfzg+A7CSEc3G4
	 Bsnb1cTmSa65egvRqG9SXUZhKPC8mscmHLYi/R8Ki8om9Eswr3tYSDh3zlk9abRYJ17f+
	 saw54tWsa8MoRmm3e2KcQg4zPLQSzV+y3MEi4+OPzZ+Cx85k9N1BfLBlCNT0CPsO6Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322790;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IATnfvRP1kbXBTulzTx8k3+sjeXA4dEw6CUqXxTgG30=;
	b=HcjdoWv4rLMN5hupeGqaOwsOFPpNMDbCFBtM+MsKTSuz0+e5Wqfz+MH1Gb6jRh5hyT9h
	 W63+JmetjuhvtOsrVJR/eNlvElggbr4BmaBvr3y4/AqkMtx1okuFzSXJ0kdzu78M/qe3N
	 JWeqNk6elwVb6wPmUY+5xht2/4CN7Sp8U3eW1w45z3QCdaQ1IcBH9/2S++poxaQ7km49f
	 PvRETNQqf59uWM2sGsLStaXdSzueAaZMgOjMN+SgoPJDaQ31SFQJjf7/tTADcSIBHd+4V
	 Q7GLXXc9QVEjiSOEIJhnTgfxzs0ZUkTx4fe8mgEiepxo7ZI6Lqd7OfeZQsLH3lQ8RsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aV2+do8B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9F93606A322;
	Thu,  3 Dec 2026 18:33:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aV2+do8B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E55B1F00898;
	Thu,  3 Dec 2026 18:33:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796322790;
	bh=IATnfvRP1kbXBTulzTx8k3+sjeXA4dEw6CUqXxTgG30=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aV2+do8B7JIofNP/VzwZFF+AAyUUbFd7XswoHVEk713QaI1gkdSTPjmm3/NVspXMt
	 0BEQdDeQ0z8+Bs0OkzFAYNRdJDE4B4sQaMNyW4fKHhPxpthZVbXazPKYBUu90fx1C4
	 OZQTZxu6zT6qKsyXK1+vJG1cKPJcGj7XBMh6A94MyRB0aqzF3r++afTN5JFI8qTjjg
	 NNxoHIKJYd5TQOh9v+//J+zMhLqpN+ejqB3sXrQNWdNk6bIk/N4rykT7+gfunyme61
	 Jauhj61uOHSlB624CKcclyyjg50BDaqolFgRbWWc+fjUBfvESyMS7qQKrqa/5GMYhQ
	 dRBanq0GES2Jg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>,
	Alain Volmat <alain.volmat@foss.st.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Cedric Madianga <cedric.madianga@gmail.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	linux-i2c@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 06/10] i2c: stm32f7: Allocate smbus_buf separately for DMA safety
Date: Thu,  3 Dec 2026 18:31:10 +0000
Message-ID: <20261203183214.1939736-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261203183214.1939736-1-lee@kernel.org>
References: <20261203183214.1939736-1-lee@kernel.org>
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

smbus_buf is embedded directly inside struct stm32f7_i2c_msg (and thus
struct stm32f7_i2c_dev), sharing a CPU cacheline with adjacent driver
state.  Passing it to dma_map_single() on non-coherent ARM/ARM64 SoCs
can corrupt adjacent fields during cache invalidation or corrupt DMA
data via concurrent CPU writes.

Allocate smbus_buf separately with devm_kzalloc() during probe so it is
isolated in its own DMA-safe allocation.

Fixes: 7ecc8cfde553 ("i2c: i2c-stm32f7: Add DMA support")
Closes: https://sashiko.dev/#/bug/linux-0de0fdd3-8e61-4777-a456-ad4761a2207c
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/i2c/busses/i2c-stm32f7.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-stm32f7.c b/drivers/i2c/busses/i2c-stm32f7.c
index 1ebb2e0bc1b0..720e1d46da09 100644
--- a/drivers/i2c/busses/i2c-stm32f7.c
+++ b/drivers/i2c/busses/i2c-stm32f7.c
@@ -285,7 +285,7 @@ struct stm32f7_i2c_msg {
 	bool smbus;
 	int size;
 	char read_write;
-	u8 smbus_buf[I2C_SMBUS_BLOCK_MAX + 3] __aligned(4);
+	u8 *smbus_buf;
 };
 
 /**
@@ -2186,6 +2186,12 @@ static int stm32f7_i2c_probe(struct platform_device *pdev)
 	if (!i2c_dev)
 		return -ENOMEM;
 
+	i2c_dev->f7_msg.smbus_buf = devm_kzalloc(&pdev->dev,
+						 I2C_SMBUS_BLOCK_MAX + 3,
+						 GFP_KERNEL);
+	if (!i2c_dev->f7_msg.smbus_buf)
+		return -ENOMEM;
+
 	setup = of_device_get_match_data(&pdev->dev);
 	if (!setup)
 		return dev_err_probe(&pdev->dev, -ENODEV, "Can't get device data\n");
-- 
2.56.1.911.g883d8bcb20-goog

