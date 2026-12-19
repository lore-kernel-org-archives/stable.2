Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686409;
	b=OaBscldBdBhxqfd3TBK0+AzwDClVnd2oks/EokUpX15K76tv21CgHShAAr3FUERHdf0y
	 88Jrp0+AsEsIZCp2kB5UX0QsvCCf3U0YZxiS1ebWAHR9sAEkD0CkqDs0xEYSZ+B/qMzt2
	 kJq/WD/Yeh87NjVJQRzn88iDBrWv4tlFmgF19UpLDpSYwyCHADC8KeN3UbI5hfp0cKRIH
	 dLgnYtOy0hR0K4OqGFC+YwEUThIHDsLE/N4k4gZQhQsm0nsfmdVlWc03g9KVQCaeFBWlE
	 77DnDIJmVixWc7+/G1Vancx7IqIFSpv4SRBWul2DAZ/tBS+pXbUJ3qlChQdqNwBv6uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JywGApGL7FdpRD1h8BfbKp9kh/WBwKApS+63IKcbSm4=;
	b=kKrV2FJ9lI1miqyi+bv1/3J33vISI+wYa6C1Z1bO5GDmSKg/JOeJs18jppXMmfMIAGfs
	 x+1wyeVMfAl84Tu/ZBv6mnolJwvDAEgob6fu96rfWEvVa+xoYaxR8j2X5/bXsG+9qYp40
	 Ma9AwThnGWfghDLhvMONuAYmWymjb4XFbxYJ1mqWriwfjtuadB3ZOYACFY3ysGmwZnpZa
	 kTF+s1rTd+6aSb85KHMyd3+bRDnwKCkWeo/AlhK6EGYe6Mx6GSoOHGURR2X+L407/40WE
	 df7UkzaKTJYIp7OR2ccSjJuO8IfYc0vHTUave9etuws0iUEldri/Y7G29sDJ6C4rigA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Fw/ST7tT";
	arc=none smtp.remote-ip=74.125.227.198
Received: from mail-pi2-f6.google.com (mail-pi2-f6.google.com [74.125.227.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8B41606A333
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8B41606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fw/ST7tT
Received: by mail-pi2-f6.google.com with SMTP id 41be03b00d2f7-ce3ef833b28so914411a12.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 05:20:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797686408; x=1798291208; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JywGApGL7FdpRD1h8BfbKp9kh/WBwKApS+63IKcbSm4=;
        b=Fw/ST7tTsxJvnjLfJTfigYTLR6TM4hn2jpqvmwaWsm94xqlm1ynriwnK7SBaNxlizz
         IPfHsIkMLDa2xGkbZRxbBkBM88+J7KikQHRHBpzmgfYX1E3zyLP73aR6GovvPfuHluIE
         x3ERyBO4z2YnucpSpzmjnIkHq3ta2PdXqPdjgtThacd/kE19hft3RKcu2kLjyfYvRRKb
         oWr714pQn9rzaLXpGdRJXiHW8MttNvJL8/dvKQ9qFDtN36nG/pQXr5ofabKO56bI88k1
         lAr1hjNC4g4QdPqQmFFvXbOcqep+fNIyhqO5NqdlHjRHB/CeTnIf9055/YUb7TicbNc6
         bVCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797686408; x=1798291208;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JywGApGL7FdpRD1h8BfbKp9kh/WBwKApS+63IKcbSm4=;
        b=q2Gw1PBoOIlNcGLALQbklHTlrNPsga4sKr/bnw3PASwlUKOGB/j/tP17zoIWj6GVcf
         Ppsg144gidjO7nxfU95gCAZu5OLj1K9J+J34MCjCKoYOmD1KzppDKkenatJKg2EZUdEx
         hCUfF4lXxKJlZYGnXvbgm3ftZ7QadiNU5RUB6EY3Cbw1X9CfZayGHIQ4PdnanO506Zwx
         jaLhBDWGlu1AfZuy+FWLjde7+9YtKehsRhL7y9h+bsNDutaHdt5YMa63qnOayRl5XFie
         WjbS0tqNFIqFWDi3dZFU7AGcXHJQEV70CNH6P3Skc4uYDERht+mt+00UlRY7esqzBwA0
         nyXQ==
X-Forwarded-Encrypted: i=1; AL+hErEq7/bMfbTfS1sRAbAcSfAX16ZAzWNQzLt2AP4TxxUrN12Eon9e70SQzPf99gFDTmqhh8yi828=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAxz1VzEMLLZZxV9YcEp4nGotASgkmrnc59oxrsQExEnIWnZ5L
	xXyM+Sn5iaO/ZWqnFTupv4fCbaBLscJmPBhUUHMQScXy08lylEHkv5nf
X-Gm-Gg: AZFdTZcC6jrw9Cg0cF/QAapd31pjwI6SG34z5g8KoPK80iC7JXu0y5uw22CQXfHpeER
	emEBY+JpXaeNfKUTHdV+71KXj+lQxeUCHg4WgKtl3EfSIqt+gwU+6+Nq8s9aaF1gVM7xYep46xj
	eeTzi6YAvzb1CRS0jnzltgWUS24mA3t1blS6q94WjWgMeSBNy6mbP4yOTzUqe3XGrafig3NrBVo
	mChJ0iap5HiXt7cGu3q9oE0ghtZu6HSAkWyfzsFGDy0HQ1lBEhXYDLR49c45CA6avWH3hFO7sb9
	3tEQgZPbHh7H2/Q+EAjL3Kvzn5q7oPn7HzNLlU4tuPVORIAlXYQILVqdWAP8a39hGi4d83Pm/g5
	bdGjmustsE4XfcgVHyo1J9rgL3G6qffEkTIxzzl2VgpLe/2UHZpWglcQMZ/hWegSYQfx/BHaCXh
	zy+660ccn08ZjIaxy/wnakxMZqhzLSIolB53zVNHtQD/Evwxoq2kOiuQV6ihG+8JEHRO50tgP0Z
	p1hg5jlAANx1U7n4DaAB+q7ex6xhMQywzSeAlJr/XSTd+00H1WjhWkfVb8SQvcNx/JAp6hPrOK1
	N92T0DftXVV2WIuNxVCaZ8SSZ6AIxqn6ZFmaOY/lSjXC6eX2731Unp4hvJY=
X-Received: by 2002:a05:6a21:ed01:b0:3fa:5900:6e46 with SMTP id adf61e73a8af0-42cd04d597emr1632569637.42.1797686408029;
        Sat, 19 Dec 2026 05:20:08 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1456f6sm1552022a12.15.2026.12.19.05.20.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:20:07 -0800 (PST)
From: l1za0.sec@gmail.com
To: conor.dooley@microchip.com
Cc: daire.mcnamara@microchip.com,
	broonie@kernel.org,
	linux-riscv@lists.infradead.org,
	linux-spi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] spi: microchip-core-qspi: honor chip select level
Date: Sat, 19 Dec 2026 21:19:59 +0800
Message-Id: <20261219131959.2165831-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

The SPI core passes a line level to set_cs(). Inverting it leaves the
built-in chip select inactive during transfers and asserted at idle.
Use the requested level and adjust the spi-mem callers accordingly.

This issue was identified by a tool developed by our research group,
which combines static analysis with LLM-based analysis to identify
potential bugs in the Linux kernel.

The issue was identified through analysis only and has not been
triggered or reproduced at runtime. The described failure scenario
and impact are theoretical; we have no observed runtime symptoms or
corresponding kernel logs to report.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 7672749e1496 ("spi: microchip-core-qspi: control built-in cs manually")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---

diff --git a/drivers/spi/spi-microchip-core-qspi.c b/drivers/spi/spi-microchip-core-qspi.c
--- a/drivers/spi/spi-microchip-core-qspi.c
+++ b/drivers/spi/spi-microchip-core-qspi.c
@@ -164,7 +164,7 @@
 	return 0;
 }
 
-static void mchp_coreqspi_set_cs(struct spi_device *spi, bool enable)
+static void mchp_coreqspi_set_cs(struct spi_device *spi, bool level)
 {
 	struct mchp_coreqspi *qspi = spi_controller_get_devdata(spi->controller);
 	u32 val;
@@ -172,7 +172,7 @@
 	val = readl(qspi->regs + REG_DIRECT_ACCESS);
 
 	val &= ~DIRECT_ACCESS_OP_SSEL;
-	val |= !enable << DIRECT_ACCESS_OP_SSEL_SHIFT;
+	val |= level << DIRECT_ACCESS_OP_SSEL_SHIFT;
 
 	writel(val, qspi->regs + REG_DIRECT_ACCESS);
 }
@@ -508,7 +508,7 @@
 
 	reinit_completion(&qspi->data_completion);
 	mchp_coreqspi_config_op(qspi, op);
-	mchp_coreqspi_set_cs(mem->spi, true);
+	mchp_coreqspi_set_cs(mem->spi, false);
 	if (op->cmd.opcode) {
 		qspi->txbuf = &opcode;
 		qspi->rxbuf = NULL;
@@ -549,7 +549,7 @@
 		err = -ETIMEDOUT;
 
 error:
-	mchp_coreqspi_set_cs(mem->spi, false);
+	mchp_coreqspi_set_cs(mem->spi, true);
 	mutex_unlock(&qspi->op_lock);
 	mchp_coreqspi_disable_ints(qspi);
 

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
