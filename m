Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797746941;
	b=UD5+FkimNXYZSH7Dbl34N20IPB5JcL8QlhD5LZ+EXkzhaiad0xV4VWYNlEwT9TGKn0Ow
	 f8BHvCiEvH7W66V5o5hH3jiqNJ+3RVbcBtFbfwPCtJoBjKJUKrXZ+BLOTMul2w4XCYpPH
	 9t38ik+kBQgpjHqMRGYisKzvA3KsgV4xD57uW8/6n0xmqSZOLeOTi9VogGRecmXf7vERv
	 SIoRE6hzKTDfSu4z/nCRkqzHkN7mCYCS39eAmnkHdkql+K50a0eNBawhU9+nUkhE3xxFs
	 1WsMNiKLC8SQYbES8qiQhkjn4Ae/dJ4ypJgEaOZxBtxK4Yl4wSR3T1Ur/O5YfJrHsrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797746941;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Fz111S5489MiZED95pDgYhIiNsLbCqA09ZyQbQT9RCE=;
	b=H6/+L5Q1qlX/4AGQ9sZiXuq225LKL4cHLAz/ztLAq9qgmT+MT8oeky5BMABvvq/8qY6A
	 RSac3kyp6jT+LXJ2TQlmtp82hTScP8o+rLHN8dpZOSLNxDINWfkJBTdz5f3glkz/F+rSq
	 ZWGoEVpSivAPEzuAq/wGB1sd4hAbN6LI+MG2ZFlw5CkEqoR8KuJvC3Awzkkx2vZs9MUwl
	 ddsRk6FrYpEGpLCOl9NnHfaBUeRbtwFnIFeYcje0xRSXeKtUKcEcO0JOA3WaMc3OMrVyP
	 knqm1dyJuVf7RpPIX+HKPsrFXOoldFqNLQijQT3CLfW+ehoVwdwl5FZTIp+OS5kLoVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=QQpjhVU3;
	arc=none smtp.remote-ip=115.124.28.193
Received: from out28-193.mail.aliyun.com (out28-193.mail.aliyun.com [115.124.28.193])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20248606A31A;
	Sun, 20 Dec 2026 06:08:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20248606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=QQpjhVU3
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797746929; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Fz111S5489MiZED95pDgYhIiNsLbCqA09ZyQbQT9RCE=;
	b=QQpjhVU37eRyypmf8MLedfV/qCyXSmZKbhnSTEQX5UdqDOmr4XXx/Qu4Z/fyNPzEquovXz0+ZF6GKThZhnYA+EJ9XxkFmpkK9rjkbM1x2unms+y/y6nWkibSl+lWC+N5tieJmpvsXhQLSyxnASkEHckZQHb6chxkVFkD6IdOYmg=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1289223|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00646971-0.00238231-0.991148;FP=11563264692494825440|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032056217;MF=liuc63@xiaopeng.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kRz18Vi_1797746927;
Received: from localhost(mailfrom:liuc63@xiaopeng.com fp:SMTPD_---.kRz18Vi_1797746927 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 14:08:48 +0800
From: Liu Chao <liuc63@xiaopeng.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>
Cc: Liu Chao <liuc63@xiaopeng.com>,
	Lin Qiaojie <linqj@xiaopeng.com>,
	Yasushi SHOJI <yashi@spacecubics.com>,
	=?UTF-8?q?Remigiusz=20Ko=C5=82=C5=82=C4=85taj?= <remigiusz.kollataj@mobica.com>,
	linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] can: mcba_usb: stop the RX URBs when probe fails
Date: Sun, 20 Dec 2026 14:08:47 +0800
Message-ID: <20261220060847.1690659-1-liuc63@xiaopeng.com>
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

mcba_usb_start() submits the RX URBs and reports failure when it could not
set up all of them, or nothing at all.  The error path in
mcba_usb_probe() then unregisters and frees the net device without
killing the URBs that were already submitted, so their completion handler
can still run with a pointer to the private area of the freed device.

mcba_usb_disconnect() kills the URBs before freeing the device for the
same reason; do the same on the probe error path.

Fixes: 51f3baad7de9 ("can: mcba_usb: Add support for Microchip CAN BUS Analyzer")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/net/can/usb/mcba_usb.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/can/usb/mcba_usb.c b/drivers/net/can/usb/mcba_usb.c
index 04170326dc7e..0171f7dee8fb 100644
--- a/drivers/net/can/usb/mcba_usb.c
+++ b/drivers/net/can/usb/mcba_usb.c
@@ -884,6 +884,7 @@ static int mcba_usb_probe(struct usb_interface *intf,
 
 cleanup_unregister_candev:
 	unregister_candev(priv->netdev);
+	mcba_urb_unlink(priv);
 
 cleanup_free_candev:
 	free_candev(netdev);
-- 
2.50.1

