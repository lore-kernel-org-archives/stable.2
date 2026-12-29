Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553997;
	b=zYNxKV1MNSK1LN0serLj5478ClTJj8qLstkGKKF9gGy9WtSmaSAhH0JHNGQGkXogktst
	 a48hjBrhwh9qpf179hAY0esuApIYwKFiTztRTIx+8iXNVOD7dcPJ1/YKCiYyzc6UWhvct
	 CbK8jKsSSLaZIhirUBJsZvSp9S1V2PNHZXxMCXAPrmKds05pqIWr55/wSeXDEi80Cq3v1
	 1jxVQnKIk/jzXTqT+y8aUaAxmg1hlZ2qiCLZopsv5dhZYAeGPDmfo2PjK8xMmrMDNvcoR
	 khp1xnrwwmV6fe7iOAvJ6QiQv7YnbEQjSNd/FQ7HrM9WqeZ0PyVMc04jT0Jg/Ml52PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3C8vQpv5y7gim1OmQNg6pMjBCymcIvBwElBAU5Z7Qd8=;
	b=uMXWkBrBAPnqe2BmluPmmCORQwqdhnKtUlv+cZBFCQAJh9HALcrRJiDG2MqKbOy5Jnk9
	 j4KF38z4Otlz6erpi6js38YzZwiee5Y/Xzw8QHWNx3j/SHWv/w0JBLbMio36qKeAoCrob
	 77iEay0NTCTOinm3QbqPuUoGxLhbLI+x3GW372L1mW2WIRa0zt3z2s4d5PYf/M4NMBqdF
	 fBX1mHMmz+92Hly6lEIsJ2EATUgdBk75Ilb9bA/3h5edg+irmr4rU0kXe9sGg/YuljO0s
	 dEI+j/H6hhb1soOtsBxR28THCt3DmCXvmpiMANB6QTpbQP/t14kmRMyxUUriN8bSbHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cJZ4bAw2;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C5F0606A683
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 14:19:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C5F0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cJZ4bAw2
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so41736405e9.3
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 06:19:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798553996; x=1799158796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3C8vQpv5y7gim1OmQNg6pMjBCymcIvBwElBAU5Z7Qd8=;
        b=cJZ4bAw27SGl2d1L4mtaL7Liew2jr6stjcN9HBB5+5nx/Ayg/BZX9+PlRRx4dIznvp
         M1XbQqoQa/e5RDoWGEfQo7ByGUCeNnoziU/lf6pcEZ8YNO/f7p424aNde52b6+d4f5ik
         hu8GQfUZCQA5iPfwdOM6eMEtZNBaka58ntSvZy4w2DdFfRrjVQb3ySfJ9oVb/QT+Lu2q
         Jaj6yqhJcn4wjMck6494APvdsdyUk8vuf9MMffwtR5mz7rFrJeywpRr5XgIT0mr2AHWo
         1N5DA3jvu65yL/5yV3eG12KlsGW2qWeAlheXdssGOxmhxuo19dXrM7JXwS5JQ8WR4I3E
         wVwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798553996; x=1799158796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3C8vQpv5y7gim1OmQNg6pMjBCymcIvBwElBAU5Z7Qd8=;
        b=tRrOMbeIHLo3qJYaiwf8RuHhVxOJRPx/SoOroQsDDDsPeq8XaUWl731wi5bUbDeGyt
         9d2UlejQMfwpHJGPxkNcEQo5I/EyWG2U/V2UzPzTt4WiSCfHI2A4rUx6ilZ/8s1c4pSz
         BOTvwrf7iQdHSnqyXBklYtna32DAT3/+xyk6LXyzzZ68c3qJpEADnV/790KYWsG9A++E
         lRxSAvMSSnZ1u44rpMs8Zf9qfEnpuJQcKCQWAPMwIFwc1rdN3IkLw/qTnHdFdpUbw2sT
         PEGW/44bVBRzkbFp38GFRIJkcrIv8uhpkKUbo+yvxmg76mx2suvxCwWW7pzxrBO6CAhe
         Weww==
X-Forwarded-Encrypted: i=1; AL+hErFwj6usX2BVDp7L7FyjaIq5otmYdwQP0dLbKI0ZT9aT4TwtMRDKRnDta3JSuvAgI0MHma1i5/A=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1I0qsW77dNhZ9opRTukkXGTfLvc9eqLisKDVaHdJGK2etUrbP
	xjtnT2HC/CSri4DJ0CRGOY3fpvttQBGZ28XqEP2tQegAJuE8Ly/vz28YumbLvB3nQkU=
X-Gm-Gg: AZFdTZdaaGLHES5rn1LiS9ib4Q5GeMKvESpkE4emkC5a3+erCsf5WQrX6JUCVN4so9m
	JooqxpWpG7tnVNNNVfUdeIXcJiTmVEW1O67PhSv3Ennu32utGLus0Xd+MaZZuBZHxnZ4Achd1ar
	AGTVCDEKlmxvIAR5r10dlNMimWb2N0tFm9tmT2a1CH/1rx/70ngIvkVJ3QLIIK6ZNJz4PstOlU4
	sM5CsQ++OYMkIrBAsgPoxJkyEwK70t4xCcmxrGNP9YETlHnZ6TAQQ+lqVw88kTx8jdy5iM/dr/Z
	8988TKBZAJ5sUdcYpBhw3xkmjwqhD+LyCuzM7HE6gBLuaUl77oP0TgQZY21LRWv8dtstyEUiyal
	M5kSFYiedbAKkdYTPmk3Ts1cnk2ogDFlfxMkqmgiu748bN/35JonhmVDHbsODIHNZzXzTCNfyL1
	LqRr3ucsfR9BP8PwVWPhqbUEg2fGWC3qBdI2iGrN5JhRQSPOX+6b5AcOtQFgQQrZa6LVSsWxzBw
	uSjJ9csnu5eHLAE2UTsccx0pxlCL08hlZ413qNa1b7k4sSmYBhoIRGpK1EumCSSog1VYFjLj7s8
	PXbMOsf2SSvtpKHE8UHLK/9Ta2b7ooj0TNaLjTPBMBPRHs8gEDPXGoH1o4El73mBI3yP72G8owU
	987NTm00LQy98eVQg0bJyBNsHY1JWfwQv5K1txR3zPHHAgyL4fk1E/Glf6Lp4AZnBnNSgT9QAgP
	mtOanQUeXvP+Km4hLummS7pWls4oooEcoE5YQVvbggXs/5TVvsvHwWVnLDXjw=
X-Received: by 2002:a05:600c:64c8:b0:4bc:32b9:c413 with SMTP id 5b1f17b1804b1-4bdcf85bf2amr340223035e9.1.1798553995957;
        Tue, 29 Dec 2026 06:19:55 -0800 (PST)
Received: from MYL150-3871.blob.core.windows.net (57.11.28.93.rev.sfr.net. [93.28.11.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm953391565e9.2.2026.12.29.06.19.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:19:55 -0800 (PST)
From: Nicolas Thibert <nithibert@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Heiko Schocher <hs@denx.de>,
	stable@vger.kernel.org,
	Michael Uray <code@uray.io>
Subject: [PATCH v5 1/2] serial: 8250: add serial8250_type_capabilities()
Date: Tue, 29 Dec 2026 15:19:45 +0100
Message-Id: <20261229141946.941129-2-nithibert@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229141946.941129-1-nithibert@gmail.com>
References: <20261229141946.941129-1-nithibert@gmail.com>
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

serial8250_set_defaults() applies the capabilities of the port type
only when the driver set none. A driver that wants to add a capability
to the defaults before registering the port cannot do it today: setting
any bit drops the defaults, such as UART_CAP_FIFO on a 16550A.

Add a helper that returns the default capabilities of a port type, so
such a driver can start from them. It is used by the next patch to set
UART_CAP_NOTEMT in 8250_of before the port is published.

Cc: stable@vger.kernel.org
Signed-off-by: Nicolas Thibert <nithibert@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  1 +
 drivers/tty/serial/8250/8250_port.c | 17 +++++++++++++++++
 2 files changed, 18 insertions(+)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 21ed9c41b751..283e55b91f2a 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -187,6 +187,7 @@ void serial8250_fifo_wait_for_lsr_thre(struct uart_8250_port *up,
 				       struct nbcon_write_context *wctxt,
 				       unsigned int count);
 void serial8250_wait_for_xmitr(struct uart_8250_port *up, int bits);
+unsigned int serial8250_type_capabilities(unsigned int type);
 
 void serial8250_rpm_get(struct uart_8250_port *p);
 void serial8250_rpm_put(struct uart_8250_port *p);
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 36b2b0a2c05c..685ba9331422 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3272,6 +3272,23 @@ void serial8250_set_defaults(struct uart_8250_port *up)
 }
 EXPORT_SYMBOL_GPL(serial8250_set_defaults);
 
+/**
+ * serial8250_type_capabilities - default capabilities of a port type
+ * @type: port type (PORT_*)
+ *
+ * For drivers that add capabilities to a fixed type port before it is
+ * registered: serial8250_set_defaults() keeps the capabilities set by the
+ * driver and only applies these defaults when none are set.
+ */
+unsigned int serial8250_type_capabilities(unsigned int type)
+{
+	if (type >= ARRAY_SIZE(uart_config))
+		return 0;
+
+	return uart_config[type].flags;
+}
+EXPORT_SYMBOL_GPL(serial8250_type_capabilities);
+
 void serial8250_fifo_wait_for_lsr_thre(struct uart_8250_port *up,
 				       struct nbcon_write_context *wctxt,
 				       unsigned int count)
-- 
2.34.1

