Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584928;
	b=nHawCZz8t9aRwXPOrW6mBuhGUP1nrtbOVNVADWsd+eHyO7/JDBrcXWlXnpyqN3ebRD+q
	 bTVO5TfGMRjowfEk5JqMHrZKGL7SkCijOWiDPo+YZ+mQ8BPb6/SwKPcSgBIJpoO0tvvq6
	 X5Gn6sTQBLYy3KrS9ovOljKDauw/+XxSNjweg3PcNLboiC1UodcLNu25sSOCSmN1bsVg0
	 FNQfsx+1CGYkLw0QbZdKKMwmkedLiPLp/JJtQD8mJvQXD9PhcWjfdWgWVb4adzmL57KiD
	 xKWLNQQ5o5JjSInISvaXHH3AgIh47xZQ5ZOFfn9INYyf9jlAUAM+Ua2DTTdnybH6EOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3TFw35xWbduCPfUTdiLGbNxn3l9+JTDjv+aU/5yo48s=;
	b=awwrNg7KIoZURJ6Z2sEGh4ekvJplZ4A3lmXS09thJLAwi5vfIC+RyU+c/5GICDsP5ntF
	 ZLz6ym8eebJzP+905KlmGjecN/imSYzfLQI4pl5ZENAQ056irSEYkYHodADhH5JDZuu4M
	 0I7/bZq8cWlNFABlvGHu7RAg4kCItClFU1H8cIRRk/guE0y1BGDaIKLEXWH1AyrHoP8ZJ
	 1sK1KhU2KmVRWgE8PenQ1vkDfKMjloGlCw/ZM91XKqrLEvj4LOIBJw41GTas7mJHbaxX8
	 7202/5MTRFAGxenzqOaNixnIkUN8rTtyc/3dVyR3gWtP5mKg9SKGpN6mA7xeX87m6ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="TBLw/t9o";
	arc=none smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A1C8606A336
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 19:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A1C8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TBLw/t9o
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3aff86b9d91so23055141fa.2
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 11:22:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796584925; x=1797189725; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3TFw35xWbduCPfUTdiLGbNxn3l9+JTDjv+aU/5yo48s=;
        b=TBLw/t9oeFIRberi4CLI3VnlFCxru/4skVdgICDmIo+CFKA0EUCkdN7CSyxpe6VZlc
         ALpyiGLx6A3/443SRALUowzYuVYL4U6i8RreQlUgvrqbl4Q9MvxvrgrAajztRVXF5plI
         PDXxN3fbSx6cWCEUKzzUjlnOJ5+FnOIy2ygIACfA7d2CHtOdpNOBV04DYEXimK1Wn9mL
         wUsoi84jgqinSAvzWdFD7+34/P3sfdYU4YbVRuPuidG6sH7xo7bKigJTh7yfXMfMk6kS
         Y3MNzo8TtzpMPgOokDS6TWqfVIntXaiLf4Xy5VINJOnPMWsyoPM41LUpTXT39Xgug49N
         GiOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796584925; x=1797189725;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3TFw35xWbduCPfUTdiLGbNxn3l9+JTDjv+aU/5yo48s=;
        b=1J2nZxfUOMn84FGnIJnYcU4EVFtZoSMtkcL996fu4KJcnJ82/2tpHJ9GXtBnnTHCII
         1t+XVQxJ4fSmkVNIJPr6p6rUZIciPUvZjZ5rcKM77cG0JWrehIfuNOc3zfLsXfwW6eQN
         QCI1vzWrwKyA9SW1y2wO8wWJbfQWwQ9upOoXJL/hHa/Dgw6ThW1/LVUPapktzWO6W+yN
         O6795ZVozNK1oRmds+NsJPXbP21hVcdp8fhO0vVYnvjG5cMjC4CASuojGQZT4CMu7DWI
         ArUo6TfVCX3wdhZgAItcwEuYALC4n2uefopHpAhiMketBuP6oFLinnvIWLiMK9HpaatU
         +JOw==
X-Forwarded-Encrypted: i=1; AL+hErFmtKQdlLqcLz6VBKNA1Kf6O1+BL0w9N32VHdUzEYSRS/yTBojTttQ76XmbkiDszcjlQlSkfhE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEC3RGog4d397RN9KwThlPxASc0CuR5hC588Hm8idKX5MloMaC9
	x+h2DGH0TNGW2KIVfDpyZUAVzQqTivwGX+4fBpwjZSFqw0qkk0QT01Kr
X-Gm-Gg: AZFdTZf06r/WbiGyYX+L2l4Pdw1fMLw+biqGQwYvOfC6Z8hyBNlmAs1uigJODRqsmQL
	IzC7qAYr23WBOZb7zh17ePocc1uhYUN7/9hJCtfJ259NsJ6VkbVJrQUB5rx+8C3bGr8ppJ2c+ZQ
	gnqEjcqQxuuXcMMViMZaaw6dG29VSfx+eQSbzKou/v2n8jLMQo6yp+fNxZ2ntTQuWHR8CLfe/Kj
	gNoMa4X5n0EBmPoWlyAkYc5/SL1SQQCzoP9Gxbe21Gdl7iXCIzi4IMEeyXNfXoHP5vNzeFspGLw
	d1DDy30w+Y5YLI/UXCkOv4d/Bt/+9QUnvGjWhUUBplsxjN8WVtKp+sQ/Son0Ne4Q70gXHQZG3ni
	i4G0ONnfXfP85V1RjorjOA3PDdS63MHZdH437w+sWPSRl0psv00scQSytk8z2H9/Zj9zLB/CeOy
	CNuDomjwSQm4qClXfL3Rkf6j4MCsKjZcxELWwN2aUdp4txOdKZDms0MlnBWF17wcG5sRm6HqvAH
	G6UDm8yHl0HfwZcvoGluh5k+vh+BSY/fCHHKtTiqg0EgYMTgC56or5q0tFgaDf8FBLcdpNv63kg
	tBqMAxgXp2GeTg4Qt28klW/C3ZnhqSQbpCnOeytut/aPHZO51fyqkebLVOKyCsHgqwHlURiuXQ5
	ZeQ==
X-Received: by 2002:a2e:ae1a:0:b0:3b0:2508:20bc with SMTP id 38308e7fff4ca-3b025082880mr3243971fa.15.1796584925190;
        Sun, 06 Dec 2026 11:22:05 -0800 (PST)
Received: from Thor.lan (nb6bp2luucgh1ubvhqb-1.v6.elisa-laajakaista.fi. [2001:99a:a58:9b00:9119:221d:45f0:de83])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037d8608sm29446781fa.30.2026.12.06.11.22.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:22:03 -0800 (PST)
From: "Maxin B. John" <maxin.john@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] gpiolib: fix kfree() of an error pointer in for_each_hwgpio_in_range()
Date: Sun,  6 Dec 2026 21:22:01 +0200
Message-ID: <20261206192201.389134-1-maxin.john@gmail.com>
X-Mailer: git-send-email 2.47.3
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

gpiochip_dup_line_label() returns ERR_PTR(-ENOMEM) when kstrdup() fails
to allocate memory for a line label.

In for_each_hwgpio_in_range(), the loop increment unconditionally passes
_label to kfree(). When an allocation fails, _label holds an error
pointer, resulting in a crash as the iterator advances. Because
for_each_hwgpio() and for_each_requested_gpio*() are both implemented on
top of this helper, callers of both macro families are affected.

This was reproduced by forcing the kstrdup() to fail with CONFIG_FAILSLAB
while a pinctrl driver using for_each_hwgpio() dumped its GPIO lines.

Commit dae739137441 ("gpiolib: don't report -ENOMEM for a requested line
without a label") fixed the case where unlabelled lines returned an error
pointer, but a genuine kstrdup() failure under memory pressure can still
return -ENOMEM.

Don't pass an error pointer to kfree() in the loop increment.

Fixes: 6fd9c9933475 ("gpiolib: use gpiochip_dup_line_label() in for_each helpers")
Cc: <stable@vger.kernel.org> # v6.8+
Signed-off-by: Maxin B. John <maxin.john@gmail.com>
---
 include/linux/gpio/driver.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/gpio/driver.h b/include/linux/gpio/driver.h
index 4077dc678cae..dd5a8b9bd3dd 100644
--- a/include/linux/gpio/driver.h
+++ b/include/linux/gpio/driver.h
@@ -556,7 +556,7 @@ DEFINE_CLASS(_gpiochip_for_each_data,
 #define for_each_hwgpio_in_range(_chip, _i, _base, _size, _label)			\
 	for (CLASS(_gpiochip_for_each_data, _data)(&_label, &_i);			\
 	     _i < _size;								\
-	     _i++, kfree(_label), _label = NULL)					\
+	     _i++, kfree(IS_ERR(_label) ? NULL : _label), _label = NULL)		\
 		for_each_if(!IS_ERR(_label = gpiochip_dup_line_label(_chip, _base + _i)))
 
 /**
-- 
2.47.3

