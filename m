Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798816212;
	b=twAbqXb6E2vaXkrrL1RNLmyncpxrguZAAmsAZYSkRongtZAkM/6gJ3RtKv5dshc+hfyR
	 eic0WxcI85riJCKr2kJtjAKmUzSy3BCLQzmil1GbDiHy05JDgjb3s1hj204yUqYU3N3B/
	 bfS64YUWtXXoTcR3Fv9U+sOYjqHmqxYeBlFB/AiWC5bYTK0mcpzfIUv83mIPI8xlrbCO1
	 1GYcbaq4rQ3O1fqrSJq3QHG/uE8Xq9pvmHSzqKDe3vdfrhr4ur/L4ySrhrK3V2NyHbRtg
	 b9DvwYJf686kONtnjWx85IgNttWcA6lTi1l30OGatJFOb8wZ6dwnGtwlepBi1iOm9NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798816212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L5qNqjttJH4h5CkrpxxNSCLF33mOXof3mZheRiibVKo=;
	b=qLKlPBpfqFUuNDKpt2kwo0abhtd+HIWm5PS8AzkXofX+hrwChE+imbdeoPGE+DEwVmC6
	 yV1eryzVt6JPqQHTm+Rhd9pS3dSI16xeK/eHxBTE0sFCHjYbkmZ9HAJXTA6mNKdFejVKt
	 rT6Sqnm2AE6pVW+eAt1Pz3weJ8wGMj5IcmHSp+JRAHdQqZzKkNLFbH+8EuCiUPBeUYk+7
	 N/GCQAoBr1QzZDDduCbTk8uL6lmZYXd5o9UKbpho7IRTcyYaS1oNJGbHjv93PU9CGYsM+
	 8qBWpOCqiH6kHB4dqxpgPQyY+ZEKz2HN0uZp2GT2y6NmUleE9de3ZSlLDw3jBOq0nRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EM2uQjXO;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E231606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 15:10:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E231606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EM2uQjXO
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so51536295e9.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 07:10:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798816210; x=1799421010; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L5qNqjttJH4h5CkrpxxNSCLF33mOXof3mZheRiibVKo=;
        b=EM2uQjXO/qZjNjQl3BJzYpk8XyyjDPFLK7KZYqnAsQu3iK9q1ox7dwUGgOasd4KMSn
         +ZrZxZspZbqcktwtb2i45D6lfVoEBSTguvVSXvpiVoDJh5ykb79JvWMSK9W7JVR3PKrC
         2NYxrp6FdXSc66pFmNroezldEv1SvRm9R9YQ6P7rg+9q/XdU6C2zsumfyloifWxu2P2W
         zqgK7+TSUO6e4UKIAKGDxYLO+ejzLKTdYBtl7JBFOVV7gna60F//HWiS3REQPk9XMpd9
         ScKN2Ou/faCayys2fTdNirrqSlSq2yMNWzjTG9jJNEu7Y68uBdahEUNQvr+L32+zN1fJ
         BpwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798816210; x=1799421010;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L5qNqjttJH4h5CkrpxxNSCLF33mOXof3mZheRiibVKo=;
        b=Jr4gQCWp2s8JHBE1Un3qZzehKmuRjGE0oEHBTht97wjDpYYGJupFddQtl5EaAAi9mI
         9BYIAT9HC8pqRbrNZf6NsRU1TW83ugAQvUOMZUGdTwCQq9dzWNN38d6mxVsQ5MwjES92
         JxVkgNo3tZHp8dei8abMkybvgR3UpEaMWPJFEhVudNq/6M/M9Jf95ixqeLWxWiiHR1zM
         e+oGIwvQyWemk6EM7A7X1nvUfKd+ePpuEsNsiXNOnBIpqBWLbNwb1yWOYiQo+WdyHygE
         6j4Uwzn/scU61HBkn/sJbLF43olddt3e1RXdFD1mRg4kyaN1z3B2+X2lB0Ktcr83EaAY
         cRuQ==
X-Forwarded-Encrypted: i=1; AL+hErGjkblzzpPYxqqVjFSqSFhMPWKfm5SR847UNhJ82Qa74dVjP8bv4u7TS9fL4LH7DnmlSWZ9RO8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOcgz72+1j0j+YJ2RMWCamWAV5ZvF7nxqYO9JwYstb35e+C2OK
	wdRfMBB5/hqst0iRHWrDjNj5NV0+UWsKZ9ndKV7CjO0eRrQ8BCq6R7yN
X-Gm-Gg: AZFdTZeZAA8PCxIH3/R553cvkJDS+1FW5M3CYrt2bfysKMemq7TT/miv4oB8WiTYVRp
	eZSq57dNt0xbqcY8DNHksJGv3w0mZQM77S09kMy58ltUc6RwwBnBZW1FXTgs1HV3FW21IrLpaAj
	Ez5IX2YDwVvO8b/S5PdAUQ9QCmNaQpQ0J1O9xQVLVOFObredb+OckH89gxiEl3RtLWKLU2WNEGh
	2+7/D/C3DrYNMWTnZEJ/hwgW42ShA5PgrgZJhfoF4RCmgvgbq5+HpXkmqKMKQcqPYRlPxByQAnQ
	RTgIcxDACB4+6RPuSEcocojlypDgwlbfRDvaS1FgjrOEru2BVCZ0ymDKPUpKlyUfm2ssBLo69d8
	xHVXa3jPysVEYZxthG07Cz1/0dpnOvrKqlYaFOa1Ojg4F+kO3XMR0ajUNkH0B0NhW9tPLRJ1ay3
	cXw8d61U7y5m5MxnW5ifsWHX9rdTsUbjixWTYHtvxRlvCVIfhYzxgbG0zlCzdYW1JDl6FSmAYw9
	7AzXvnTC7KFl11WDcAYiglu4IZL4ZLKVgFY0OsuC7jqrBCZpkWX3u3/jXlJbJkUsThIqVS8+PQs
	XJSal1UHma202GIenFKwOKFcWPu5/WJ9WQ9vfBdye2uTjpgtKtsuqW02KXtELXis/MzSC5zPLnw
	0sR0E/2k5fXPVDjmT
X-Received: by 2002:a05:600d:82c4:b0:4bd:b66a:f585 with SMTP id 5b1f17b1804b1-4bdcf8cc7famr537934435e9.18.1798816210540;
        Fri, 01 Jan 2027 07:10:10 -0800 (PST)
Received: from user-MacBookAir.. ([79.117.177.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad3e6esm737438505e9.2.2027.01.01.07.10.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:10:09 -0800 (PST)
From: Constantino Saviani <brainlessvibecoding@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Orson Zhai <orsonzhai@gmail.com>,
	Baolin Wang <baolin.wang7@gmail.com>,
	Chunyan Zhang <zhang.lyra@gmail.com>
Cc: Wenhua Lin <Wenhua.Lin@unisoc.com>,
	linux-gpio@vger.kernel.org,
	Constantino Saviani <brainlessvibecoding@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] gpio: pmic-eic-sprd: fix interrupts of EICs 8 to 15
Date: Fri,  1 Jan 2027 16:10:07 +0100
Message-ID: <20270101151007.1029421-1-brainlessvibecoding@gmail.com>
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

The cached IEV, IE and TRIG values hold one bit per EIC, but the cache
is a u8 and the controller has 16 EICs. The bits of EICs 8 to 15 are
lost, and their interrupts are never enabled. On the SP9860G board these
are the volume-up key and the battery detection.

Make the cache a u16.

Fixes: 0f57b21300c8 ("gpio: pmic-eic-sprd: Configure the bit corresponding to the EIC through offset")
Cc: stable@vger.kernel.org
Signed-off-by: Constantino Saviani <brainlessvibecoding@gmail.com>
---
Tested in QEMU with the keys of the SP9860G and emulated PMIC registers,
and on a Nokia C01 Plus (SC2721, 7.2.9, out-of-tree 32-bit port): the
volume-up key on EIC 10 works only with the patch. Not tested on an
SC2731.

Found, fixed and described with an AI coding assistant.

v2: Use my full name, no code changes.
v1: https://lore.kernel.org/linux-gpio/20270101143316.970881-1-brainlessvibecoding@gmail.com/

 drivers/gpio/gpio-pmic-eic-sprd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-pmic-eic-sprd.c b/drivers/gpio/gpio-pmic-eic-sprd.c
index e8b9ce5cd231..d577921c3091 100644
--- a/drivers/gpio/gpio-pmic-eic-sprd.c
+++ b/drivers/gpio/gpio-pmic-eic-sprd.c
@@ -57,7 +57,7 @@ struct sprd_pmic_eic {
 	struct gpio_chip chip;
 	struct regmap *map;
 	u32 offset;
-	u8 reg[CACHE_NR_REGS];
+	u16 reg[CACHE_NR_REGS];
 	struct mutex buslock;
 	int irq;
 };

base-commit: 7744d7b5ca3e2db8d51101af766cf5dcffb75028
