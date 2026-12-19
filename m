Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797684168;
	b=mnnX9421KYjKJZ+GGGN/86OnGf3TCX2K0g2ndXMJg1LvbWHty7dzsgfWxfE/+L/6nZSc
	 Sfo1BApGuxdLhOs5uGGHxNPKqNwREW0q3tnyUtwF0CrSS85zAbDPtOrlP0mK82+dPVjDf
	 D3TKXl7VA9qbZhN+HHkmEwt2565iMqSCcbjqn9eI/TJ2jE08V0wKX/oDgD2+K6MCusVIf
	 OJ1E26OEfefVRQst6tEv2cfrT5tN6kyP4N/+Ya2zSe1TYu86HnIwRFaOADoPqdjaBK2xY
	 zw3/oY9N8jm97+aSPRlhYwIczFlUG8+njsBdL6tN6bCAClEUtR1MU94hfpNcnHJV87A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797684168;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s3JAG7zORC5XBYifez+Bop0ZWNHspm6JRCTw0mfSb1A=;
	b=KAvFRQHxrV4YkNRR6rbDFWiKF60l91Fs1g5A9x1YAfwTGxkAvvxVXMAIinjxbNKp8vqa
	 G6C4iZXM7OLne4D9cqXnSqWEgLPyTso97kKOvvtexQI9FnQ7y/JLloIgXr48YBiocssyU
	 rzZptFyebe5/jumkTyoWkmwbXL2ZU0G/TkUn6ZE+apOEYOwYlWTEfM+k+w82UicukMGQ3
	 eXSQoaBkzYILA6/DY9TwfSqC5O/oZgaEng6jwekAB2+fHsVtQeJW0ASiYCih0bNABiQ6F
	 Y2YVsk1G8fSqZoR06U720ZPKPEILDBlSOn00g37QjeBxOO6LksEj04Ci20scO3aCeTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=r6WytseK;
	arc=none smtp.remote-ip=115.124.28.218
Received: from out28-218.mail.aliyun.com (out28-218.mail.aliyun.com [115.124.28.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3662C606A33B;
	Sat, 19 Dec 2026 12:42:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3662C606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=r6WytseK
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797684157; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=s3JAG7zORC5XBYifez+Bop0ZWNHspm6JRCTw0mfSb1A=;
	b=r6WytseK28DMTshNaD96WyTh7Y5gCJZINXakg24M61XMSDNKjwc4U4Gmp9R0inILaFw9ef5AGJCnROMB8MugLruuydbJcggr3iI0j+kDHCvKWhPZcl8e1bK1i6Lj6ot4PD7ZrJxOs2p8yuhERiWL5B6mzURbXltmdILo2JF/ooM=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.0770316|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00109089-0.00034339-0.998566;FP=11836694751181588592|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045139068;MF=liuc63@xiaopeng.com;NM=1;PH=DS;RN=11;RT=11;SR=0;TI=SMTPD_---.kRhgHa8_1797684156;
Received: from localhost(mailfrom:liuc63@xiaopeng.com fp:SMTPD_---.kRhgHa8_1797684156 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sat, 19 Dec 2026 20:42:37 +0800
From: Liu Chao <liuc63@xiaopeng.com>
To: Michael Grzeschik <mgr@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Liu Chao <liuc63@xiaopeng.com>,
	Lin Qiaojie <linqj@xiaopeng.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: arcnet: drop RFC1201 frames shorter than the protocol header
Date: Sat, 19 Dec 2026 20:42:35 +0800
Message-ID: <20261219124235.10691-1-liuc63@xiaopeng.com>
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

rx() trusts the frame length the driver computed from the offset bytes of
the received frame for several copies.  The non-split path allocates an
skb of length + ARC_HDR_SIZE bytes and then copies a whole struct archdr
into it, so a frame shorter than the soft header union writes past the end
of that skb.  The split path subtracts RFC1201_HDR_SIZE from the length
it hands to copy_from_card() and skb_put(), which underflows for a frame
shorter than the RFC1201 header itself, and the MS-DOS ARP fixup reads a
full arphdr out of soft->payload on such a frame as well.

The length comes from the offset bytes of the frame, computed in
arcnet_rx() as 256 - offset[0] or 512 - offset[1], so an offset byte close
to 0xff yields a frame only a few bytes long.  That frame carries no
payload: drop it before the header is consumed.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/net/arcnet/rfc1201.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/arcnet/rfc1201.c b/drivers/net/arcnet/rfc1201.c
index f2ec58d06fc3..edfa066e3854 100644
--- a/drivers/net/arcnet/rfc1201.c
+++ b/drivers/net/arcnet/rfc1201.c
@@ -148,6 +148,12 @@ static void rx(struct net_device *dev, int bufnum,
 	else
 		ofs = 256 - length;
 
+	if (length < sizeof(pkt->soft)) {
+		dev->stats.rx_errors++;
+		dev->stats.rx_length_errors++;
+		return;
+	}
+
 	if (soft->split_flag == 0xFF) {		/* Exception Packet */
 		if (length >= 4 + RFC1201_HDR_SIZE) {
 			arc_printk(D_DURING, dev, "compensating for exception packet\n");
-- 
2.50.1

