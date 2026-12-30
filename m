Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798615338;
	b=eZhIIqDgvUYS5Zljkx5lYsV1+nWwEp+8I5cYZ/3MXWOq1VLupTOU0+2gBi1J1xdSNYqJ
	 AcQ5L2HcvX2+PhWYxhgcqmczoP0jpAhlmkeYpdvf5bF0mOvX+QVlH+L5mVApHpjkHrrHw
	 qjxnZqAllvytBphFoZLxEvJDif8TyHhyCn2zwoUK2tzAHIGuSiPH41HsupFg1U/980qeq
	 WjOmHTKWRZZWV9fLAriSzl4Avshr5joMbnNHFjQnwdAkCgN9YsSXOim8NF1tlI3HOQRIE
	 TURKG/TQcm2G95GVw9gvYU/sqLGX9SWtaCZHVu3hILyysnYUeEbfrth3Q+x03QypJOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615338;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lCdUIHjodjCi6Af3yY0mvQcWEXFiZGMIj5+7S0VZdmQ=;
	b=3AK47BSryW9277jVPL7gU8sRXS8bQubacNsyq1QEoQmnhRe86HL9R5eGmYYY0RRTFyuP
	 3SJ/f4/qO2RrJhXsf1iK1HsnLbGjULf9WdFpf8EVYs4TRi3eW+Wf8tPd+UN5WumsyHRks
	 pWgZwx0+0nFardSQ1MlMe1y+J3pAHXHueuxyqZTF5s8MjXkUJ2rzWpCaf7azJI3mkjmZG
	 9QSxjcHDyN193aSOc1uP2eid+3Ke8y+VnCAjd4MilhvMIAHEEXR8vJ2xaTrLZuYW5lbMm
	 wqzYh0WsJr93UN68Gq95GHS14m5Fms9jehYpwNK5OEBgPNcFCGF4afxH/5WvW/q+reg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=RmLQGsPq;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A263606A682
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 07:22:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A263606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=RmLQGsPq
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 3E9EC40229
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 07:22:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1798615330;
	bh=lCdUIHjodjCi6Af3yY0mvQcWEXFiZGMIj5+7S0VZdmQ=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
	b=RmLQGsPq9YXCXpHGrvHB0RAVjkdDrG4CTS02Aw3N+I6iCInSdB2+tWC6sM3h/BRoE
	 B0KKC07vNSfuSX5FExPzd5gtW9Jk5cAWw+662ttaZxT2hIPVgl6QfSrzvddms6YP2m
	 yXluGbeDH0JREORJ99HFnIcAiBhfJnHjM8+UWOhaeV70oSJYMooZAkSftkRyOINMtK
	 kWcuylAkdZcD2B3dyBYgOJoDJKN7TENL3GOdDydkPPwp70yEPCCVIFQlZsWP/8iBch
	 ypNfB7htOBa6u4TZt7W26akSMXKDJO2bbfNukKY5BImojs6A0gUPc+zGAcvP1SYd9H
	 8L+BDsUzms7SE8Yo3qC1AcgkW+kyOADADyM80SEeZNpV1NRt2bu4zise3WRkkAPkkE
	 TQNBWt0J+0WBunuAxEJj844O+yhKJiiRsSTLBnhnP/ZBo6d6ARLY79tR8EjqOKlnWy
	 1UcWMhI7ikhPXvREMhIFGI8aYjGuIezNiZ9/pZV/9KM34C9rvm86csj1ltXwSoFVn5
	 yjwj/2G654FbE0tVMrLK6u6ZosdJFZkwywJJf4WcplfEdsFMN9UPT5mGgDMHKaMYzb
	 PP6AuZ07ePldRCP7uEZ9ZC+DAlkcJdgQRh1y5Yp2+w2egDRLFAtr+MYDhQ3RXuxIOO
	 FpkaI4t0sQj4H73aM+fKch1c=
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f7276a5572so17519305ad.3
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 23:22:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798615329; x=1799220129;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lCdUIHjodjCi6Af3yY0mvQcWEXFiZGMIj5+7S0VZdmQ=;
        b=aEcUqMwlTY7Mvp7S3nwnJ2UEYfy+ySfFWrKL/2hn9OhwHpSg7/TKAWRVKWVkgQeYQ3
         Mmm3DUN0zrQ5hLLwwRZiL463h1rvMA1PWTCAsrZJCyqlr2BfkH+zcgGZg8DJCpVOCqcI
         hNX1UDrAfqUf/Xxs5k1di3Z4oBXYa7Wvxl12OGzlMpNiAU+keDOTnb1hdDlo3W81uwHm
         GxrSIwuWxLx4CwF5RqxVaHIfvwwh9qkgDD5y8UOiPAITTzsvPO9UZ8lKso75MEzPmCtX
         rfSytNjLHKpMLDER85gfjBmHgc4NzOgF2P6Qbd7Ts/BSKCAOaIZvpm836/l3OfjLkA61
         LRJA==
X-Forwarded-Encrypted: i=1; AL+hErEKckuVeH6R27IbfMK6IRhIcZqMQU4hLF0gr4fJ2qPgEOalD08GhM/+JezLEcyDL2tuIFHK/Eo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHET9ep56tf7hOGenXEKJ1H/iKk9cDxQ858XVQBrSIenBjS1zlG
	ctvJNIIQuI114fOaVEoi7NNR6zaHDeZiXl6kSDIWF+eFawfKZuslR/W6ac7yW8OB3PsouG7DjnG
	zyDNo9ic5CDNUFhwxaNqktZijGSRTFVo7fnSoNd/MnoI+C0movPNum2LtaJY9AqBSCtvENq1Qow
	==
X-Gm-Gg: AZFdTZfpdnHONLZQ/fecYGWLMK4GQn4CqPmKJBHECXEXLV9FBHX9u3rsDl90ZLn7c8I
	PsZ/XAYLF82t3wu140DHcBE7AyV33gy9rcbOuMC10XaRenQZnKuMCc/5Q5H6y8aylq6QIdTHPPM
	N+VZ56Se4/ydZek/6BUYUEFeS60JL3EkeiAaxCTTMc08u1b1JVqq8lkWgqjhL55y5p3ysSGDu2T
	Yg+iz6P9jIL8ttBg2qmL0oM73wTq1wO7ZnQ3yRn6Sn4KGzh5qHRSKZc73jQVMClohz17EJPifPY
	T8yBTbNbH8Q52J2HZBleowJq8nXB/Yp2VbF1CrHJqS9gpASQ+r9ubmUz8L75lwxOaYwsOjVL5L9
	y4LWYMvz5KTPUOOt7XQ5fBAcML9ywXMqMr+InYrUckWni6w1MVdz0ahGDg6fnxahgs4UpDuzkU2
	bHnVOqFJnqEASljRDf3HMOKir8zd1I2JDkqE4H0rjulvRPUDzvoo913gwY/lmg1vL3YGfdT2Loj
	3bhQrz3jLg3cPmPcAitOEGvW1/6WROuU/B0yjsJ73YC09WQyW7y1aWUbVViF60fH5pj+PEHyP4r
	3wZQIqcx2Pdu5W1er4h5OJYTUQ==
X-Received: by 2002:a17:902:f64c:b0:2ef:d8ce:83e6 with SMTP id d9443c01a7336-2f771ac3733mr332302675ad.0.1798615328578;
        Tue, 29 Dec 2026 23:22:08 -0800 (PST)
X-Received: by 2002:a17:902:f64c:b0:2ef:d8ce:83e6 with SMTP id d9443c01a7336-2f771ac3733mr332302525ad.0.1798615328155;
        Tue, 29 Dec 2026 23:22:08 -0800 (PST)
Received: from localhost.localdomain (2001-b011-2008-0239-9eea-6db7-f2f0-74b1.dynamic-ip6.hinet.net. [2001:b011:2008:239:9eea:6db7:f2f0:74b1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a19dcd3sm222029135ad.11.2026.12.29.23.22.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 23:22:07 -0800 (PST)
From: ChunAn Wu <an.wu@canonical.com>
To: Dima Ruinskiy <dima.ruinskiy@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org
Cc: Vitaly Lifshits <vitaly.lifshits@intel.com>,
	Chia-Lin Kao <acelan.kao@canonical.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] e1000e: add more Dell Pro systems to disable K1 list
Date: Wed, 30 Dec 2026 15:21:24 +0800
Message-Id: <20261230072124.2122449-1-an.wu@canonical.com>
X-Mailer: git-send-email 2.34.1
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

Since commit 578294b8b60d ("e1000e: Reconfigure PLL clock gate timeout
and re-enable K1 on Meteor Lake"), the following Dell systems with an
I219-LM do not enter SLP_S0 during s2idle:

  Dell Pro 5 Tower P5T1270
  Dell Pro 5 Slim P5S1270
  Dell Pro 5 Micro P5M1270
  Dell Pro 7 AIO 27 P727270
  Dell Pro 5 AIO 24 P524270
  Dell Pro 5 AIO 27 P527271
  Dell Pro 5 14 P514270
  Dell Pro 7 14 2-in-1 P704270
  Dell Pro Precision 5 14S PW514270

The CPU cannot reach the deepest platform sleep state and the PMC
hardware sleep counters do not increase. Disabling K1 on these systems
restores SLP_S0:

  # ethtool --set-priv-flags <iface> disable-k1 on

Add the systems to disable_k1_list so that K1 is disabled by default.

This is a workaround until a proper fix for the underlying problem,
which appears to be a handshake issue between the driver and CSME on
I219-LM [1], is available.

[1] https://lore.kernel.org/intel-wired-lan/867b03c6-258a-4b0a-a79d-c67f35f60876@intel.com/

Cc: stable@vger.kernel.org
Fixes: 578294b8b60d ("e1000e: Reconfigure PLL clock gate timeout and re-enable K1 on Meteor Lake")
Signed-off-by: ChunAn Wu <an.wu@canonical.com>
---
 drivers/net/ethernet/intel/e1000e/netdev.c | 63 ++++++++++++++++++++++
 1 file changed, 63 insertions(+)

diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 6f85dab5c..38abab46c 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -74,6 +74,69 @@ static const struct dmi_system_id disable_k1_list[] = {
 			DMI_MATCH(DMI_PRODUCT_VERSION, "ThinkPad P14s Gen 5"),
 		},
 	},
+	{
+		.ident = "Dell Pro 5 Tower P5T1270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 Tower P5T1270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 5 Slim P5S1270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 Slim P5S1270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 5 Micro P5M1270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 Micro P5M1270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 7 AIO 27 P727270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 7 AIO 27 P727270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 5 AIO 24 P524270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 AIO 24 P524270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 5 AIO 27 P527271",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 AIO 27 P527271"),
+		},
+	},
+	{
+		.ident = "Dell Pro 5 14 P514270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 14 P514270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 7 14 2-in-1 P704270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 7 14 2-in-1 P704270"),
+		},
+	},
+	{
+		.ident = "Dell Pro Precision 5 14S PW514270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro Precision 5 14S PW514270"),
+		},
+	},
 	{}
 };
 

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.34.1

