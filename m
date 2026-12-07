Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666856;
	b=XVZYpCa2g2y27+1U/ctvxhndK3nVAlIkHmqUXlAcxzt5CpFn7Jnwz5nAAToUAXrldjXp
	 NFvmytGW7iz29wlvqzhYTkFCDQPAxjbRAXJwHOBfUaAhjBF2SFIqQ3EoZWfkShd0R9jhB
	 dyjaVBQLTGHu4ApFGRBp0/Ox0TYV84V2Vbu1iAwOejucGuvTWSomYdFKIMoS/0YeVImZ2
	 1ahlFS5SXHKYxytHDv+cc9vI58t+0tMwBvuRxb9n+WimcrpGCvx6izL8radt/iqJ8FWSa
	 D6Y31L+rIVFFgy01xY/PNfJBVkHUlUBQTPAt8U0c1Kz8Ii6E7m6WjaVm+yHEO4eKXnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666856;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=aPUInFukMIwAX7SXOPw5+AUT0CV6gxyVEM8Ot7GOdUA=;
	b=VR7z3gLDf/Hq5vWGRaOw1Z0vLKD/UfzhSjpd5jaeSxmAWr9mybuLSytIpp9YH2Ds+jQv
	 yYNRcU9C/3oBAMWj9E9wOvdzOZeUsAeULWla3Q10ydOpEEfTpu8qLYqPAP0MFLU3W80ge
	 hE4RBEXfCabvrbLOT0V8HAjVFHGbtZh73w+JDnDgc3P43TjWoJdoE7c20BOFJqb+3h7kJ
	 iQVXJZprIQBBUlxFbQHbycacCiTikLUUK7h3uUKyyLdLFft50MXKvRNyw9i6QQMfLeXWY
	 GKyf+X2BdKWKHGr340SBl+Seuw8DCf11XjgzqIxDD9HLkQREVBhqWgkJ3UeagA6EUeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7BYRjWf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B06606A33F;
	Mon,  7 Dec 2026 18:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7BYRjWf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79AB21F0093B;
	Mon,  7 Dec 2026 18:07:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666856;
	bh=aPUInFukMIwAX7SXOPw5+AUT0CV6gxyVEM8Ot7GOdUA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B7BYRjWfOXYSLgXhU0sET0F/Kf8GVDv2sHszvPhS3nP/iJwx9XSUfcc6lELRyXYVm
	 VZ99U9OusCsZYzHLoFvsX2vENPhKSE772S7YsUAyzMeP7Z6lBKGL3djHN9DmFFT2CY
	 v84WgpUBqNyr/Ukqb4vkrTV5gAaRBIR2oTRaIZ3unAkqFTuIfPd717JE0ENAoceqoY
	 hr+Br0uLWxErQYIOnTxsrSSpOZr/nwELSPmpscOyPTWIvrmf5zt1Ae+pKU6bE50zb2
	 AStdZP/wxi3M7XU8BWePf78ihj7L/01wABOGzbbTXE7EJnuda0qVWyrSHuqPLl51sw
	 VbphHd6SMpDSg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	platform-driver-x86@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 10/10] platform/x86: x86-android-tablets: Put local pinctrl on error in Lenovo codec init
Date: Mon,  7 Dec 2026 18:07:23 +0000
Message-ID: <20261207180732.1253040-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261207175250.1097664-1-lee@kernel.org>
References: <20261207175250.1097664-1-lee@kernel.org>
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

In lenovo_yoga_tab2_830_1050_init_codec(), if
device_add_software_node() fails, the error path calls
pinctrl_put(lenovo_yoga_tab2_830_1050_codec_pinctrl).  Because the
global pointer has not been assigned yet, pinctrl_put() receives NULL
and crashes while the local pinctrl handle is leaked.

Pass the local pinctrl variable to pinctrl_put() in the error path.

Fixes: 0536b0372927 ("platform/x86: x86-android-tablets: convert wm1502 devices to GPIO references")
Closes: https://sashiko.dev/#/bug/linux-f105b17a-3002-408b-a74e-e61ff2e3e8a0
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/platform/x86/x86-android-tablets/lenovo.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/platform/x86/x86-android-tablets/lenovo.c b/drivers/platform/x86/x86-android-tablets/lenovo.c
index 52d96ae89078..e45188094f03 100644
--- a/drivers/platform/x86/x86-android-tablets/lenovo.c
+++ b/drivers/platform/x86/x86-android-tablets/lenovo.c
@@ -540,7 +540,7 @@ static int __init lenovo_yoga_tab2_830_1050_init_codec(void)
 	return 0;
 
 err_put_pinctrl:
-	pinctrl_put(lenovo_yoga_tab2_830_1050_codec_pinctrl);
+	pinctrl_put(pinctrl);
 err_unregister_mappings:
 	pinctrl_unregister_mappings(&lenovo_yoga_tab2_830_1050_codec_pinctrl_map);
 err_put_device:
-- 
2.56.1.915.g69d5ec7298-goog

