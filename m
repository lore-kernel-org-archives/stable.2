Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796453625;
	b=rV0Gp136d+JxRuX9zHu+OLC/rjrz1JBjel+DoTNjUgSPhd6qqFyxLcLlTLoKvOaHeec2
	 7frzHqs2cJJ3PdcizgbLSb/zf+f0OSN/z+1s9DN7ARD3+O6I+TM5PnjzR2Y3KQcHbdzFN
	 201/Kl25lPpPqGW+vp10jozWyxJp+6AQ56hKUy5kkGL6dwowVPgWu5UvGH0r+A7s0JmmP
	 KKLyPSpeu+jqsrXDK90ZKVAcQxpwYHBw/yIE19ByxlkqAp0UqHf+OXfmueJ51qixRlcbs
	 oRj0QLhEsJTl5lwFjAq+VBfanpgRqqAWneapznw/3n5rSYjYhJaC3kgYlXv5jWgz5bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=n2Yx7vcDn/FT5s3Nw7QdK48m77ih/odroaZng2tYFOA=;
	b=O2CJMauCxOE6yGbm2CzvtoNFL9TkRUPlLEnNzaLpt89SJY30fcfnETivwQyDCfhDqwPU
	 foHLfHmWv5XRATjC3U+7IkRNaH7aut9Ucz/8U/fN1jZgMnzRy/zGoGio0s3+De8Pvd7no
	 cHtoiL6Rz6FjAIq+MBupXLOrqlzYC4+9AOkGl/J6v1GBZpa9zxf6M3/90A54ijs17EWt+
	 YweOdmfEYLWV+Am9YSYHEwogCpkm2gg35S6OPYTYZyYCdkc3nQbkYl2vkoALteMvYtyIz
	 ni+pXp5kgICy4J0q26jdsOqbjrzBdx2jcXDf6h+EU3mHKbMSuVR8J+i0fQxqi3SWC2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w5j60Z3v;
	arc=none smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E991C606A337
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 06:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E991C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w5j60Z3v
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-4ab8cb2a6e4so1034426b6e.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 22:53:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453624; x=1797058424; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n2Yx7vcDn/FT5s3Nw7QdK48m77ih/odroaZng2tYFOA=;
        b=w5j60Z3vFBzDg7pyOZlByUmRLRftiGzyPVRrWi8uJwg2Pt9jxU8n6ZCxP5svhN709R
         9YjLY+PGrw9FSTX5O6miLZQ3yIC0pBKT9yzeCHkUUt+KAT5aRqjGj48i/EdbrS2iJ4zg
         zUt+n408GglKg+a6hvJpQLqZo84BucGHlfF+ddXRoqSYADQVHgY6Z7yajGBwF0XGcy36
         DQ9mq8J+hcTgDKpbBIWRCuF4yAuO7sQgEEVoFnZxtOR/pMs/BkqOXk8GKFd6sZmgM7h6
         pOU4cH5EZfmqe4NeNVB+vdhHrsJFDh7gLiCHJjvQuNGLhbifVjWLoIQ9RbGG66khyrs5
         lYRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453624; x=1797058424;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n2Yx7vcDn/FT5s3Nw7QdK48m77ih/odroaZng2tYFOA=;
        b=UVCR9Vxvq0oWOy0/8qNo8pnIQkfEmb8c3X/ubRtD30s5bNk0mo6kQ09I7BsWZ2jx+R
         tG8kgfirOnGa0xE6SOuajNzvBPfjoArc70CBDIj+mV9ZsM4o/RLacJrUnVpZYFzlwWMy
         JIJVapurgb89tAxR2HTNrdvotZ7qBY1O+7Kx64jlm8bIreAlqpqxOEYWZxShmPgsXJHh
         lGlPQR3rJ/jpA2VtTb7ksm9k9C+8zt+yAITvu7k22xa/g4ka75A+h0aETBBu660EKoNO
         G0MgAmu6b+iCrC+x9Xl+k9rbPdk+qHQcKcUQl2lXofGIQY7WRDjbjQK6fcA6BevmoZAS
         FY9w==
X-Forwarded-Encrypted: i=1; AL+hErFeRqbLfpEFD84bwdQWcukptZX9j7Koyp4xc1qpPAEHzKI3hP9AAzvaCtvFzEcoOziMQSlNf2U=@vger.kernel.org
X-Gm-Message-State: APuU4Z8D5I0wmanofMnNdMtRjvjF4nTy7woxu5yl/f2klmZa7If7wxjT
	BfBgoS5ATgVYjaF05hH38QShIhpu6C2W8qSH3bS6IXTnY0JcPyRGIYaf
X-Gm-Gg: AZFdTZcmCzedWIksb9JkuA+FFuFETu/uDtXSp23UrtGkNTCHrmv6EJII3LlNgR8iyl8
	PthRB1mzIjiMJ1yynj7bve3k9dn6B0L7hDI81pRCcZQt/mGd0ASb+kRSxjF2K6NBvB4oHl2+dfe
	xM0356q3oIzbdSXcUrMBwXQtRKH10TOOV71fy2qvcGqezn0bslyDvS0vmsneJzLl5eH/fZIKZyY
	Wmz7A4LvkQoz35tcJP5m63mNSX4FMLVJwqZMz890QvxciwU9tqi+95XPLzugx9FVg1bt5eNt+ga
	9piBdKW79wVAxsweVpCji8R7mDx+PMCB+nfyk/KllOea+9FQ/UALIlFoGJ1WfFTA2v7W8XF5KVF
	NVbs7fDhoKf1acDrDUMv+I3Imte82zRW3q9M1aolkybBjKlpOW3geG61mzM9HKdUW+/ZiaeMVrP
	Fhkk71uS0DZgTTAPyux0X182phYQHAKes3OPS+F5WTgkqywFb+PSNHBv16GYPIAEoPvbGCXMXV1
	r8QSQZQBhuzw55KfdZQEq4n+hV8uQGgH9eLt6QWBbSrIdc+k2PPnb8w4Lqj8bWjQYZ04xmFz7G+
	pHg+dQwSXTo9m4eyjU+9ci6A4ScpkIJnw00hSi0QHA3kFz0xljYARVjkYRX71FQNC5IwuK4mn0i
	4c6Pd5CGvgBe+unjzC0HIfRlAcDmLvsmThsHXsbOCDkT4jMzDjyWnlD56BelVJL1N3saSQ3VHjm
	+wgoBNDhw+giFMjJuyKLHuCJb7PxTjYom/YVo38cdcv+MP5NXuLvRMGIE=
X-Received: by 2002:a05:6808:4fca:b0:57e:78df:c210 with SMTP id 5614622812f47-57f2071beaamr5136363b6e.29.1796453623954;
        Fri, 04 Dec 2026 22:53:43 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e39ef2b990sm3049259fac.0.2026.12.04.22.53.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:53:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 23:53:33 -0700
Subject: [PATCH 1/2] mtd: onenand: limit the last spare-area read to the
 remaining bytes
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
Message-Id: <20261204-submit-onenand-oob-fixes-v1-v1-1-6c68634d239b@gmail.com>
References: <20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com>
In-Reply-To: <20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com>
To: Kyungmin Park <kyungmin.park@samsung.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Thomas Gleixner <tglx@cruncher.tec.linutronix.de>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

An OOB-only read spanning pages can copy and report a full spare area
for a final partial page. Each iteration limits the transfer by the
original request length rather than the bytes still outstanding.

Track the total in size_t and bound each copy by the remaining length.

Fixes: cd5f6346bc28 ("[MTD] Add initial support for OneNAND flash chips")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/onenand/onenand_base.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/mtd/nand/onenand/onenand_base.c b/drivers/mtd/nand/onenand/onenand_base.c
index bca5a3bebd41..810966b75aa4 100644
--- a/drivers/mtd/nand/onenand/onenand_base.c
+++ b/drivers/mtd/nand/onenand/onenand_base.c
@@ -1346,8 +1346,8 @@ static int onenand_read_oob_nolock(struct mtd_info *mtd, loff_t from,
 {
 	struct onenand_chip *this = mtd->priv;
 	struct mtd_ecc_stats stats;
-	int read = 0, thislen, column, oobsize;
-	size_t len = ops->ooblen;
+	int thislen, column, oobsize;
+	size_t read = 0, len = ops->ooblen;
 	unsigned int mode = ops->mode;
 	u_char *buf = ops->oobbuf;
 	int ret = 0, readcmd;
@@ -1380,8 +1380,7 @@ static int onenand_read_oob_nolock(struct mtd_info *mtd, loff_t from,
 	while (read < len) {
 		cond_resched();
 
-		thislen = oobsize - column;
-		thislen = min_t(int, thislen, len);
+		thislen = min_t(size_t, oobsize - column, len - read);
 
 		this->command(mtd, readcmd, from, mtd->oobsize);
 

-- 
2.53.0

