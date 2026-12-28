Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798477280;
	b=jQOPgqhcw2Mcm+8628q2gFYp1eE0Kkwp9WJuiLV7FEqnUZ0nW4UhM6vLxcrhE9lBtOWn
	 HgxbvQe2wWq5Ej8PV1jtEiht3NThDi0L0LRX9/7/WADyRbnMMipT1n1fTxpEqjF9hoti4
	 WD6DwNCmAnvgWhPL5Hc0cKD8oc4fGPw7dn8HMcKaB0mm38ahAWTDBObvOIU+B/8HhIwEV
	 ruHRqSJgJ7yvSm8Z2fXeBP2BRYeNGgmUdfxO9cG+NriEK+Pe65k5BjQveHqHJTJKz5EX3
	 hx71y2os8/zCNrDN+RcAdNqPpG63SJ/aMmre2JNKnydckJHN5enKjfqSZQmWHcb2Y+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:Received:Received:Received:Received:Received:Received:From:
	 X-Google-Nh-Sender:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=opPpkc7FqQVsa29whoSw6LF+wKuhl21LsJYRA3b58GU=;
	b=KgG6G0EkMbpGMOCmK0Iku87QSwv83ajem0QB74k/sJBTZipcrde6oxrBHfOAT+G6MKJG
	 lsTki4pmweD7bchb+G4R5gpdZ4u0SGiCtd2wKPq4qsBWNTJD3Pvw2dh71Gyun5OBlUcI0
	 1J13ngMAGPINveurL7BDiiako43+3lZkZrAdK/JyF/I9p9yWVpEAHUaeSsUYbKDBAvYtt
	 2tsAwcYC8HMWyRQqaiMdFSx0eVMlI3gtjtksS5huyy/mlWx910YD9ub+lA5CrniTogXNm
	 wln16wOG0lUvOmYLfuhCDePbQ8IUtXSUoEbEnVGaC6u2VZBBsojJBkIG8Ge6IPHob0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHXN9pdf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C97606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68C97606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHXN9pdf
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-921cf98f9e4so37181716d6.3
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 09:01:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798477279; cv=none;
        d=google.com; s=arc-20260327;
        b=XzsBd3XWFm10JC0XclfgLmcW6Q7srlGWAMiG9U7Ig2vlV3wHciXEQfRjtTRcV0vwzv
         jvWCEtnDkddsDd0zwlNnK5dUHvFAimBoInsqgAd5CQB2Yye9y3o3G8lb8M7Nw7fAnXFy
         RO46Hth7gsoloqnXp6p35Mge/CfmjP8L8FQHh+cHaOPATMWHZXrCeMw1mXU8zEr50rca
         J4kFqkjmFePDJZJcVeuWxCZ9yQog5k25g3qGs1Vhx8MUTI+DdBU7iJh97VTgq2xQjfT5
         wnbWelml5rnTfR8VHsgUUGodWvLtIVkch8sVcsXSoRSbP3GCR5JNKzbAatmZ1AIg8qVq
         fyIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=opPpkc7FqQVsa29whoSw6LF+wKuhl21LsJYRA3b58GU=;
        fh=P/k22QAqdAa0/xpRFlJjS+LCd/UB+K9Rw+v0EYCp5Pg=;
        b=CaWv/eNIRVn2qsBMsFJ8M6lRQWG5lZLd3kl4ivU1Zq5iTyOY/2CitwRCrqhwjfjecp
         3kkp0DDzQIUbHliAKutqNd5bbn6SvGQ5ZeLwY2U1fvI6fOSwvO+UYJcVQqKDq8bvQI97
         rClfA+qMAya+BMy2+VOSqDBTidxC5J4AV6vA9IMLc2tQ+GgieCdo6OO7RDRL590yM9qB
         oYf1Lp6QAKX0tI+TIemp8dwMpQeWbUA/2JfCbf/kfqTyIZP0rgPKi+mwbMBxPqsVrQ+P
         LRqSGHBaBzuJF6ewVR+muaY/oZj6+4XOh9ep8SFkneRachyx77Ak5qyUU68Pqe+4wb25
         acag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798477279; x=1799082079; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=opPpkc7FqQVsa29whoSw6LF+wKuhl21LsJYRA3b58GU=;
        b=EHXN9pdf9/DmK1rNnQZHyxuaFeg2K9PWVHW1DAQLKGZogrbSWxs+If5vAz6n6+Xd9O
         CzzlaCqcWzRboWMk/sEOe/yRRK2Zdx7GEbhCDy4+zK2g5cd7+WGk2lUDBdyi6drJcHIv
         3umms5WIY41ckmRWUXdm0Zqo9jI1S+9cGVx6tIIVPq36KXoxxo089KtkFz1ofnawNrgp
         dC09RRE/xDF743zAjZcrchyAgN9kd/0LAKAWdQtwNtLEvJHqsl+D/bK9RYGiNbYH+eDT
         sDMyIDQkNGhA6Ggopl11hWPB52lPqcLZJOZ1RknCs3024FNDfCcXufYK61ybuGCNvMBd
         UEsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798477279; x=1799082079;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=opPpkc7FqQVsa29whoSw6LF+wKuhl21LsJYRA3b58GU=;
        b=PT1VUxZ0Te4HzMqHAUEoeRfp9jZMgfrF0x1+nMX5FNljwvYzYbuPAJd03Fl1ldOZrW
         yKXXx5lFpbwnNSaccWGhl7i0swAlLTbGHdECc+/C4svLE7X00PaNLRi8dbN+7t8K2OVt
         2lgWRdh3ss9ri6EdvETSoWbiA0X5Ocgg1bCRysq0u3zuNjCpFmEyLLAFjjlG7hn+85aR
         2jqPKV8z5mmysHWCQJukDYQ+iUgJ1gwpRPviHv3qmo79ksRRP/KLFiSkxxoDNZ8vtuGo
         26B3+e1ZqPc2x0NkdFi1+Y1sS3VqUfPpTw62LSD3Yc7qydKybGQAG9e9pnoZtgPyF5bY
         NT9Q==
X-Gm-Message-State: AB4q+uFNIzEhCncMjxj3E5nq4KJpiIxbAhfrMSUokqYV92BQIme6po4G
	Qd816PaYtAfXs/gNVoJn6EQrQ1Dnt/ZvRxZuiOZX+r5CdPtiKqgKfxILqvJ7bcSlvzL2SZ93giC
	WaOiETnRofUSTmIgM7eFTGMsvZNh6JaR3Sx/GG00yPw==
X-Gm-Gg: AZFdTZdQiMROB5lUFvYeQn2Q0zJzoHOC2XGk1mcHvf4Dpsc1cfWteH6x+QrXmTrNWWe
	KVXytE4pQvzu7nNqdncIV9AYJwvEdbT0Jl7RPnAm8nldeTVfOcvmU8KdYLSceExc6pQ7Rblbzl1
	ze8hmKFdFteEOSG/r7I3f1DZZG2pi1QMS8Ad9sQ0nhV+ReOOEiEZmkU/AKWauBqWW/HITn8etIx
	BBr4RxkKtr5BugoJ+jrZO1SDzx7ZXdT2nHjLQuD/x3qrNMLrjX1WUsORD/6Mbpx+Y1qqdgiFIvZ
	DdbD/HmD8Nljz2pA+EP5Qk8NdqNCX7RYnen9E3uLVm7RUyhSL1n9RoQQnM5X6//QeNQrvWHjLuB
	itXOq2kngYDDXYC66FKI95X37Jl82cpuqxOMtgBit4D7V8wGG2TSJ/pRFzeg=
X-Received: by 2002:ad4:5d48:0:b0:924:41dd:1459 with SMTP id
 6a1803df08f44-9249fe66181mr347461446d6.36.1798477279369; Mon, 28 Dec 2026
 09:01:19 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 12:01:18 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 11:57:09 -0500
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:40:19 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:38:53 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:13:17 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:02:25 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 09:06:09 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 09:00:31 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 08:55:39 -0500
From: liu1298662399@gmail.com
X-Google-Nh-Sender: AW_J_Up5zcnsGlOqhP0atXIuShox7YimGwwlqLdR7-qkkq6wSv3FS5FK0gcujlN1rX_ocm_zWwRIbG_WceN8UV6mua6oV6T96tjTy4KMHOA4kib9q0agkggqKk-I6RrvsJVTUZz_rlVPGUQdGEnQxck9wRzea6uor62SZuCi8MMXyx-bEq0uehBja4-cZfDK3SSSFZ2r4cXOuc0qO1DSgHHkrEcxyp4kYt7EyWIz6fSH726mpf8qtAy-p5GI350-h-Mh6Q
Date: Mon, 28 Dec 2026 12:01:18 -0500
X-Gm-Features: Aa3M54oe8qgH_QFG-qnuYCZW0cVbV9sMqPoDFEK9C1G4dEnRIeOaxJ3D3jeA40w
Message-ID: <nh-49f80845-0499-4069-b168-ab3cb02a718d@google.com>
Subject: [PATCH 6.12.y] serial: 8250_omap: set priv->line before enabling IRQ
To: stable@vger.kernel.org
Cc: jirislaby@kernel.org, gregkh@linuxfoundation.org, 
	linux-serial@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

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

Fixes: fef4f600319e ("serial: 8250: omap: Fix life cycle issues for
interrupt handlers")
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
Assisted-by: LLM
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/3b3a642f7df2285f49a7bbbe5d1c23fa442c7d94.1791873876.git.jirislaby@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
[ jiawen: Assign priv->line before 6.12 startup accesses PM or enables IRQ. ]
Assisted-by: Codex:GPT-6
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Backport validation: A 6.12.123 QEMU fixture observed priv->line set
before a test IRQ was enabled. It did not reproduce concurrent open on
real OMAP hardware.

 drivers/tty/serial/8250/8250_omap.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_omap.c
b/drivers/tty/serial/8250/8250_omap.c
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
