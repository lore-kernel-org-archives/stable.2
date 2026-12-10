Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914860;
	b=0QjULEBWasqOvm//513Zvvd1odeIB9/8NBxnOjONM5FZIoVqwskyGD1gqyRxWUveTDx8
	 p9R96QDY21TMJDeew3TDlfDWdvdZ8LE6APVU1Fof+Fg5MmkHa5XcN0jXckejf6c/p9A90
	 hEdS557/ARhNeboWc4ygLdOLkEOf+CYt6Pvnt42eOv4M2T0unlio3jKsUlQE/ue4EiVna
	 /GZPXdTG6Tg26Arcimynr6wr682n10jWdUhxkSHj0XD8vJsU8NTxEzcQtx0CrIDOUUCQL
	 XqoYIaquTC2HguaMmnloDhoyc6BRBOQ5Mpw2GW5VsHYPvZPwRcdiI9GooDAzmHz/DjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZIbCPSKtEy3cs0hdpurLK18jYX04KP9AKHDSE+SjG8I=;
	b=1q8TUL34sDtmagOVlLoE62rL7BErATIKiZSTXFWb14OtD33Ls9iCrUswFGJAqQdQHzoT
	 N/m9w8DR8d0bE9vkjE0jd2P1kg8c2T5A291ZQf0jNQtbaq2IkzH8qsb5j8dmHE/dUlKAV
	 RTmBl97bRr5xtHs9KQFIqPCiha9XMPi5N41M/1TR4fFuUIqWTbCfzqkoZKOrOZDZAcv+b
	 fqB+SvV+TnjmX6vmIJQUYVx7dp00bqFVSU/IWZfF6jLdhqaaNki9D4VLEaZqpFmSYAKIu
	 qwx/LAg/jppRmNFClM1ac57KJ10d0A8zWEsw23/vVnHGLbeKbpXzEBdNjWLIs8D4ctg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZDIVoXRl;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18928606A6AD
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18928606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZDIVoXRl
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso870465a12.3
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 07:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914859; x=1797519659; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZIbCPSKtEy3cs0hdpurLK18jYX04KP9AKHDSE+SjG8I=;
        b=ZDIVoXRlOREsf3cavOYp7/sYv5ae+OeiFrq73tpSo5Wcgabcg+eQX42BQRYeK8f/mu
         3p7VxTMjCRg5kkSDzZS28pos1SobRPKM/idNxWv0XWOgcvftTljxmfPGUOtGYSnoCDU3
         Nf0Ql693eHDOVAjStG3/bsNkGyGN1FstPj2GqaB89uPuaU4gTbUA28fxL5KyUSKL9cWC
         Ndrn5WC/YR/OvlAZSlaOv98xb5kExsW+spPcVczGVvJJuF1V9wwEIuROTwed5fN6UB8F
         DFHN0LyxDCTS6eJ4w7hWy2o40Dj5UuTBNFi+Qhbws/YZN9kFP0u79MgF8YvBp/coNUc+
         sdfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914859; x=1797519659;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZIbCPSKtEy3cs0hdpurLK18jYX04KP9AKHDSE+SjG8I=;
        b=xzs9yPildPwUUYHsoIq014odm4xUNwmJAZUSeQ3FvoZdApw7RGn3sE7nmWUFS1VRM0
         ZiZSRkTXAypa1RlRYrtWWONApfzdl7XJIB0Ie1ehPTCnRvEoNvYjviVWWGNrvTmEuPQW
         Y8g0nz9lCg3FZxNM0c7MkIw4SzgLIeY6AjqRIJWpad88Bp6htVd5xUmtemanBxUtFem4
         yoHxJ/3xraV7x/XMwgO+W7lyHCtPm7cJEGhDLWLTMEidgHqkwtCse/w12nVz6qqzIwD6
         qXfHPFbYue5nXLuhCNX6zy4lCC4wAUdak6wNrpROXGYPsx8mTpjzbVJJz1QQ8BJaZcDC
         pgxw==
X-Forwarded-Encrypted: i=1; AL+hErFXQNSMc1oYeab+Mt9bI2Gm+0jfIKWoAvjXIaFbPlfVJ4Nwy0VRb41afmqQXfuA7RQTb7e/Q6U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEW38DEI4zGc83Xg2fu/e7OoHSTuV+ywJEynLRQxOQcWUN/oxM
	UuP11mr/jpfHaZsWbr325SYkQ2qhQfuHGX34iMHy3L6XfEHNN0wjoMiN
X-Gm-Gg: AZFdTZf+c92+ePAOB/UGEnnyLKpTh8Kyd96eba5UZ92MhleUOTM2NVFufVrn5mEhn7P
	x16AoobV5xk+ADwqOGVKTmZ8G1IJsHscaTzrtBXwdvxycE65fT1ZgUbOSx+i2EGwqjOKpruKLiT
	2JSmOvVSBpfcAp4oBrNnLSMONSyTBp5jPG9dFgG6wryRMkLwwPkPhSr3AzbooTBnoV7rVxmUi1P
	gtAPzNDMOSmPY6wimNeINOCfWcJlVfe26rWgbqDvvq+/hlpFueNaY0W2VbGaWeL/jPLH4X8xr6W
	+NfYYlO9Ywc9lLq031QnQpZg8WMjAqfpgXXOHj1qfrkgfg+DjlP9N40Uw3VXpHKljRInhJTFmZv
	jse1SE2SIqKVlmKi0Ai+ETtTD0WFTB6fQeuj9YbZ+4jw6U6U0Yk1lo4lFqFgLyEfJm0ZLRr6gjM
	C9rmRbslm4MvMwZso1oUTDZuyubuwhTJK2V12Xxb6sSD2fnM7B/PpMX5TIMJCxnnQJNp9HRyEKS
	Kehqxsl64/77mLcC5EOpvx/7YK+DeC2eWjl2V9+3go/TEZ3/pQHynTr9M9r78p8iPwesnfgOkjz
	jyTQzvI+xacRwaIKfqIKpoN7wzhHuVRsB8tszTygD0Y+agQVBeut4q/mNQhJECxlbQd/Qng6ZcM
	Wk1UOaw4SOcD93kUfpiI=
X-Received: by 2002:a17:90b:5868:b0:3b8:4ad4:7fd3 with SMTP id 98e67ed59e1d1-3b86f861458mr6494920a91.65.1796914859096;
        Thu, 10 Dec 2026 07:00:59 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm3782502a91.6.2026.12.10.07.00.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:00:58 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 8/8] regulator: bq257xx: Add platform device ID table
Date: Thu, 10 Dec 2026 23:00:03 +0800
Message-ID: <20261210150003.853955-9-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210150003.853955-1-jerrysteve1101@gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com>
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

The bq257xx MFD core registers the regulator sub-device as a platform
device using MFD_CELL_NAME(), so udev reports a "platform:<name>"
modalias. Add a platform_device_id table with MODULE_DEVICE_TABLE() so
the driver is auto-loaded when the parent MFD device probes.

Fixes: 981dd162b635 ("regulator: bq257xx: Add bq257xx boost regulator driver")
Cc: stable@vger.kernel.org
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/regulator/bq257xx-regulator.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/regulator/bq257xx-regulator.c b/drivers/regulator/bq257xx-regulator.c
index aa5ebe3750c9..9817d861256a 100644
--- a/drivers/regulator/bq257xx-regulator.c
+++ b/drivers/regulator/bq257xx-regulator.c
@@ -345,11 +345,18 @@ static int bq257xx_regulator_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static const struct platform_device_id bq257xx_reg_id[] = {
+	{ .name = "bq257xx-regulator" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, bq257xx_reg_id);
+
 static struct platform_driver bq257xx_reg_driver = {
 	.driver = {
 		.name = "bq257xx-regulator",
 	},
 	.probe = bq257xx_regulator_probe,
+	.id_table = bq257xx_reg_id,
 };
 
 module_platform_driver(bq257xx_reg_driver);
