Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798870371;
	b=KdD8Gn4zbXa97/jEsqgqx0h475CSmv8GUO+xqWVyZMJ1j+mMHhO5LyYKoaLTKlp0cxcP
	 Cf/JXLlt/GBart3TZpVm18e5HZkDGTBppEfY9jIiH3zu7TqlhTSuaIhZH+/bPdNkXbFFp
	 GM/11RNaGwIm+HCX8W0z4x9s+XFTtQuexxQIub6v1Cw6vKt15OCqivuNk2K5Vj+305cMO
	 wDUQQs7XjTWdH/zSzmI+mSATMFyzOBW5OU1FbaEQwzRR2hOsKyz9NKWFGH+94eE4q5srx
	 BxNFUNQgvxY/TjJjCBvmLSVHiFqqedv2I4f8xMLqa1bENmDYHIonCzycW0ojKhh8U+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798870371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6+kQT8p/nsn2OWSZfYUCS7uTdOGFm9y8OdVNag3YQ64=;
	b=VCaNqBtxKDRzQj4r/cqGI5/HiPZgY9z874p4nRVg3QsCyUD5MYXvSlhJIAodbK9ut9zj
	 6RiixY/lXr4Cx5Z0cz/hHBnRgpVdEb3nVkvNU26evkxo5k328ISEiCLDEwLBUx+/ZrcnP
	 ooHYm40He0fYLcjrlH8eHTlCuVyhess8aC2dJ8+o6pzRNFr/Fi98VFjoVwsVzNLZrbqc0
	 kcaHytGbyL/5aX+N43JoyeweUiT8BTndjDHZ6X+IllTgSZX8VG884z2+cy7iEJnzT1uzX
	 EHUKm7aUISLoe6d7CXOMqxE1CLO8lPk/Y+HNUwnuLZK33gdlgo9N5JidKaP42fg//Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0k7W0T7c;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B85A606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 06:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B85A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0k7W0T7c
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8f058e2520fso396448b3a.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 22:12:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798870370; x=1799475170; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6+kQT8p/nsn2OWSZfYUCS7uTdOGFm9y8OdVNag3YQ64=;
        b=0k7W0T7co1g8L69mlhepxsW+69IrPapWBrFB6i+TcOQnvXi4T9xRVmrsXDh8aPsar7
         0Y+iBoLPBJ28L/xL7Y3TLzmiCgnwiNrZJuACPS9cT6nOUW60VBFEan7lzUDYym6jYCE5
         xd9/dJWnXzDzhvLuQTozFqSAz88h1dltfZNr5VPLmBBhLdpawpPbetkA8E1Un1/RJbiZ
         3sF1U/q9WxTPQTFFHR9iGh3WBj7p77qW8DipQhsPdQgTsgtda9HJyUIQxqEHlIFdudkP
         g9oAN0IMlrmMfFDFnHmg0/HX/kKaCHBNwvc8t0GyLyvT5tF1CaXnyKE8DOG7jKbbVnJq
         UBEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798870370; x=1799475170;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6+kQT8p/nsn2OWSZfYUCS7uTdOGFm9y8OdVNag3YQ64=;
        b=dolBycTB91Ceg29VJ+wT9WaDm2eexgELaVyWimvTS+rw717NXuwwiXDl5+f5KnISdQ
         io6KaFuVy9ZkmvYErS0VH2nTIaVS0pmrQ9uTlqNQAx1+ANgzy66nTwGjsIEZtYNAz4a3
         ocO3gtyBBCY3+rZQNh9JLsp4coi+KThkc4vtREPiooK4nbmzY0wtGFLbQyy0Z7vadGoR
         2D93k7LdIfuUPBugJeO2svYTjoBmX4w1tnVSNO7J8U6eldSVIfak9FBuOoZOpEkuHt2q
         vEGbLFi8QXcBGEcGfU9w2oybTSQAgunVg/6Xwsn/weG/oWwnmmvBNRsyT39+x2sX3+xK
         MYWQ==
X-Forwarded-Encrypted: i=1; AL+hErEoVCyfIMl9DHXOm1REYUFUVClDQrUg2yz46R1ApujYfc5ImmZzF13ozV0BGsykqMf8gRdIy6o=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4J61d7qPxI5nhdz/T7zbhn2ZydkQ5hvbjtghHzz4aelFHfEcb
	haniPxDS+ElpLd6tgj9QfBf9G+zjqoLT3BSV93+gqFIg9WO41E6XF06u
X-Gm-Gg: AZFdTZecaPyp3sZTsW4dcmHcVss5jFAi7Cr0sG02w+VWSHqzOyWwc4g3lGdVBzmql0e
	IOaQ3ebp5Q82ujx8NGfYyAXUcWGHLa+6TwEAleYzQc2c2UqT0Dq8prys87nTp5E1qf21nZ5vKQ0
	4zS8RINCryxNIvFKcU/iYJZMXu7SwGKbTcC2NBnV+MWwluZJ2ldNVzTPuIVOXUDmRqOeBOS8H6D
	cDFRq5Vt/q81cd31bPWwdaE5wDXBLxCwsvpiuAa9XrUwhiZxHNz8ep4rTdKl6rwfr3SOgEuWDT2
	52U1ChmGT19W1u5fPZKLo5hkRJn8mCsG7UxxMeUV9/xCCTwr8MLwTONTrHuspRRccEbz7FuDvT0
	FmCFWY+bWL2PcIgzN70lTyEwO6nw2VDIXr9KlqUeOfKQt+XDK36yQ3pyT/YRSi28Q/m5xdiV9ni
	CwZP0B8Nw8f6gdfbe6fVBskPERmZErTPGZ3WzZQirAg8n+K8E7ta9tCpmfYLpjjTUPg6/HqiV3o
	gJngULv70cnhv5S7EE1G5q7qROiowF+tqEjvC2Rl2mUzN36cDjeRLBM043Yhn2hN12XBwkQpzXh
	KN1b6ztdIvGUt3fUByStVgCDfoBuMRn5mhLUFgGVAqDzvVU063d1NDZ/Mshcd9dfQAN7MLdFkM/
	GLyUj0zXblx9iJ/bFEaDuuw4Es+OP
X-Received: by 2002:a05:6a00:c085:b0:8f2:3db0:29f4 with SMTP id d2e1a72fcca58-8f274db1063mr29361285b3a.2.1798870369768;
        Fri, 01 Jan 2027 22:12:49 -0800 (PST)
Received: from lima-ssd.tail011d47.ts.net ([49.216.105.185])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm29886352b3a.22.2027.01.01.22.12.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:12:49 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Richard Weinberger <richard@nod.at>
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Artem Bityutskiy <dedekind1@gmail.com>,
	linux-mtd@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH 1/9] ubi: don't refuse a small device because of one corrupted PEB
Date: Sat,  2 Jan 2027 14:11:56 +0800
Message-ID: <20270102061205.4041-2-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102061205.4041-1-zwwe1f@gmail.com>
References: <20270102061205.4041-1-zwwe1f@gmail.com>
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

UBI refuses to attach a device which has too many corrupted PEBs. This
was meant to be 5% of all PEBs, but at least 8. Commit 0525dac9fd31
("UBI: do not put eraseblocks to the corrupted list unnecessarily") lost
the second part. Since then one corrupted PEB is enough for UBI to
refuse a device with 20 to 39 PEBs:

  ubi0 error: scan_all: 1 PEBs are corrupted and preserved
  ubi0 error: scan_all: too many corrupted PEBs, refusing

A power cut can leave such a PEB. Right after the start of an erase only
a few zeros have become ones. The LPT LEBs of UBIFS have few zeros in
their data, so the ECC may still be able to correct the data, but not
the VID header. UBI does not know what this PEB is, and preserves it. So
the PEB stays there, and the device never attaches again.

Refuse a device only if there are at least 8 corrupted PEBs, as it was
before that commit.

I use Claude Code. It found this in a test which cuts the power of a
simulated NAND, and wrote this patch.

Fixes: 0525dac9fd31 ("UBI: do not put eraseblocks to the corrupted list unnecessarily")
Cc: stable@vger.kernel.org
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 drivers/mtd/ubi/attach.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/ubi/attach.c b/drivers/mtd/ubi/attach.c
index 0ce7ff7400..f2e1204222 100644
--- a/drivers/mtd/ubi/attach.c
+++ b/drivers/mtd/ubi/attach.c
@@ -1210,7 +1210,7 @@ static int late_analysis(struct ubi_device *ubi, struct ubi_attach_info *ai)
 	int max_corr, peb_count;
 
 	peb_count = ubi->peb_count - ai->bad_peb_count - ai->alien_peb_count;
-	max_corr = peb_count / 20 ?: 8;
+	max_corr = max(peb_count / 20, 8);
 
 	/*
 	 * Few corrupted PEBs is not a problem and may be just a result of
-- 
2.53.0

