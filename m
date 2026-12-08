Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747587;
	b=VxM9J+eaBwWuiZ0VF06d+mmwJUPThpctnGRlv6F30FNoPY/3pLn2KeEzd29qXeYnG2i7
	 EbZ3jd/ycEBc4Pt7MxuVk0DF5MDBmsguwBYlIMFYjgRVv1qpj4XkI34TdO5LJdN4FzQGp
	 KB3mlZvh7+e23dctM7bqF0zYFmQsYL+4FWIP5M87ZVgoEVweVbHhR25N40PrO1AuJ3Rpl
	 fXID5qJfonxErOUFjtHhkBr5HmvwcyU3em+byujqBOTdBROJ3Zb9p94Mo2ZoQ5siXAaw0
	 dLZeR0PuRNbnf3X+X8UfHuPEfIMyLAPRug0bPGrSsapyqKhiKqAv+WTly9Go65GYo1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747587;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=A//jZfVFMDWu/9H4ABAQjoOte62Gv4b0osZJHHHLMYU=;
	b=HZELZ1gpWGnlUSOCG5fbyxrEK9hniC54APUXC41xS/uAfgpZ5q7lgNADi/9xsyrdPP8L
	 G28BqyHgPJt9qbeCKtZjEo6dPAoBrAkJbJI+QToOo+ra0HaR8Ff5qe1j0+MyVj4psePDC
	 7qoJE89qpPYj4w/E+AQptTUvpUHL6kvBhAViCg3kBThNziFC3qo/y17YEC8S6UCDrEAk8
	 zAc9MYrmG8vywSVFDkIbRQ54bOwZqttkHpKAWvb7Wqf/bjtuowgsf04LHTYCeua3PqzuM
	 zBg8iB0D6t6dfxFBRsvYQvECPQfdQi0YMqyf36bDTg7rj25Ss6DNLiP2UgwAKYxppJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cEO/ESkA";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8749B606A68D;
	Tue,  8 Dec 2026 16:33:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cEO/ESkA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFB441F00936;
	Tue,  8 Dec 2026 16:33:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747587;
	bh=A//jZfVFMDWu/9H4ABAQjoOte62Gv4b0osZJHHHLMYU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cEO/ESkAlJ8wLAeCSYpzL8gFIpQZqaPiz4Tk39fAbqoem7zrmj+0ibCIdr7s0CcSI
	 6GLMV5AWs9Yn/J068xfctnmOAtAaVTEQSrcEEBbM2pJ5pcbUJjrDpgUvegbI7/ft/y
	 87cgTwklDt+oaFFrGYcbsKbajhEsEk9FhUAysfkx2f73pe4g2MH1EHxQUyLFs8qEW8
	 tkwG65F/IN7eKhhpVno0v8IzsyneucgJILWVyhYUNTfLy47lZursFCPNElTwdqOknZ
	 6J4sy+q4r8+OQN/PNtyUckTQWgLn+d8sdQlkX6NJiCNhW+J2DIaxcpKNHpVQqjdC9M
	 8kUQZMJWA3ekQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Dong Aisheng <aisheng.dong@nxp.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Carlos Song <carlos.song@nxp.com>,
	Gao Pan <pandy.gao@nxp.com>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Peng Fan <peng.fan@nxp.com>
Subject: [PATCH v2 1/9] i2c: imx-lpi2c: Clear rx_cmd_buf pointer after freeing in lpi2c_imx_dma_xfer()
Date: Tue,  8 Dec 2026 16:31:44 +0000
Message-ID: <20261208163248.1658285-2-lee@kernel.org>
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

lpi2c_imx->dma persists across transfers.  On a DMA read, the
disable_dma path frees dma->rx_cmd_buf without clearing the pointer.
If a subsequent DMA read fails in lpi2c_dma_config() or
lpi2c_dma_submit() before lpi2c_imx_alloc_rx_cmd_buf() runs, the
cleanup path calls kfree(dma->rx_cmd_buf) a second time on the stale
pointer.

Reset dma->rx_cmd_buf to NULL immediately after freeing it.

Fixes: a09c8b3f9047 ("i2c: imx-lpi2c: add eDMA mode support for LPI2C")
Closes: https://sashiko.dev/#/bug/linux-17d925e1-8c99-4efb-a920-2c90ce2b53b5
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Peng Fan <peng.fan@nxp.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Reviewed-by tags from Frank Li and Peng Fan

 drivers/i2c/busses/i2c-imx-lpi2c.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-imx-lpi2c.c b/drivers/i2c/busses/i2c-imx-lpi2c.c
index ecf2bed01b29..f911b3b7367e 100644
--- a/drivers/i2c/busses/i2c-imx-lpi2c.c
+++ b/drivers/i2c/busses/i2c-imx-lpi2c.c
@@ -1097,8 +1097,10 @@ static int lpi2c_imx_dma_xfer(struct lpi2c_imx_struct *lpi2c_imx,
 	/* Disable I2C DMA function */
 	writel(0, lpi2c_imx->base + LPI2C_MDER);
 
-	if (dma->dma_msg_flag & I2C_M_RD)
+	if (dma->dma_msg_flag & I2C_M_RD) {
 		kfree(dma->rx_cmd_buf);
+		dma->rx_cmd_buf = NULL;
+	}
 
 	if (ret)
 		i2c_put_dma_safe_msg_buf(dma->dma_buf, msg, false);
-- 
2.56.1.987.g2ec0ab4260-goog

