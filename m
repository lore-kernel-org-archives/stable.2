Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236963;
	b=XDp5QB5ItpC50g7p6tVxPZSWc1LnsyldfICFm4rnW2SJzlxtsyA6ksNb4d0HuxXJeuE8
	 5pYaUAAoDoqNgzrXJ3p/Ab3YiKQZMhVp4Dz0Sd5Z0H0DqHqLhgzpoth0FSEwq6QZLfOMZ
	 Jc2RKtls9RhUwodXf4GZqoH2W1lzH+Z4dsDyrCzGRUPVg83QhmSM4dd2NjHBKyKk+pwBb
	 myv3wg4VuvQLxXujKwLTpY0bRub8VOx6MHGVgoQq0deYIPGnZmjpZGi3y1TTGFgGQDqxe
	 XRfJCViG+6g+Db+6vN3AN6btAmSTbsRXF8cqmtpqYr2iTVAjfO52X3wgWkDYQ4N0CkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236963;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=Xbxp11rrTbpwAszChyyM6WhiSeh+468dev3Wuk9t6q4=;
	b=X3JjWzzjMbSRcwAdQ2zfWzGkWm8qd6CpzLxZVGD/hrzTXaI2fq+XOetpljB58O/Sl6ye
	 UUbYb4IYs+dXuAfBu8LjPwtGuWxSyUKBcMeAORXInC1Sw4mva0INArQrpjpbRf1ooyFKu
	 3sJ1jpv0gTXh86aCvdC2WxEVdhe+AuCZW8tnehHG7xZqDaXhOPg7gppWcJlukveUZ+ahf
	 UCzgHo5QCvX6bWxJpx7Qn+0f+XZ4+6y99ZMvWoOySuZCW/Pe+KbuFIYX6HakjnKd2So1r
	 S/tjN38vWDo76QQR0sHVnCj1kbFBllzO2dRjqRKerzgMDO5AkrTDYFeK5USU5D/A5WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=H+6gFBYp;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B9E0606A685;
	Mon, 14 Dec 2026 08:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B9E0606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=H+6gFBYp
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70d3853b1;
	Mon, 14 Dec 2026 16:29:19 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
	Linus Walleij <linusw@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] pinctrl: st: install the irq mux handler after the GPIO banks
Date: Mon, 14 Dec 2026 16:29:19 +0800
Message-ID: <20261214082919.2497310-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa273abaa3003a1kunm430e8cfc190262
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaShlIVktLS05NTEhLGUtJGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=H+6gFBYpH7J/wv1u6S85tWbuoMBxMMHAfj3jmgBcmo84IcyebvlXgvd2FgFY+oXYrM57k2ILuWlPkxMhMuSAEyl1n9on5gBJZ3/rd3H+VCWNz9OzGUvKayXMtDMWuRuI0PmxDjCi9xXc/JT3FG3Qo1U71ewXho95FJB8vsn8RWI=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=Xbxp11rrTbpwAszChyyM6WhiSeh+468dev3Wuk9t6q4=;
	h=date:mime-version:subject:message-id:from;

st_pctl_probe_dt() installs st_gpio_irqmux_handler() for the shared
GPIO interrupt before the loop that maps each bank and initializes its
lock, and irq_set_chained_handler_and_data() activates the parent
interrupt before returning.  A bank interrupt left pending by the
firmware then runs __gpio_irq_handler() with a NULL bank base and a
zeroed lock, and the fault in hard IRQ context panics the kernel.

Install the handler after all GPIO banks have been registered.

Fixes: 727b0f71a56d ("pinctrl: st: Add Interrupt support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Compile-tested (default and W=1) with the patch on v7.3
(c03c1a14507d); the patched object builds without new warnings.  The
patch applies to v7.4-rc6 (292ac9b693fa) and to the master snapshot
b3b75d4f18c4.  No runtime test was possible: the driver is built-in
only and needs an STiH407 device tree, which the x86 test kernels do
not have.  checkpatch --strict is clean.

 drivers/pinctrl/pinctrl-st.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-st.c b/drivers/pinctrl/pinctrl-st.c
index 8ce88e591f47..f82acf54e309 100644
--- a/drivers/pinctrl/pinctrl-st.c
+++ b/drivers/pinctrl/pinctrl-st.c
@@ -1621,9 +1621,6 @@ static int st_pctl_probe_dt(struct platform_device *pdev,
 		info->irqmux_base = devm_platform_ioremap_resource_byname(pdev, "irqmux");
 		if (IS_ERR(info->irqmux_base))
 			return PTR_ERR(info->irqmux_base);
-
-		irq_set_chained_handler_and_data(irq, st_gpio_irqmux_handler,
-						 info);
 	}
 
 	pctl_desc->npins = info->nbanks * ST_GPIO_PINS_PER_BANK;
@@ -1667,6 +1664,10 @@ static int st_pctl_probe_dt(struct platform_device *pdev,
 		}
 	}
 
+	if (irq > 0)
+		irq_set_chained_handler_and_data(irq, st_gpio_irqmux_handler,
+						 info);
+
 	return 0;
 }
 
-- 
2.43.0
