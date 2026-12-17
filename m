Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515515;
	b=DYuAEWExEO6QIMISss59EVwumyYPut+6QVkkUufd2SllVEJw/3QcvgelmdtBrPUr1AB+
	 JOEgq6zCVI/ssEzWQD0RmS0WkQ1TT8jJvIWXs1Qi2/o0aWX2wZdXA1TpcDqJ6joql3Y2e
	 H2ZdgKcAPCGjQu1CC4Iod0qLoRaqkQ59pZaIt/kywbQ59kxWX2vtncHfyyd+Fkpw2U25V
	 zy6uEU77VECVzJgysJwZhfD5nemAN7IXr/rJaQG0LT0Btr+fMKn+UzYU52fADSsT+R5sn
	 4d39sIXKq+ztVBoRAZ18RzP/ZXi7WGQpsuzaXonPQog4cxrdGUH6i4pcC5IZBDP3G9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515515;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=W/tLbUS40ZmtxBzrRs7XhRLcQfXe3p/6TaO0Rs69M94=;
	b=T+QMHp1TJ36L24FCzMAhLtI650uIRw+7IP2ZvUQ5uF6df/qmODcXyaux+uRas9UfZ1Df
	 Wc4pk8LUanVpYnS/ntGPVReR8i2oNtdgDrIabhqJjOU+MHN7YJ5GOWSj/6XkS2Wy0D3A3
	 z0JRhEVkshSWs319U0abH8oHam3vbJrFh+McKke4VjojQHH10LhrxDfU9QDQA+WKa9hYn
	 RDBulRNO6HW0nFn+OK00aTgti6+T0xXhP7rF46o2TLj1QXDsrQPATzKwu/F0NS8y8Um2c
	 Qvaxrk2GvbjFXZhxzZ5Eu/kJIDStkvo45SNCL03uYrWaV8zVR9TkqpjsOwIpZJz0y1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eBkdoMbq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD54606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:51:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eBkdoMbq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9E391F01565;
	Thu, 17 Dec 2026 13:51:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515515;
	bh=W/tLbUS40ZmtxBzrRs7XhRLcQfXe3p/6TaO0Rs69M94=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eBkdoMbqj0hxqbOW1pBdiIW0NzxE+kp8/DMQWSKVyhNt2FmofCfVkMzKUnfVLgTUb
	 XWCrl+8aGH7sTssILgIzd+IQRNwNgMLsF7Nts6jl53RNdgCuM8qVBOl7bEUABjqggF
	 9XY5E15cBSCZKBID+gn5dYlQTB5WS9LCBjXB5/uWHGbFbhEd0sclW9YtQg8R3s+h5/
	 ssO+dAZ+NcGO5OjNWbqED/zSC9dFjm1x+/n2ywLfnt+l/xPmYznJTOlMFYxsaiQc/j
	 siDewnvVM/6ClTRfikkhjY2PCKEJbs9Zdoqn23QLoxn+QZqm+4tZSI1JVNtq3M7jLN
	 lNMB/+U6yqzvA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 4/6] Input: ili210x - use guard notation when disabling and reenabling IRQ
Date: Thu, 17 Dec 2026 08:51:49 -0500
Message-ID: <20261217135004.2826208-4-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217135004.2826208-1-sashal@kernel.org>
References: <2026121626-fester-plenty-318c@gregkh>
 <20261217135004.2826208-1-sashal@kernel.org>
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

From: Dmitry Torokhov <dmitry.torokhov@gmail.com>

[ Upstream commit 7c459517252ebbad515a0b6f972454962ca549e2 ]

This makes the code more compact and error handling more robust.

Link: https://lore.kernel.org/r/20240609234757.610273-3-dmitry.torokhov@gmail.com
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Stable-dep-of: 08de403f0d57 ("Input: ili210x - widen the firmware address types")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/input/touchscreen/ili210x.c | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/drivers/input/touchscreen/ili210x.c b/drivers/input/touchscreen/ili210x.c
index 8428f15c8fdeb..63937a9a5f7ab 100644
--- a/drivers/input/touchscreen/ili210x.c
+++ b/drivers/input/touchscreen/ili210x.c
@@ -849,19 +849,17 @@ static ssize_t ili210x_firmware_update_store(struct device *dev,
 	 * the touch controller to disable the IRQs during update, so we have
 	 * to do it this way here.
 	 */
-	disable_irq(client->irq);
+	scoped_guard(disable_irq, &client->irq) {
+		dev_dbg(dev, "Firmware update started, firmware=%s\n", fwname);
 
-	dev_dbg(dev, "Firmware update started, firmware=%s\n", fwname);
+		ili210x_hardware_reset(priv->reset_gpio);
 
-	ili210x_hardware_reset(priv->reset_gpio);
+		error = ili210x_do_firmware_update(priv, fwbuf, ac_end, df_end);
 
-	error = ili210x_do_firmware_update(priv, fwbuf, ac_end, df_end);
+		ili210x_hardware_reset(priv->reset_gpio);
 
-	ili210x_hardware_reset(priv->reset_gpio);
-
-	dev_dbg(dev, "Firmware update ended, error=%i\n", error);
-
-	enable_irq(client->irq);
+		dev_dbg(dev, "Firmware update ended, error=%i\n", error);
+	}
 
 	return error ?: count;
 }
-- 
2.53.0

