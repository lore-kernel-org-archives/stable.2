Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796630088;
	b=0xGBeneU5vnOdr/YuhxxXEWXaZOKC/+WCJr4+llU6hoQslqWvv6xu6Or7/ka2BDBfK/n
	 KsJIvattbGrA0xWLpeUpQNTdMTADhoZKjJ0mf+5S4orYcBxme5d+wCNf+HDdDHNgL8TKS
	 Urrs75g4OLIxjYNZxnk9j0VR61taNeYmDG+VDuVM1PvC5emZmh/oEh+6AonlOEw+/bfQ6
	 5P3lPmppFpyk1CuMK5Bb2++bgvLUemXHcqTD9zYS+9bzq+qLIfSsLlRyOQ4fduZyha9mA
	 W94QPZSrijNAvpmkHQoyQpE1WivmkSwqyGu6yMNLbCZ7ilr3wE+Z8QY4W1/vAs4Yv9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630088;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=KB+M9Pkxwd2AeFsF+haREXoCSJUgFetJ/K427vq/yPU=;
	b=klbi8DbNsUDffNlHPMJ19zp4Bzk4H1MMIPyg3hJ0FeSYozwHHLR7e3KGWUf6Odzsd0Uz
	 lCiXZYy0o74f2UbPtv5WsNZFcbXBbyjBFMaJn/p1aAdTB4pDM8LTEgAaaSN7PMnpptcGq
	 k2xS6R4B2n00FtoXMQuIDdIzuL+JYVT5YSCMZ+QRYGakaZoZcPS4S1qBd3232wSpEnD31
	 Z31cZlAfsNkZI4ll5sEd0q8zUNTyF3nuA5gDdBW8ynG4Klhv/0t+A8/pAOHbzwLKoUH/Y
	 BS/wDAJwNaj8yb7zmqOEuPsbrizUeUh1SbEIJcO9xyo+RMTuOEzFHslWZahL9VAOdsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R2BEO14m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5101606A68F;
	Mon,  7 Dec 2026 07:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R2BEO14m
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796630088;
	b=yCqC6MSfHFRgpkS+E4KOhqQDoxXBJ1A7z/DXojI0VtloDBIBp269y1anWUdl+JKftNnT
	 dlcHa67kahpwmwstLY1u5LqhLXMPWSNE7/3F+xGA1jq3Vjh8meeffH+n0B0lCjOpYSrGE
	 SISbbqzSHUK3xi323VqOtmH4yUepLHP6bLdqHW1bN3OYFXRJ/X2Ui0foaGP2hw9ktN2cP
	 Pu2oHMqpMRIGETo/RJIZ+6wTrg93zoYWnjW4cbK6A+Gs8O2nNNNIwzTPLkXzKz+yo4d4r
	 /Ze/OHsm3y2dPEyNN8xr5DCgr/UGoT7QJZm/FC3VxcpJvS09Sl0s0dZmBi7GH8rHVAQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796630088;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=KB+M9Pkxwd2AeFsF+haREXoCSJUgFetJ/K427vq/yPU=;
	b=AGEzs17Akc/lmbuvChe2KeNvBf/JnjImbBVv/XK6TatOYDmICj3orttH6C7ltfFFzrEw
	 T5rsOAGBzH7VUrrZ1npENJGbTwo5ZNVAghg0rNBFeZ2LeVyhvMgE2TK6D0a1rKGrmrMsr
	 p3+Lmzg5GPulex34jvVDOPa9LEf5vS8XFE3OiNOYiy2QPjzOiTRKk2k/HsurPRzs/bvAT
	 L8YcUvHQIc0fnSEw1Mb41IggNi2mVu9rqQyBzqoFjFo7NnlQhhjuZeOJIpcoNZv+ilAJK
	 Sn+rrNQtbZvfW0EdEqFvnMhrKgi9M5b9HjXGvEGhSQuMjuas2jnOs8tnu7Kxh/mBkWQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F3FC61F00A1F;
	Mon,  7 Dec 2026 07:54:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796630088;
	bh=KB+M9Pkxwd2AeFsF+haREXoCSJUgFetJ/K427vq/yPU=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=R2BEO14mmjds4nTes1s4CSG2zNuJzPKqg2u1EEop1wBHPLhlQKVLlw2SAvu8KcTcR
	 xM9Ryixh3QvsiwNY3XUFnjErqsMgqOW2AqMrTpTlGxx1UiNoUlUgpULwrE0wY5O95/
	 K2YQtPLuF/dtkD5CAevo7frjJluz+QoEBrYPdgE7goAzd8f2++NmOpToIVhQ0WgU+l
	 cSxDtFm0rhQhLNa1+uFLfx+phj6BPccEiJwHzp5dasVhXU8QWzfpGLoZaUQHwzsfFu
	 uMB3FOQswpFqXIut9fm4jP3+utCsA/AQvDdwroAuZFDE5diHTEezsz56J5/9gei12L
	 5XFpLzdG3R34Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 85EC050B64;
	Mon,  7 Dec 2026 07:54:47 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: perex@perex.cz, tiwai@suse.de
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH] ALSA: serial-u16550: shut down buffer_timer on teardown
Date: Mon, 07 Dec 2026 15:54:43 +0800
Message-ID: <20261207075443.378-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796630083; l=3551;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=TAmuUvg7MJlTIGZlhFlcwWP3mXK2V0ST7pwNEOrN2yA=;
 b=R1AQ+uypOsfeGZowWvIrqSwGo+5Q5zz+QvgfCUBn4Nef0eq6ZdEgcLu3MJLqT6L2NtsWfzp40
 2RMYICaaOs4AELpgd5FvE6utbQeIAdSg16AyUnOpkhEAoVfWdLCbBUG
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

In polling mode (uart->irq < 0), snd_uart16550_write_buffer() and
snd_uart16550_io_loop() arm uart->buffer_timer to periodically drain
buffered MIDI bytes into the UART FIFO. However, the driver never
synchronously shuts down uart->buffer_timer on teardown, and
snd_uart16550_buffer_timer() does not check whether the device has been
closed:

1. snd_uart16550_do_close() runs while holding uart->open_lock and only
   calls non-synchronous timer_delete(&uart->buffer_timer). If
   snd_uart16550_buffer_timer() is already executing on another CPU and
   waiting on uart->open_lock, it acquires the lock after do_close()
   returns, calls snd_uart16550_io_loop(uart) without checking
   uart->filemode == SERIAL_MODE_NOT_OPENED (unlike
   snd_uart16550_interrupt()), and can re-arm uart->buffer_timer if
   uart->buff_in_count > 0.

2. When the platform device is unbound or the module is unloaded,
   devres releases the UART I/O region and frees struct snd_uart16550
   without ever calling timer_shutdown_sync(&uart->buffer_timer),
   leaving a pending or running timer able to access freed memory and
   released I/O ports.

Guard snd_uart16550_buffer_timer() against SERIAL_MODE_NOT_OPENED under
uart->open_lock, and register a devm action right after timer_setup()
in snd_uart16550_create() to call timer_shutdown_sync(&uart->buffer_timer).
Because devres releases actions in LIFO order, snd_card_register()'s
trigger_card_free() closes all open substreams first, then the devm
action permanently shuts down buffer_timer before the IRQ, I/O port
region, and uart object are released (and likewise on probe failure).

Tested in QEMU KVM with KASAN, LOCKDEP, and DEBUG_OBJECTS_TIMERS
enabled against an emulated 16550A UART (port=0x2f8 irq=-1): 25 cycles
of module load, /dev/snd/midiC0D0 polling writes, close, and module
unload, plus 10 cycles of polling writes and sysfs driver unbind/bind,
all completing with zero KASAN, ODEBUG, or Lockdep warnings.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 sound/drivers/serial-u16550.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/sound/drivers/serial-u16550.c b/sound/drivers/serial-u16550.c
index 111111111111..222222222222 100644
--- a/sound/drivers/serial-u16550.c
+++ b/sound/drivers/serial-u16550.c
@@ -298,6 +298,8 @@ static void snd_uart16550_buffer_timer(struct timer_list *t)
 	uart = timer_container_of(uart, t, buffer_timer);
 	guard(spinlock_irqsave)(&uart->open_lock);
 	snd_uart16550_del_timer(uart);
+	if (uart->filemode == SERIAL_MODE_NOT_OPENED)
+		return;
 	snd_uart16550_io_loop(uart);
 }
 
@@ -733,6 +735,13 @@ static const struct snd_rawmidi_ops snd_uart16550_input =
 	.trigger =	snd_uart16550_input_trigger,
 };
 
+static void snd_uart16550_timer_shutdown(void *data)
+{
+	struct snd_uart16550 *uart = data;
+
+	timer_shutdown_sync(&uart->buffer_timer);
+}
+
 static int snd_uart16550_create(struct snd_card *card,
 				unsigned long iobase,
 				int irq,
@@ -780,6 +789,10 @@ static int snd_uart16550_create(struct snd_card *card,
 	memset(uart->prev_status, 0x80, sizeof(unsigned char) * SNDRV_SERIAL_MAX_OUTS);
 	timer_setup(&uart->buffer_timer, snd_uart16550_buffer_timer, 0);
 	uart->timer_running = 0;
+	err = devm_add_action_or_reset(card->dev,
+				       snd_uart16550_timer_shutdown, uart);
+	if (err < 0)
+		return err;
 
 	switch (uart->adaptor) {
 	case SNDRV_SERIAL_MS124W_SA:
-- 
2.43.0


