Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795621;
	b=fInJI2J7Nj3n5IXaiaDgD5egZr1Yzo/L1TavDyi2grndjIxCLLJ7kjCkGqLlyN3E2YER
	 LC7+RC+6GCljetyZcHzuYCrTZTDoX4Lr2Zf9HA7Uw9IETeIkpvK5ylNWiEiyOkvhtuZ+2
	 M1BoDOOAX/9/Gw34ZFzu3JgoAbmAxK1OOiOWerroBOkUsRmyDPnSQpuCtlUt2uCjO7bf7
	 mhtNalvmlxoMOMIm1/FSBgs430wVgA03H9oMLpgpicNlaU9Y4gDKWQvVeL0FO2VOOIWYN
	 ARxWJFriXKsrbJofwl6jRWn14tXJ7meuRcTEAnEtdOY1ha2WuFJtiqoZSw56QVsNqQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795621;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BWC9O9aI4AqKh+42LwmOYNfy6Ld3ySUMQw0VGZTRmEs=;
	b=xhT0MCRmdCtb65MmWl08xZ5b6ZRZxUdCgRzAtcqRY9ZpYpvIRWBHRrXV+76voDFOuunp
	 PeIO5FjHBOhvDpt0gYNcs1/sRWImv5a6IfUpUYcOC0bZEQG6W7uj1xora47QI26rtVK3u
	 EhEEjjEOpgEtiWNaEPDk/bOfcnqtI4d8rFb02ajSn9WOA501i24N2+RtCTIMs2PaULoM1
	 MHBmBSKg/+PNQHA2XccRiUFcHZdWiqkWDKeeoKLY7pt3IWwFDQ8WEE+lNY9+ANbAWvLKC
	 JaYAALwaKS2gnxTdbMYlw6daJ5wClBJSDky03Kcn0vN6knroosYjiks1LNEsV+I8PxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ibp0Yhew;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B638606A32F
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 19:40:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ibp0Yhew
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7909B1F000D9;
	Sun, 20 Dec 2026 19:40:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797795621;
	bh=BWC9O9aI4AqKh+42LwmOYNfy6Ld3ySUMQw0VGZTRmEs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ibp0YhewBpwVW7hSCKAvVd5mye7ri8xFuWRQ2jV/OWTahlPuelWSP3CqSaaxIARAy
	 iKORDL2BDT/ewtI/21zXOoAZTRH+bcKYkKhIAtmpSOXAb7bROydOqNI4HkMJvdXCYD
	 8fj6Z58OrQGwSFmnT6mVcYOaUYmiC05FHT3+TqKM1zfpdbQ6/fg8nvJtFwMuXn/sT8
	 9YGONmMBmfN1/iu2n5CeRoSrnjQM/hXSgZwiKzgxwxoGtfPKzGomA7noJU3Rm9ceQK
	 nMT0RJeTa1adbNTIFs7kf9x+bOjjfyyXeGSu1yXj7BfW5Jvf5p86aboNL5o5xhtmPo
	 Ea/M1iVt6TfSA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Stefan Eichenberger <stefan.eichenberger@toradex.com>,
	Frank Li <Frank.Li@nxp.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Andi Shyti <andi.shyti@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 1/4] i2c: imx: do not poll for bus busy in single master mode
Date: Sun, 20 Dec 2026 14:40:16 -0500
Message-ID: <20261220193943.534030-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122014-mashing-esophagus-7c9c@gregkh>
References: <2026122014-mashing-esophagus-7c9c@gregkh>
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

From: Stefan Eichenberger <stefan.eichenberger@toradex.com>

[ Upstream commit 6692694aca86ddf6831e2be86e5089258c2789bf ]

According to the i.MX8M Mini reference manual chapter "16.1.4.2
Generation of Start" it is only necessary to poll for bus busy and
arbitration lost in multi master mode. This helps to avoid rescheduling
while the i2c bus is busy and avoids SMBus devices to timeout. For
backward compatibility, the single-master property needs to be
explicitly set to disable the bus busy polling.

Signed-off-by: Stefan Eichenberger <stefan.eichenberger@toradex.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
Signed-off-by: Andi Shyti <andi.shyti@kernel.org>
Stable-dep-of: 603d50c9660e ("i2c: imx: unmap the DMA buffer when a transfer is terminated")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/i2c/busses/i2c-imx.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index 58a9cefb8d5ea..a9158b6db54f3 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -221,6 +221,8 @@ struct imx_i2c_struct {
 	struct i2c_client	*slave;
 	enum i2c_slave_event last_slave_event;
 
+	bool			multi_master;
+
 	/* For checking slave events. */
 	spinlock_t     slave_lock;
 	struct hrtimer slave_timer;
@@ -487,6 +489,9 @@ static int i2c_imx_bus_busy(struct imx_i2c_struct *i2c_imx, int for_busy, bool a
 	unsigned long orig_jiffies = jiffies;
 	unsigned int temp;
 
+	if (!i2c_imx->multi_master)
+		return 0;
+
 	while (1) {
 		temp = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2SR);
 
@@ -546,8 +551,8 @@ static int i2c_imx_trx_complete(struct imx_i2c_struct *i2c_imx, bool atomic)
 		return -ETIMEDOUT;
 	}
 
-	/* check for arbitration lost */
-	if (i2c_imx->i2csr & I2SR_IAL) {
+	/* In multi-master mode check for arbitration lost */
+	if (i2c_imx->multi_master && (i2c_imx->i2csr & I2SR_IAL)) {
 		dev_dbg(&i2c_imx->adapter.dev, "<%s> Arbitration lost\n", __func__);
 		i2c_imx_clear_irq(i2c_imx, I2SR_IAL);
 
@@ -1577,6 +1582,12 @@ static int i2c_imx_probe(struct platform_device *pdev)
 		goto rpm_disable;
 	}
 
+	/*
+	 * We use the single-master property for backward compatibility.
+	 * By default multi master mode is enabled.
+	 */
+	i2c_imx->multi_master = !of_property_read_bool(pdev->dev.of_node, "single-master");
+
 	/* Set up clock divider */
 	i2c_imx->bitrate = I2C_MAX_STANDARD_MODE_FREQ;
 	ret = of_property_read_u32(pdev->dev.of_node,
-- 
2.53.0

