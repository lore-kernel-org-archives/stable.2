Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553997;
	b=5fvHO57ahB2whekRV56okCqtUDmaGt27T6FAeyrO+WMIf+auOmsSlQM7KqWqzaL6H1tB
	 UEcokVIHm255E9VxUMe2e5ZpyabGDZWxSkCIDcPxxECxHQ1apiATvCEVzULRNVWeTLN32
	 6eMOGSAKwdxW5H41p6LSXfYuUcJBGSuGCbzbt2WtqrpAiEf75znORW7217aBSzbgNbuXG
	 MQIcSS33FpdkWKffznWi3EwryUQZz1i4s0iiRhC6f9K3mDnXN7fRtLdhj1VKqgEdNaLpO
	 PJDY7cTeG6fhFVdpn6KsTPQsvVQTOnh7TwtgGWtFw7sweXHX2a8nXcJ7mZbsGWH8XSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MP5V2FJmIK4ByFNyXCSb7OrgM4bnXgqlZ0eLcBalIm8=;
	b=3J3hq/iBmWghNs8BzsGOnfP8atdv9/6+lJ3N/0qG3amhlzzqBeOcg/c99S17Uuy+pZLi
	 bC1TFyMY/qK7nk4od7EKgTNmu+3EOdUEqxhRvaLyimeHoUeUeQayDLEnznFWMaKgPRajM
	 1QnnQx6KOJTHhKeDBKsdVBhalQ09eeGhHQSAr29kVqOK8Qe7HkTqgpx28c5CdSPHJQMhP
	 zag/M0q9VNYdL0b0mynYQBWdEwc6yvsTKLaXieArZpVS38y0xb/WZLB0pmLuUGICnAoE8
	 3IdD8u540NEnY462PC+c1+RcFDx/j/D4aE+F9Apgpc4xQWtlMj6JkaN7Ofdv7sz+Nag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PM1pXboI;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 147D4606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 14:19:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 147D4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PM1pXboI
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so41561675e9.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 06:19:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798553995; x=1799158795; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MP5V2FJmIK4ByFNyXCSb7OrgM4bnXgqlZ0eLcBalIm8=;
        b=PM1pXboIHON/aqjWmpASKn3d7VCw46ZeFoxnyDBBpzBevXfCx2b68BXxU4O8NzOPXE
         rEhMIgy91KMU3noARZVc/aQfm0IE0np4V4g3uhJ4Ex4IKB1b4BDcMbcchsN9vXy0Mir5
         iS1f7MB+bexL3a4v3CzK5Y5d+SY9SVhH1F1u+48D7aFTABO9cauEFrAcR6UMY0mCridh
         Vu99p7XdUM1DgxgheioJGg+sX/OI11FqYI01hvxEoilp51/W8on2jl7hPyFLfRyh+C9f
         eYmWjp8vthRoHOohhJ1P8Yrgth/67SbfOz83xH3ov9Y/+NXO3wdRJAmySCUZhV6f+x7B
         7dfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798553995; x=1799158795;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MP5V2FJmIK4ByFNyXCSb7OrgM4bnXgqlZ0eLcBalIm8=;
        b=Ak6z2NglRA7NyZJUBJwjeIQoWCfgyzhUj30jN2llsWofdOQkgCzc/wc1t5UW+i3Kxv
         Vahf1eD+8o6ox6UWXhqJFYQ9PnHI8W53ZyyFdztB4R15pB/IktSW1tDh951bOp58RrIj
         lAOrZaWdhrJLbruMzaABxQac9Ob+rx++4sguKXIVyNiXGGQn+/4wwmCwlaexvoMyVxgQ
         qm5QMdleijde4fYB+mZH22oNZP8ujqa1mbJsyeM0Kenu1SS5/N+PgIwtcHavSGI7MqP3
         Fi+4e2jAtCEufuhBUD9xsdQ6Ipo/uRPlzCkEt29arvKbF3vnpf94kQZ0a+8TBHMQGxKS
         nYLQ==
X-Forwarded-Encrypted: i=1; AL+hErF+YlPrgqeSvdq8WLjKoITxKCFPWLa2QCEslMLwpSSnRb37UXIK7+WwvF3raDhY2WHUIyHSSbA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqicV/2mXj+LZ9VsEpgaVYYHT8x+5581IFHhOq4+W5w7hg3QXD
	FRUVEyd255AI9wDSNJ1LLLuknlTrtbgtGL5693NhM6Ok/89C3SyS4q9kPQm53XfRaVA=
X-Gm-Gg: AZFdTZcn+LRwo+quCpbiczh1XNxLrwElQouwM8nZJp5z88/7Dni8/vm6Jax8uxATNph
	2zp3Yn/c8N8itAG5AnccmPQQpaYd6MgbwrnD48280YmYio2zxUwa/JI8j0bHYwJ1feoGuxWZfjH
	07zuyOEakza80t/8uvbiafsB1m9L7Aap4xIfh4rc5Y0m4yIvZzC2rYfkwW2keHDDthCO2jpbRtH
	SxaG5VwuzawQv/NNqxIIM5PYQVgKDpIXQR9TI2sIyD2kCYyeUzHhmbDTeFFu4OJKVFBZGCa7DGX
	RFpalmLA2CInPhbyVQpzFkUxx1aNNPvcLXsBuZZacP/NkKDg6n6xXTbjqp07/uGRFm2qAjoE+LT
	iW909up1CRdpN1aSH+7TyBe8/upD1MR97It/YtOn1Sk+7kBK+ivC21q6uBDa0JnzPPhXbXhLCaw
	UgUKb6/E2t1p9gQtb1dD9HE375jwYQt3A5hqK++IO2U7dZWWgvD9M1qqVm3tlBbClCxouLzfGZB
	17K2QXnt2v6//6uQR4xdlJvA7eUxW+viMJ70d2ajtqPxkPf6lAGO0FLPuMAmhBrRVvsFAL2iqb3
	1s8n19jkyNkgZE9ncw08TdUGjRw8lyy4nT1n+joBvIaNxrk3cvnz49E9Kj2MY/EvHwa/r7G5+mt
	FdT/okdauKbGvVfoFQ18j8r7aPqMMpntBOZZqpu+kHyp07XLOEmZ5QJNntDVWf4RxLrreJrTLev
	b+EdWKJO05OqOp//88xIaogjJ9xBHgccnjxfN+
X-Received: by 2002:a05:600d:8492:b0:4bd:cccd:44f with SMTP id 5b1f17b1804b1-4bdcf8b8a7amr241635915e9.28.1798553995242;
        Tue, 29 Dec 2026 06:19:55 -0800 (PST)
Received: from MYL150-3871.blob.core.windows.net (57.11.28.93.rev.sfr.net. [93.28.11.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm953391565e9.2.2026.12.29.06.19.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:19:54 -0800 (PST)
From: Nicolas Thibert <nithibert@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Heiko Schocher <hs@denx.de>,
	stable@vger.kernel.org,
	Michael Uray <code@uray.io>
Subject: [PATCH v5 0/2] serial: 8250_of: set UART_CAP_NOTEMT for the RS485 emulation
Date: Tue, 29 Dec 2026 15:19:44 +0100
Message-Id: <20261229141946.941129-1-nithibert@gmail.com>
X-Mailer: git-send-email 2.34.1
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

8250_of uses the software RS485 emulation, but a 16550 has no interrupt
on TEMT, so the RS485 direction line can stay asserted after a
transmission. Patch 2 sets UART_CAP_NOTEMT, as 8250_dw does.

v4 set the flag from the rs485_config callback, which writes
up->capabilities on a live port on every TIOCSRS485, while
serial8250_rpm_get() reads it without the port lock (from the em485 stop
timer, for example): a data race reported by the Sashiko review. v5 sets
the flag in the probe, before the port is registered. To keep the port
type defaults (UART_CAP_FIFO on a 16550A without a fifo-size property),
patch 1 adds a helper that returns them.

Michael Uray tested v4 on another QCA9531 board [1] and tried a
probe-time variant that sets UART_CAP_FIFO | UART_CAP_NOTEMT for
PORT_16550A. v5 follows the same idea for every port type handled by
8250_of, through the helper. As the code changed, I did not carry his
Tested-by.

Michael also saw 2 missed 180 ms deadlines out of 300 when a console
shared the UART, with one write plus tcdrain() taking 256 ms. I could not
reproduce it with the console on ttynull: 15000 requests out of 15000 at
9600 8N1 were answered within 180 ms, the longest write plus tcdrain()
took 31 ms, and the direction GPIO was low after every transaction.

v5:
- Set UART_CAP_NOTEMT in the probe, before the port is registered,
  instead of from the rs485_config callback, which changed the
  capabilities of a live port (reported by the Sashiko review).
- Add serial8250_type_capabilities() to start from the port type
  defaults when the device tree set no capability.
- TIOCSERCONFIG resets the capabilities, as it already does for
  UART_CAP_FIFO and UART_CAP_AFE set from the device tree.

v4: https://lore.kernel.org/r/20261208152059.1280771-1-nithibert@gmail.com
v3: https://lore.kernel.org/r/20261207155924.1192573-1-nithibert@gmail.com
v2: https://lore.kernel.org/r/20261202111032.981532-1-nithibert@gmail.com

[1] https://lore.kernel.org/r/20261220212704.5dc4517e43a9@uray.io

Nicolas Thibert (2):
  serial: 8250: add serial8250_type_capabilities()
  serial: 8250_of: set UART_CAP_NOTEMT for the RS485 emulation

 drivers/tty/serial/8250/8250.h      |  1 +
 drivers/tty/serial/8250/8250_of.c   | 10 ++++++++++
 drivers/tty/serial/8250/8250_port.c | 17 +++++++++++++++++
 3 files changed, 28 insertions(+)


base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.34.1

