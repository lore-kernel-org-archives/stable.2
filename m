Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254775;
	b=tJp4mlD2UN1NVuyxzFZ+lGAcPXFsf0JfOmXSYpGuLZuy6ZUG+trJj4aDHffYTlIbhSd2
	 DJohhBCZOG4NuJaLMfyK4KYfzRgwtyeMvV4WobISqqd0qppk8YGWlWrsNJqWWhwbJzt+8
	 ViQFko5jgb3NfuLHBioYQ9Ph04rpqNMLkenMyv02FV8O6dC/e8S6A+6LPi3cNDLMD4uQ5
	 z8lqQ7PUG5OPo1o8zlUk1mRLUrWb8TAm7Prf6lHNfbRmuTa/zWhphHCaFr1CNM+6sYQ6A
	 w+MHv4igYKnYEX2sv+mzJyh/9hpGTWPJvuUNb4laibUCI0IG92yR22xXV5ubJZk4wGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254775;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Z3MmODtaxBZLDcSRp5G6lURiRiU+2WIZb0ApXjiMTkc=;
	b=FR80zTy6af+hrpw/VAXdhLQXv26IL3vKtVoTScjAHLJvMd13ryKwKExb4W6i2hf2hIfA
	 cfBQ0DreJBC8cayxsCaDJ+EskTnL/pS5zAcVbIwunx7aLEzOKv7k2Dj+SOlMeQqDptHJY
	 XwW4fJYiORVWYxeO4b9oa+QJzWQHy348C7pOlrpGfX2HYbMduXLxkmmFpkqr6NYznDBXg
	 E6cfSDgeBbpQgYWYsmFiCNal7fj0E+BKaW8Q5FHT2vLf01Yd1pmsV8j6cbmuy1POGeCPI
	 2yHOzqseWA7yotByXI+RL+4AAzivD2GOhbribsiY82AyDv/E9+TmEfPFEv9rih/WgXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=D5SaEjZq;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2FE6606A31D;
	Mon, 14 Dec 2026 13:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2FE6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=D5SaEjZq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Z3
	MmODtaxBZLDcSRp5G6lURiRiU+2WIZb0ApXjiMTkc=; b=D5SaEjZqXHjWwCDmCk
	g87W6LbnIzPh58kTDSP8cbcoMPaqpXE2E2epjZxja3Nffd/hhybc3lavGR48Zn9n
	3NrPW7cyERU70t2eOhy1mkBkbWmbFWpw0mLcVZZMLackfvnlKsuZrtA2jkxQ5DP8
	wN/b53aZmoMBp6ZpSRtVZ71us=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgCXagpj7h9rZyNiLA--.28896S2;
	Mon, 14 Dec 2026 21:25:56 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] gpio: nomadik: fix line label leak in nmk_gpio_dbg_show_one()
Date: Mon, 14 Dec 2026 21:25:54 +0800
Message-ID: <20261214132554.227855-1-zihengw03@163.com>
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
X-CM-TRANSID:PSgvCgCXagpj7h9rZyNiLA--.28896S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFW5uw13Kr1xWF1rCr4Durg_yoW8Gr45pF
	Wjk34Utw17Ar1ftryDZ3WfZFWSkws7JFW2g3W2k39av3W5tas7Aa9xA342grWUArWrGrWa
	yrZ8JF1kXa40yrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jZF4iUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QR3x2sf7mQR0QAA3n

nmk_gpio_dbg_show_one() duplicates the GPIO line label using
gpiochip_dup_line_label(), which allocates a string with kstrdup(), but
never frees it on any return path. Repeatedly reading the debugfs GPIO
file leaks memory on every requested line.

Use __free(kfree) on label so the duplicated string is released on both
the early IS_ERR(desc) return and normal exit. <linux/cleanup.h> is
already included and the kfree cleanup handler safely handles
IS_ERR_OR_NULL().

Compile-tested only on x86_64.

Fixes: caf7e135c297 ("pinctrl: nomadik: use gpiochip_dup_line_label()")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/gpio/gpio-nomadik.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-nomadik.c b/drivers/gpio/gpio-nomadik.c
index dfb74a05c965..ebc8a4fe77ee 100644
--- a/drivers/gpio/gpio-nomadik.c
+++ b/drivers/gpio/gpio-nomadik.c
@@ -417,7 +417,7 @@ void nmk_gpio_dbg_show_one(struct seq_file *s, struct pinctrl_dev *pctldev,
 		[NMK_GPIO_ALT_C + 4]	= "altC4",
 	};
 
-	char *label = gpiochip_dup_line_label(chip, offset);
+	char *label __free(kfree) = gpiochip_dup_line_label(chip, offset);
 	if (IS_ERR(label))
 		return;
 
-- 
2.43.0

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24

