Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072904;
	b=cGs4cF68dNe7FKVN81xf5k6TiztMzx7L6y9j0eN1Drkgo292O+uyb5leZldwkQ5Idohs
	 y9JIabGFs253yxrmGukHtlk+SLMwHVCcwVjzIx/Ie5RkC/mi1aKWPpQE7KmS+rLWnURHQ
	 pwQSvLsdpmhlUfX+GZPGj+5t5dosAd4wx0yjslB9P7VImLaULG8V+FFKDT4oBKW38OhRG
	 KF4lz6b6DTG0MQKiwVj14w4PgF5YndHb4R0eI7XUHk9hPSZb78UX+4s3Bloz2CKOk8CO4
	 EJzDEPyPbgqV3Ouv9AHfeWbipvGrXT716YteC6s9q6Ig6fcoN76a+233midw1WLfUVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072904;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=8XufrNkJedBL5HOgzpX3LeG4t+wXXGQ/5ZsJnxokYkk=;
	b=Nma3rJwnM31TcAEUzN3zBCRhDqCX31aU4QmcEg1IyFNureaBIz/y08suvpDgHP8ZmRud
	 v9xoThoQMH7pmZ0b82Wq0+B5Z3mrvZFfROP3K4Ru+XNz+b4CDNvRocT4jpp9gC4i/pc02
	 UQeP8Oc/ounU9Re80867d3BfEDIEUNhRxfkBR2ulFDvLwFUwjcKeA+JNcl/LL6GQB1ktp
	 jJTFeE4RsGSkikiLuygkOdklH+AHBQ+PtGaJWQqjxhuC+O/ruTqn78QqUTv4k6Iave02q
	 M6IH2Rd2w7lxzE8bmfV+RmF6SEouDiahlKfTnJ+kXxMVoeH535KNU04pR1Tb7cnwn8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SJMTmVzI;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59090606A31D;
	Sat, 12 Dec 2026 10:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59090606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SJMTmVzI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=8X
	ufrNkJedBL5HOgzpX3LeG4t+wXXGQ/5ZsJnxokYkk=; b=SJMTmVzI2wsoPdjtdn
	FmSa489Z9WBg5Afo/jRqh0nfyiHUJgPVSgQi5yeuHOBOA/FOn+4yfl+0/iszbtMe
	7LmMHknR4Mi4d/tr129WTPT0mkQlHB8m+Iivj8FiaY3b8NiFx/lqEq4mBNRB14GY
	OgysxnaqrWuL6i729659EpGY0=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD399H1Jx1rq9fBNw--.54343S2;
	Sat, 12 Dec 2026 18:54:46 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Ajay Singh <ajay.kathat@microchip.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] wifi: wilc1000: do not leave dangling monitor_dev on registration failure
Date: Sat, 12 Dec 2026 18:54:45 +0800
Message-ID: <20261212105445.82947-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wD399H1Jx1rq9fBNw--.54343S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWrWfGrykCw47tFWfCFyDJrb_yoW5Gry5pa
	1UGa4Skry8ur47W3WxXF43Ja4jgw1Iya47uFWfCw1Y9rsxCrWSqr1UGrWjgFy5ZFW5JFyF
	vFyDJrW8Wa18Z3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jWsjbUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC2xYpvGsdJ-bf8QAA3R

wilc_wfi_init_mon_interface() stores the allocated net_device into
wl->monitor_dev before register_netdevice() runs. When registration
fails, it calls free_netdev(wl->monitor_dev) without clearing
wl->monitor_dev, leaving a dangling pointer that subsequent init,
deinit, or RX paths can dereference or unregister.

Initialize the net_device and priv->real_ndev via a local pointer and
assign wl->monitor_dev only after register_netdevice() succeeds.

LLM assistance was used for code review.
Runtime testing was not performed due to lack of the required hardware.

Fixes: 55bd14997867 ("net: wilc1000: clean up resource in error path of init mon interface")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 drivers/net/wireless/microchip/wilc1000/mon.c | 22 ++++++++++---------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wireless/microchip/wilc1000/mon.c b/drivers/net/wireless/microchip/wilc1000/mon.c
index 9b8c083b4..df95572b3 100644
--- a/drivers/net/wireless/microchip/wilc1000/mon.c
+++ b/drivers/net/wireless/microchip/wilc1000/mon.c
@@ -239,28 +239,30 @@ struct net_device *wilc_wfi_init_mon_interface(struct wilc *wl,
 					       struct net_device *real_dev)
 {
 	struct wilc_wfi_mon_priv *priv;
+	struct net_device *ndev;
 
 	/* If monitor interface is already initialized, return it */
 	if (wl->monitor_dev)
 		return wl->monitor_dev;
 
-	wl->monitor_dev = alloc_etherdev(sizeof(struct wilc_wfi_mon_priv));
-	if (!wl->monitor_dev)
+	ndev = alloc_etherdev(sizeof(struct wilc_wfi_mon_priv));
+	if (!ndev)
 		return NULL;
 
-	wl->monitor_dev->type = ARPHRD_IEEE80211_RADIOTAP;
-	strscpy(wl->monitor_dev->name, name, IFNAMSIZ);
-	wl->monitor_dev->netdev_ops = &wilc_wfi_netdev_ops;
-	wl->monitor_dev->needs_free_netdev = true;
+	ndev->type = ARPHRD_IEEE80211_RADIOTAP;
+	strscpy(ndev->name, name, IFNAMSIZ);
+	ndev->netdev_ops = &wilc_wfi_netdev_ops;
+	ndev->needs_free_netdev = true;
+	priv = netdev_priv(ndev);
+	priv->real_ndev = real_dev;
 
-	if (register_netdevice(wl->monitor_dev)) {
+	if (register_netdevice(ndev)) {
 		netdev_err(real_dev, "register_netdevice failed\n");
-		free_netdev(wl->monitor_dev);
+		free_netdev(ndev);
 		return NULL;
 	}
-	priv = netdev_priv(wl->monitor_dev);
 
-	priv->real_ndev = real_dev;
+	wl->monitor_dev = ndev;
 
 	return wl->monitor_dev;
 }

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

