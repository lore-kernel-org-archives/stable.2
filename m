Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957175;
	b=tcVdqCRc0VvuO7CqH7lhso76OWqz+H4PZBQ7Omk4S7EcSagRkBqLHAO8seCILzu815zP
	 8EPSdRIqMli0zRHOvXa0WPfPUEab5s6PYdQUU1Moe7eGbNHuopVOhK9mKCntY3a+zVxPY
	 B8WdLfniy2J5cs+ZUbDlIeA8TZ21k3vBXd041U6kNu5vglHlk8B6+z2QbWdpRVx8GFT9U
	 QgSXq1eNCBEmABhvQHyu1qPGALtFMpoCuTt98JjtzFHFE3nrno8lus6WwXspH0E70s3tr
	 //3Uzs7FuTSfmUPGxbI+aO9CS0+xLrnTW94JgX1vhUld/u2XAbOl0W5fMPdtGYuefcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FuJsanFnXqA6MDIgpaLbUAxwma/9O5F/XWQHEgH0WFo=;
	b=0+Dng/C6G/x1CgNJq1xgAx67HoT2n6AoWApyd18OV+kwhezNW15kPyD1AjNUqlOxtZY2
	 s6xR+qVPlUh4ImqArCiWP0tvsTbCrqpsx7peEhW+iQDbUI81O8bK5IPis8Vu+ct568H11
	 5tUhJeLzax1H0H08t6kRptrwoX4wvcyJiX4dPws0ICMCVrgilH5ALWNtsZX/+TMZpiEP0
	 IzxTrXS7GM06TwLz7z0tK39i45541tlz0hBu0o32njB3RaSKT+Aatd9hInsY7tDgM9h59
	 xO3o3J26LuJNPaOGVlqwJnVzY0ruPGaV9tKXCX8P7s6Miwugg8lwNlSz2VG3+0Q+Y1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rexXke6f;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62A76606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 02:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62A76606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rexXke6f
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3b4be95e0afso170326a91.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:46:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957175; x=1797561975; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FuJsanFnXqA6MDIgpaLbUAxwma/9O5F/XWQHEgH0WFo=;
        b=rexXke6f56TsOWlpoi7HsOH7Y5X1OtZApgMEW4G+SHwgdXYTfWlH3K/ch0qaF1bgYy
         HeJ7g+xTTZGdx0s357QGI8GvZFeljywAZHneNUG2TqTeuL/UrK/MXp5g8dIUS7XKV3Vb
         DCGUf/FRNAK9vwCyVnDTNCotHdrdEwXBrtH7xBfrhGTBmPXR4Xh6xy6desjudfuFF+sA
         Vy5/BULzv0s1i+Twc3xCJr+vzFxJ1wHoaQkrzeKllgvhEJOs0FSylacHyNMbARKhWECK
         V/tq6NLBwoXW7eRref06zIiC7cswe86twTCnWP73vDkcWrN0wNDHe/BxqUPctAJHxMzJ
         PhmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957175; x=1797561975;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FuJsanFnXqA6MDIgpaLbUAxwma/9O5F/XWQHEgH0WFo=;
        b=B7YFuCNzMs/iJDfcfN5sP0kjG8amvhchqe25DJg7NQO5UKtBeUyOCDEqdE3B6SJCt1
         TpLFcuuWJMVK+YnuOFMpFs/TSnH/GMv175f9IJiT3p1/ktLXmpDHdPrIs1HJjxOhpqrG
         eIZ4hlFLTeWfTYHV9bjegpS5AV2y2XrFZSO8imt4KJWCF3bPpdFY7qWEuml1dkSh2BQX
         mlTAGhkIVyxNF1Kf5uDLSQt+2A48juYhtDDPv9fUxlcVAFyCCPoU9+qbYHz4hz2dkaB+
         kbMZK3UDH6AcBf3P+Wg5wsud8AHbphosmoFMpIr/gLT68XKNmHKcQAr1ObcMg8WoPc9U
         N6DA==
X-Gm-Message-State: AB4q+uH5SqV0BZHp/wtGgmYxbfQR1PicLa1NA2PON8s7MubLnzVp5W1s
	233EqPzU58dvp6GijZiTh2RFKkk9CqjaD6LcoFzLqJ57NIsoN+URxx94
X-Gm-Gg: AZFdTZcZ7toxswvle+GvkxoR1RTr1YajwyFz5MbHGlc3N7WbYtaZl79FFBkANnGbl7P
	iDQrqk+X7mikZnoEtv6v3S1M4LIN+1V2wpeP2lVCc2nSLhf48qHgBTd2uqRVSyvXvhZOc0Aw0L4
	9KBEHi2cRY8T2bGY2jYqd0/BExbaL7o8FaEw46zF2SejDTg5sVkgGjQhAI8rTngoExZOnNBo/Bc
	9hj8SAS9AlDHCQtfVKdne+61DtBAoYlllrzQAezRjapavJEezmglrOJr7jGK/knF0TIZcX8swF8
	XIt4R8YSXJDUK5JVE6IiiENT2aq+LKgdVy4lcqt54tC/ghd7s0PSQg3Q0HERJkq7H2qws3HCu4R
	ti7JxnTj2Mp2Ne4P0H3s52cAOAoI3CMnUoUVZ5/zghcFEWyLft1GVSALJRrZO3egngQRz64tkV6
	LZTHGThvZp6B+rv+5g3jwyG41TyuXyE5a2uwywr45H2EvW3mUHctDE68zqQR8cyN/m9kJDKIEIl
	gABxM0bNH4J8sFebLmzl25PMvE7SJJ72PSYTxmHMUjhDR7A6LnPeNZe6UzEzzw5/ExL2qJ6ZBtV
	JIX41EV/Q+Jt4eiblYMhH3JDFI+m6XKX2eqcJTGpe3s=
X-Received: by 2002:a17:90b:4b8d:b0:3b3:bf8f:9cce with SMTP id 98e67ed59e1d1-3b8ba7e989cmr972212a91.35.1796957174638;
        Thu, 10 Dec 2026 18:46:14 -0800 (PST)
Received: from shan-YTG-XXX.. ([195.86.215.126])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf339f31sm822557a91.1.2026.12.10.18.46.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:46:14 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Paul Cercueil <paul@crapouillou.net>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: stable@vger.kernel.org,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-mips@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v2] pinctrl: ingenic: Use raw spinlock for regmap
Date: Fri, 11 Dec 2026 10:46:02 +0800
Message-ID: <20261211024602.514080-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210100914.417267-1-shanshanzhang711@gmail.com>
References: <20261210100914.417267-1-shanshanzhang711@gmail.com>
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
Cc: <stable@vger.kernel.org> # v4.20+
Reviewed-by: Paul Cercueil <paul@crapouillou.net>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v2:
- Add Cc: stable because the fixed commit is present since v4.20.

Link: https://lore.kernel.org/all/20261210100914.417267-1-shanshanzhang711@gmail.com/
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

