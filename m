Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795017;
	b=PCKq5cTy+XQvKZpmYKfBv6rylZE3D4ucUQSkquIL6NoZROn4i+3BBlbG/wu2nbp+4TMd
	 8hYdEp10yF72jefS+lRu/7aRgSpMBA9etghVlt3RnZq9uE0Fr14Q2es4LJ1qJC7p4aOu9
	 9gAbIWJNoxFpS5sBH6aIe0jU6dKFRg1eJc/7NVbjXxi+2EYOV8B7qh3j7aykxS9eTLE1D
	 iVG5HCzPcOvbWXaKvEEesmRRMHAFgrAM74os4HD3J3IKrW3ioufRAqf8t/w418+KWksu3
	 gwPBbxD/j5DMaqag1U3CYwcXCtnHIlJRtBNVwKsNUHfuun7B5faIf4j9p9eV5PMvMYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795017;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xr4Q+NrF6o71Gdv2ozBxL4eUJA2O5xtNdQ9ujtjGBxQ=;
	b=N+/FDeQkoAVHu/FyMI2WhhOer4d2zjBPEPYkzscZZMXaKN7+R2LgENu+ArdWnVyARHNH
	 EUQnk+4zEW8nHl5CehilYFZTdzMNnPyYBHvKzGGmUuYdn6B6e/ZaoJgffX4mLiHv2OEMr
	 J2CJknweS1HwtbESntyhY8JXR7g4BrJ3Q1Poh2KFU1dNiQ0S2+HqPV2zmLKYJXkjMDoUb
	 Tu9iJaLetCEXYTFKfc2nAm2vyWDqgbklcBrK/K/Y+Rgkw8IR4g5G0QDoOn0XqmK/+xzc6
	 zw2tJVHICftoW502S+9Q/FRK59U/00I1L/i/J+1DtwR6iYve/xOH+3UfhLakqIos+fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2WMR+v5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AFDE606A32F
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 19:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2WMR+v5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 860FD1F000D9;
	Sun, 20 Dec 2026 19:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797795017;
	bh=xr4Q+NrF6o71Gdv2ozBxL4eUJA2O5xtNdQ9ujtjGBxQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N2WMR+v5zfF+zuoG1ZVTtU8pCH5UbHJ6faAa/XcIj2T4XbPtJzzfy7XyPZveYMDzr
	 mTf2/+jeqEAaNObjIt0+V0Si6d0VdE3hdtWCBOUE5z4AMp3YWpkod2sdrzABUB085g
	 i9IiBz/MMKb3H4oX5AH79yCaeq1AMFcWo0s2LdtjvpbDp+kecMOHzTm9bqSa3hY2n0
	 jNNRKzvofKH81/+W45Olw6XIGjP1kYafVA7nWHGEb1FVTH9FRShN0R5AGW+sGghPqN
	 SkWV9wf1sLXQC5su49TnPluaHBgNAJGZ6WDqtwoM8+NhjMK6EmdMAhE9IRO580P2Qk
	 /ckcHYrBL5gmg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Stefan Eichenberger <stefan.eichenberger@toradex.com>,
	Frank Li <Frank.Li@nxp.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Andi Shyti <andi.shyti@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/4] i2c: imx: do not poll for bus busy in single master mode
Date: Sun, 20 Dec 2026 14:30:12 -0500
Message-ID: <20261220192953.499987-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122014-smoky-twiddling-36da@gregkh>
References: <2026122014-smoky-twiddling-36da@gregkh>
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
index 2ada63ab2967f..f46d84a3551c5 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -220,6 +220,8 @@ struct imx_i2c_struct {
 	struct i2c_client	*slave;
 	enum i2c_slave_event last_slave_event;
 
+	bool			multi_master;
+
 	/* For checking slave events. */
 	spinlock_t     slave_lock;
 	struct hrtimer slave_timer;
@@ -486,6 +488,9 @@ static int i2c_imx_bus_busy(struct imx_i2c_struct *i2c_imx, int for_busy, bool a
 	unsigned long orig_jiffies = jiffies;
 	unsigned int temp;
 
+	if (!i2c_imx->multi_master)
+		return 0;
+
 	while (1) {
 		temp = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2SR);
 
@@ -545,8 +550,8 @@ static int i2c_imx_trx_complete(struct imx_i2c_struct *i2c_imx, bool atomic)
 		return -ETIMEDOUT;
 	}
 
-	/* check for arbitration lost */
-	if (i2c_imx->i2csr & I2SR_IAL) {
+	/* In multi-master mode check for arbitration lost */
+	if (i2c_imx->multi_master && (i2c_imx->i2csr & I2SR_IAL)) {
 		dev_dbg(&i2c_imx->adapter.dev, "<%s> Arbitration lost\n", __func__);
 		i2c_imx_clear_irq(i2c_imx, I2SR_IAL);
 
@@ -1572,6 +1577,12 @@ static int i2c_imx_probe(struct platform_device *pdev)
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

