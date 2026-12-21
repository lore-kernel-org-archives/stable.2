Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797820872;
	b=G0K5EQLCccSKi4g5kNU2hDZixJ0m1NT8QvYfVJLEkya+vjOpFIlfRr1qCFlqkOW1xGjN
	 DcpyxBxrIM6xqxDzdQ2fhTXfwgaKQzuJm7+QD1vOqOxa5uVm+wPw2GOYT4uGjmNJtAxfp
	 shfo8WoJTOFax/C40Yn9mqv+Hsot+QxrR4iTcqMhuZcamtRpof5wiDFOlmiybNL/creKV
	 MKPPtm2ZYLdZr6DHKfMWlNaGJwdWMVFtZQZg15kynQCMVMISpomsqpBbg5XbnKjSE8UyM
	 2nM3B9n6lWzKBNPgmOwYqiQb7YU2rPrAtBNFd7d32gLbeTaL9zh2dkkXvz0sZT79AWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797820872;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iI3XcW2mZAZ4CMrxIID6aMOT1HycrbAQ8h8prsYQMC0=;
	b=n1afdbf1+9KFCzzUMmhA4/hg3iLc+D+3w80KtZoAeXEeK1heGSKh/TA7SiLd/cDALvqE
	 ocl2JktOS8KkQ53rJSoWJsNyzNvUhQwVOMg6x0qaXuvAkhB24beYnPk4UzvfUZAY4Muqc
	 hckxQbOChSb9gDl4j1yIjtkfqbXzVdb/NShdMy5TCzL0hCoESJ1wqNYQ8jFhULMZ4T7sr
	 IzpEnjDYunjTMtVmGYxEO2mMiWeZUrbk9NgzD0KwWmkIEGIsK6MBKRORVX8U5nOVzn/bn
	 knjTPtQPlEMDSPmTGSVZg1P5jX0C5DyqKKVnf7nOLSmPY+/MMYQe/9K2qhtNoEfOpqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84312606A332;
	Mon, 21 Dec 2026 02:41:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84312606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: f771f8c0fce711f19a56ed5b684f684d-20261221
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:33e6840f-4e62-49b4-9a2f-892a36bed61d,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:7db8b62,CLOUDID:24275325a38745bd5c2701fce5d0ba7e,BulkI
	D:nil,BulkQuantity:0,SF:102|850|865|898|915,TC:nil,Content:0|15|50|99,EDM:
	-3,IP:nil,URL:99|1,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA
	:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: f771f8c0fce711f19a56ed5b684f684d-20261221
X-User: lilinmao@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <lilinmao@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1410772612; Mon, 21 Dec 2026 10:41:04 +0800
From: Linmao Li <lilinmao@kylinos.cn>
To: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: hayeswang@realtek.com,
	nic_swsd@realtek.com,
	hsu.chih.kai@realtek.com,
	mail@birger-koblitz.de,
	vladimir@vtimofeenko.com,
	sashal@kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org,
	linux-usb@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Linmao Li <lilinmao@kylinos.cn>
Subject: [PATCH net] Revert "r8152: Use BMSR to detect the link state"
Date: Mon, 21 Dec 2026 10:40:59 +0800
Message-Id: <20261221024059.3427569-1-lilinmao@kylinos.cn>
X-Mailer: git-send-email 2.25.1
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

This reverts commit 85b4bc79dde77aadda0929a22f3532b208a3e1f8.

With that commit, the carrier of an RTL8156B never comes up: the link
partner sees the link, but the interface stays NO-CARRIER. The commit
turns the carrier on only when BMSR_LSTATUS is set, and PLA_PHYSTATUS
only triggers a recheck, so the carrier stays off if BMSR keeps
reporting link down. The reporter confirmed that reverting the commit
on top of 6.18.68 restores the link.

This brings back the unknown speed that the first query after link up
can report, which is less severe than losing the link.

Fixes: 85b4bc79dde7 ("r8152: Use BMSR to detect the link state")
Cc: stable@vger.kernel.org
Reported-by: Vladimir Timofeenko <vladimir@vtimofeenko.com>
Closes: https://lore.kernel.org/netdev/7069e172-9bbb-4043-9474-fabb27681101@vtimofeenko.com/
Signed-off-by: Linmao Li <lilinmao@kylinos.cn>
---
 drivers/net/usb/r8152.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
index d3bb7ee9c9bf..2077ddfa5eb0 100644
--- a/drivers/net/usb/r8152.c
+++ b/drivers/net/usb/r8152.c
@@ -6958,8 +6958,11 @@ static void set_carrier(struct r8152 *tp)
 {
 	struct net_device *netdev = tp->netdev;
 	struct napi_struct *napi = &tp->napi;
+	u16 speed;
+
+	speed = rtl8152_get_speed(tp);
 
-	if (r8152_mdio_read(tp, MII_BMSR) & BMSR_LSTATUS) {
+	if (speed & LINK_STATUS) {
 		if (!netif_carrier_ok(netdev)) {
 			tp->rtl_ops.enable(tp);
 			netif_stop_queue(netdev);
@@ -6985,11 +6988,6 @@ static void set_carrier(struct r8152 *tp)
 			tasklet_enable(&tp->tx_tl);
 			netif_info(tp, link, netdev, "carrier off\n");
 		}
-
-		if (rtl8152_get_speed(tp) & LINK_STATUS) {
-			set_bit(RTL8152_LINK_CHG, &tp->flags);
-			schedule_delayed_work(&tp->schedule, 0);
-		}
 	}
 }
 
-- 
2.25.1

