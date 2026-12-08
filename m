Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747619;
	b=p2/AtReiPEdDc1VDvbjYNzNyrcCy5yqjVSZso8iDB6c28hGYFCMVRo4Etv4cwqqiAkkQ
	 Tbgp9bc/uUuQ9FMcxOnoZvvndK/avxn5p0B8W1XpO1pUmz7IWLRWbtVwIRGdef+PnYeEE
	 XEcN1LNzed+NvvOZrTQLaN49FoDCmTykYJoyQXL/No/r8FonAsLI87umRSlGNfcNS4ed3
	 hcxnDZx1Jd0PQUhoj1JgE3QY6viO3GuH5c4AmTkr+kVDyxet/ZbIKeh0YmuYAxmeC7vok
	 NEMLr4bRt50EWKvy7yDcwhRvOGoWok9VlT9sQP6a9NWf5D0F/8l1bqf923FbYBxpybA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747619;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TcLDwUWfSkLK3qvchwASG2ld4+HLqFnB1+d6ou6wDS4=;
	b=1ZTfGkyGLUMJjGbRkqZXPHaCZs6cJpscdzlOS6ux3WEy2TB4NaSFSKnUclMeyrRh9rty
	 F101tt4rDM6bOgbLuZK5KGdedK4GLaD+5qKipsM+R3UtltLF1KtJGfaQauUCmIX1jtGh8
	 jhXgs7EL3XSehMv5VDfzaAIFYTtwnc3LIVkbnchCZjoJa4017kauDM7EEDui/B00pcWR9
	 im/EZUf06G5l5FX7LBE306/MorfRBojpHCBgm1SwCwB4LLpNmmgp1UfbmRsv9I5YtO8GW
	 KFgfUpir1wFaIK6OyMm87rTOduV0CvQ0jBkJkblqx97SfNLCRnbgE2DZFjgndBKTGdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcVm+TjU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0358E606A31D;
	Tue,  8 Dec 2026 16:33:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcVm+TjU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A9701F00A11;
	Tue,  8 Dec 2026 16:33:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747618;
	bh=TcLDwUWfSkLK3qvchwASG2ld4+HLqFnB1+d6ou6wDS4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PcVm+TjU8a1Ds7ZsKdhWI6ezL4ElgMgRl72cyJYE9RX+XhS+vvyG1dj6iS1j4qkhF
	 pKLo1cchW232OB3S5XEvFGfeTnE/ESQ5MzOlp7SQcmhAt6YBgB4EmLIEWnC/YISDEu
	 FmOMuIaRrMwPTjR5w4gQWFdCWTYMmPfMyTta0BL8Hmrb73raVdq0DDFpy68HPc12jX
	 yZcMNp36k60xFoWE7k5joHJGA9fLGZZdyhycM/6/0CXNIhKM12L0af2fLGE30/vlIU
	 nMyXVaUQmvah/iSGyZHW7G3B7ILi038WdxKHhPfnghQtnjL9BNq1BOpPEvRO+eXPoy
	 xyjdv98x4nA4w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>,
	Alain Volmat <alain.volmat@foss.st.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Enrico Zanda <e.zanda1@gmail.com>,
	Cedric Madianga <cedric.madianga@gmail.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	linux-i2c@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 5/9] i2c: stm32f7: Allocate smbus_buf separately for DMA safety
Date: Tue,  8 Dec 2026 16:31:48 +0000
Message-ID: <20261208163248.1658285-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208163248.1658285-1-lee@kernel.org>
References: <20261208163248.1658285-1-lee@kernel.org>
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
Reviewed-by: Alain Volmat <alain.volmat@foss.st.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Reviewed-by tag from Alain Volmat

 drivers/i2c/busses/i2c-stm32f7.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-stm32f7.c b/drivers/i2c/busses/i2c-stm32f7.c
index a32d44188e02..ee35abe33543 100644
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
@@ -2187,6 +2187,12 @@ static int stm32f7_i2c_probe(struct platform_device *pdev)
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
2.56.1.987.g2ec0ab4260-goog

