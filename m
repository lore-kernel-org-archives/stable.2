Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796447212;
	b=ffnmvJGbfxA4YWPuLBeBl+rrg9RAIHQpNKl/bXrZg50Qy6lcKp7QlKeBS2kRTgYD5ACX
	 g8fif/om0Kcfb/R1ZwIFd2fxtcRysdGKlOTQU2MLjgBeMyFQ3LKYD/s1fPkp+Aqlzd89X
	 lwXpA98OszcYt/zdWz4ywroUbIah4z0D71edaE2zZ/OoPgq37/u7V4pGhJE8JLfP8O8u7
	 TKSSg9Wd+t4SEO1Zf87SB5Ul/9plXQbYLZGdq8Kl+qUMBCM8sPjJhUJU2OQxitPwgCdud
	 ubNjmEhMvt51Pqj0Cgv/3DjLahoXsfOMEVKaeCNTrPLDIYIOIhqXQva+nHyJ6pJgnmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796447212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qHh66OechZikSN79vy1DvqU3suerfQyyBhF+hsoNK+M=;
	b=0dErerE3Er1OFUabR/HWRZOH7JbNMkZgM3YIn6FnBHWkNFSTf/gnjq2kVYSCHAX6wSCu
	 GZvqeb2k11iPWpTgNKluE8bDaevo0tJ8nlUOWGYUrhAr8DDMHkCziHcf+3OopY7saDcK/
	 jWEpco7vvrU0Y9IIfT3fJbR8T4XP5BHf/pxmY8kGQ4Zj91U3qk9sqGVrUO8dZbuzm9iKs
	 cOo4G12i1+R1UZBMkLfjzaAqxW/RuY2KpLCkES0/acUDkiv3hecwkdcxAJrhpZ/2Pigd0
	 2ZqsWb2VhvfS+bYj8uDyKuR5qeMvuRiDH0roMWxDJZgePttaIr/wWbdfbR943sw2nCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0x6Q4P0O;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2DB3606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 05:06:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2DB3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0x6Q4P0O
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387486ad5abso2592595eec.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 21:06:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796447211; x=1797052011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qHh66OechZikSN79vy1DvqU3suerfQyyBhF+hsoNK+M=;
        b=0x6Q4P0OG0c99UnDtErKpa8lm9K0tEI0eb/ge5Enmqm/Y3m4glRxG4MrWBr0N7v/kV
         ArpuaEtSH/Y4/ZlsYQuz2av50nJFuPRsdhMvsodjPCPCz+/iFatnOHxxN73Ola0c6Bj7
         4yFsxTgcpaRm0pYO2goB7AxHcOUnYAZMoaSzb5pG073plIqZJf3Zayfk5FXuWq05ysB5
         CdQGAECyRmMrKWk2KT4Nnj9TR9CipiV2ts7deyhSiVtp60LlchlJr/QlrO539l+4SDm8
         8UFqWf42pxHssu4JxiPTSi0zANHIm//YaZqnjqgpj+QPiS81HdE9mkoqD/YfreKy7uqw
         3e1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796447211; x=1797052011;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qHh66OechZikSN79vy1DvqU3suerfQyyBhF+hsoNK+M=;
        b=tESc4ybqWRWvMp3kOpRYyyKHcnE7ngom+i9lbm7pX4ICVN6LBx4s/AGMIQzlVF8IKh
         22DSzz0SRGNH0g63nvqR6k0OffBWQ3HFeO/xXyrG19ueF1GM0FHWT9kLeCgkkKrPVPWY
         iQ0LaavwEbYI2QOLvj5aw5qUon4niqPQ6/k/bKmnEWtbHdkqaK/tzEbVuL13ZlfvPFsG
         rYRdyL4rn07fh0hONLy2apcuv6ROB32pdwGN3Dlgw5VO8mUf/yGvNSUMeJ47I2duWzD4
         JgvkFkqA7s+AEWDjM7fDSvkCQTFkS7l6eXaBVBJ+GpRqPNcEOkw7fraqk9RDbnIOd9qQ
         dP/A==
X-Gm-Message-State: AB4q+uGq8GS0Dssjq2NNqnaQMnjmJlbJDstxrD+yOvokXOymnEiCsJYG
	D6B4WpT74nSyh05PKpTYCJzDPZMvc6K06PuEtIvfpGcLfDVD/TY6/IMqrNFBAb/0
X-Gm-Gg: AZFdTZej4XGwYI7awDMICxnxXDxL5TeG+o2WMt0GPdzDZFAKzONkZF4xK/L5yjzWmIL
	2mqZ3boSVVsE3tD1a6cd1BeTRDis1I08NK4aBMRJ09Tyn65sE/Q9xzeiAi3aTEPQD+l0S3scWit
	O/iWzLnXnUeybHIriXl8pnARBX1K/2N9KQHDLfTmkajACBffkEZutEKOszmILT1lpz53hrXGQh0
	GruQvabo0zf06QoQD9KNAlWTIjuqPQIJLYIduP6hfQjN6uAso7T45y/jPUOZDJHKLNhNh6cTzSe
	pHo/xMkilUi/ygMumKG9Fp7Xu7JI/94rEyLkhcyzADY+NN6BuQfvSuvUy8/1YGQrjFzzmiTnx8V
	jz1BLayn/gnBJKFomCCjFPtjqmfrl5ZcvQxCWbCHkgPYyFv0GgCMqrMtYV5GCUqskc1x3LJ3WY4
	eErZt4o8oPourd25Lq+D9X0OXS3LwQ3L3eR6ijYrtSFhVvk3rhw1fXIcFU1CqJ3tTH3rywGst9T
	JooH6979YYd6WsnrnPElxsxpLFklEUhoJEn0cXStzpXq56zza+/Of9tbYApKF1v7hZyN9VHzdOi
	hGbRS9T8o1A4351Hw+DmoARigKV79iIg0HnbiH1wHQIXf/Busb35GHT4Cj2HIFKTlEPsEWmr7mN
	P
X-Received: by 2002:a05:7301:4712:b0:386:b351:d5eb with SMTP id 5a478bee46e88-387521608d7mr4123154eec.7.1796447210865;
        Fri, 04 Dec 2026 21:06:50 -0800 (PST)
Received: from pragnesh-TP14s5AMD.. ([2405:201:1007:22d6:1cf:1668:1084:6d8e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875226fa94sm13126908eec.29.2026.12.04.21.06.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:06:50 -0800 (PST)
From: pg.radadia@gmail.com
To: stable@vger.kernel.org
Cc: linux-gpio@vger.kernel.org,
	linus.walleij@linaro.org,
	brgl@bgdev.pl,
	pragnesh <pg.radadia@gmail.com>
Subject: [PATCH v2 6.6.y] pinctrl: core: include linux/gpio/driver.h
Date: Sat,  5 Dec 2026 10:36:34 +0530
Message-ID: <20261205050634.87948-1-pg.radadia@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: pragnesh <pg.radadia@gmail.com>

The 6.6.y backport of commit 45d2055b0067 ("pinctrl: remove
pinctrl_gpio_direction_output()") changed pinctrl_gpio_direction_input()
and pinctrl_gpio_direction_output() to take a struct gpio_chip and
access gc->base.  Unlike mainline, however, it did not include
<linux/gpio/driver.h>, which is where struct gpio_chip is defined.

drivers/pinctrl/core.c only includes ../gpio/gpiolib.h when
CONFIG_GPIOLIB is enabled, and that header is what used to pull in the
definition of struct gpio_chip.  With CONFIG_PINCTRL=y and
CONFIG_GPIOLIB=n the build now fails:

  CC      drivers/pinctrl/core.o
drivers/pinctrl/core.c: In function 'pinctrl_gpio_direction_input':
drivers/pinctrl/core.c:886:41: error: invalid use of undefined type 'struct gpio_chip'
  886 |         return pinctrl_gpio_direction(gc->base + offset, true);
      |                                         ^~
drivers/pinctrl/core.c: In function 'pinctrl_gpio_direction_output':
drivers/pinctrl/core.c:901:41: error: invalid use of undefined type 'struct gpio_chip'
  901 |         return pinctrl_gpio_direction(gc->base + offset, false);
      |                                         ^~
drivers/pinctrl/core.c:887:1: error: control reaches end of non-void function [-Werror=return-type]
drivers/pinctrl/core.c:902:1: error: control reaches end of non-void function [-Werror=return-type]

Include <linux/gpio/driver.h> unconditionally, matching mainline since
commit ec963d04ca86 ("pinctrl: provide new GPIO-to-pinctrl glue helpers").
The matching prerequisite was not part of the 6.6.y backport.

Fixes: f53dd26462b8 ("pinctrl: remove pinctrl_gpio_direction_output()")
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222122
Cc: stable@vger.kernel.org
Signed-off-by: pragnesh <pg.radadia@gmail.com>
---

Changes in v2:
- Add a Closes: tag for the Bugzilla report.

 drivers/pinctrl/core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pinctrl/core.c b/drivers/pinctrl/core.c
index f8d084f9f..66dbefcb5 100644
--- a/drivers/pinctrl/core.c
+++ b/drivers/pinctrl/core.c
@@ -23,6 +23,8 @@
 #include <linux/seq_file.h>
 #include <linux/slab.h>
 
+#include <linux/gpio/driver.h>
+
 #include <linux/pinctrl/consumer.h>
 #include <linux/pinctrl/devinfo.h>
 #include <linux/pinctrl/machine.h>
-- 
2.43.0

