Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006156;
	b=RhaAtxAzcX7Gjho3qChI/Lkx4/6NXElzE1NqgStihx5o1tJoJlVjLJ9yWU7JiPhCta7b
	 neR4x5DF143C5lLcQPVhGDdG9v5D9h5lZ8vbNNz1KLs9Iul/fC7qtl2G145C/OPHo0Gjj
	 sPrFFJuioY4TNzfwBWd2yUPlHtbbPC/RR1ZWO9xfppdRUZlzQGCgDsl0nd59Z5nvDVJSj
	 P7pFFoz7khg2/kzr8r9rMA6Nz6sx5/pcVk4ftilAlGYC+xlxsuCxZR262zqQnf9DV+AHL
	 oNzNDEixtM4YUhuKxQRKBLVvPw4BGDXcqPls52w/DzJLuourpA+X98+Zy8rQ0xepqYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=42xARV27fFsP1/4C8mkMCrigh3bxEum18uoJzozFoMM=;
	b=pMymM4pCfi/H2brw83owkCamiDFEyb+JcVOwoO7tN8+w11PIB9d04Zzhb2zuaSINQmJ2
	 Yv1v8gVh5pjigXXYYoH5Y4lpHu5qiF104CAyPiJlkjRMv6Y9n0JGiDn3tDRsijG6faJBS
	 O8WLriMJpCKh1QYrWxXKKTDtW3uj3iQZCC2/4BcfOJWzGJpoHJxq48COQDKlyoV+ONigb
	 rVjCC0po5NV5jXFo3ucXa0vJx6Ygh+SHXiM4PeZ4Xpiq9AKDQuoU+bTG/TV0C7mLXmNhv
	 FRCurPtVzB1UIAFZ3Aw9Ct+EhLnWoQ5DGvZI51D5PTz6cHkHATIw4sWVFtmRYwSws/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mkMWGn6V;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC95606A334
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 06:09:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DC95606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mkMWGn6V
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so789378a91.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 22:09:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798006155; x=1798610955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=42xARV27fFsP1/4C8mkMCrigh3bxEum18uoJzozFoMM=;
        b=mkMWGn6V3c4giY3liSHpPpS47nt290eYSpJl9oFwtmBcb+fWbWKR3r8y62ArQu/CDt
         qq6bqnFFM4rdQ+Urzer1ebHKM8toaNu4mPiWfATRRNqQAanfdtKVoSo4hP0g8vJ8pH/p
         Pka4DDfGAAzMezUwI8zlhg53AQm6Qfqcs0tP6HIAqBf/28pcZTwE8aSk8uPcZMbsDqMF
         jQI7vtH4P0j/xazqsVFgD9IiO9vArocepYVbyqMIVO9IyEx+hJqx1btcT22SE3j8EsPN
         HvK1sONMwxpVGsMy8bM4zkHfJI06k/8NEfc1PQta2XxMtgtBD8kQFDf4TNs/pr8Epjcr
         fuYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798006155; x=1798610955;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=42xARV27fFsP1/4C8mkMCrigh3bxEum18uoJzozFoMM=;
        b=CaUJGidgkEhPXEc4vSR3l2HN+cUaX4URv1tUW6IwE5LU72LwtfvnL42lGPwO60JlS5
         fB4QTnJEGThS0Z4eCMgAGyGQFMRcotBC0h4tPpexxcGNsxpyhoTReNMdIBypEi81Pn+B
         AZSKHX9juspk+tIWUFPdfeXuIIxlhnIQ9wCSH2gFRjeR7YOZAUCjvBh107K89Af9DEk2
         0vYZ41uB2YdfOh0CTxpsU0YRkxUoiZxy+7GWkf3jKccOfRUgo33SvJeoM0Mp+29bkM0A
         lh6T0l9jBGOQW5yJ1cROzEgHDUBrfP5huOr2cyVMzcnxZZTtKWoEQtde99ezFBKHP/Ii
         7vkg==
X-Forwarded-Encrypted: i=1; AL+hErHaqsaNxMAPhIm3CKM0qP/ehNe88z1e7HDeqgbHH1WEkSWu4lFuwEyvNedINckdJ9ZrCp6EGqs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEThxh6Ba9Bph9w+JOXnGAD3mBvVKT6c54OI+DxW59DUKKIFGHy
	LhKVB9DIzl2bXazrjWr2I/76lRjAowm2G76pDBfg4auMR2C54lz75MOZ
X-Gm-Gg: AZFdTZciC2milHj+Ju9ewdqD2v36raQge2ml9Pb9i016rjQA5vmPhdFaY3OJ57i1g+h
	6Ag9vvc+Sohh8TR7IDggA7CBYqPrCFfJL5jgLfzj3ya5xZlWip8k/hza1lSXzKwr9TPhJmsASbo
	KFZvlhyAvDlmyIwJC36NFCDIaKw0GiRbXQEHRReW2kf1zxUGNY72H0vjqBAR+vTx0X83v+yWXlk
	vXzIjLSzrcrN/mKgLpfxbCTZzIEZwwX3jexRhWMD9JmApCey6m4+ZMNRSYOIWIGpYktk7Jb+ufZ
	IQwY5yNCLrt2S+PjEk46GH4NutZVZsJSJ1cVvFS0xrz63fnYPPm5amQMTn0EDnQgHEII3EaF3Ql
	RAHbpCplnHD+zbBdgrJN2NbDH9+ndsuv9Zu259On2514IibwFMUN55g4r0Fwayg9XZqeYmTQatR
	/A+DnB+sUfXX6mfyiNIF7hsr+/vuRu+bauVNbIGulv6iX1Rk8DaU8juBTSSOPWTEJLnq2N/hy03
	FArwBm6+JtX1qMj/kIr6BwmDyu3tMikmgpWU1mRr4EBsjBcOnSNa4rednL/sHeh82RwQ7nvO2eR
	UsemjIp8GHrzmOqUgNYh6oCtyhCq/pYeP7DHma1LI9fbv3/6oTkhdUL37pMJ0g==
X-Received: by 2002:a17:90b:44:b0:3b8:af5a:a9e5 with SMTP id 98e67ed59e1d1-3bbbb22701amr3781304a91.10.1798006154866;
        Tue, 22 Dec 2026 22:09:14 -0800 (PST)
Received: from dell.vpn.host.chaitin.net ([188.241.6.34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm20349261a91.16.2026.12.22.22.09.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:09:14 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: ethoc: unregister netdev before tearing down NAPI and PHY
Date: Wed, 23 Dec 2026 14:09:06 +0800
Message-ID: <20261223060906.2131075-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

ethoc_remove() deletes the NAPI instance, disconnects the PHY,
unregisters and frees the MDIO bus, and disables the clock before
calling unregister_netdev().

When removing an active interface, unregister_netdev() closes the
device only after those resources have already been torn down. In
particular, deleting an enabled NAPI triggers WARN_ON() on
!test_bit(NAPI_STATE_SCHED, &napi->state) in
__netif_napi_del_locked(), and concurrent SIOCGMIIREG ioctl calls in
ethoc_ioctl() can still access the freed MDIO bus until
unregister_netdev() completes.

Move unregister_netdev() ahead of tearing down NAPI, the PHY, the MDIO
bus, and the clock, matching the probe order.

Found by static analysis and manual code inspection. Reproduced in an
x86_64 KASAN QEMU guest using an out-of-tree test module that registers
an ethoc platform device with mocked MMIO and MDIO reads, opens the
netdev, and unregisters the device (hitting the
__netif_napi_del_locked() warning before this patch and passing 10/10
iterations cleanly with it applied). Not tested on physical OpenCores
Ethernet hardware.

Fixes: a1702857724f ("net: Add support for the OpenCores 10/100 Mbps Ethernet MAC.")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
diff --git a/drivers/net/ethernet/ethoc.c b/drivers/net/ethernet/ethoc.c
--- a/drivers/net/ethernet/ethoc.c
+++ b/drivers/net/ethernet/ethoc.c
@@ -1261,6 +1261,7 @@ static void ethoc_remove(struct platform
 	struct ethoc *priv = netdev_priv(netdev);
 
 	if (netdev) {
+		unregister_netdev(netdev);
 		netif_napi_del(&priv->napi);
 		phy_disconnect(netdev->phydev);
 
@@ -1269,7 +1270,6 @@ static void ethoc_remove(struct platform
 			mdiobus_free(priv->mdio);
 		}
 		clk_disable_unprepare(priv->clk);
-		unregister_netdev(netdev);
 		free_netdev(netdev);
 	}
 }
