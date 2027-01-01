Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790638;
	b=H+eHkONi2W8kFWlM+g1Z9MP5iJwf3eWtirqjRi+3qzg1fALXZLn+wBVq5E+e9DjxRiUv
	 3XYBbZ2k6bAo0usqnCnLS9gBRV4TaE+O+E311KbT6dggwZop3lumQajoFUL1ZaDNlXgXy
	 vA9MyNuCA7LSZpfK1Rwz5ARXkezbEdSK4oUhYUigcCbLEvWP7mO4Ytqg+Di2GPmSlKh2Q
	 eOdlncHUPy5iBLKUBwszLeovMke79AeOOAUh/+He9iKVVTa++6zjQvapDnqZo80x1iK23
	 emt7C+WBDYQWhpE5JJhRnrhFvyAmyIm6dbb81WI1KWwk6RzL9a7DKMLsde2FhdZjNJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZMso6uqv1+eVCw1RrvPn9I08sI5oDGVoFtltqZDrNoc=;
	b=K7Ih3zU30jY0EdDvwytKsixHUxGKqg5vh72Kifn4NA/hL4Vtz2E58UIj7zt5FbImQhcw
	 sIZMFxZL99g39w0gvdKpG3A8dYVgVb5xAYLCLrNuGCjq83MovgS3ywPtmGuDZhhQjKF98
	 lz5oDC8IWBDBOeiINll4law16vFzKXmu6+IOWTw9GGpIWOVo4+6VcoZ92SWnQtyDvPlpb
	 /WtQo9hwQzC4QX1h2jQy1YAkISmQj41GtiAusEmN5oqyKjE/0/Lx8X7oy7/x1duXYYljp
	 gpEC5C8Vpn1Oc5Gqs9i/pM6XBJ2IPM8Wtq+vNGCgLrkQXZkc1gRr3qxDZiN4upxE+tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MhoDHRLG;
	arc=none smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5677606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 08:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5677606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MhoDHRLG
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3bf6c16c956so68523991fa.2
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 00:03:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790636; x=1799395436; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZMso6uqv1+eVCw1RrvPn9I08sI5oDGVoFtltqZDrNoc=;
        b=MhoDHRLG24/dCeUnKTvR6Bh3M15gXatT5xWD2jvqKigcsku+JHUXdcsVT5tu9loaKw
         4VKqBmB0mxQ3djGOVEggkPhh/iTuNtxCB05hxITpysisb9I+gaUIFLPBnLzSZErjKLOB
         xgkomhlmoGBme5kc5963N1kaoRvtRti0AMlj/YJUHbxlQpYB7VpDA5xVRdqmNPiSdEke
         3scNQEtsRYH6ZfqC9BZel55+Y3VASuEWTFTzIoMYT31BxZox5/0+QCoRJHAD5NyuVC8G
         eCnLXoFEB7QqLLv1ltaCbleaVql/LHPcKx/QiqEDBSgYJiFLWT1HN3c1ZAQkYPVic7MN
         IiKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790636; x=1799395436;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZMso6uqv1+eVCw1RrvPn9I08sI5oDGVoFtltqZDrNoc=;
        b=SdjtNF+LKKThyCpJuZrd4EDpr4J5pcY1QAzD9Wm1zOnUS7sbWPqUdWyAjBqDO9M2d8
         snO+tfoJAPMXT+I65WDTkrObWvMp4EggOcycDvIv8wgaLIsMAkfBJNNjqDJo3RQZkjpz
         r0B+8/0u/QMXNTx8wmLuxyaaTvdOPZuPrYgyNteI57IpUtJhBsRCi7C7IdWrcY1MgBrk
         rmDyV0KIQZF+NOfi5lwpX+WoPcZJowLpFhp4hcTE3A3efT33YkQBQ9NrGcNG9fmCWwZV
         oXw2l4unu0Hvni57PxMerdkX/axQxWACBiI5FsmlQWYt7RA9/uFc9Y14JfdAoWKOem74
         TXQA==
X-Gm-Message-State: AB4q+uFb+snYEtIvMVb4MhZU5B0bq/jTdkuieGaJ4wxEutAOdybo+7KS
	Dv+qY8pNMYOUzih/1haqNaelewYaD/S4gWYbAZ8K7TAyoo9O7I07qCksVmLGnWdVVRJlRQ==
X-Gm-Gg: AZFdTZdFD99YtedkFz4d5DM6nJZNEezTgJ8ZQE+zF64YQHwNaaroQPWxKBD8tcwTrue
	RuWN07MwccRakdOxzhs1rJNxwXTDT3ufc0iFWY3IIhdIPrjUVu7CtS7SblhtQYCAecntCsjtBw6
	MrEwRt6aNy+v3WLfzVDOJZCGBiFspAZu/O8SRMmxFrQFMd7P0IOqIcha9splBBgP+f8jE4HHMtn
	s5MF6PI0ho94NkLp0NSnKTpkz35HDbTBNvgrxtomKFX4djOkkLC3TYkKHmCz6bf1lnggtM1+R96
	nQLvsT2f//8iZrSl4sFzNx8mC9RWkTqyEbbDLsX08M8eDq8eSAZV3REPAvrT+T+XjXGDyK5dq7x
	m+8ijv2wzbJRxVxc8eB23y++eQOzpdhSkbujzEdaHaPqHbyPthiuQACSaKcqKaOFHoHBfS51UEZ
	x+dA32bDUb/cI2AanD6kdzj9ca1VhFKnbuCmlUm9u633D5Tw36LgzH2Vc8xq2DpX33na+pbU4LU
	V5S+dVwjiCxkUfdDV+6d3T+KJ6YYayTTWHhrlIUfgamX2inHo4VBZIfuctwnVBmOI9hOlbUEADd
	i13Wnbnt0EdJX/6lfPgEvC+lcp8Qu+8GM27sF+8JoWOmF+U+Dw8=
X-Received: by 2002:a2e:be84:0:b0:3c2:94f4:39f0 with SMTP id 38308e7fff4ca-3c294f43bddmr73864921fa.1.1798790635953;
        Fri, 01 Jan 2027 00:03:55 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2027.01.01.00.03.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:03:55 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: stable@vger.kernel.org
Cc: Jiri Slaby <jirislaby@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-serial@vger.kernel.org
Subject: [PATCH 6.6.y] serial: 8250_omap: set priv->line before enabling the IRQ
Date: Fri,  1 Jan 2027 11:45:58 +0400
Message-Id: <20270101074558.634-1-liu1298662399@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Jiri Slaby (SUSE) <jirislaby@kernel.org>

[ Upstream commit 8276a44f0a0b68c07b2331cc0058036ac4c4190d ]

omap8250_irq() is requested in omap8250_probe() with IRQ_NOAUTOEN and
enabled only in omap_8250_startup(). The handler obtains the port by
serial8250_get_port(priv->line), but probe stores priv->line only after
serial8250_register_8250_port() returns.

The port becomes visible to userspace already inside
serial8250_register_8250_port() (uart_add_one_port()). So it can be
opened -- and the IRQ enabled -- before probe stores the line. An
interrupt in that window makes the handler call
serial8250_get_port(-ENODEV) and dereference a pointer outside of
serial8250_ports[].

Store the line in omap_8250_startup() before enable_irq(), so the
handler never runs with an unset line. Keep the assignment in probe
too, as remove and the system PM callbacks rely on it even when the
port was never opened.

Fixes: fef4f600319e ("serial: 8250: omap: Fix life cycle issues for interrupt handlers")
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
Assisted-by: LLM
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/3b3a642f7df2285f49a7bbbe5d1c23fa442c7d94.1791873876.git.jirislaby@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
[ 6.6 backport: Set priv->line before startup runtime PM and IRQ enable. ]
Assisted-by: Codex:GPT-6
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Backport validation: Linux 6.6.166 x86_64 bzImage compiled with and without
the fix. A handwritten QEMU fixture showed startup enabling a test IRQ with
priv->line=-ENODEV before the fix, and priv->line matching port->line before
IRQ handler lookup after the fix. A separate fix-only kernel booted. This
controlled test does not reproduce a concurrent open on OMAP hardware.

 drivers/tty/serial/8250/8250_omap.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index b4df9c377b15..5e41f8c3a94f 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -704,6 +704,9 @@ static int omap_8250_startup(struct uart_port *port)
 	struct uart_8250_dma *dma = &priv->omap8250_dma;
 	int ret;
 
+	/* ISR and runtime PM need the line; probe sets it only after registration */
+	priv->line = port->line;
+
 	pm_runtime_get_sync(port->dev);
 
 	serial_out(up, UART_FCR, UART_FCR_CLEAR_RCVR | UART_FCR_CLEAR_XMIT);

