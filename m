Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254282;
	b=K8maaUonFbfggSw9zn18enWlJ9zjZzrxWwOX6TZX+8+hiBOM3sciJgL1+hHKTNf8dLrt
	 GLIOMYSsrUuTzllR18qTqNzu475BmA/1HMoWhmOb0rmPFOloBY+khx8oD2CLy/WZlbnjK
	 Zo0lsHTWpfPt+gbtcaOnKgQoN3dVb344MD4TcX3DLmfDpX4p3Qil7WZHhcOGp1Ivypcz4
	 YMe5MW9wJ4KhpL7lG9s/DlramDsnmlc25Xa4h9V/8jvHKiZNePd/hGcCOUs7b4O2Z0Sks
	 JYw0UGIjTLOMC7A+l7/ZZ998RwABG0g4GXxF68ywCkFINQdEfpYjQSSbGEO6IWuzEag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254282;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jXHgEjWymTbV4CmiYx4b8giT+QKWzNkxId7HpwM/510=;
	b=AfE2cM0T88gMHroeV/sRYd6KKmFyk74fVWFMUdP2b1/b1dlYpGYk+Mo/xJogXIH+hOfb
	 QHF44qi0OipiZN15xc42Cerub03HWbuMHyn0F5/OWZ/bg5eaARRG/Lv6VmWwh75pi0U23
	 dlHt2wJYAP90qwFnbLdtkwemg9Zj2TUCgpEW2CtDwUYGAFe6CqDCIldkXFdN9xLKK3S+j
	 DW5m9YH1mT9bjhDF+8IoMrffeGcG9X9aXvNJgKwpCu14D48N+xqckjB1TsI6DtOeQvybo
	 LgEBJCr+s8hwjC9iualFJBmKy683vCP+HRNssmUQK1/1dkmqjbYIK3qxskfi61/p62w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=kOssdeQD;
	arc=none smtp.remote-ip=115.124.28.221
Received: from out28-221.mail.aliyun.com (out28-221.mail.aliyun.com [115.124.28.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84A3F606A31D;
	Mon, 14 Dec 2026 13:17:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84A3F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=kOssdeQD
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797254274; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=jXHgEjWymTbV4CmiYx4b8giT+QKWzNkxId7HpwM/510=;
	b=kOssdeQDCefnE2WJW3841uVwq16xMfy7ZKn+yE3KfgS1dm8Fsa7pWifAixy6JzvjO0B3pLR/kv+R2Z0J7FcQwRxbvqL/lmjF63Z7lmOjHbrEC0IcvwDJFmmo3CYjk2sgpKrQRc9Kan20UumxYJK3pfyvHj380wDxRIIY57ZmrrU=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.04822898|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00387515-0.000198205-0.995927;FP=12415970336949492293|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045038069;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kNfrtDg_1797254271;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kNfrtDg_1797254271 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 21:17:54 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: miquel.raynal@bootlin.com
Cc: richard@nod.at,
	vigneshr@ti.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] mtd: rawnand: diskonchip: size inftl parts[] for the worst-case partition count
Date: Mon, 14 Dec 2026 21:17:45 +0800
Message-ID: <20261214131746.53932-2-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214131746.53932-1-fangxy@xiaopeng.com>
References: <20261214131746.53932-1-fangxy@xiaopeng.com>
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

inftl_scan_bbt() declares struct mtd_partition parts[5] on its stack
and passes it to inftl_partscan().  The callee writes parts[numparts]
from three sites: an IPL entry when show_firmware_partition is set,
up to four BDK/BDTL entries from the i < 4 loop, and one Remainder
entry after the loop -- a worst case of 6.  The tail entry writes
past the caller's array.

Enlarge parts[] to 6.  The overflow is reachable only when
show_firmware_partition != 0, so the default path is unchanged;
memset(parts, 0, sizeof(parts)) at the call site scales with the
array automatically.

Fixes: 1a78ff6b4114 ("[MTD] Fixups for the DiskOnChip 2001 Millennium driver")
Cc: stable@vger.kernel.org
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
---
Base: mainline v7.4-rc5; inftl_partscan() unchanged since
1a78ff6b4114 added show_firmware_partition.

Boundary: one IPL entry (only at i == 0) + up to four BDK/BDTL
writes from the i < 4 loop + one Remainder = 6.  New size matches
the maximum.

Testing: compile-tested against v7.4-rc5 with MTD_DOC2001.  No
DiskOnChip Millennium board for a runtime reproducer.
---
 drivers/mtd/nand/raw/diskonchip.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/nand/raw/diskonchip.c b/drivers/mtd/nand/raw/diskonchip.c
index 540b6baf8..361e12627 100644
--- a/drivers/mtd/nand/raw/diskonchip.c
+++ b/drivers/mtd/nand/raw/diskonchip.c
@@ -1167,7 +1167,7 @@ static int __init inftl_scan_bbt(struct mtd_info *mtd)
 	int ret, numparts;
 	struct nand_chip *this = mtd_to_nand(mtd);
 	struct doc_priv *doc = nand_get_controller_data(this);
-	struct mtd_partition parts[5];
+	struct mtd_partition parts[6];
 
 	if (nanddev_ntargets(&this->base) > doc->chips_per_floor) {
 		pr_err("Multi-floor INFTL devices not yet supported.\n");
-- 
2.50.1 (Apple Git-155)

