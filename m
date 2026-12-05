Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796469751;
	b=DawOcGxJbgvhSYIfFkmhSCKEV73rrWHyAI2QyxwH27pWPpeH/63pLwYplywX8D0qBQL+
	 sPneJq13FfLt0ZUFzcR2OonSisgCB6ty5OUCuURtwhjbXLzmYu5CD4X5mzKN+/7Gcerr8
	 y8J/q5HqftP5P33l/KJNIwj/B7lWc8oPYESKVJy1coiIpPXP5hRh9lI/Z7yochjnIqHj8
	 qfOJDN1S9Cg6Fd8IlsDAPBU48gdSuacagx+7MJEj/Y+v6rexY6U6ZOACmaC45fMs/loaP
	 r6CbpO1h4HwE0Fv9dRyM3dcwJR1v3+1gkKO+lPr/JGSvCsk8eid16vgzaSX+Cd5t3MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796469751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=0P/1/n10kEkqiBR6G4j+siwJf27yu2tG3UqAjSp8rF8=;
	b=2+FPPETCzGvvKjLjbx25UvuvLoz3DLlyy0Q1Hc2H+WBYQ9B/K8YX8rai95GYWEdVq2fB
	 KBn8dqpEE9LzYdiupz2pp1oUABx4DJuFHJPwHx3YllCMQWbGx9ZDkCvXJRkNKkg/EJYxv
	 QV2x5OQR35RpO8hRkSWEJ5mcbaCMdpcwafr7B/qjUNEW+U2FqIdUWP65bdNOKImfJhh8a
	 6qM5Lf6nZFShEiQoPRsPCySbW2LXb/HexoIdejPkMaPvXX8+q3Ja5bMODvMsU0nIRsfyr
	 oU5Q13N6CJix/D6Wx9Crx9WRSxiCdamit0oGTx+nYi5GvnVfcunhlmiyd8S/JCCFW5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jxkbnxjb;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 303B0606A33C
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 11:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 303B0606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jxkbnxjb
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so1355589a91.3
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 03:22:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796469750; x=1797074550; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0P/1/n10kEkqiBR6G4j+siwJf27yu2tG3UqAjSp8rF8=;
        b=Jxkbnxjb/Nk/8VnuLnKJdrZY0BCRW2XAn23mhzCp5wQxSxK7n7sgE0vQeF2lWb+IU4
         GSWb8vJk5miau3vaIpTg+fpmOVvTCheGUsalvEWTBWDyflo9brZp7ms2yjmEn+pxjk3e
         bhnjmd3Xz2T1GBdx7S5CNMQEojmDfEWT39faq3/xjZf5PJMJpK8pXRt3rUjBB5ur/09Q
         Wh3ZvuDIbYZFKlwo0LkHiI95AOxAwM/aoYcWHHE8B4/LrqXFRoyvBUMwxABDA8rYONyr
         LOGiVaqVHyHEfKkctw1TSBSmSZ7OPfwzRU7ygD5tTA2/jKGpVXxHaT6K63CtmVEAjuoN
         6i3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796469750; x=1797074550;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0P/1/n10kEkqiBR6G4j+siwJf27yu2tG3UqAjSp8rF8=;
        b=n66rZmnivTrW6o4ltiLuBdwzkH2OfVdr5ULlGYWWN4MUjYh0LRRRimo8+UcLZL00ij
         OrZwt82HpZgd4zOhcIft6IO9vul7wCLxvGZKl4oYhpsoRyJHBAsTMqFGmeX2Us7RPO94
         0tmzTIa7p5AV6NQfUX1eE1wtQnoQDh4yYW/dNmKKRKtUNwMhbyD48py2Hz3vPPjOfAgG
         00++aW3MyUCVRSlrTNOpnbKAIrRxd++eCB9YKyoh5m/X4cI0YZXN4kinDIZ0QjVAMCbc
         eWn/5UjxMiMjDQlwnga034ijxZIDBrD53+cA5NmANOoHSWnyMU+5w/oUtjJw7rJkQHos
         rWRA==
X-Forwarded-Encrypted: i=1; AL+hErG1Pw2AOm4mw1yvnlGCfgxboQekioW+qfc7VkWP6CSQGwTnJFK/6aeo7ETNMtT1O9s/XbpM/ik=@vger.kernel.org
X-Gm-Message-State: AB4q+uHw0TSDnTMdWw37oxrhkgks3Pj1bONlMj29huy5g0egWKpGP5dX
	RntVMKE6EDAZuENDS3H8/iBoEzOoCgFSBMIKjCdE63A5wosMVMEzo0me
X-Gm-Gg: AZFdTZf0TbeO6lTpAlVvG7miZ012Y/CApV+ehy8Qk1iTTkOIufDkOHzzVCRs9mDEtex
	nbg5dUcWl3JpLXdeT+FAD6YZE8p17wmJntSmFlDilLJgaZJqye3yx32vI29Xtw5ueWPHjF70bS7
	bVdbF7G8BctngIz7wzNvn2BYQC1O/Rf/28sL0CokOlXfoUx1nX3NufexI9dchCMdViZncVupu/P
	fc7VEZN9KC4r3EUw4D2uznlAt1Cv1wN5SYhD6rIy/xJEI404B5zYgT6BtkLWpeP0O5BtOvPSk8X
	pERe9SCZTFWSiwTnX7hh59RLDyIAP91m/V97GIq+0ibXUlyWQv5TSxicBS2Hw78Y7iTpNen29tD
	tL4ZsxjY9p64E31xe7lYJulYuCasL8Yt50i6a0aJVu9iNKji7TPO8cG5PcxWilZedC1JuS3Sy09
	52awba8ymwJ86x68fM1UxrEYh1iyG2R78Ncn79kY6xagjsL42oSj5fMptB1x1HukxlCHVOysoao
	+TZQJUlCMEQ+9uVIfUsZDCOZZjq22d/t4DvFWGAEGGk9ce+KaV3IzYrH7NMHwXKae7ptbLfe7eA
	ajakDOb7L2lBQ6nFYOyBZBP0mpEOLbl803cFrF+KfUwbWJm/SC6yGjugciyNnLP3HUiTEHF9VAn
	ZSOwtPRNhxcjMTZGWuV8u5vTdc0RpB7pR1qcIEA==
X-Received: by 2002:a17:90b:2682:b0:3a4:b0f3:6597 with SMTP id 98e67ed59e1d1-3b5e047a456mr4560489a91.0.1796469750538;
        Sat, 05 Dec 2026 03:22:30 -0800 (PST)
Received: from [127.0.0.1] ([140.232.64.5])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6168ca65bsm2052223a91.4.2026.12.05.03.22.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 03:22:30 -0800 (PST)
From: yusuhao <ryusoohow@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Bingbu Cao <bingbu.cao@amd.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Tomasz Figa <tfiga@chromium.org>,
 Qingwu Zhang <qingwu.zhang@intel.com>, linux-media@vger.kernel.org,
 stable@vger.kernel.org, yusuhao <2025461029@korea.edu>
Subject: [PATCH] media: ov2740: release OTP buffer after NVMEM removal
Date: Sat, 05 Dec 2026 11:22:29 +0000
Message-ID: <179646974929.118577.2587417512317364517@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

From: yusuhao <2025461029@korea.edu>

The OTP buffer is allocated on the first NVMEM read and retained as a
cache.  It is allocated with kzalloc(), while the containing nvm_data
structure is managed by devres, so the buffer is not released when the
sensor is removed.

Register a devres action before registering the NVMEM device.  Devres
releases actions in reverse order, so the NVMEM device is unregistered
before the cached buffer is freed.

An AI assistant found this leak and drafted the fix.

Fixes: 798f1a6b0efc ("media: ov2740: only do OTP data read on demand from user")
Cc: stable@vger.kernel.org
Signed-off-by: yusuhao <2025461029@korea.edu>
---
 drivers/media/i2c/ov2740.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/media/i2c/ov2740.c b/drivers/media/i2c/ov2740.c
index 31513d1524a3..f0e984cfd68a 100644
--- a/drivers/media/i2c/ov2740.c
+++ b/drivers/media/i2c/ov2740.c
@@ -936,6 +936,13 @@ static int ov2740_load_otp_data(struct nvm_data *nvm)
 	return ret;
 }
 
+static void ov2740_free_otp_buffer(void *data)
+{
+	struct nvm_data *nvm = data;
+
+	kfree(nvm->nvm_buffer);
+}
+
 static int ov2740_start_streaming(struct ov2740 *ov2740)
 {
 	const struct ov2740_reg_list *reg_list;
@@ -1254,6 +1261,7 @@ static int ov2740_register_nvmem(struct i2c_client *client,
 	struct nvm_data *nvm;
 	struct regmap *regmap;
 	struct device *dev = ov2740->dev;
+	int ret;
 	struct nvmem_config nvmem_config = {
 		.name = dev_name(dev),
 		.dev = dev,
@@ -1279,6 +1287,10 @@ static int ov2740_register_nvmem(struct i2c_client *client,
 	nvm->regmap = regmap;
 	nvmem_config.priv = nvm;
 
+	ret = devm_add_action_or_reset(dev, ov2740_free_otp_buffer, nvm);
+	if (ret)
+		return ret;
+
 	nvm->nvmem = devm_nvmem_register(dev, &nvmem_config);
 	if (IS_ERR(nvm->nvmem))
 		return PTR_ERR(nvm->nvmem);
