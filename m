Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797794504;
	b=kk+QppCs6MgzLEJWQZLdxY0FIYXOh4WJi6I36pNs/RvjJnNbjPSwWX/Iw5tA0H6+rX3M
	 +yuNd8xlx1hlDaUNt+cOuBGhwIHyuAHKz4BeLRjp9z3SkFWp7m0oZtA+0iTwOPY8FAZrB
	 GNBt5mLj9NfkFa3QNA7JuVLRNSDfPBB7I5KcXwAscVmPVYJMf6ErVkZxQsjlHUpksKp/7
	 x5SL08qJbaaUuw3xEvzBtuKw6VUg2yepldgf03l1WrygEEMHy3moigufyXiFuTAovXDVz
	 1ZnqqHDVUfiDNTyMYF3CzZ/Iv9Me/cjADHBLCNw32VQmeXu3HJR+6K6eo11bmyjbAtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797794504;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YkM4O6i009mYf7BQ1fDZuwbxpjyhtAtAaYM/3IIbi6E=;
	b=2Knqnhl5JyWL4FazpMdK7XdfEVnO175RiuJui32D7zBs+wVnKWdJCjhBZJ4uZY7LsJPy
	 zMC01/rRUjlT2NYAr2TQrTf60beOOWo3wgatM9FF+KwcZopFdlt/qI8KR+ulO9JprfB2P
	 JXqwcRYmyUcYDxFGm+PfAWLinPHPl4gqq9i2GBBIblhih/usR7xLcawUVDm2m9fn8RxMS
	 95o/GI0n/voACFTbp2MUX/PhDRn/qeXj++nKZ9lE7xIbyLaFzHZQqTn8ZY77sWP/NEPzK
	 CPmGAlyKldWHidyOL4/9xgvAncJyuqBfcM2sQSPLNMAClNKPJOXueqbD+H0Z6yVSR+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dD4e06x1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2486F606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 19:21:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dD4e06x1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11D821F000D9;
	Sun, 20 Dec 2026 19:21:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797794503;
	bh=YkM4O6i009mYf7BQ1fDZuwbxpjyhtAtAaYM/3IIbi6E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dD4e06x1R5NbFL/Zwvk3PpoAHQLr0QpFPo0TrQhCsuqL31FaPYNEaeSsiQB96f5N/
	 Z99jrjn5drwCM/7MLtJJ0/tRsqO91bjQjubzV02AIT8DiAMUt1E4E0pjThG7jbQ59i
	 T/FAsWQhf+lRl+egmGn0X7YwFycVnJeELnM1RHz2Fb8pmJBnrUe+79AVedTS+6JbQl
	 1/KWMw/PoI3xPH5DpIQ/wVvdcJcaxwM3KOc7MQuK7wB26r3Kx54qvPF+D/TjPP/C7Q
	 9pdE3H60Mokgi7q+dXaTPFxVwcGChHsI3btugW9ZD9coBlQLWoVIaNsRh0Uq15LTgg
	 qNYWOqCAirmwA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Stefan Eichenberger <stefan.eichenberger@toradex.com>,
	Frank Li <Frank.Li@nxp.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Andi Shyti <andi.shyti@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/4] i2c: imx: do not poll for bus busy in single master mode
Date: Sun, 20 Dec 2026 14:21:38 -0500
Message-ID: <20261220192118.307862-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122013-tusk-scooter-e867@gregkh>
References: <2026122013-tusk-scooter-e867@gregkh>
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
index e410d481694a3..4852cd70a6236 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -216,6 +216,8 @@ struct imx_i2c_struct {
 	struct i2c_client	*slave;
 	enum i2c_slave_event last_slave_event;
 
+	bool			multi_master;
+
 	/* For checking slave events. */
 	spinlock_t     slave_lock;
 	struct hrtimer slave_timer;
@@ -482,6 +484,9 @@ static int i2c_imx_bus_busy(struct imx_i2c_struct *i2c_imx, int for_busy, bool a
 	unsigned long orig_jiffies = jiffies;
 	unsigned int temp;
 
+	if (!i2c_imx->multi_master)
+		return 0;
+
 	while (1) {
 		temp = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2SR);
 
@@ -541,8 +546,8 @@ static int i2c_imx_trx_complete(struct imx_i2c_struct *i2c_imx, bool atomic)
 		return -ETIMEDOUT;
 	}
 
-	/* check for arbitration lost */
-	if (i2c_imx->i2csr & I2SR_IAL) {
+	/* In multi-master mode check for arbitration lost */
+	if (i2c_imx->multi_master && (i2c_imx->i2csr & I2SR_IAL)) {
 		dev_dbg(&i2c_imx->adapter.dev, "<%s> Arbitration lost\n", __func__);
 		i2c_imx_clear_irq(i2c_imx, I2SR_IAL);
 
@@ -1520,6 +1525,12 @@ static int i2c_imx_probe(struct platform_device *pdev)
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

