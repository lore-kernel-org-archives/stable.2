Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848763;
	b=AAplNpIREKWxu2YBkZiN9thnIzTYaUdOo/1PZzFDrFnAuMoTZrgstklvfFs4HAKhAQR+
	 qUG8xBLS5zy9EQhLkm5Ql/x2ct0HXVJjugr70dre0L7FCaiuTj/7xPSuoAGyPZN75pN5s
	 TVIFfCXASjPr3e4bQ6+jdnVOf5LzSqpXwPbRxsrJxq5DEyk73oVQOAK6P9dtexwWYtWbb
	 qy0KFTqKluBBouaRmdOfE6gAcLQFHBtRWd5Y/HDESUAmgcRlBFh9miAEqBh42Ruye4WVb
	 pL2v2HBQWIe6f/KLbP/eR2RIE6ZM8HUVcya2KTShY7VEZxEry4G7/EpNWhHs4gM4B/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=JQQTW9LUi3W/A38GenLhjrk4pcgoQNlJiVvU1Dkkmz0=;
	b=h4YchWB26hEihEajqgvDsT/1HGjjWu4InlagAX2YXyJcDCK7UL/urg5h2sqsel1chUfw
	 RP7AWds/FvewW9T9WcHLrT0zIeGC7yWnWJmU9IU0350uBAZ+5w72hwJI4XFrWZNusZ2LO
	 Ym5zrWZepJnFBQ0g+/tv/KRB771BWMnSO1oIpfodPLlF6rGno6IaEm2v6d3edBpoDqK8H
	 bL+qnD3qn7nC8rnx+J3Ahxy0DVkvxnAmNoNGCij+QV+ThYRx79WUk/qtvZGPHfAvaxqgR
	 9/B9hEfpxS0AmQ0n6VzMX4to6EV3oDaeyo6OhcVa6stEhhlT92GMgLwTypWLB+XKyDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K2QEhWNk;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AAFE606A689
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 20:39:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AAFE606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K2QEhWNk
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-862b090e41eso779095a34.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 12:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796848759; x=1797453559; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JQQTW9LUi3W/A38GenLhjrk4pcgoQNlJiVvU1Dkkmz0=;
        b=K2QEhWNk3ejR37h1Bu0HvFbScc5ygSjXP+Ypv2LCRRFWEvxDMd5IOsX10W6oxD8J2B
         5pB8lbpDZjr+0FM+KEt19bKowhOVg5O5ynXksWhmd6JGDNYeYRhg9FE6A+JLQMlhDrwh
         WopyLhVu6cE76LA2uT1M+WlZTXgUsP+NbkyW8Ewm1a7HJS34kysR5cSw9YNjet3sWQyA
         k6ihRSStQ9qFulC1sC6bml1YmjkSw+h9PUIZ22fRgSVE9+6tfC0LdkZK2MlFg/RENth1
         KVZfRNlfCDGKsqy481APU3YbmIi1g6lXx7QV3F0rzj8qO8ogrJU43wrqStcvbXV/rNBn
         Jbtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848759; x=1797453559;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JQQTW9LUi3W/A38GenLhjrk4pcgoQNlJiVvU1Dkkmz0=;
        b=zI21xIEkHlRsX8QqUyZITfbNXY6/A2ssmLzzsM090ujDqUZLMcd77ZHOR9h1VLh7vk
         YfCs2FwC2SVSHt8t7/29vCCaFYVGyACvLa4/UeiuOn9Git9NXtVYlSXSWPLLV881bsYM
         A5AGSDCr+K51NJ3cwsi6sM3KS2IO34FU0qt3Mnsf6RgdZk27453RfxaO5MVtr26SQbX5
         P2k8znGuNv4xumFgx9KFNb+7YbUJMKwcsdjozxXBI3AauUZslNA+5k49lCsmt26Aw973
         rfZTqKYkUyZdBGE94cnsuoxObj7p+ZTX8khbhyb/DAufvQ0I4CizJCgd+A8D36BheVF9
         4AyA==
X-Forwarded-Encrypted: i=1; AL+hErFntn138mKnbqo9M/aGUt2cAvYK3kbOJFQkj2akKHnFt82v4UQLJRiVDjMh6WEF/KssluYGAB8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/S808j0kfVjgRxT2f9QtJxldVfIEXekgjrjQbSfg4hFzfnCGHL
	CUCZJaVTJ6fKycoqlb6EY7V1mCpiet9xqPv25h4w9mNFID/dhD/pSRo5
X-Gm-Gg: AZFdTZcgRNQ4zvuGx4w7UflKmXm39EVsH5raM2bOFD5be6BjveyXyCKC6HNt1kA+73s
	PAlBjN0yL8kw2jE62FlGau+7kpn3tlwcoWNiCo20jc/D6qxQ/O8RvT4ZswXMPcqlptmwmMioigN
	FKp/5okMjAS9f7SvodVRkScCgMQ5BP0ia1k+mu21PN1HP6j2dhl7WXrpMrwAAUMXmlqOlUlcnUS
	jQVVYTOzVk12/63IhSK3ys0bCCKvhwXpCaT4SuHomEAS5Npu219K2KW3ZHnjfWs2xQ6KZCH399I
	Xu57c4+FORe36YuT477kpVzqvb3+z9jaMgTyuag/oMwC8XGEuMGyUIwyW0AqLTiRFMWs3C94UuP
	rzCRQYBTJkQfDOeAZiR80JEu5qFLlKf4mg+RS5+1WUOpxfP64kn8ao+AXx2NevMdwIKj6r8mnt0
	gp5njPrzMfvmLL84p78Tb0NoLYFfcmxkN7UhnLjBVZdveb//JznOkFBI+Av2/RGuyRbCf6hsmb2
	taMX0j82dVa31rjwMM+Z2AlqOIB0+GE9iZ0ntkzKf8mWUpeBR1Ma79H4zueQ0H4HqXmz0y+HXWC
	L1RLWpvISeCQ/2F15PTFJgzmeYCQjqSbxgBSsZJvWAWggJo3injbjVsATWoq394Uqj6IZ3iGcW6
	s6xUaD/NbUIY8n1L/uFtetcWRXQD2HW0aK6D1hm6sOf0XKDMv/RsMKteMgp0NioYW71+oz2fW/U
	2SeYmOYyte4m6jHIfEJM70rkLIR07OnlJ4A8F4y+Bdppzouk6c6ci3xQ==
X-Received: by 2002:a05:6830:264b:b0:82a:bf47:a080 with SMTP id 46e09a7af769-8643c526437mr2987037a34.27.1796848759050;
        Wed, 09 Dec 2026 12:39:19 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d98851csm3543259a34.23.2026.12.09.12.39.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:39:18 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 13:39:05 -0700
Subject: [PATCH] mtd: rawnand: match the full ID of the Toshiba TC58NVG1S3H
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-submit-toshiba-tc58nvg1s3h-id-v1-v1-1-c783ab628c0d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNQQrCMBCF4auUWTvQxFRSryIu0nRsRjCVTAxC6
 d0ddfnB438bCBUmgXO3QaHGwmtWmEMHMYW8EPKsBtvbk7H9iPKaHlyxrpJ4Cljj4HNbjByTLrE
 ZNHN0zoXRD96CZp6Fbvz+XVyuf2vjTrF+u7DvH80pUImEAAAA
X-Change-ID: 20261209-submit-toshiba-tc58nvg1s3h-id-v1-1dc444a98582
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Older Toshiba 2 Gbit SLC NAND chips return the same first five ID bytes
as the TC58NVG1S3H, and are therefore identified as one. The 43 nm chip
on the Seagate GoFlex Home, which returns 98 da 90 15 76 14 03 00, is
then set up with a 128-byte OOB and an 8-bit ECC requirement instead of
the 64-byte OOB and 1-bit requirement the Toshiba extended-ID decoder
derives for it. Data written with the previous layout can then fail to
read back.

These five bytes describe the density and organization of the chip,
which are the same across generations; the process node is only
encoded in the sixth byte. Match all eight bytes the TC58NVG1S3H
returns, as most other Toshiba entries do, so that other chips are
decoded as before.

Fixes: 0ee27d8e4c99 ("mtd: rawnand: add Toshiba TC58NVG1S3H")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/nand_ids.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/nand/raw/nand_ids.c b/drivers/mtd/nand/raw/nand_ids.c
index 9b2dd246398f..ca1162ea761b 100644
--- a/drivers/mtd/nand/raw/nand_ids.c
+++ b/drivers/mtd/nand/raw/nand_ids.c
@@ -30,8 +30,8 @@ struct nand_flash_dev nand_flash_ids[] = {
 		{ .id = {0x98, 0xd1, 0x90, 0x15, 0x76, 0x14, 0x01, 0x00} },
 		  SZ_2K, SZ_128, SZ_128K, 0, 8, 64, NAND_ECC_INFO(1, SZ_512), },
 	{"TC58NVG1S3H 2G 3.3V 8-bit",
-		{ .id = {0x98, 0xda, 0x90, 0x15, 0x76} },
-		  SZ_2K, SZ_256, SZ_128K, 0, 5, 128, NAND_ECC_INFO(8, SZ_512) },
+		{ .id = {0x98, 0xda, 0x90, 0x15, 0x76, 0x16, 0x08, 0x00} },
+		  SZ_2K, SZ_256, SZ_128K, 0, 8, 128, NAND_ECC_INFO(8, SZ_512) },
 	{"TC58NVG2S0F 4G 3.3V 8-bit",
 		{ .id = {0x98, 0xdc, 0x90, 0x26, 0x76, 0x15, 0x01, 0x08} },
 		  SZ_4K, SZ_512, SZ_256K, 0, 8, 224, NAND_ECC_INFO(4, SZ_512) },

---
base-commit: 91d67e9cb907c85ad19e23bbb5657f467833c532
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git nand/next
change-id: 20261209-submit-toshiba-tc58nvg1s3h-id-v1-1dc444a98582

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

