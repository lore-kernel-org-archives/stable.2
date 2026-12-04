Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375506;
	b=cvdaP6NmQXtlyE+N/z85B718to3x2T2C7iBTxY82XP70IB/0lAorENmdgN88YWISepH0
	 K25Hoh/U6Jiuc+NB9Yu+tWOcEmwUR6gB8TxTz2FnpqnGXzWwKnZctNEHHdP0vrvQWzjTB
	 U2obpsuULYK2TDGghWPib1O/YfYyrGGicD+DGRcsQPwbb2SYo+arJ/Sy26lu6rs2Jw23d
	 ErZEch9SJ9pu+t2yKEJ33LKrBYk9ir/Wsgp1aiPHHEySnARWHin+c7SDN/a3YZJCDAPOt
	 703G9/3Kzlcko37TNH18IQb2N9W4JL/1JyGwEiSwswSOXFJuZEyifZwAwQbrYL4qkKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375506;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=139rvD5awK24oNEMmmcWXIchAjzHDzYWT7mfaDd3zkU=;
	b=3Je8K9Gqv79QomtLxx7cj5QFJ1IpSHFbNOVRgZKeJTQdSpbx0wfWsR7vxa0AQ4dpXUmR
	 teMAmmqvhay84DyW4nTurQMmuiUqK7BBs/iYQnkctC303x7o0tZqKCHM2XKv6YoHgUL1J
	 F5GtizGDVjytbwp18XZItMGH8+vy+PiUHNhnvtu6ViSWgSlPfEOIXEZjcND/W0oLsVP4X
	 Hzq1d8KGauTQ1kLh2TAXKZnZNhAJR6lxfddunhDCY9g6iryC+FgObqr3iRp5rxCpS2ilJ
	 f11myn6l5Mv+el3Ol2/wolN/s/KoaN2nPujiB/1QJcTHe96PETye1X0IRqQepOMazVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qBDItTcy;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17052606A32D;
	Fri,  4 Dec 2026 09:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17052606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qBDItTcy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=13
	9rvD5awK24oNEMmmcWXIchAjzHDzYWT7mfaDd3zkU=; b=qBDItTcyuf3JF8vyef
	oysySS5NXCjIBLc0WBob78ZhcJ8XVk4gcv7dc46yhfVkF0W4mNOt+l2STfwP2Pnv
	DWn7YV1RCCyaZHAM49fa87GjRgtm12QJYNhiEdrBhY7o7BJxNToO698k3+rRaXTM
	RXw8NpiihGiBSS2dIQrSb2LKM=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgAHDTyXgxJrhejUJw--.16973S2;
	Fri, 04 Dec 2026 17:10:48 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: stable@vger.kernel.org,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mtd: nand: ecc: release OF node reference when platform device is not ready
Date: Fri,  4 Dec 2026 17:10:47 +0800
Message-ID: <20261204091047.1768390-1-zihengw03@163.com>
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
X-CM-TRANSID:PigvCgAHDTyXgxJrhejUJw--.16973S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF1DAw17Gw13GryxXF1xAFb_yoW8GFyrpr
	WUCa4YkryUGw4093W8urW5urW2y3ZFkrWF9as7tryF9wn3Jw15Ar1jga4jqF15AFWrJayj
	qw4Dt3WFvr18ArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jZ9N-UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RhmtmsSg5jeDwAA3W

In nand_ecc_get_on_host_hw_engine(), of_parse_phandle() acquires a
reference on the nand-ecc-engine device_node. If of_find_device_by_node()
returns NULL, the function returns ERR_PTR(-EPROBE_DEFER) without calling
of_node_put(np), leaking a device_node reference on every deferred probe.

Call of_node_put(np) right after of_find_device_by_node(np).

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 96489c1c0b53 ("mtd: nand: ecc: Add infrastructure to support hardware engines")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/mtd/nand/ecc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/nand/ecc.c b/drivers/mtd/nand/ecc.c
index 1d809cbd4..11a3c98aa 100644
--- a/drivers/mtd/nand/ecc.c
+++ b/drivers/mtd/nand/ecc.c
@@ -682,12 +682,12 @@ struct nand_ecc_engine *nand_ecc_get_on_host_hw_engine(struct nand_device *nand)
 	np = of_parse_phandle(dev->of_node, "nand-ecc-engine", 0);
 	if (np) {
 		pdev = of_find_device_by_node(np);
+		of_node_put(np);
 		if (!pdev)
 			return ERR_PTR(-EPROBE_DEFER);
 
 		engine = nand_ecc_match_on_host_hw_engine(&pdev->dev);
 		platform_device_put(pdev);
-		of_node_put(np);
 
 		if (!engine)
 			return ERR_PTR(-EPROBE_DEFER);

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

