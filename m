Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006173;
	b=zqCJbWyff8nwLXjOOpkO5PqQ/FZ5AZSNvkaqj0T4nrxfYUuaoOrGAEu3ivMg5JBz6T90
	 /DZE3MZFQ4Jz1KY20j6Ts2c19eAzfKFN3LzoXrD0L4yfkqC2vekf7VPXA6Or+C47SOLt9
	 NsYWXBulLsGeut7v85SehcMQSPS7Ii84zS7XP3SttXvb13Yw4sKtvM5424CjHKXdDShEK
	 WXjWzvnvMNbzvBFn+iyt/X5RAPqserIsOW+W7MV4zjgVX7i7lc8Rt8WyZV4N3gtCGrTcH
	 T8k9mpKk5tTLI9kxkxfJJCuFxV42u7YjuDPheh3r1eimFoyaqf9npeQda6UzDNN0qTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OKwhpEx0QOvvsBULIaLaiUEJt6AHlr01EXWMNNNbqOs=;
	b=g7mJ04ofpz076++psMf7i49xIkPo80yeWlPmumqAoJ/rtgRvQT0Z7oy7gB79zzq/FyP/
	 8+Y0SjtN7Ebg0+Ujerx8YaAEupHeW2v3uXXzi8X3X+zLzmYtLh/NYn/z2R6epqTKdkW0+
	 7+3B5lV0ciZ4TcjL/bF+8VD2VhDa/pjrxlCdYuC5VXWmCEs1NEXj+ECK+MH/qXp2X9d4k
	 5Rv861VLIT/vDAKieEaS2ZbeULPiEO0n2lxhe48ReTdKCVn/PxCYHdxog5ssIojGy+Kcm
	 lK4+/PZoxUdCVvepp6/299KDAshQtiXWWb7qmbqTjKyCGZXdbEPgSnickQG8MvOHSFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UWqrBvyA;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E21D606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 06:09:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E21D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UWqrBvyA
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f743644693so9893305ad.3
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 22:09:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798006173; x=1798610973; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OKwhpEx0QOvvsBULIaLaiUEJt6AHlr01EXWMNNNbqOs=;
        b=UWqrBvyATmoYj1ksmRixUBS8p88wr54YZZKi9ad0uIqn5zqLrKSyi16HFXNRY8vgzY
         7vXxIf+TwUkAu0aT3NMZgvwsXxmprfVv9sQV09ZuOytoWMWV5E8oWRkFqsalsX5tKKTk
         0HyWKqr5Piu2Kydq8T4PQf4fP3Aavy2MRqVM2/DrjPRi/j3TadV1ujP/CGQq3AcyJ9Jt
         tT6w/Y88BTjIQcN1SVWPaqnPZxA81rfwnXmf3FBsi73kWUDSgkMSWQLNRCGAoJN9nd8f
         CbpIDnyMVciSj50pF2hZVeXK866quCzYHV++il03phVjRn8jCxKjQ6E8OMzAHRxoovw0
         KC2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798006173; x=1798610973;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OKwhpEx0QOvvsBULIaLaiUEJt6AHlr01EXWMNNNbqOs=;
        b=JGR4rUsY+QLZP9Sw4mFzLy6qynoQCV57vPo1RmoDhwWri9qV9ncKzd/AJEGUMBKKkn
         EuLhCVsp4q9WROMhHxDTjHRvERT+Pii9tlx55I3wm5Euiye/anCJprXZFFGp+faK3Kz7
         uSB4RUEzyac6Ce6ah6/jozDniaCZiRBnm+vkRallLBilwT8TvkPLY12bg2ylEGffD+t9
         qmETRCzTZJsxM8ZAXOnww537z6YFsa6ifj3vwatrBpXPI5+Wvxo3H4aSw1WWB7pDMKVc
         0Cry1jL9GKhoxgdg8opPFVG8DVsayJMBSzDXBq1Kgtbm3fb1zhSmDD0bUARg9m4J2eAz
         J88Q==
X-Forwarded-Encrypted: i=1; AL+hErEeuQFlS95/IZzv15vZ8NlFhXgfFtv2Go7gaNa5iPLbccVY7yC1gb/riPBFz+IriP696w9o0uw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgA6iC74l9QoXNgncGwxgb/ZuVHx91nXaYnioTUPon56s+s5yE
	9DE1QjmXo7bS4rPQV2vyMKr6utG3qwLupIYq48uT0+vQzPUp7UMviBl1
X-Gm-Gg: AZFdTZfsbxfVUJ4Pi26Be2Wt8BTfnxVjPJ3290hOhApMLAKP1X6mydwmCLwMzx2Z9cf
	08StBXp7wutc8cTG2/QIUmI+GXFchQeLcHGFn5H9x4Ndznx5nljFCKZhIbQlB0rITV5UDjou5JM
	0pDgMKpBRTZKncIPuJ48I1Ay5Dul6Zf8P8LFWiogyQRR/mySFjTn28LPhQSSZHHpF0DxfGezIJe
	qg6VquqMs6qDELrm/W7dLpBpSk+a/QPnPfZHfUBc0JhohSxaeUL4jZHIRJcseXCsx5aMF8sxK3j
	3BWEPMO2YvGpKubm2r+xSxPWkBtlpcnnsshWeoWku9m90nyYgsFhqHFnc3B/zBRfxWyVg+scIjr
	TCSUuEpB/PQrVmAuJDtgbV2/h+xfhg0IU2fIyyM/anev6Z/wfM/EtO8rvaxC02Tts35G+dn1q2d
	XiGONpNrk58larTW+rZWo0+82Kv2t1yWeWI2vTwzAiFoLIUgVqJdm3nOo993xLvJVcuG1gBqZ1R
	ZYz6H055bn1kIbC4yeMV1K2zgKMGFsHx8BM5XsqymchxWmK6+rkUFkU0o1nIyuGiJNySXDhRHRO
	Pfr3O6C6XAbSVPY+5Ys0d7XgzBBHtqwxtZnprh5X1iDbcxokON3m4no/zlhiLKc=
X-Received: by 2002:a17:903:2301:b0:2f7:41d6:799c with SMTP id d9443c01a7336-2f77233b155mr38069535ad.46.1798006172789;
        Tue, 22 Dec 2026 22:09:32 -0800 (PST)
Received: from dell.vpn.host.chaitin.net ([188.241.6.34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afd35cfsm45612435ad.51.2026.12.22.22.09.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:09:32 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Krzysztof Halasa <khc@pm.waw.pl>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] wan: wanxl: free IRQ before freeing netdevs
Date: Wed, 23 Dec 2026 14:09:23 +0800
Message-ID: <20261223060923.2131214-1-0xbeac@gmail.com>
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

wanxl_pci_remove_one() unregisters and frees every port's net_device
before calling free_irq() and wanxl_reset(). Because the interrupt is
registered with IRQF_SHARED, wanxl_intr() can still fire before
free_irq() completes and dereference freed card->ports[i].dev pointers
in the port interrupt helpers.

Unregister all HDLC devices first, then release the IRQ and reset the
card, and free the net_device structures afterward. Probe error unwind
paths remain safe because card->n_ports only counts successfully
registered ports.

Found by static analysis and manual code inspection. Reproduced in an
x86_64 KASAN QEMU guest using an out-of-tree test module that binds
wanxl to a PCI device with mocked PLX and SRAM BARs and raises a
shared interrupt right before free_irq() during removal (hitting a
KASAN slab-use-after-free in wanxl_cable_intr() before this patch and
passing 10/10 iterations with 0 KASAN errors with it applied). Not
tested on physical wanXL hardware.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
diff --git a/drivers/net/wan/wanxl.c b/drivers/net/wan/wanxl.c
--- a/drivers/net/wan/wanxl.c
+++ b/drivers/net/wan/wanxl.c
@@ -488,10 +488,8 @@ static void wanxl_pci_remove_one(struct
 	struct card *card = pci_get_drvdata(pdev);
 	int i;
 
-	for (i = 0; i < card->n_ports; i++) {
+	for (i = 0; i < card->n_ports; i++)
 		unregister_hdlc_device(card->ports[i].dev);
-		free_netdev(card->ports[i].dev);
-	}
 
 	/* unregister and free all host resources */
 	if (card->irq)
@@ -500,6 +498,9 @@ static void wanxl_pci_remove_one(struct
 	if (card->plx)
 		wanxl_reset(card);
 
+	for (i = 0; i < card->n_ports; i++)
+		free_netdev(card->ports[i].dev);
+
 	for (i = 0; i < RX_QUEUE_LENGTH; i++)
 		if (card->rx_skbs[i]) {
 			dma_unmap_single(&card->pdev->dev,
