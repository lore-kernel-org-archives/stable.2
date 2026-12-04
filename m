Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425334;
	b=NhnrTsO0MV0BKLBepSIUGbmLWWuIfTLoSiRUsTRWipQvGBl3Bf9yMbdsRkNLkju/POgc
	 A2DXVJiD4CzLdcjJJyM43RD/Z8WHTLG1J5PnUd3y81hkLDnM7Iwb1wv1tCRpjZByc7brp
	 IySvi/sg/k/PipAdWkeDsRk41qYuplkip7S8d3Pl5dyOvMOEdmEpcX5PjvIamZmDUc58K
	 UO38ao820VZKjs8GfFqWQVta7oNY0F3K9+kgHkiBPCFSo8Eg3yf6FVA0Hb+B0cwXg9NHf
	 gnnCfFDRFEje48CwlneptNvPR0QEvShK3Lkt7zND/cVMzBHrdt2UJTVOgLnNGXs/gdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/5qD5daxBOa62PLRs4GQTN89e2GUbOC/W7fmuSYzFdM=;
	b=3HhvM5NP6gbQoF6bkal4PAElwlDA2Wa4K6NidHEAKyLnm/MQ1gJ1VHAekHoUAmV87qZi
	 +q+pzOAtg5G0gMRc2tk/A6LZLEaoUZRFBvLi40uqm1qKwjedSGrp+fJ43kCRxsCRg1O6+
	 nrphsMcaG2DyLDiHnUWkj+FqsUOqJZVslsUTLLnISYltnpwaCYxSTc51VK9GXYtv18/uq
	 +hN6oRn6WRYLVOc1592vl8wII0wrmUo5I9WfnZBjUcI/hOZrQJUd7wuKDTIpbcYIu7Zk5
	 ebtAjGm5nsVkJEVIyp2kESZfsW+XvnA/ubZymCHYS2HnQbozEKErn1kQ4UOnR1BquHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gbjzObDD;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B943606A68D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 23:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B943606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gbjzObDD
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-86210f31496so975779a34.2
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 15:02:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796425328; x=1797030128; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/5qD5daxBOa62PLRs4GQTN89e2GUbOC/W7fmuSYzFdM=;
        b=gbjzObDDGMKx7FGGcC58iHR9783Bctz9jQg5ClaJiZKTr8iNfcJHbBPVAkB2qLdJdM
         +X7xZmTXSo0XVBJyvI8eieQFRjQLlFmRZKtCJmJ5wgAngZFFvQ/ugmjXGhZBIY01vF90
         XUhUCZ4iN667H7wFdfE+YbEhe3EUJl5mC6El2LnwXwoaX1wstGtk7KY3eYkM9FmUF2qV
         7D9cM+L9EOH/B22mfjKOipE3YaQqHOFWdEJZlLh526rdDsuY98FG8ZenzAZOf9cGdxBl
         ZZpZNko0qwq3IFePKCVtmifEphsueH/YU+cbn9pTF3BcICxBBc1IC1hgjSSVJujGD433
         xnPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425328; x=1797030128;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/5qD5daxBOa62PLRs4GQTN89e2GUbOC/W7fmuSYzFdM=;
        b=X4YAfr/EOB3pdBAfU2KfLwtrFNvw6Jyc1tQ25OSNCXXG2d48T729wCtN9ZnQ2ZK6qT
         QZVeQiZaGL/NMvjmbR9ZLWh4rAu0vFnoDI2lqMq9zT8p55IDd913PB0Th0h1DZvtErD8
         Wl8jTXZ98yMsFkdh6GtYihQ7a1Q7DW4nqUfUPPQw3NuP5QQzSqXULyU9tqZws0MrJB9F
         Yy2czUBbyqm6lZ1v0cXqx9su3YekyRRH7X75zyp6uZx/tiAT4hszBiQRbxhrSzlvvxLx
         noAxXOW7MCxfhjw6dzfR/vkwp5EkzgD4+21VQ5TOj6ZStZlH/AauEVIYqmUE/+qrKBvQ
         5Gmw==
X-Forwarded-Encrypted: i=1; AL+hErESL6l/1RBgPSCtP3FjST5ZElYE9exdcm41NA9W4OdTSgdVqoS7u2aMhThD2OYq24nylrlBGDA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+siSlr/3hQ9+CvFSy8goqmRi/4IF/6c64DDh1lqF9ji1lkhjnV
	AVI6VMeaz2FkLtBo0lw2Y71CLU+jAMPnkmSJtwBsfHpAgC5DFaX+fJWW
X-Gm-Gg: AZFdTZci+vYf27J/xcamvoBVp+SXZp5fxk34bZxiaEIR4TZJMkUtBKAToXJuZ0asWdZ
	JVTRcLonUnv/RTIZh+ePsHB5iFyP39ovmArIqoZuYgkrouJGgbJyfqiQ7lIXQ9cTt44yfiwuEdc
	xuyOLRxVWWn6JDSLS45rbB4SmDtchKrsQFgvxDxb/M1TGlaaj2tIg8lO6TC2sL9qjN6CRJ1z7ph
	QY1dg9xYawKRaFWr5IhXm3oNh3rt+u3j2UvQw/NcEOD3211Fuy2M1IRpPVfbVBEbOj2Fo3kbOB+
	d6u/kl4lca9ayPtJ2fNPR7s2FQg30lcyGfeku7kNXJuZI+1yDgS0nVGZim1e06LEZKuSAZOh5qo
	WH2nSOLEHhd92r3SD0Y+zikbuxFlOh9Z5mPQ4ayHWSE4eYRYdskVqo+MGZFUYMk3TIqddOY9GIS
	vE/5s2PM3iovYatxIhqMWoTOhmzSpZIJ6YIAFT7qV3rGmEQxXI2tojEbRdo20SM1LLHVc9YJUW7
	7ObLZnCmyB4Cr7X108BfDeOQgNJaYAdQLIvv3iHQYAlcI1Pxlb6IN7sMo3nYwMtgZDeGL0g1+zl
	Zqu5WvN7qfUId2Ri+ygvqXbLNOesonKh1pq8k5g8NKifIv5csHS6Pp5LZYxS9Qio1sBpLPYfSnQ
	Mrkfq7ohZyp7b9HeANojQJXFUaz2y58wa/N4jGOx92O+CJSTK2HIZO2q732QvAXf/u4DxNKIsf4
	+JX+eEjAbgKrX2i2LeL1cVMJ8R8w3jMLXe6Ch3oCVamblmQIz5xY701AK5Dywu157TXsTM9+8JU
	DQ=
X-Received: by 2002:a05:6820:1518:b0:71b:911f:adf3 with SMTP id 006d021491bc7-71bf21bc4d4mr3268075eaf.72.1796425328477;
        Fri, 04 Dec 2026 15:02:08 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0cd34asm3651726eaf.3.2026.12.04.15.02.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:02:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 16:01:59 -0700
Subject: [PATCH v3 2/4] mtdchar: bound OOB reads to the data in
 intermediate chunks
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
Message-Id: <20261204-submit-mtdchar-page-chunking-v1-v3-2-2f36958a6e8d@gmail.com>
References: <20261204-submit-mtdchar-page-chunking-v1-v3-0-2f36958a6e8d@gmail.com>
In-Reply-To: <20261204-submit-mtdchar-page-chunking-v1-v3-0-2f36958a6e8d@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

MEMREAD limits the data and OOB lengths independently for each call to
mtd_read_oob(). A backend such as SPI-NAND continues reading until both
streams are exhausted, so an intermediate call can read OOB from pages
beyond the end of its data chunk.

The next call advances by the data bytes transferred, not by the pages
visited for OOB. If OOB remains, it starts again at pages already read
and returns their OOB a second time.

Limit OOB in intermediate reads to the pages covered by their data,
as MEMWRITE already does. Leave the final call unchanged so SPI-NAND
can still return additional OOB pages when no data chunk follows.

Fixes: 095bb6e44eb1 ("mtdchar: add MEMREAD ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index 87ff071afc97..25c59cc7f097 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -769,6 +769,9 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		if (ops.len == mtd->erasesize)
 			ops.len -= mtd_mod_by_ws(req.start + ops.len, mtd);
 
+		if (ops.len < req.len)
+			adjust_oob_length(mtd, req.start, &ops);
+
 		ret = mtd_read_oob(mtd, (loff_t)req.start, &ops);
 
 		req.ecc_stats.uncorrectable_errors +=

-- 
2.53.0

