Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977103;
	b=cSF9Q6NeKNVsqDXYZN2SG+afOgnTmhKWk3jK8fmEe++naCKAbjFfMGgkb9nnB2Yqu6IM
	 bOT11f3SOrq424pbYh2TMyyiO1GsekzE9v1yzgmYxugnJSo1TZrWsD628yssdsBDC8pho
	 vA7nKBb3X4lrBQ0UpzYbubgVeS87TJV2B5FRQbBwwzTqO4TgNL7iBJLXYxezT5HDhsY3d
	 Bk2FU8XuLe5ymsS+lrcjQ2q6VxYTlnptbIWqSIBtHO4lSKDUdyrsYfKMRQPXkLAE9u26T
	 Mt8c/kr9EuxmsPaVdWreHNHKL3gTNMozVgOiEiDEBfAeHBlSnkIzPrPAf0/7l+Jy4OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zWr/cZMNnT2zHZ46p7HAJAFZK6xw+LlZTDKFKzHogdg=;
	b=aag0uu9cefh25UDGD1o5cZ1n6bSpQSL0+fv9xHMrEY0BqpEs3VzWUclKyCzVnrG970Zt
	 7PmdVF8Pj/jXjYuqjKkOb4qXo2xd8nxyYUOgKTRN8Br9Pyq+ZSiRLyNowR6diuNi7ArCx
	 Pm/1AAgj2E5f5MRW2nWqLg09mMBRKYX3Jc5YITYcmU4RtkdO2zHUOyT/mWTcKEi+02h/M
	 4vWJmhujX58TTy6ba4nOoWnBnA87HNys8C4PZ2qgi665V7RIKzx/CmavniCK29tdda2jb
	 avZDQoJdxkL8/9UYkCrC/KJ7iO9cUlsY53iuQNl/5WifFJOJO6kOqdM7V4qk4I24lvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Miu8VJUV;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A091606A325
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A091606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Miu8VJUV
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f04158d3cbso2610895ad.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 00:18:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796977102; x=1797581902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zWr/cZMNnT2zHZ46p7HAJAFZK6xw+LlZTDKFKzHogdg=;
        b=Miu8VJUVw+A0fgi/5PAHyg0nfAgLd3cGDiTqI3gZny61GEwZ4nU7vNgHItxpZnhf8f
         VTVkuBaDyuPXhaavAMIhugykpzJGqtRgQ633yULM6sJ/1z22g/P0M4X67Tvmo5n7R1lH
         2+/GDgKiKnXaASl8/VOTPPY/aZl7GTxUkSE8uNgYNgaahjRuLoozjHBEmlcgghB9TBd3
         D/3b7Vw6tBd88ewnSVeg1EAGMcQnPbpSqF6V/DYpi0Wj549XYQyyTQBAQB/NumlmFqVC
         /f/SRUxvQBVmxyT7fay7j6JEso2xIq+1w037JSBUYNp91PF/CWohs5xDXCtCMNVleHRz
         GDmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977102; x=1797581902;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zWr/cZMNnT2zHZ46p7HAJAFZK6xw+LlZTDKFKzHogdg=;
        b=f9pD8CrHQrmBNXhI2kGAcuTducdKo7v2Y7Rd/OI+Cq1mrkis/Ig77U5bwlSrSPpu0z
         50ybXVaqHnFRfbmx9pTR+G/F32jYAGTsWsV8yd7/kIZhXe3uJxzmZO8S7qWOHRddqFGZ
         9BGDZRBeDLizsTDdxw+TTumOZ4ymyt+r/1oZqau7cIfl0eVSCq5DLua3sbVL9YnSjpY1
         JoRsxmUUnwKjcUXS81XZP508OVrZH8qalevRdf9DOmiM8aJvBkhmkVMO40Ra9HT9hL4m
         Ct8AnGskHIVZVmaC4Ejbz/+g7KyhflWdOkQkhvFqdpOY4ZhrtXdSdYmTP+MJh7PyZ7om
         Lgcw==
X-Forwarded-Encrypted: i=1; AL+hErHVcI/WrQZYesmNc0MI5s6+puh2jcsC32HkKUjGxLzTJIAvQQ3AYm08zcjB9SFjYAxfJC9ciY4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwGCgV4iYUEs1cA+Zxgms2gTu5A7GPO/PR8QjFBw7Iq2CS58a5
	XZe9nVEHFRpyv6fOG5AcHG1VfK37LNd6JSWZQPD9TG04ujJ0JGJ9Mkfa
X-Gm-Gg: AZFdTZf9kR4L2eB0A5RVokzEquQuNp6CTyN1svMvtslmyflEgd9JjvjOBnkhFiGqLIH
	XMxMMTseLJOZtpdaJMpwHPjT5Dxa5A1c/PG5ucs2XCNDpWHgzFmNlUGOLVZ7NBi03j/AbN+saYJ
	ncwk/YeQwFNmftpvDa+EvSpcCrHp+l7O9Gh5PMecAAWl6Qft9yRdhRcyBZs8b9GcTTa+v0KDY8H
	R1+NSg8ijbL2GfBChVoDFp99nMAcBNMJynR+8FKBCvpzdzmsTe4VMvumYnlLJn+Nmz1aa/wlTW9
	8Pnv9B010J0yOTYfGBRvp8qQ3TGn9ZGxvMvMm4lTTIm1CDsraw3qJMfvSp//33H0DkchbqrXypX
	aR54+P6wLFOKgqSpmVMUOppqRN/AJjwl3UVtz3ujcfTwiEYfyVz1Ks0iKKtntAtBf55BzNtcGhw
	vsFjiO0G8IdrwnmsuOEug/Nmn2wB3uJZI7AB+Mm/vM56dyWm5MIK/gLv74ujMGY7wK151pGoO2i
	tvAEIhppxMec9irpd6Zo6gLUhqzrnmRKYKi1WMuKZy13GkatjlYuB7+xQG1StGsrrzsXfPUrg2L
	F+3cPTsKphKp88gRS68CS7A5KK9YdNl7Pp/aVMA/Z30RvqKiRnS0ItHObcVVkg4FUR7ta5g4w1Z
	kalW+AalB67JigB+GtmOC1bE7+QY6pyuRMPeYxDEYmixwkOZcLgk=
X-Received: by 2002:a17:902:fd90:b0:2e8:e17d:c8c3 with SMTP id d9443c01a7336-2f47bb300dfmr18905165ad.62.1796977102294;
        Fri, 11 Dec 2026 00:18:22 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-46-137-213-216.ap-southeast-1.compute.amazonaws.com. [46.137.213.216])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9910f5sm11370715ad.37.2026.12.11.00.18.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:18:21 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Paul Cercueil <paul@crapouillou.net>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-mips@vger.kernel.org,
	linux-gpio@vger.kernel.org
Cc: bartosz.golaszewski@oss.qualcomm.com,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodms.org>,
	stable@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v3] pinctrl: ingenic: Use raw spinlock for regmap
Date: Fri, 11 Dec 2026 16:18:04 +0800
Message-ID: <20261211081804.560878-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211024602.514080-1-shanshanzhang711@gmail.com>
References: <20261211024602.514080-1-shanshanzhang711@gmail.com>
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

The Ingenic GPIO irqchip callbacks run in atomic context: irq_mask(),
irq_unmask(), irq_enable(), irq_disable(), irq_ack() and irq_set_type()
are invoked by genirq with the raw interrupt descriptor lock held, and
the chained parent handler enters the same raw context before calling
the GPIO domain.

These callbacks reach the MMIO regmap through ingenic_gpio_set_bit()
and ingenic_gpio_read_reg().  On PREEMPT_RT, the default regmap
spinlock_t is sleeping, so regmap_write(), regmap_update_bits() and
regmap_read() can sleep in this raw atomic context.

Because the MMIO bus uses fast I/O, setting .use_raw_spinlock makes
regmap use a raw spinlock.  The protected sections only perform short
MMIO accesses; behavior on non-RT builds is unchanged.

Fixes: e72394e2ea19 ("pinctrl: ingenic: Merge GPIO functionality")
Cc: <stable@vger.kernel.org> # v5.15+
Reviewed-by: Paul Cercueil <paul@crapouillou.net>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v2:
- Add Cc: stable because the fixed commit is present since v4.20.

Changes in v3:
- Change the stable tag to v5.15+ because regmap_config.use_raw_spinlock
  was introduced by commit 67021f25d952 ("regmap: teach regmap to use raw
  spinlocks if requested in the config") in v5.15.

Link: https://lore.kernel.org/all/20261211024602.514080-1-shanshanzhang711@gmail.com/
Link: https://lore.kernel.org/all/sashiko-outbox-262402@kernel.org/
---
 drivers/pinctrl/pinctrl-ingenic.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/pinctrl-ingenic.c b/drivers/pinctrl/pinctrl-ingenic.c
index f4ad9bda92f2..37adf3e126fa 100644
--- a/drivers/pinctrl/pinctrl-ingenic.c
+++ b/drivers/pinctrl/pinctrl-ingenic.c
@@ -4394,6 +4394,7 @@ static const struct regmap_config ingenic_pinctrl_regmap_config = {
 	.reg_bits = 32,
 	.val_bits = 32,
 	.reg_stride = 4,
+	.use_raw_spinlock = true,
 };
 
 static const struct of_device_id ingenic_gpio_of_matches[] __initconst = {
-- 
2.43.0

