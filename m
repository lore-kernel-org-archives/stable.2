Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931118;
	b=pxw5wGYOkSHXaVUCzYZi6NQQW400czOu93awsj1CPYIlNzAUWH5/mUh6ROREYeaz2WLg
	 u6ECatgsInAIVYq2yo6SINmp1lLy99vTcLtNapw/TF7l9TdHPk9sRDGfSS5tVLgdf8XTR
	 aUhqb7CmspodqxvlPcjwjxQTVd9+C0CVjWoIAAEpQKClEFKEuwxWVvyB0eWJdhnaHoASq
	 5ETjZyxCeheq5GQwGVh10zY23RZ2QpVU4WSECsEdc5wk23Nh79tpKuRVhclULxxaplCJ6
	 k+tJKj6/ueo/AeA0kIqIh3K06qgFmLPNB+TtSMYWeQcJY5ebrx0V2/aXLzRDIwln2NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931118;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yLmUN2LKh6Z0U21ApQI5Rq59SgYkCBkFKVcpfd37Y3g=;
	b=3RwVXYc8rCdtfEk0r0R3+jcaoXf8aSlJ7beSZJfP6pZpOe3yEweYNAhp1T5INIyyXSyV
	 /LK+jqI/edyuDkNVWDH+gaalML32v/6jPxji+SSViLcqqz/9YCjcAWQHqJeW48Gi2duna
	 d9l0CIhiQ3auLs6jLR/64UzlOJrwgH+D3a0QMD+BiBIwy1Ap1yel0MZZSvzBIoasm7Kfa
	 7HA1kq11IhfMw6Rnbw7ZAqfMllWth0CF1GO/4E3PsGji87tFSCeWu84ed/UKsXOiTERIG
	 pXpdRWMC87y4hp3as6N/yFM520XRPmEMzx58FA4ExybN864i4G4pTVTBbxdWekdNs4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=hKtIdaKb;
	arc=none smtp.remote-ip=115.124.28.197
Received: from out28-197.mail.aliyun.com (out28-197.mail.aliyun.com [115.124.28.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 166F9606A31A;
	Tue, 22 Dec 2026 09:18:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 166F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=hKtIdaKb
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797931108; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=yLmUN2LKh6Z0U21ApQI5Rq59SgYkCBkFKVcpfd37Y3g=;
	b=hKtIdaKbvtAWLdPw8QJ0cRFgWfskdZGSC8jFzac0ynefmbMSyRgTlJo4cuAdleCZiKzuYJIo2XHc1JqICLJMKY22BzNDjLx94NDZEZIb7/6xCRyZkfWY+So8e6hp7jUN6W4VDj2VkYmwrDJvRJb868ie3nSqmO5pk1hsMtyH4eM=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07485886|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0040952-0.000830322-0.995075;FP=17255218742771724145|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032056217;MF=liuwb@xiaopeng.com;NM=1;PH=DS;RN=12;RT=12;SR=0;TI=SMTPD_---.kTVWbHK_1797931106;
Received: from localhost(mailfrom:liuwb@xiaopeng.com fp:SMTPD_---.kTVWbHK_1797931106 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 17:18:27 +0800
From: Liu Weibin <liuwb@xiaopeng.com>
To: Sudarsana Kalluru <skalluru@marvell.com>,
	Manish Chopra <manishc@marvell.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Yaniv Rosner <yanivr@broadcom.com>,
	Vladislav Zolotarov <vladz@broadcom.com>,
	Eilon Greenstein <eilong@broadcom.com>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] net: bnx2x: split SFP eeprom reads at 16-byte block boundaries
Date: Tue, 22 Dec 2026 17:18:26 +0800
Message-ID: <20261222091826.1279787-1-liuwb@xiaopeng.com>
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

bnx2x_warpcore_read_sfp_module_eeprom() fetches a 4-byte aligned block
into local u32 data_array[4] (16 bytes) and copies from it starting at
the block offset.

The length check only validates byte_cnt, so a read of up to
SFP_EEPROM_PAGE_SIZE bytes at an unaligned address can copy up to 3
bytes past the end of data_array.

Through the ethtool module EEPROM read, these stack bytes are returned
to userspace.

Limit each transfer in bnx2x_read_sfp_module_eeprom() to the bytes
remaining in the current 4-byte-aligned 16-byte block, and keep the
length check in the lower-level helper as a guard.

No hardware testing was possible; verified with a userspace replica of
the affected code path in QEMU.

Fixes: 3c9ada227c56c ("bnx2x: Add Warpcore support for 578xx")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Weibin <liuwb@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c b/drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c
index 84d002b31920..4dd17582abfd 100644
--- a/drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c
+++ b/drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c
@@ -7950,7 +7950,7 @@ static int bnx2x_warpcore_read_sfp_module_eeprom(struct bnx2x_phy *phy,
 	u16 addr32;
 	struct bnx2x *bp = params->bp;
 
-	if (byte_cnt > SFP_EEPROM_PAGE_SIZE) {
+	if (byte_cnt > SFP_EEPROM_PAGE_SIZE - (addr & 0x3)) {
 		DP(NETIF_MSG_LINK,
 		   "Reading from eeprom is limited to 16 bytes\n");
 		return -EINVAL;
@@ -8105,8 +8105,8 @@ int bnx2x_read_sfp_module_eeprom(struct bnx2x_phy *phy,
 	}
 
 	while (!rc && (byte_cnt > 0)) {
-		xfer_size = (byte_cnt > SFP_EEPROM_PAGE_SIZE) ?
-			SFP_EEPROM_PAGE_SIZE : byte_cnt;
+		xfer_size = min_t(u16, byte_cnt,
+				  SFP_EEPROM_PAGE_SIZE - (addr & 0x3));
 		rc = read_func(phy, params, dev_addr, addr, xfer_size,
 			       user_data, 0);
 		byte_cnt -= xfer_size;
-- 
2.50.1

