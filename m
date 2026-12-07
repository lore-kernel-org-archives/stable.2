Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653989;
	b=Q9D81ZDQhLeayPBDGwvw4gni+5vlr00hTFakR9ushy8vsRE4y5r8SWvTrKV9HX/qPOBV
	 I/SqZ+NA4Gms2hT22aj7eGTbFAaL26rTbvsNQNnJSOmFYTryjp3+SezopxnNHpm976Mhm
	 0bVf9yf0xAc3s3KD0SEnBJI7CiOThYr7CgCL6GGz23qdJheVXZEqY7YxyGzJEzKEFPH7I
	 ZGUVH2PkIDKOpoZufGsGA3TG0mok74b9rSjHdIcJ0cL47tVrcy1JUFp7OZ1h72806epIc
	 zBIx+ddnPbelzk01v0XvM9H2vKHUfSXqVRfAY92NPHSq4VSwBH84a7fpLXzCmdQ+ZZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653989;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=EtOywtTrE0rmQaArafvlOk1eYnDYm2yD7CzjcCzOE/A=;
	b=loQfZEmCe4IF3b/SpNho6V4GiNrGX4nEgWcNDFbK0Xc+HIngq2/njAyamZy/uOm7PWcf
	 AKB4DKYL/rN4Lcv/4G1QE0g3uLEHqPLSSTl4aIu8QEbo4UAndMPRhzMJsNwUZWM7qP3DL
	 lNLdFQ6xTHWCzdzbAiDXi0NajS4cs4+Jh5ak9OuLOOQP9+w5NY47amgBd3vcDvRd32ieM
	 Sh/8iXxyzOHQ8ZbHq45byDH5vRLfUMrVkUkr1oB6jJb3l4KrJQXExFQvSx9AeWjsleb3P
	 /5PlPYTNrJ7LkvWXnALUZAIfvnucvy9gDBCmcgBk+U6CvCStYIpxVPZiEqA9QPil6yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b="slsGI/jj";
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D35F6606A322;
	Mon,  7 Dec 2026 14:33:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D35F6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=slsGI/jj
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jjl2B2rFqz4yjjD;
	Mon, 07 Dec 2026 22:33:06 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796653986;
	bh=ktpL9ad898VtywxXnOAxN0zjiNXipz3P989MyltitJo=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=slsGI/jjlP/8N52gsPnMRvnfytSxI2HK/GwSlkfe9TJDDZL+Vjoi5/hIPYNBa8cbJ
	 Ph4azIJTNPBiLTHWYYhYWx2BFRW9ZgG1tpCitYV7Fq2DK1CljY58+0fWQsfDCjB3Q2
	 nfDwnunojzBdfo6T+ygWSfX3uSy4pPaevAPgAs5fKk5fbAKz9kwaFK/ThB1lLCxhGA
	 hmQQTSiNqoFdO6UkQdtCd3DKbmKnxfnbQt3YgpDdXuKrWo9zDsk1kSO7OeeGapCLwN
	 0fiW2Al7as5fWKATLoZZfbEPq3eFbvmXnllhA/0aRvRoMemE09C+jiqTCCWbCG5Jqt
	 q0y8ydobzpl3Q==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl1.zte.com.cn with SMTP id 6B7EWvFf007712;
	Mon, 7 Dec 2026 22:32:57 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Mon, 7 Dec 2026 22:33:01 +0800 (CST)
X-Zmail-TransId: 2af96b16c39d9a9-0aea9
X-Mailer: Zmail v1.0
Message-ID: <20261207223301236S7GAtHz-DibJ4XkMtX86c@zte.com.cn>
In-Reply-To: <20261207223258926oB4WQHOpqHfx3OoF5FHCW@zte.com.cn>
References: 20261207223258926oB4WQHOpqHfx3OoF5FHCW@zte.com.cn
Date: Mon, 7 Dec 2026 22:33:01 +0800 (CST)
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
Subject: =?UTF-8?B?W1BBVENIIDEvNF0gbXRkOiBzc2ZkYzogZml4IGludmVydGVkIGJhZCBibG9jayBjaGVjayB3aGVuIHByb2JpbmcgdGhlIENJUw==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6B7EWvFf007712
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Mon, 07 Dec 2026 22:33:06 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B16C3A2.000/4jjl2B2rFqz4yjjD

From: Shao Mingyin <shao.mingyin@zte.com.cn>

ssfdcr_add_mtd() looks for the CIS/IDI sector in the first good erase
block of a SmartMedia card and gives up after four bad ones.  The test is
inverted: the sector is read when mtd_block_isbad() reports the block as
bad, so on a healthy card no block is ever read, cis_sector stays -1 and
the translation layer never attaches to the device.  A card whose first
block is bad is read from the bad block instead of skipping it.

The negation was lost when the direct mtd->block_isbad() call was
replaced by the mtd_block_isbad() wrapper.

Fixes: 7086c19d0742 ("mtd: introduce mtd_block_isbad interface")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Tested on 7.4.0-rc5-next-20261130 (QEMU/TCG guest) with a RAM-backed
small-page NAND MTD device whose first erase block carries a valid CIS:

  unpatched                            patched
  no ssfdca block device               ssfdca registered

The CIS probe only reads a block when mtd_block_isbad() reports it as
bad.  With the negation restored the CIS in the first good block is read
and the card is detected.

 drivers/mtd/ssfdc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/ssfdc.c b/drivers/mtd/ssfdc.c
index 94a80f34e4a6..5fa4e93739e1 100644
--- a/drivers/mtd/ssfdc.c
+++ b/drivers/mtd/ssfdc.c
@@ -118,7 +118,7 @@ static int get_valid_cis_sector(struct mtd_info *mtd)
 	 * is not SSFDC formatted
 	 */
 	for (k = 0, offset = 0; k < 4; k++, offset += mtd->erasesize) {
-		if (mtd_block_isbad(mtd, offset)) {
+		if (!mtd_block_isbad(mtd, offset)) {
 			ret = mtd_read(mtd, offset, SECTOR_SIZE, &retlen,
 				       sect_buf);
 
-- 
2.34.1
