Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978984;
	b=lhY3aOkt+5L97n6jY19rK2QgkzAYdxeTpNwEuiXzwZEKnXrVJg9b456gAUKtoCJK4iko
	 soXMEAS3jYDA/25UVsF3KBJrUZKrWH+XdcWp87/TrfTueTGDIohicwF9E4H5wvzKTqTkr
	 Jxh5T0r+X6fuTK9lBV/HYKIo7E1nort4lgZlUejVhLirv/GoOEjTKHElBv1jPI4uv3nWB
	 Z76SBzFCV4mQKx8VmBnOArETHpLc3DLCItaZ70/i5ccKtAYIsQBs0s9JH5Acpnm46QqLE
	 /asvs9tG1/Ud9y9Xk9Jsk7JohGrhtAVm8Qnr0Xx4laNJ3jWFZ67nDapGCB8THDnujmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978984;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=lxi62W9q1RsEIiFfud7St5iNcsAIVrUB11nvI7atZmU=;
	b=Kvd4JDGVn4jKAVmtnsUCbG/OxCPFUiwyuAfAqHwcWXfC6e6uZGiU0rUO4yW8zElIuzop
	 gknN49K72fUbxAmuNjhJ119AK+fYJxLrJtmtZv5G0wFeY/TfLsL9QTUUaAe+/YSKofQbg
	 JjjW2MtUStGAzw0ADMRHLJUfKQJ7aYl7E+cYwKo9GgSbv/c//107Sz1sT52l7dfRTrA7V
	 AldQ10WK8cyOqcR75/6RR9vO8O70cn5zGOL+AuPK5bZWn0T1d/cYMHHQP/WGt7YegtpvB
	 /XLex992TdJdaDiw/UzOOD6CwHueV7hvHO06UymnEJZz37tqNpyCHlMEMeo+my+9hjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=IMh9AuCB;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DB93606A69F;
	Fri, 11 Dec 2026 08:49:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DB93606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=IMh9AuCB
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7094ef4b8;
	Fri, 11 Dec 2026 16:49:36 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] nfc: nfcmrvl: fix IRQ setup ordering in spi probe
Date: Fri, 11 Dec 2026 16:49:34 +0800
Message-ID: <20261211084934.451383-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2644b26ff03a1kunm6ffb48fccdaab
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTR1JVkhKHUsdQhlMSh9DHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=IMh9AuCBxETxRyoxKbjKvUEjN3lV7ordu/fPEMnGMbcdXxashi1WXjyeZ4nwLyy9Sk7LLew5QER7ieNL2P9fdOBT4reuwsQgD5ohMxouPBfw/Qd8Pnvj84A6FAAxpJ6k8inALKyIVZmaIkdFuDzPFVsPS+nkUVVayNeGQYWKDSE=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=lxi62W9q1RsEIiFfud7St5iNcsAIVrUB11nvI7atZmU=;
	h=date:mime-version:subject:message-id:from;

nfcmrvl_spi_probe() requests the threaded IRQ before the state its
handler needs is initialized.  The IRQ line is driven by the external
NFC controller, so the thread can run as soon as the request returns:
it then calls nci_spi_read() with drv_data->nci_spi still NULL and
dereferences it in __nci_spi_read().  A send issued through the NCI
device that nfcmrvl_nci_register_dev() registers before
init_completion() can likewise make the thread complete() an
uninitialized completion.

Initialize the completion before anything is published and request the
IRQ last, after the NCI device and the NCI SPI transport are in place.
Unregister the NCI device if the request fails, matching the existing
transport-allocation error path.

Fixes: caf6e49bf6d02e6bb94df680bbe3beaf680fdefa ("NFC: nfcmrvl: add spi driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Tested on v7.3 (c03c1a14507d, KASAN + lockdep + DEBUG_OBJECTS, x86_64
QEMU, nfcmrvl stack built as out-of-tree modules from that tree, virtual
SPI controller and a synthetic IRQ): with the probing CPU held for 3 s
after request_threaded_irq(), the unmodified driver hit BUG: KASAN:
null-ptr-deref in __nci_spi_read in 3 of 3 runs; with this change the
same trigger produced no splat in 1 of 1 run.  Builds without new
warnings (default and W=1) on v7.3 and checkpatch --strict is clean.
Reproducer available on request.

 drivers/nfc/nfcmrvl/spi.c | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/drivers/nfc/nfcmrvl/spi.c b/drivers/nfc/nfcmrvl/spi.c
index cbfcf54ecc60..65fad170c224 100644
--- a/drivers/nfc/nfcmrvl/spi.c
+++ b/drivers/nfc/nfcmrvl/spi.c
@@ -148,14 +148,8 @@ static int nfcmrvl_spi_probe(struct spi_device *spi)
 	if (!pdata)
 		return -EINVAL;
 
-	ret = devm_request_threaded_irq(&drv_data->spi->dev, pdata->irq,
-					NULL, nfcmrvl_spi_int_irq_thread_fn,
-					IRQF_TRIGGER_FALLING | IRQF_ONESHOT,
-					"nfcmrvl_spi_int", drv_data);
-	if (ret < 0) {
-		nfc_err(&drv_data->spi->dev, "Unable to register IRQ handler");
-		return -ENODEV;
-	}
+	/* Init completion for slave handshake */
+	init_completion(&drv_data->handshake_completion);
 
 	drv_data->priv = nfcmrvl_nci_register_dev(NFCMRVL_PHY_SPI,
 						  drv_data, &spi_ops,
@@ -173,8 +167,16 @@ static int nfcmrvl_spi_probe(struct spi_device *spi)
 		return -ENOMEM;
 	}
 
-	/* Init completion for slave handshake */
-	init_completion(&drv_data->handshake_completion);
+	ret = devm_request_threaded_irq(&drv_data->spi->dev, pdata->irq,
+					NULL, nfcmrvl_spi_int_irq_thread_fn,
+					IRQF_TRIGGER_FALLING | IRQF_ONESHOT,
+					"nfcmrvl_spi_int", drv_data);
+	if (ret < 0) {
+		nfc_err(&drv_data->spi->dev, "Unable to register IRQ handler");
+		nfcmrvl_nci_unregister_dev(drv_data->priv);
+		return -ENODEV;
+	}
+
 	return 0;
 }
 
-- 
2.43.0

