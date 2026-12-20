Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797747045;
	b=GuEtWEuq7oVZYsluoZpmg3GfNkZiaKqD2OoKoM6h10mTphIrGpAhVRuvx+UeQtTFe9AK
	 qi1cPP+A49TRGfa18OhL55MeTqVB8v6mBM7fMFpzC49Ubj3I7HD0qBlzSwYNo9eCzmdZM
	 YUVfimfcXEzY2GSlGCdVTo9S6l4wRzmMx6igxonVxf4swkj+avKFSDzEKBODy8grZvGvS
	 kSHxm/9tsrF+ldeIBqbVgkvcJISZRdiHQMNABtFUiEFXOa9oUZk4l+u4YsA7CY+4ykd0o
	 5zC+ENK7RLVrJfO4vkQzxzuK8ZOQGjLYau7ZE2E2Mdeq8i0qwvAK/7xxGLd3X1zAhKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797747045;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ybZho3BCM9Uk3MR7SsV/Xtr2ulaHZlSAvb01I9wZEGI=;
	b=xOnP2Cw8CGyg3r2I2ibtYlbK3J9mgX11DVdWV79ftaw6WoBiQOcJQy1cZOvg+rT2u5Zg
	 W4MVjuPm69vjacZ91m1MBwRikmBY2KQ4JKxiXZFAYKIdfsAxE8EBY44hxufWUtTBsZxYf
	 Kf0z55Z7Xlf0Js1DPNqADMIdTQLLohfTILTwruvlNoW4qr2hCmm6KOODkMVP0vqRkdrPk
	 bHw3qJb5xZ/glda9PQYLzCk078S3MQG43aLEdNeKTcJ2/6nWfrvjuNCBEskaC440Wdctj
	 GzyppT00+hb3ASYF1fObIwVnD1ajAeS9H8ln4fGIv8S4ErV8/NaauhCP++LGe1+xibA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=Gs2ZmYkY;
	arc=none smtp.remote-ip=115.124.28.3
Received: from out28-3.mail.aliyun.com (out28-3.mail.aliyun.com [115.124.28.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA15606A31A;
	Sun, 20 Dec 2026 06:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BA15606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=Gs2ZmYkY
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797747041; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=ybZho3BCM9Uk3MR7SsV/Xtr2ulaHZlSAvb01I9wZEGI=;
	b=Gs2ZmYkYr6e4QU5lLx1ej5GJSnEagV6o73lkhB7zf7y0ug/BApz2O9zSpUP3txBOL/YY1OSfRm43ivY4N9clH9X31K+W2w8a8eJRfbadXmdNIaVnvPu3n9xdESSnaa5P6g9CEnMjqJdU1A2JtWr00UbrfeB3uj9KMnls6nXeR8s=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1508812|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00470929-0.011202-0.984089;FP=16596595778779848953|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045139068;MF=liuc63@xiaopeng.com;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kRyncHL_1797747040;
Received: from localhost(mailfrom:liuc63@xiaopeng.com fp:SMTPD_---.kRyncHL_1797747040 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 14:10:41 +0800
From: Liu Chao <liuc63@xiaopeng.com>
To: Jean-Marie Verdun <verdun@hpe.com>,
	Nick Hawkins <nick.hawkins@hpe.com>,
	Andi Shyti <andi.shyti@kernel.org>
Cc: Liu Chao <liuc63@xiaopeng.com>,
	Lin Qiaojie <linqj@xiaopeng.com>,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] i2c: gxp: ignore slave events when no slave is registered
Date: Sun, 20 Dec 2026 14:10:40 +0800
Message-ID: <20261220061040.1707055-1-liuc63@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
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

The interrupt handler hands slave events to gxp_i2c_slave_irq_handler()
whenever the event register reports a slave command or slave data event,
without checking that a slave has been registered:

    if (value & (MASK_SLAVE_CMD_EVENT | MASK_SLAVE_DATA_EVENT)) {
            if (gxp_i2c_slave_irq_handler(drvdata))
                    return IRQ_HANDLED;

The handler then passes drvdata->slave to i2c_slave_event(), which
dereferences it. drvdata->slave is only set from reg_slave() and cleared
again in unreg_slave(). Slave events are masked at init and only unmasked
by reg_slave(), so an event latched before unreg_slave() masked them can
still reach the handler through the shared interrupt in the window after
unreg_slave(), dereferencing NULL.

Return early when no slave is registered, as the other drivers with
shared master/slave interrupts do.

Fixes: 4a55ed6f89f5a877a39b7d06620457f0c4913c42 ("i2c: Add GXP SoC I2C Controller")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/i2c/busses/i2c-gxp.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/i2c/busses/i2c-gxp.c b/drivers/i2c/busses/i2c-gxp.c
index 6a5cef7e4383..8518e23a1b43 100644
--- a/drivers/i2c/busses/i2c-gxp.c
+++ b/drivers/i2c/busses/i2c-gxp.c
@@ -359,6 +359,9 @@ static bool gxp_i2c_slave_irq_handler(struct gxp_i2c_drvdata *drvdata)
 	u8 buf;
 	int ret;
 
+	if (!drvdata->slave)
+		return false;
+
 	value = readb(drvdata->base + GXP_I2CEVTERR);
 
 	/* Received start or stop event */
-- 
2.50.1

