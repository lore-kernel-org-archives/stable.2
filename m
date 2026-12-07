Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796615568;
	b=vTf/9tpGMtt6FNlZXnYerdXLNdBSCAArH1Ew0n24xyfvYfir+S36re2zKJvGE/slJhH9
	 0WhftJLFLlrn1iYq9BU8gNQGNWtaeq2MyBX2BoJcQgNOxQY7f3EU1NBw7dTvSP5IqDl0v
	 MoAl5STQMStfPIE0YJw+bgAV9M+Fnx3fuYM8wLBCfRakCzpfDOziex950JVVV0t7DF5od
	 PgqWiOuUU4edclS/PI/EOk+7DZc8EPbrgHcsBo7DXXhPAqqrkShfzUgnyYyTr9eetzNuA
	 OL02aD+PTWTwC8Q2t17tpj5M04nNQ5e3pcW07Han0Ai5HqyTlvjxXQQDxxf1BLOkSlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796615568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ythTO43ez4Ineb1ZOl1UzT2yCJV4nLclXk7mNvjnc2k=;
	b=GEbPibJyh7Hd6rymxLTuYh+jx3hNbS+cLsAFkXqL5n29G96aGe7Y0AAcSu5Yd6WbIaFN
	 hvKfWInYiKRZtAUL921TrveY04Oi5TMwpW399usYCxQoX+IPjMmtY/6rxaaPlD1QsQ0+b
	 Ubdz74tJjGBQ65P9Zv9yAoA8/Pf8PtcEM6qDHUWZ0kBr1ArkdrI9stkiZ17LYYBMT5Zxg
	 i64PpnRSxSLx6ue5QKVsPE5k/T+qI7HqjMMSsIZBcj4GU4axLClwYnHkWh2yrncSWzDmH
	 RncjlZUE6QSR80uXeGwBNJwD/2xhNWNLsUXFQmI50Y2Kvhaefnzj+PeVO26ARWhamPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="b/lIJIMk";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AAE6606A326
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 03:52:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AAE6606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b/lIJIMk
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386d1859e1cso2807578eec.0
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 19:52:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796615567; x=1797220367; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ythTO43ez4Ineb1ZOl1UzT2yCJV4nLclXk7mNvjnc2k=;
        b=b/lIJIMk2yFjV7qSa9W8BK6KoADQAIMLCjX1E+DI8Ag08lakMTU2+Wz73NcAyQgPOi
         W7L3RqFwJ/MaQJPxr+OIzKp5siBU766HmAo6yIsf5NafUQrb+ryTjkfk84nmcaqBpray
         VvGAadjRbMyodDasNfvQkdX4W22+VQwkS49HhcULjYKYR4PMi13sTn4DWLc47hMgFHkN
         jt6viAmcWYhf4VoUCAu2ogRvlWexHyY9mBSk7Hg3FMBM5qfpZwExxyBnbmu5sCTWQDYS
         UAPjSBiHwb6wA0eLmMI2Qk/WM3iRMACza3YUNNEwyhcsXG62Vi2DMB2sM0UVHIlfHowF
         ZOdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796615567; x=1797220367;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ythTO43ez4Ineb1ZOl1UzT2yCJV4nLclXk7mNvjnc2k=;
        b=XBxj11qjtl/sMjgC+pxgCsvBn4vqH/7s53vqa3OmyehLkQ8u7F3jMcJqZtpOYpV0nu
         cIdiarNPVWfhbJBVI4h5IzdHz39mC8eVm0nGpM99jEsMYjNrRUHDN2ZxyvjbclhUxidE
         nh76z4v07og5hduLr6f0aVRk4i0PjSLcG6ePguKWASTcGzYhoXWHtT23lbKQEPATy6rJ
         OmPubIUxAJ70D+XRDFt0bk/J06YwXmxvIN4xUDTslcXMLiAwB132UpuRa/S2XW9G/OLK
         IgvVnkfLosd7XEwb24uJmpz9r8BvipS4blmgzGHLKf9SpiRljZ39TTt9YSebD3R4dYv6
         j1pw==
X-Forwarded-Encrypted: i=1; AL+hErEQeBBg6wFJP4Y61Q05MXBv/hCYCQvVWCYDjBoT/UGCHvvrReSnAdSdUZ44loukpwAB92UhVpY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpVfCURVbfmd1qJ0+2SQxl8gITqL0HIJ5m66VA6+rLhnEqiolM
	isUJZ5p0fJ1O18tMVvcMfBTH5FkR3p+weHQxBK5TiARanV25JvtnnKZKz686qGG2
X-Gm-Gg: AZFdTZcgRh46mo6BvlcKl0tusrWRaz0f8JwVBCiEkbjwP4lAQwBLWksZqu8V9UU62Rb
	ywfH2ohrWXYSLjtuCeZYtryYwP0L8+VcMHoXBKIkoQmb2xgEUmIZf+JBTnypPnQImUKKw7rXgpA
	H+s5m9R42bLAY9shmCGr1M+ziAHkAlI/VDBJspedCHAF7p8dUZBmxaE0QAiec/Lwxh5Px3g6Zx9
	/oQvwQN/P2UqcXkziTata79VvXNyduTbokGhdyhYlATG7VT9u3lBjpRAQBlPNKtSx/9jsHFwGiW
	JL7gd6AyLwHWYc94kOS4ta9X1RLAenZJy1w43G2mCRG5F2inn8PEVJ6s90rk797+G+jREU9sBE7
	eoJqHIJM+9xJPHB1dNJR/E4H+0FXBMdVZhfHFYNUZVf2JYZkkmJYxamDVAE2qDck0Rj51e1wP95
	YXhBYPVOA5FkSsEY8XFEn2dhzDCqxzUhV+52lguEXZ1JO8R7DDwN6ghX6uTXL0dVAFO+rgtHmpn
	MWmLLF70IcukQ6AWJAL3JyPEdyaKMQVog5lEn+uULHzhe45NDbrNMIIK1/hNn5pdlPtLMcL7LCG
	kV2ognRWs71SGiSdxm1XD3EjW76EO9clJlb4Ue8OocbpS3nJu98dgDH/GyfCE4Eu/nkrOJdyNc9
	o
X-Received: by 2002:a05:693c:810e:b0:386:b076:a940 with SMTP id 5a478bee46e88-38742e055a2mr13699894eec.26.1796615567423;
        Sun, 06 Dec 2026 19:52:47 -0800 (PST)
Received: from pragnesh-TP14s5AMD.. ([2405:201:1007:22d6:d2f0:3e7b:2410:a605])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642de41sm28360680c88.3.2026.12.06.19.52.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:52:46 -0800 (PST)
From: pg.radadia@gmail.com
To: Linus Walleij <linus.walleij@linaro.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bartosz Golaszewski <bartosz.golaszewski@linaro.org>,
	pragnesh <pg.radadia@gmail.com>
Subject: [PATCH v3 6.6.y] pinctrl: provide new GPIO-to-pinctrl glue helpers
Date: Mon,  7 Dec 2026 09:22:20 +0530
Message-ID: <20261207035220.15620-1-pg.radadia@gmail.com>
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

From: Bartosz Golaszewski <brgl@kernel.org>

commit ec963d04ca8651cc3738bc8e013b3ab7fdb95e3d ("pinctrl: provide new GPIO-to-pinctrl glue helpers") upstream.

The 6.6.y backport of commit 45d2055b0067 ("pinctrl: remove
pinctrl_gpio_direction_output()") changed pinctrl_gpio_direction_input()
and pinctrl_gpio_direction_output() to take a struct gpio_chip and
access gc->base.  Unlike mainline, it did not include
<linux/gpio/driver.h>, which is where struct gpio_chip is defined.

drivers/pinctrl/core.c only includes ../gpio/gpiolib.h when
CONFIG_GPIOLIB is enabled.  With CONFIG_PINCTRL=y and CONFIG_GPIOLIB=n
the build fails:

  drivers/pinctrl/core.c: In function 'pinctrl_gpio_direction_input':
  drivers/pinctrl/core.c:886:41: error: invalid use of undefined type 'struct gpio_chip'
    886 |         return pinctrl_gpio_direction(gc->base + offset, true);
        |                                         ^~
  drivers/pinctrl/core.c: In function 'pinctrl_gpio_direction_output':
  drivers/pinctrl/core.c:901:41: error: invalid use of undefined type 'struct gpio_chip'
    901 |         return pinctrl_gpio_direction(gc->base + offset, false);
        |                                         ^~

Mainline commit ec963d04ca86 ("pinctrl: provide new GPIO-to-pinctrl
glue helpers") added this include as part of a larger rework.  6.6.y
only needs this hunk to fix the build.

Fixes: f53dd26462b8 ("pinctrl: remove pinctrl_gpio_direction_output()")
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222122
Cc: stable@vger.kernel.org
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Acked-by: Linus Walleij <linus.walleij@linaro.org>
[pragnesh: pick only the missing include hunk]
Signed-off-by: pragnesh <pg.radadia@gmail.com>
---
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

