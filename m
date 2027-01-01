Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790626;
	b=jLgfysTXa2xER8tCfoSP2QiK7+buBcGIzRkwzkm5ywyld/6NPuSTT9tv/uRSikdvztpb
	 uC9Qlh0yvfMvXIo8DXFO67LVB2zeoRTvDKMY96bN+PpkPCu67IdVbc9s28ILeMCZ3jVEc
	 6jD6GR6TOETkxyCQ9H/6Ie8v95Nali4GY7Dcb2W4a853ecZywlxvoxVEH6JEOhczoIf7m
	 IU1cAD1aOMj+whP/pzafbgLDbBSEfhDKYPrIvVHFYeNmo5cY0+A9BN7c5GoqQaRsCDIR+
	 z4iFhbzgOrw8Gm8LVtTmmj3u82UNIVuEnAWUBpIRN2c2jkF/f4gOciDzeqW8KoE0afg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pdKx/1cnIyvUDbl7bkzb2xl49ryCrLUQevOleLiIYgk=;
	b=E4KPN1+r0sWdwTsyfhNiJ+bDwgFC7zSr6swi5Qd6IKytfb/fzQF2v+2JoVHrPx6wiwOg
	 u5u/+/yFweJSw03NzJGgcic4vC6vDMmjQLlXskt6cx6fHwdxqNDdJpwHlxWkRgdhHz65x
	 9rmSMB4pQB2CGyxKIfj5WpJEc2vNN5Fv3kGQyCm/pX7Xaa33dBjL5TA7Y9bb2QUWJtCp1
	 j6LJxvHFbEdLmQUPRJcEJSfiPSlh8POa6uumnZlQ+d1OBVBWQOomjgZlKRDsXTLesloAM
	 WaQMQ0noSj4zIN+pr5nXYeqdiUKgGEy2YxoKa828yqy5tYlKUQ6ixTaXRxlqSkPZixQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ogkZxV9F;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A3B606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 08:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04A3B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ogkZxV9F
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3be8dc1fb10so55956871fa.2
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 00:03:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790624; x=1799395424; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pdKx/1cnIyvUDbl7bkzb2xl49ryCrLUQevOleLiIYgk=;
        b=ogkZxV9Fj4yolEZ1/0Sha+lO2FYmOU6pKlGM+/IOvGIug1zPx2nJ9ufhEu7rW7x3nP
         6lrplqF3z7XBeBXCB5PsvNB0iGD4h94GhGhRWcOLLy9gUCIRshPIIA8jQa3CEfLr7sWO
         o1kf1OfoC2i1dOYQi1vbpS4Qz5HBbNagVmBT5EjRhQgET4h1reIjDFEqz/xehD4KovWm
         pFRS1E/SOMRCNbXlznDpfzuX+4AXeQJmsQD3OzT7Y3YrtPaAfc6gW/yx4hFWbjjZpEt/
         xBrGqslDC+Low3FFuR+0Apla0zjsb5LmWhvTevc/XbmwU7JEU7PQyTPGwEjJ5JvafZdQ
         dcjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790624; x=1799395424;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pdKx/1cnIyvUDbl7bkzb2xl49ryCrLUQevOleLiIYgk=;
        b=tLzU/kTl819w0EQktkmmb4oIOMhu7v1oFoJ5zueA7/YYJIwjHZ3w+H/BXRcQvbZr1Y
         kO4vtpJ+DbdQOx5hkaPosRTM9B0vlhkWeUZoniLgE0GJ3pyy4rz5up0gCl7oWzI4WF7a
         HXQgxuDXziYnBz9A7TzJ1NWUrTy9VFehKE6x+WhQmkLtnVk47+bhkyzQ9YELtSTEHLYp
         Nm+iYHozortUAPqRnrmabKBphxQUwOHaqMafa1WuulbgTV2w9tCqfeDfFir6+y0dSWs0
         Oag2KYX+0Ezxy2xNuwirddvuOkNCd4e2dRH/yvt5T7dRAnk6CwuzE5fhDOzlYzwyJGuS
         hFig==
X-Gm-Message-State: AB4q+uGWNZ1WzKAyfhmWT6KRPCpF/8Mgz7HLyZC82W82O4IoXE2cRvDU
	rdvN9QHDy2oIBwly/2CLWw50sNSxczSlNFOR5TI+unam8wUcn5LPj/prwhJIIcS/MZwgPA==
X-Gm-Gg: AZFdTZdutBSbGV6fuhLQ+FuPsJPS5vd14WRyNT8b5JB/wXNaSx+a7rWGyHPoqGBJ5Gx
	vA7KfEeLT0wsdQup1Pynuc+3NR3jh0u8XZEWJQSENKtnc6cgb2mZ7MQNnDWg1T3btYLo1l3TOvk
	EWzEzbhOEgvRXbcQ4FBhT1cP3/e8IC4cgjllGJuIFrZMcxD7JhXs6tAx3zfXYAndv8VIe7iK6zk
	UfANdcxDwY4viXNK2QYLR7KLVx5zX3dLRpyAEvCSWjj38CykQkmtvfnNSgbDdFVWsrR1RGktG0D
	VJGSnQ3ETwIrXmSfwh9fYHA5xyDU1Am4OSLVoKI8vGRptNg5+ZpWA5WIwQA7ae6Ba1DiYZJ0stI
	p//bASnN2h24fmCO1qNlPLObPdh20Rn+gq5be8av1yupVEbExe2uWOPGvpArCL+0rFno/I/g4dB
	Xo8vLPVovbBr+o8Cl7wFPMIJrlsE6yNwaWHvxrSVaKjyw0dAPXkaw0fHQBkaSaprQAsMjUr8MDE
	mZDC7BeNWuv3HKORt3QsZJKCLZQWD424IwFyu0fQ4NkYncFMnNcm0fdupbgNxalw7gDKJ4SoIJa
	86X0eCs4FQcOdkN3aYqrnocFnUaX0YEYhIysxm+ZWZqYajkzsdM=
X-Received: by 2002:a05:651c:a322:b0:3b0:2810:8c51 with SMTP id 38308e7fff4ca-3c253b5a7b3mr63277481fa.12.1798790624023;
        Fri, 01 Jan 2027 00:03:44 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2027.01.01.00.03.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:03:43 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: stable@vger.kernel.org
Cc: jirislaby@kernel.org,
	gregkh@linuxfoundation.org,
	linux-serial@vger.kernel.org
Subject: [PATCH 6.12.y v2] serial: 8250_omap: set priv->line before enabling the IRQ
Date: Fri,  1 Jan 2027 11:45:58 +0400
Message-Id: <20270101074558.620-1-liu1298662399@gmail.com>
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
[ jiawen: Assign priv->line before 6.12 startup accesses PM or enables IRQ. ]
Assisted-by: Codex:GPT-6
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
v2:
  Resend through git send-email after v1 arrived with wrapped
  patch lines. The diff and commit-message body are unchanged.
  Restore the exact upstream title in the subject.
v1: https://lore.kernel.org/r/nh-49f80845-0499-4069-b168-ab3cb02a718d@google.com

Backport validation: A 6.12.123 QEMU fixture observed priv->line set
before a test IRQ was enabled. It did not reproduce concurrent open on
real OMAP hardware.

 drivers/tty/serial/8250/8250_omap.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 7a2cb61666ff..1b83d951138b 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -716,6 +716,9 @@ static int omap_8250_startup(struct uart_port *port)
 	struct uart_8250_dma *dma = &priv->omap8250_dma;
 	int ret;
 
+	/* ISR and runtime PM need the line; probe sets it only after registration */
+	priv->line = port->line;
+
 	pm_runtime_get_sync(port->dev);
 
 	serial_out(up, UART_FCR, UART_FCR_CLEAR_RCVR | UART_FCR_CLEAR_XMIT);

