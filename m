Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237271;
	b=xGUkJqvisP99j3ni7fp8CogJzfhw7clF7dP+kzkopVoetpkgGDmUbmtz5351O36oZb5j
	 5KXkSJWckYBKt9X3F6REfPGfpiyPlaMjsQy7lIFYO62+TVWVo7nhstWli4LLKBVm9ZaF2
	 SyFpcf0gshoiwXNuje6XkyAYySE/dGBVvSWLKSb3Ad1ULizyentZX2uxG9zAzpmAChU2c
	 oCQddDz41G64d9fD4AgQ/ozLh893e/uSvCOyEUZAV4iMr3y3BDB5cLvRsrSlRAQlDq5pQ
	 0M0jhe/6JYnLasdJ5+QlP1vCIz0Ql9OejyqkpqJ88ZJfGwm8b98bStrPQ5uFZIziaHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mp7KWF8PUgxUuI9ZN53XtzYSSOwNg3hCx6wtT4aWtw0=;
	b=CAoIax2jHfNQsdEyosrfnnoT6P6wRyUdnwkt9baavnsMhcURLodQjAy41G6lQZ0i/qzE
	 SImG2rc1rsOh5Kg7G49UzYs1uLfsoH2EDTM0QxTdZNs0aCsveumu+sHUFr32LCQss3PCc
	 Arb1rsCW9rSJoI8I8oeFzONVYv176hJZcM6NpDd+jM99eaaM26g6+9Dtg35dPqxvW+hnx
	 shZexl4E4sEmeJBLXrySek4R5sQkHHdPOXPuZbfF/+p8FoJZS+cPReOz5XH4DzATpxaSQ
	 KYS1bSl0DpgSjzfoSyUu4/vaVEGkciGLb14M23hZkhN0LGKFWo9KcaQ64wyi2ZIyMZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ds493VIi;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 249C8606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 08:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 249C8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ds493VIi
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3869f03af6aso3568643eec.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 00:34:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237270; x=1797842070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mp7KWF8PUgxUuI9ZN53XtzYSSOwNg3hCx6wtT4aWtw0=;
        b=ds493VIiyBVma12s0HN09Wrhq9vdeRJKWFQp9iQi5EfbD/1n6z29ott+G3bhoqlc3Y
         FYE/YA9GK8wMNKFtb7g/ylzjBRO/F/eeteOw3Ebp0IAXLFs2cNr7hDac/dGR/R6I2mXX
         ARQMiJoT72F5K5LQ2GNu0bgL6Mj/9O1pNiEQ9vWwPbsU71VRPNU9Iz5lujlaTSMwhvJ5
         Oh+jJDoBjDOjZmxGvXWR+WQt855b7G1Uffa5j2Ff9oylN+P/A2KH8rP6KkmHbQj8aVO8
         70M8gbZQubbPgT8rkrjx+pTs47yq92kBxf7nbM9RWvXDry5xRRPs6CANAbTrBi2NOFot
         4AEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237270; x=1797842070;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mp7KWF8PUgxUuI9ZN53XtzYSSOwNg3hCx6wtT4aWtw0=;
        b=y8XxMwiguMyq6Uy3K7cKfFBVijG66wSUmKzMd0MQXPMIoBo0e6zxQgiqeJGA1tGBy5
         CUjHxsObCN50mcn07+51Oa2zHhuux8hzvh9T/jcz9DSNKyTf9mkbyTfIhNlZZRambPRt
         JiSptvsa1ccnBDeuItu0B2OoA7BC6B7LOBbok1CmKTilPBBJf36wVqcTEJpVyIzda5Mk
         6p3Zm9w2zAoAXomZJhbf8Exogxy87lX2qR9eFYICZTa9XhVETxxKb5xH6dGp7QthL6NH
         xRjSB2pYuykfICRnstKAbdcKrOmsRlksnkJm1X6KK9/BVy0wKOugQxLWQVma2V7CMRsd
         YmKQ==
X-Forwarded-Encrypted: i=1; AL+hErExTfHp1Hteog/OX2rWrM/chCRIh1rZKB/5rLGMohwTPvZhq7kB6R1e2mNkXZ0Sp7eEMdzmbYw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ucCSeOAlMdBu9Xm83tHxU1HVAKIR/Z39p97y7iFU6UgDxQva5
	yVw+NJQbtx9OAUjIrz48rWY5h9f6hB2l9vSGwZ8ag9byflmXmt41qU0M
X-Gm-Gg: AZFdTZfo1rRarv6+KqTMwcN5yquhGDBCVjQsRqdkAvj6hXRDcLoVVEM/I3rNszjsASd
	1D6x/Q6VOo1MwKbUJXf0BOAgf5F9LVFyh/aesY6bgxXVcY2FH3kt2EVJnky6zXrZHUyHIdKHLCF
	rFqCKkYgbZd8rWSNrX5g+LGbtKBmsjHfYzP7Qr6KD4ICjuhWa3OdlJMbhJ8dEFy2TQmIdk//1Ae
	g6VLmYPZc7WQVYjaZzVTr0JUE4T95IhSVyRR3cUelJ1pVd+jp/87UeXpJV9YVVxvCdwp3Oi+zkg
	Jw02W7hDQxgW+TtiE+m9IRLpgljKsQbuX/Rn0YY3yIgCq/wHxk+Q+w4Dsng5QXSeHFbtumYyFCg
	1ox/9rmhA7TF7/tIyLvFm0VXBgx5P4YKbqZ8/XPzBhuQawSzIXY5wCL3esg/wOuXqGKWxdP93rD
	5Oqc3HfnAMsqbsoQ9oOi63e/R3lUCHOkxpZ7QxqPF2IXC01j5olCTQedTdtHIhUCvRTSaw2YF27
	t41jUZqGWzGJhdqP0UQjUssDmydUCPrnTFBTl5VR7O+TVLwmsPyUCCg9el2v0PBl+HQXWRS0HQd
	kEfOCpy0t9mkbeGkjgzEFd4MzA==
X-Received: by 2002:a05:7301:fc0c:b0:36a:2f6c:490e with SMTP id 5a478bee46e88-389f4879bfdmr5799896eec.6.1797237270204;
        Mon, 14 Dec 2026 00:34:30 -0800 (PST)
Received: from dell.vpn.host.chaitin.net ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758ec66sm23861925eec.8.2026.12.14.00.34.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:34:29 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: Richard Weinberger <richard@nod.at>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] mtd: nand: ecc-bch: Clear ctx.priv when freeing engine configuration
Date: Mon, 14 Dec 2026 16:34:24 +0800
Message-ID: <20261214083424.3846701-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

nand_ecc_sw_bch_init_ctx() assigns engine_conf to nand->ecc.ctx.priv and
frees engine_conf along with its internal buffers on subsequent failures
(such as nand_ecc_sw_bch_init() failure or OOB ECC layout mismatch),
leaving nand->ecc.ctx.priv pointing to freed memory.

Callers such as raw NAND drivers that invoke nand_ecc_sw_bch_cleanup_ctx()
on their error path then see a non-NULL nand->ecc.ctx.priv and trigger a
use-after-free and double-free across engine_conf, bch, req_ctx, and the
scratch buffers:

  BUG: KASAN: slab-use-after-free in nand_ecc_sw_bch_cleanup_ctx
  Read of size 8
  Call Trace:
   nand_ecc_sw_bch_cleanup_ctx

Set nand->ecc.ctx.priv to NULL before freeing engine_conf in both
nand_ecc_sw_bch_init_ctx() and nand_ecc_sw_bch_cleanup_ctx().

Fixes: 9994bb3f36e3 ("mtd: nand: ecc-bch: Create the software BCH engine")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested with `make W=1 drivers/mtd/nand/ecc-sw-bch.o` (0 warnings).
  Reproduced the KASAN slab-use-after-free and double-free in QEMU by calling
  nand_ecc_sw_bch_cleanup_ctx() after nand_ecc_sw_bch_init_ctx() failed on an
  OOB layout mismatch, and verified 10/10 iterations pass cleanly with this fix.
 drivers/mtd/nand/ecc-sw-bch.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/mtd/nand/ecc-sw-bch.c b/drivers/mtd/nand/ecc-sw-bch.c
index 9d382d11e97..5d1ea985144 100644
--- a/drivers/mtd/nand/ecc-sw-bch.c
+++ b/drivers/mtd/nand/ecc-sw-bch.c
@@ -267,6 +267,7 @@ int nand_ecc_sw_bch_init_ctx(struct nand_device *nand)
 	kfree(engine_conf->calc_buf);
 	kfree(engine_conf->code_buf);
 free_engine_conf:
+	nand->ecc.ctx.priv = NULL;
 	kfree(engine_conf);
 
 	return ret;
@@ -282,6 +283,7 @@ void nand_ecc_sw_bch_cleanup_ctx(struct nand_device *nand)
 		nand_ecc_cleanup_req_tweaking(&engine_conf->req_ctx);
 		kfree(engine_conf->calc_buf);
 		kfree(engine_conf->code_buf);
+		nand->ecc.ctx.priv = NULL;
 		kfree(engine_conf);
 	}
 }
-- 
2.53.0

