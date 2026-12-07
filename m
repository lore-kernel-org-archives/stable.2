Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649319;
	b=LRimb/43bZMJmVujjfaiSunzFnKO/dJJlJEtTjcvkKCNDG/b1SRz1l4krzNJQPbXdzcj
	 d+mt4fL4I8jFOH36uCDJuak7OrVSdqwIqSqakIyE6FbhWR9Z1J6g19CLwceV/fKKND1rC
	 aaPWJc/F/sJ9dVVs/WE+LUuTrNkOY5ZPkBQd12Ktut7211KC0T3291vDAUR6BSozd2BLE
	 sYaw9mhHNeUnhGpedwKkWa4bGnLcFQZnZvKtO4NWCuTl+em1ubkWVqeiiWLsQRzbfROnZ
	 aNt8Mrhhuwn0FyL5asiemQCyIjbUQxlAlW3z2I/QVacbS9UVAJYMq8iNc5c+D7UrtuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=68knkD4+Wa4RCjO9Un9F3DdztrFBtUfsmBZOyTlulxc=;
	b=x+4OxHXv4WvaeWMHxoARK5HJhe9n06pn33im5M/X28f/C6dttlKHTEq/Nkv+Q0kRseMy
	 VvgbDB6nL587AQcoTzP3oXoSs7wby9PWx1XITrkDSGIaAVlBRqg1t6qBV8wNui20Icjxx
	 7eEKL1CDxfxe0z/JOIaHS1vL6kDi5YSFnqvyaNSKYgnB2gbINi1KfSmJHdCewqRkhL5la
	 /ht2FALmtn6+MVkVPEkVypibt69j5e05dNsAPF1G9158WAWsvNGsgRA9nzrxrBvBbIEnN
	 nwzni4HxH3OZqJSpX5NpfPbWpMEMa4PDjmYrokWEiGZS8sa6rI0EJgb023VC1fVH9oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z3HPwdLi;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ADEE606A339
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ADEE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z3HPwdLi
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3866a784546so4650316eec.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 05:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796649317; x=1797254117; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=68knkD4+Wa4RCjO9Un9F3DdztrFBtUfsmBZOyTlulxc=;
        b=z3HPwdLi7xPVZ0rIBADogaLwXqqOLlXoXbG2jfi3+mK03+zl4YriNgkSz2Pjq+aMVu
         UuyrxeG9L76d7CnJcCFzenb5IMo8If80mWG64JtpuB2umUvRgMwqYC9z2k3oWS6rGoIz
         HBJqPR9JXMLwcBZXbuSmNwv0VtB//qQTMnhZj0rLjugmfhSUSmhYCAVOhxUtKF2vnHgK
         pPxRx2LWzK/onbboeTQ+xkg972yUkHfO4ZxxjiUfYxZDJxSv7puCyW2BEQtIxK5riNvE
         jE1GbfLzI6JwRD2iWu/kBmIQ8WjTzB0gT1Aq5bwAllxqis4vr7qYofxqFQP2q7Cso0do
         7X5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796649317; x=1797254117;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=68knkD4+Wa4RCjO9Un9F3DdztrFBtUfsmBZOyTlulxc=;
        b=OZ+DtY7YXXal1056pz9lw4O8lVJRFliSkEEyzR5U19SqIis6m77j6mB+qqiSrZrdWv
         T+ikc57B0jggB+L+6A4UiCdKWlDAShXUScQsibQnbJqj6WwNhlNIU4cEKWyvQSvVADfQ
         UctrqyQAVlkT66xq1nH7+Hbk++FtYlco9tHI/u6kxVUqmDHE3KY/WKrHnLJ5uOGw5iOd
         kXVMJFDmhzwn6Wt4nIvxhVezzedIqEkp15WNMaLIfAjmX9f425pYZO6zinF42r58gTYm
         UJKvMBB1PSa24Kv5zGqIvB6y3Q3vuOd8YrqtUZEoN6e0as/wE5ioiCTb8FB2DnSvt6ng
         NYhQ==
X-Gm-Message-State: AB4q+uFzoyoTsWTDLT4OD4vOFG7TszQ9cMDUtttFLth757l+qykr/vrS
	vc5YbB9PpoO5JApIWDm4T8yRqL8uO1WfoOMXc12OWpWieFfJZkHuSbT+vdExp9fV
X-Gm-Gg: AZFdTZfNBEi4mwkg+lXqOVqgMondVjafnkaLKd8fZpbrJdTEKotvoaClK+WibHA3imq
	eSLzs7tplR/jRJGiCpw0jyEQyGcQyoECHL7v2oTSsSr2OArRUHmymUmXBE4XsfvZiP9AOEe/NWH
	HZSNw2QwdTxoGOXVYGumUSpae4auXGdeObTt0dO2PUs1k2fX7V0zMBZF1zNnZ+szYPCwUGoZukG
	aCvaOo2NZL0uB1pFemrzSw44QvDDp13cQf4t0gV2xTsWSQ/fPARwq5YYy1LrE3vbphj0ErDZOtY
	ZCGuryLCLli/PaUbMKIx4PzPsa7+yiffHLKSHKmy8EWMymrJif8tx/SabpASfJGGKMR/UY6pzaz
	62nOyRn23iEgUo42lOK3WksmtJKbJpWwkB8/80Mcl4jGsm8mpCIzjy6nDPv2XCIuVo4cNGF/jUK
	VNAb75Di5DXl1WwvwAwnqtuOHJoLFCfO7II3xUT3VRuDRd6CKPAlcZhV0HXvbFaX5o6t1qMGetw
	6n9ZtJXmIK8g1gcoZ1dVYMXJ69mpSZw+sXYNAC1pyjr/+EPQPYEvwHrCJPlCqv3eupRdfjp1rQd
	uyE8rlJbBho+iKBAHOU12JRQcZk/zDK40UJjkwIOQNX1VceumZ5SmhbugRygn7tst758m//JT9e
	z
X-Received: by 2002:a05:7300:df04:b0:386:b070:6f1c with SMTP id 5a478bee46e88-387521080eemr15858900eec.21.1796649316928;
        Mon, 07 Dec 2026 05:15:16 -0800 (PST)
Received: from pragnesh-TP14s5AMD.. ([2405:201:1007:22d6:e559:6ee9:ddba:455e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm49476066eec.21.2026.12.07.05.15.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:15:16 -0800 (PST)
From: pg.radadia@gmail.com
To: stable@vger.kernel.org
Cc: Greg KH <greg@kroah.com>,
	Sasha Levin <sashal@kernel.org>,
	Linus Walleij <linus.walleij@linaro.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bartosz Golaszewski <bartosz.golaszewski@linaro.org>,
	pragnesh <pg.radadia@gmail.com>
Subject: [PATCH v4 6.6.y] pinctrl: provide new GPIO-to-pinctrl glue helpers
Date: Mon,  7 Dec 2026 18:44:56 +0530
Message-ID: <20261207131456.18658-1-pg.radadia@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026120753-purse-grandson-76e2@gregkh>
References: <2026120753-purse-grandson-76e2@gregkh>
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

commit ec963d04ca8651cc3738bc8e013b3ab7fdb95e3d upstream.

Currently the pinctrl GPIO helpers all take a number from the global
GPIO numberspace - of which we're trying to get rid of as argument.

These helpers are almost universally called from GPIOLIB driver
callbacks which take a pointer to the backing gpio_chip and the
controller-relative offset as arguments.

Let's provide improved variants of these functions that match the
GPIOLIB signatures as the first step in removing the older flavor.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Acked-by: Linus Walleij <linus.walleij@linaro.org>
[pragnesh: Backport only the <linux/gpio/driver.h> include hunk.
The 6.6.y GPIO direction helpers dereference struct gpio_chip, but its
definition was only included indirectly when CONFIG_GPIOLIB=y. This
fixes the build with CONFIG_PINCTRL=y and CONFIG_GPIOLIB=n; the GPIO
helper rework in the rest of the upstream commit is not backported.]
Fixes: f53dd26462b8 ("pinctrl: remove pinctrl_gpio_direction_output()")
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222122
Cc: stable@vger.kernel.org
Signed-off-by: pragnesh <pg.radadia@gmail.com>
---
Changes in v4:
- Preserve the original upstream commit message and trailers, as Greg
  confirmed in reply to v3.
- Use the standard "commit <sha1> upstream." marker.
- Explain the include-only partial backport in a bracketed note.
- No code changes from v3.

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
