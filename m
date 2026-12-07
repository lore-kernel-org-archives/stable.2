Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653996;
	b=x6eC6BDRJL+ruDRfzdjOeHNX4WaTY5ZL/N2CWl1vPRofDBl0dgr8d88lEyy8gDksHPkI
	 jrHP5ogXhxWLBuLuPMFhf+T957+GTMRzCTP0+5am0740puP5Z/9BMvIXapSYPRwgKewmp
	 Vpr/CuJtw9NBVpimVgkk7EDj//VFUZjPj0x9D9rAH9iSv+lwS2GPx2akQVdfh8qr4ij0l
	 0zXP5UtH/q7kRtOE3yBSrDD5Pd6BIODL0pGUrBeeCdqGAl4Am1rU6uJp/Rs5w0PNbganH
	 RIb1HKN6Qp0Aah+V8PeJxKXYaZ6uVxJPwGIuXTK8+sG1eNx5B9BA4pWnqRGAQ43o6ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653996;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=d2eIsG7sh4YGNhtGOYe4B6ur7/VtGgLmKzuJCNXRIhI=;
	b=iPOEgqvE+o2Mc/QMZmXdwqllrOKBgZn5SYlquxo3wzUyU/5TCRbtQ73M/usGqYwBkwIj
	 QoAKul1w4Q8YE2+OBFEXppUQ4WYpESAvplX4fatDAvBIy2I6X06iupsqaVTAd+80cZkhg
	 RGL81rjkd2WrHYgzVjrV/CaBzuk4fT24gQJtikRRHGh0g0vc6Cbt9DBOT311M1VIqxkDa
	 5bBTlX6X06jHesZe5aJkX+pqNgWnjEP8mtDB/YniN9HsTGgne+uvtsmCo3wpAjR8ViNXN
	 hr+TCS4z64RpmZ/XEoyFDx+zfO2xIxn4eADWLkZ/uJl7pY5uS+44GqNLwBYULBYtp8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=xUaWHoqN;
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6541D606A321;
	Mon,  7 Dec 2026 14:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6541D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=xUaWHoqN
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jjl2F1k4Bz8XrrX;
	Mon, 07 Dec 2026 22:33:09 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796653989;
	bh=+C91DEm3GsAkLPVCnVpNoVESnG0+QKi96QVQMgBlP+k=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=xUaWHoqNsoP4fe2lQJ5ApGFktN+gO3q4ZVyyuBziZY0QSqD9r48qfMVvEftblLH+a
	 0C6Nuf7sQ+LBySGV3pTSOSDb8CoCcTFh11GegBMv2YBw/+woX7EmZz0Y45ZIuMBb8u
	 q7+Gt4QnAHjOtOlE74JAsGtlsPGPOq9VkX2/seKbNhZjggc+JAGkcXTQ2MtosOwyUR
	 XpUfERqDSALW/WkfxKCPkbNbg9rktcAA1rHffAWe4SmzvzNXxV+ZLl2v0zVHjpFbXN
	 LEHZdiMhRzwGBhUDZdfPOal9Pw3dxT+2IGs0Ek0OuG2Ij9BVsZ/S0Ey1H0QMnZTVVp
	 ZlmuHazTZgqNQ==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl2.zte.com.cn with SMTP id 6B7EX27V097348;
	Mon, 7 Dec 2026 22:33:02 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp05[null])
	by mapi (Zmail) with MAPI id mid32;
	Mon, 7 Dec 2026 22:33:05 +0800 (CST)
X-Zmail-TransId: 2afc6b16c3a1ee5-0a3e6
X-Mailer: Zmail v1.0
Message-ID: <20261207223305818OU11h_NnBuRSj4B99kmkh@zte.com.cn>
In-Reply-To: <20261207223258926oB4WQHOpqHfx3OoF5FHCW@zte.com.cn>
References: 20261207223258926oB4WQHOpqHfx3OoF5FHCW@zte.com.cn
Date: Mon, 7 Dec 2026 22:33:05 +0800 (CST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <miquel.raynal@bootlin.com>, <richard@nod.at>, <vigneshr@ti.com>,
        <linux-mtd@lists.infradead.org>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>,
        <linusw@kernel.org>, <pengpeng@iscas.ac.cn>, <fthain@linux-m68k.org>
Subject: =?UTF-8?B?W1BBVENIIDMvNF0gbXRkOiBhZnM6IGRvbid0IGNvdW50IGhpZGRlbiBTSUIgZW50cmllcyBhcyBwYXJ0aXRpb25z?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6B7EX27V097348
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Mon, 07 Dec 2026 22:33:09 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B16C3A5.000/4jjl2F1k4Bz8XrrX

From: Shao Mingyin <shao.mingyin@zte.com.cn>

afs_parse_v1_partition() returns 0 without filling the partition for
footers it hides on purpose: the System Information Block (type 2) and
images whose information block or data pointer lies outside the erase
block.  The caller still advances the partition index for every block
that carries a v1 footer, so such an entry stays in the returned array
with a NULL name.

allocate_partition() then calls kstrdup() with that NULL name, gets NULL
back and aborts the whole registration with -ENOMEM, leaving the device
without any partition.  Only advance the index when the parser filled in
a name, and handle a v2 image without regions the same way.

Fixes: ff827b4e8d36 ("mtd: afs: factor footer parsing into the v1 part parsing")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Tested on 7.4.0-rc5-next-20261130 (QEMU/TCG guest) with a RAM-backed MTD
device holding a v1 SIB footer in block 0 and a normal image in block 1:

  unpatched                            patched
  no partition registered              "test" partition registered
  (allocation aborted, -ENOMEM)        at 0x10000

The SIB entry was counted as a partition although the parser leaves it
unnamed; the index now advances only for entries that got a name.

 drivers/mtd/parsers/afs.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/parsers/afs.c b/drivers/mtd/parsers/afs.c
index 7ab3d50f565e..38c39375e6b2 100644
--- a/drivers/mtd/parsers/afs.c
+++ b/drivers/mtd/parsers/afs.c
@@ -363,16 +363,23 @@ static int parse_afs_partitions(struct mtd_info *mtd,
 			ret = afs_parse_v1_partition(mtd, off, &parts[i]);
 			if (ret)
 				goto out_free_parts;
-			i++;
+			if (parts[i].name)
+				i++;
 		}
 		if (afs_is_v2(mtd, off)) {
 			ret = afs_parse_v2_partition(mtd, off, &parts[i]);
 			if (ret)
 				goto out_free_parts;
-			i++;
+			if (parts[i].name)
+				i++;
 		}
 	}
 
+	if (!i) {
+		kfree(parts);
+		return 0;
+	}
+
 	*pparts = parts;
 	return i;
 
-- 
2.34.1
