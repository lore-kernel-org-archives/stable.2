Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236961;
	b=ZjIwrVvvmVsS88h7tDhtPIWYifdeg/cXh/7O/pJM6DANgxnsQQ3Etob+QdhjyUJmixko
	 SrQAPji5LmX8cHRTh+UO+GZBtsPOPolGWV5VvK/cBhLu9IvLmwHNTmBG2HUsU/3AAX5pb
	 9MER0eN8rspsBsbdFbAcN58ohYp3n1WeB7rGmSyNI1QdBq0VZCOoan6NzcmOcTPc/EUiB
	 I6J2vHImVUJK0HeHRnbLnZGOL3ck+HF/ni8zNbcKyp427hRFsXZp4pxmZeiroPc8Fk+GO
	 /E2dpdRUi4JsKHD+0cTH3C6XsGyjz4HWya+5yOtafeZahgBRgMH9qlYJH365RywlivQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236961;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=R2iXnK7rRNh/oM/BY74i3qjGmRlT1Khny6q8dDVXygo=;
	b=NiHYy8lFXtbvNN3YYiGEpzx/Lcmg8Sc1Rm8mV0N4z1d+4Wa0rkUYw4C20wSiMViyGOwR
	 I9Q1c1o3tLm01tG5WRMI/00ufBPPBZJVtSOQNWJVZDWPKVtrIdj/aVArfFaGYMhFAG9Tk
	 +x3NSeOOO71skLoJ7G8Gooorr1+ImXvdLC2amfTYrx27+8h1krxyqGvATqMutHToryo6I
	 J9g4as9s31qgCSl7N5eNQ4E3l8LYXTmF0KqxFmkr9ptlkzppObBNdjvwn6S6utzC7gHre
	 yPoDTTslB1RxqnROemMeb03bhey1+Gcx82HnUc/pWygjW8eT05ceVMR6ZDUBTi9C8ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="Z/F9G4a/";
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6751606A684;
	Mon, 14 Dec 2026 08:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6751606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Z/F9G4a/
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70d385edf;
	Mon, 14 Dec 2026 16:29:16 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Jian Shen <shenjian15@huawei.com>,
	Jijie Shao <shaojijie@huawei.com>,
	netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: hix5hd2: add NAPI before requesting the IRQ
Date: Mon, 14 Dec 2026 16:29:15 +0800
Message-ID: <20261214082915.2497239-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa273ab9cea03a1kunm60dba2dc19024c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCQ0hMVh0eHR1KTUlIGkxNH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Z/F9G4a/l0Onuev1tLb+N1V62Mj5Tpr50Ncj4Vxn58jSoPyahWaWiWUt6y8jlzS2nBEdMAztR5kRV32oqUlHdNLtWAhGMgZyz4MhM4eYMUr+KiqJh5dsm6wxeWpdHVOpRzFmNDP+vI0CsRYSA8/pDNIEIDdUaZxDgka3MvOSh1U=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=R2iXnK7rRNh/oM/BY74i3qjGmRlT1Khny6q8dDVXygo=;
	h=date:mime-version:subject:message-id:from;

hix5hd2_dev_probe() installs hix5hd2_interrupt() with
devm_request_irq() before netif_napi_add() initializes priv->napi, and
the driver masks no GMAC interrupt source during probe, so an
interrupt left pending by the bootloader reaches the handler with a
zeroed napi_struct.  napi_schedule() queues the NAPI instance and the
RX softirq later calls napi->poll, which is still NULL.

Request the IRQ after netif_napi_add().  The failure path now goes
through out_destroy_queue, which frees the hardware descriptor queue
and the NAPI instance and skips the SG queue that does not exist yet.

Found by static analysis; compile-tested only (no runtime test on
hardware).

Fixes: 57c5bc9ad7d7 ("net: hisilicon: add hix5hd2 mac driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Compile-tested on x86_64 (v7.3 tree, CONFIG_HIX5HD2_GMAC=m, gcc 11.4)
in default and W=1 configurations; the patched object builds without
warnings, and the patch applies cleanly to v7.4-rc6 (292ac9b693fa).
Runtime testing on Hisilicon hardware was not possible.  checkpatch
--strict is clean.

 drivers/net/ethernet/hisilicon/hix5hd2_gmac.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c b/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
index 02282dc86faf..e1f3a8098ec5 100644
--- a/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
+++ b/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
@@ -1206,13 +1206,6 @@ static int hix5hd2_dev_probe(struct platform_device *pdev)
 		goto out_phy_node;
 	}
 
-	ret = devm_request_irq(dev, ndev->irq, hix5hd2_interrupt,
-			       0, pdev->name, ndev);
-	if (ret) {
-		netdev_err(ndev, "devm_request_irq failed\n");
-		goto out_phy_node;
-	}
-
 	ret = of_get_ethdev_address(node, ndev);
 	if (ret) {
 		eth_hw_addr_random(ndev);
@@ -1239,6 +1232,13 @@ static int hix5hd2_dev_probe(struct platform_device *pdev)
 
 	netif_napi_add(ndev, &priv->napi, hix5hd2_poll);
 
+	ret = devm_request_irq(dev, ndev->irq, hix5hd2_interrupt,
+			       0, pdev->name, ndev);
+	if (ret) {
+		netdev_err(ndev, "devm_request_irq failed\n");
+		goto out_destroy_queue;
+	}
+
 	if (HAS_CAP_TSO(priv->hw_cap)) {
 		ret = hix5hd2_init_sg_desc_queue(priv);
 		if (ret)
-- 
2.43.0

