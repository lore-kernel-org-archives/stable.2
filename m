Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=183.62.165.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654010;
	b=NkINfS4STDtmEUUlfB7U1YTsV/Vvj4uKlUCuBCxKwvvTEJtJcTiXaCoEddtcREFAlDco
	 JoHdyuRId1dnkFq0D+Uqz5Nvpn4ZwinCq3W6k/88osJBK8Advgkxtg7mfJYAdpiXct0pA
	 f5W1tuBGQt7iMgtaikS3ZWYiGAA0NJ+Rb2kDnk36z6tL7Fz/2aHz9qqXlipSpmPqRH63j
	 e4d4cA2IDyv6qySShNKE5Sc67jD9EpyROvD9tWXW1kEbHhHnY94bySFt2dqwY8IHtQeQu
	 09K9Iyuc8466a+3jln3Bos+P0EehvhnwY8J5XbjnNL2II5iL92uNVfmEGHCfYZ+iI+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654010;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=zsYvT0pRi3WDnfQu8DoXQLMVzQyaoj7iB65FoNIMYFg=;
	b=sC3r9JUyLLRuPqICY3FHCwC4s4qdVO4+40ZxjHeErRUARjeen20yNPwi/3gzDrcFhJB7
	 dj5hmzPsXbqQb4yJGIeA1zA78/NYGVFA/cFooL0svX7AEsf/Hv/hxhUluyB4Q9NpgopgI
	 wftvTqXdFakYEMmKW1ct5PSjTuhBdponVpf28fC24BUav0TJyY5ESjsOmCX/t/7gMu8gY
	 dZf2rRCxuHI/T9LhVAzQjlkDMVPEuxBbtV/X3GU0dR7kiwsYOq2Wo3FBhSXt7rSy6tI8H
	 hQo84B0N7udIbWqyXdNeP2u9rapNqkEYL9Ub4/nliKMumzmxIw0gQ19Jqra88rKrVyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=yPa0qHfv;
	arc=none smtp.remote-ip=183.62.165.209
Received: from mxct.zte.com.cn (mxct.zte.com.cn [183.62.165.209])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF259606A33A;
	Mon,  7 Dec 2026 14:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF259606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=yPa0qHfv
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jjl2G28Pzz4xVHY;
	Mon, 07 Dec 2026 22:33:10 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796653990;
	bh=Y9vLDAowPo/SNynjUJKMUODqGzgUVyN98NoYYMigCbI=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=yPa0qHfv5ahXmij2P7eboT8eEt/kHZK8ZMLRPuZJrJgR9AZiB4yOoV+/JvyZicrd3
	 D1R2wDpDg6lUM4ekLYjo/7TeHPB52hJqMUht4bGGjJAVQzWs2a/NgIEpCoyi9hUjPL
	 si9wo4tJEgquAgAZyB4kYRSI6/USMcFr5MSw8ta3qjdd7p3r6O4VshVr0yoDFrk1cx
	 KUFOarN+DxID8Nrpwd5O1JxwBcwElg0YOW70F9q87zfmQiOcXwn5er5HwZkiO4xe3T
	 H+osaM/ZlHifmqAcBmaVtCZc16uUYJRCd+ghLLbz3bNT72SYeJec/JGMGVM769wmf3
	 sOzUNzJtGowMg==
Received: from xaxapp02.zte.com.cn ([10.88.97.241])
	by mse-fl2.zte.com.cn with SMTP id 6B7EX6rN097364;
	Mon, 7 Dec 2026 22:33:06 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Mon, 7 Dec 2026 22:33:08 +0800 (CST)
X-Zmail-TransId: 2af96b16c3a4bd1-0b0d1
X-Mailer: Zmail v1.0
Message-ID: <20261207223308118bRGC9GnlHONX7K5EDzR--@zte.com.cn>
In-Reply-To: <20261207223258926oB4WQHOpqHfx3OoF5FHCW@zte.com.cn>
References: 20261207223258926oB4WQHOpqHfx3OoF5FHCW@zte.com.cn
Date: Mon, 7 Dec 2026 22:33:08 +0800 (CST)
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
Subject: =?UTF-8?B?W1BBVENIIDQvNF0gbXRkOiBwYXJzZXJzOiByZWRib290OiBhdm9pZCBOVUxMIGRlcmVmZXJlbmNlIGZvciBhbiBlbXB0eSBGSVMgdGFibGU=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6B7EX6rN097364
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Mon, 07 Dec 2026 22:33:10 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B16C3A6.000/4jjl2G28Pzz4xVHY

From: Shao Mingyin <shao.mingyin@zte.com.cn>

When CONFIG_MTD_REDBOOT_PARTS_UNALLOCATED is enabled,
parse_redboot_partitions() dereferences the head of the parsed image list
to add the leading unallocated partition.  The list is empty when the FIS
directory entry is present but the first slot of the table is the
0xff,0xff end-of-table marker, so fl is NULL and the dereference faults
during boot.

Report no partitions for an empty table instead of dereferencing the
list.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Tested on 7.4.0-rc5-next-20261130 (QEMU/TCG guest) with a RAM-backed MTD
device whose FIS directory entry is followed by an end-of-table marker:

  unpatched                            patched
  general protection fault in          no partition registered
  parse_redboot_partitions()           (empty table)

With CONFIG_MTD_REDBOOT_PARTS_UNALLOCATED the parser dereferenced the
empty image list; it now reports an empty table.

 drivers/mtd/parsers/redboot.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/mtd/parsers/redboot.c b/drivers/mtd/parsers/redboot.c
index 120b2eab21fc..f966fd1b65f5 100644
--- a/drivers/mtd/parsers/redboot.c
+++ b/drivers/mtd/parsers/redboot.c
@@ -233,6 +233,16 @@ static int parse_redboot_partitions(struct mtd_info *master,
 
 		nrparts++;
 	}
+
+	/*
+	 * An empty FIS table (the directory entry is present but the first
+	 * slot is the end-of-table marker) has no image to report.
+	 */
+	if (!nrparts) {
+		ret = 0;
+		goto out;
+	}
+
 #ifdef CONFIG_MTD_REDBOOT_PARTS_UNALLOCATED
 	if (fl->img->flash_base) {
 		nrparts++;
-- 
2.34.1
