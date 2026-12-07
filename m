Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796646923;
	b=CmETjNtkKBjGgyVMdTDb2OMbJG0jcSxCgARt++vxutISqskTq21og15p0nfEpHT1Om4S
	 qz7SrQCskr5iXHJNstFs95uzVAhBkyxc6rBE6B8ft4Ht0xho4G1HsCJH2+0riG9uh4YCx
	 4d7VW3LG50TZTuiScYUFwcupzvYkBcEsuuuMqZnlMSMQn6/Tugh3uUdy2EyXrYQgLr1uU
	 03X1K9VQDy+1thpyKBFD403jqtZVwRc0roMsXUsw+unp8h26K7MQo4s2DOas61JOcBVdm
	 HqblpPf7x21fvhKND35Y1IFm/MytkReVoKAF8dwCe9kekfsx7hpjJUvKW3CMrThFk3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646923;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=hBFj89AhSjzBYTyNYx5/hqJCIB+aUuR5rAY1nTXxBLg=;
	b=JEHXQmfJVML16bRbslZzldlrBIJTrRBlsM8mzrszTvw8TKKwVCHJq69/cN/mrmZ8oeDn
	 uqdyT+wGAlFpEbYRI5yekcNRaWNLZzRce37RAdc+GTz2QH1DnLqcQmY+W4Q1oN1Y/Dre9
	 PmUYlXrv5mTsQIovxWTYs2tp3s9Vi6B8Ns07zR2qYta4z1+hhu5b6sJ3zYaqh5ti+tho+
	 J7Pa0AYadHMvPcuOn1PKNqxethVojt5cjd2hwiSwZXlNaT55nSF3dB6oMkJTvukNoJeNP
	 XNIrpjcibP+hMaDlvGnqmzbyl0Mjrk0ZXrCGsSkmC6ksXFtG/EfutZXul2lL1uWcjnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D4gLTj4H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F214606A695;
	Mon,  7 Dec 2026 12:35:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D4gLTj4H
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796646922;
	b=tIuR1B/JZvA8S/udvyF3nY71ubVTpn5358AeqSbct+9nFnd3fskRRJSg+mt5ncYdXzUc
	 ZiJoHhkl6vqcjDco0vGBqV7WVGvCOfMEMNVeSeRsg3XUnl9cD+ps4ue+nQEjrMIhIbdqa
	 ToEKF+CSPiQJUULvQvDGMvse/cO1oPzvw6MyWwlOrqNZQOLDAE/iSuD56UIDDpYHo6hsz
	 wRAsh93AJldsv1dqyo0tBF+A7o7JweTxxDLai/WzuvvK5FlwiW5ymyEKxtDtuu66mTkQi
	 IZYzsaCwv36rnRRJGDiTINSGphO+TWc9/ruFWW54HbqBCGOzYIKxI9HYnCTyJlOILsA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796646922;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=hBFj89AhSjzBYTyNYx5/hqJCIB+aUuR5rAY1nTXxBLg=;
	b=FUsgCq6jPwRw0Kv/yKZlbYMQy7HcVuN3aFMh0+9ePoH9FeUzJpMsjd25JdM3R8vwzjwK
	 AjVELqs8G9bZ6fEsq067aIryxe4YuM06uQJweHAugYnYb/idSFeGIm3pjKnPbffgVcAZH
	 iTEg7w4ltIgghJKz4dxdCusnHTkXiJSmYIdP7Ctq0RA0xjJnfg76SfKCiY3mpbDO77Ekq
	 Zqrbg0sGwZXKftSTWPlDmysg3ADHuig+sI0YsCzJOBLLsf35iWtzCpPoyZjoJwm8LPBBF
	 /4Zq1vh+fDMh/3A+K4TcJ5Q06yvY6HhwQGFGer/HtBTHg0uHt3NLOQyo4AGGLeoe7iw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AF5AC1F00A18;
	Mon,  7 Dec 2026 12:35:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646922;
	bh=hBFj89AhSjzBYTyNYx5/hqJCIB+aUuR5rAY1nTXxBLg=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=D4gLTj4HweCo0a4L9jUonGsiGqBfOSt6KbWldEXHAfwwyi+NJ0nTxjvu27l3ZyLbx
	 jEz0QeO9ktALlbtd3xYn+PFqd0IuK/ZDs74XSjNc4MDFnyxwiE15Kt+xCMbP+kNuil
	 ISPfwHcZ4mIdMdxu1wuqSruT1fo83SHERGORLRJ+mYH9orAgA1KI37Ye3B/DsIWcHi
	 fE7aW/TEyMasonOlKH8TxEwDQlpMsj8xTUYIn9jvJIyr1n8dc6EzuWqBzqN5ErzWT4
	 +DxhQ9WeLQAmshyzrkxjzsM+Tqf43ncNZ0uGJNZK6iI+4j/0lMj75FmILlswqqLLbn
	 tZF70FrLYghhQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 429C250BE4;
	Mon,  7 Dec 2026 12:35:17 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH v2] ALSA: serial-u16550: shut down buffer_timer on teardown
Date: Mon, 07 Dec 2026 20:35:16 +0800
Message-ID: <20261207123516.506-1-luob87709@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796646916; l=5236;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=F//1SBQALw9AE1Z+ecINULvK4hbRFzgSmz5ZH/IazAc=;
 b=IdweuEUn/LJK3DIkew7oXhf1eyGTK6KFybW6L+92y4Y+SvaCMPSiImncAUNpnytqTiXtk5WzN
 xDdoJjyZr0VCdK50pv2F0JzznmhadN0K6wygxOjkteFfrVREihbMsMv
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

In polling mode (uart->irq < 0), snd_uart16550_write_buffer() and
snd_uart16550_io_loop() arm uart->buffer_timer to periodically drain
buffered MIDI bytes into the UART FIFO.  However, the driver never
synchronously shuts down uart->buffer_timer on teardown, and
snd_uart16550_buffer_timer() does not check whether any substream is
still open:

1. snd_uart16550_do_close() runs while holding uart->open_lock and only
   calls non-synchronous timer_delete(&uart->buffer_timer).  If
   snd_uart16550_buffer_timer() is already executing on another CPU and
   waiting on uart->open_lock, it acquires the lock after do_close()
   returns, calls snd_uart16550_io_loop(uart) without checking the open
   bits in uart->filemode, and can re-arm uart->buffer_timer if
   uart->buff_in_count > 0.

2. If snd_rawmidi_output_trigger() races with
   snd_rawmidi_dev_disconnect(), SERIAL_MODE_OUTPUT_TRIGGERED (or
   SERIAL_MODE_INPUT_TRIGGERED) can remain set when
   snd_uart16550_output_close() (or snd_uart16550_input_close()) clears
   only the OPEN bit, skipping snd_uart16550_do_close() and leaving
   buffer_timer active while snd_card_free() frees uart->rmidi.

3. When the platform device is unbound or the module is unloaded,
   devres releases the sound card, UART I/O region, and struct
   snd_uart16550 without ever calling
   timer_shutdown_sync(&uart->buffer_timer), leaving a pending or
   running timer able to dereference freed uart->rmidi or uart memory
   and released I/O ports.

Fix this by checking SERIAL_MODE_INPUT_OPEN | SERIAL_MODE_OUTPUT_OPEN
under uart->open_lock in snd_uart16550_buffer_timer(), clearing the
corresponding TRIGGERED bit on input/output close, and registering a
devm action after snd_card_register() in snd_serial_probe() to call
timer_shutdown_sync(&uart->buffer_timer).  Because devres executes
actions in LIFO order, buffer_timer is permanently shut down before
snd_card_register()'s trigger_card_free() frees uart->rmidi and before
the IRQ, I/O port region, and uart object are released.

Tested in QEMU KVM (v7.4-rc4, KASAN + LOCKDEP + DEBUG_OBJECTS_TIMERS)
against an emulated 16550A UART (port=0x2f8 irq=-1): 25 cycles of
module load, /dev/snd/midiC0D0 polling writes, close, and module
unload, plus 10 cycles of polling writes and sysfs driver unbind/bind,
all completing with 0 KASAN, 0 ODEBUG, and 0 Lockdep warnings.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
Changes in v2:
- Register the devm timer_shutdown_sync() action after
  snd_card_register() in snd_serial_probe() so LIFO devres teardown
  shuts down buffer_timer before trigger_card_free() frees uart->rmidi.
- Clear SERIAL_MODE_INPUT_TRIGGERED / SERIAL_MODE_OUTPUT_TRIGGERED in
  snd_uart16550_input_close() / snd_uart16550_output_close().
- Check (SERIAL_MODE_INPUT_OPEN | SERIAL_MODE_OUTPUT_OPEN) directly in
  snd_uart16550_buffer_timer().

 sound/drivers/serial-u16550.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/sound/drivers/serial-u16550.c b/sound/drivers/serial-u16550.c
index 8f8bcbcdc879..ad60fa637d44 100644
--- a/sound/drivers/serial-u16550.c
+++ b/sound/drivers/serial-u16550.c
@@ -298,6 +298,8 @@ static void snd_uart16550_buffer_timer(struct timer_list *t)
 	uart = timer_container_of(uart, t, buffer_timer);
 	guard(spinlock_irqsave)(&uart->open_lock);
 	snd_uart16550_del_timer(uart);
+	if (!(uart->filemode & (SERIAL_MODE_INPUT_OPEN | SERIAL_MODE_OUTPUT_OPEN)))
+		return;
 	snd_uart16550_io_loop(uart);
 }
 
@@ -509,7 +511,7 @@ static int snd_uart16550_input_close(struct snd_rawmidi_substream *substream)
 	struct snd_uart16550 *uart = substream->rmidi->private_data;
 
 	guard(spinlock_irqsave)(&uart->open_lock);
-	uart->filemode &= ~SERIAL_MODE_INPUT_OPEN;
+	uart->filemode &= ~(SERIAL_MODE_INPUT_OPEN | SERIAL_MODE_INPUT_TRIGGERED);
 	uart->midi_input[substream->number] = NULL;
 	if (uart->filemode == SERIAL_MODE_NOT_OPENED)
 		snd_uart16550_do_close(uart);
@@ -545,7 +547,7 @@ static int snd_uart16550_output_close(struct snd_rawmidi_substream *substream)
 	struct snd_uart16550 *uart = substream->rmidi->private_data;
 
 	guard(spinlock_irqsave)(&uart->open_lock);
-	uart->filemode &= ~SERIAL_MODE_OUTPUT_OPEN;
+	uart->filemode &= ~(SERIAL_MODE_OUTPUT_OPEN | SERIAL_MODE_OUTPUT_TRIGGERED);
 	uart->midi_output[substream->number] = NULL;
 	if (uart->filemode == SERIAL_MODE_NOT_OPENED)
 		snd_uart16550_do_close(uart);
@@ -839,6 +841,13 @@ static int snd_uart16550_rmidi(struct snd_uart16550 *uart, int device,
 	return 0;
 }
 
+static void snd_uart16550_timer_shutdown(void *data)
+{
+	struct snd_uart16550 *uart = data;
+
+	timer_shutdown_sync(&uart->buffer_timer);
+}
+
 static int snd_serial_probe(struct platform_device *devptr)
 {
 	struct snd_card *card;
@@ -916,6 +925,11 @@ static int snd_serial_probe(struct platform_device *devptr)
 	if (err < 0)
 		return err;
 
+	err = devm_add_action_or_reset(card->dev,
+				       snd_uart16550_timer_shutdown, uart);
+	if (err < 0)
+		return err;
+
 	platform_set_drvdata(devptr, card);
 	return 0;
 }
-- 
2.43.0



