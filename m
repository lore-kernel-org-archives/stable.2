Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797495522;
	b=HPfDrHmuUOIb05kX2CSzIFRqCH6Z66olfhg7vrsT5BPDBPwLp+viAtZ0abELlnnnxHZR
	 eS8w/qN7yvP5uq6qEq1zARMKjUXpTH52awDD73jLSoL4Zvvc4YFfs/YaV5d1on+N3HWce
	 9tIr4YOXQZK24/2/abmpBxUpKFBfb0opArdS+TaHBATq5cDSnQj2iRSHdffRZvtMrJCQV
	 8CrRETAMo7vv5dUBAnW9x3pL3E0wyIvHlIytb0k4XUQa1gUT0R/HK1qKVpk+PK9JxnjSI
	 daI5MQ6sMAruiwI/SdcSd7Ubo97WBWl0rWwExk3uZAg8fYz1dYPV8z59M4Q1R9q7zNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495522;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Z6dZVhKLk5feL6+KfTVHd0s4r9eIfyC0htN0argk2vE=;
	b=K69Z1jfI+dZuNxbbQjIJdgIoF4ZOZZFioTQaYp40fDAP3Qbof0qxPQQP7Db2umrACiP1
	 E5fxcWzFs7EZD1eOlCGcd08K6GN6N1UKA1+M6l/csItESLXFK4SAx9wBX6XDjSz2nyo0D
	 Vpk7i9NCDuzIgRhxFcP66TyYm2LB3dQjR1KgZ2AK8uwYUyTbShRnGbN2JGYDjFoo6JaM5
	 OBfW0mZIsyTXsNsu0GsKptEN39F7r57Wt073GoilJ9AxFh1z9zyzQT8S16bkGsdit59L1
	 MV3Jp6kl3rClBTxkmMj0oTp12bShCS/bl/0OrLq1nndCzgO/71NwmL7T5LCccUZd4aA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGgU0X06;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12CFB606A31D;
	Thu, 17 Dec 2026 08:18:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGgU0X06
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797495521;
	b=nmwSozI3q03lRI5GYAHuiMrdtgy7fGzFULL6aWFkIlg0hnhdRsiIc/nsQtbM+Z0ncbL7
	 z0G50gQTq9XJk7/v3NYNFx1Ue4hmMXdJBskoDZwSLa1gTCowNJlH6LV8ziTfRmC2H/iAx
	 RZg740ATcqxqz2wFd8qeMJNku8XkABGMpm2YrwrVOxlOYfE6vJxGXurX+ggbplExIAFlU
	 O777Gc+SOFcpE+tuFM0PFziTd3OKLweIwDle1+8JeOBXhdYYQPJlpw/K7Vk0Jz7D45qUG
	 Do3nYtwyRwyRRMcYgAmzGxs+j2kI2TLJw89UIOMCIKSkA+tRnOSzy4TwU9TsWkwxm0Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797495521;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Z6dZVhKLk5feL6+KfTVHd0s4r9eIfyC0htN0argk2vE=;
	b=3Ydv59gRA6VcrLNtwr9klblIKNZm99A8eA7asKrvKlKjyWfAqAHYqWb7EKLMr/8IIbUp
	 kfZhU/ulsV30qEwaAdZ9NUSwNVeGe2fSdgfmdpxPSv3TFKrN+dIu/PXybgR3OThqQNwat
	 eCF2vA+xrnAjjMYLIgJBsVwkugkfmFsAdZQh//EwqYtshNGNCFPLKhIUkV0HnQzrm7VpE
	 pk+ZQXf+N4aBNGTZO7kValqb3PRob2NgqwNULybZS4GI29s8F6yNCcTeR5ECCfxMMWawb
	 b1MFUzlXiuRC8Hajjiu3Dnk/m8pPCFajls1Bm9AxXzAHu0wa0DWhhoFicbZ3Oyd8WQQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 129BE1F00936;
	Thu, 17 Dec 2026 08:18:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797495521;
	bh=Z6dZVhKLk5feL6+KfTVHd0s4r9eIfyC0htN0argk2vE=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=QGgU0X06QX4IGIflMe1eHAX2Ox02lP9EHaisvdk1kWJ0p3uGf97CAkSdPsV/JEbqj
	 fvGbf8YotqyC0tcnifT6ZUd2rR5kA778+e4bCTEkc0Sx0l+nnHj2e4GYzeqULy/Iun
	 x2hgNh2QBWaCYqMTdvt9QhiRPxzR0ayCl8TkWY9p62XZr0TivIxar6QTaKjL5RUMnC
	 n8ThXXn3yCCSHDAk5EWY0yMxwsOlPy+QRkb41uI2mvw+WQkRjqsD76fnNLc23U0Uje
	 xpk6DkPC28ydCDFY3jpVspWCHanRFt1rFQEOx1Gw6xuCixla0DYZRSmpOWjMVNFPwr
	 fPOBXGo1DgRfA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 64EC954B17;
	Thu, 17 Dec 2026 08:18:40 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH v4 0/2] ALSA: aloop: Fix format mismatch bypass via
 paused/suspended capture
Date: Thu, 17 Dec 2026 16:18:38 +0800
Message-ID: <20261217081838.453-1-luob87709@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797495518; l=1814;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=eVFeLO0SWfO12DVMdZUGgGmhTdCatszM8eemdrA5AQk=;
 b=I+IV1OxHlaWHbqHOzUxWfBSHAUmT5aLht1x2HVbKqqRX9sG9foByDoqh8AyV1Heuty9zquVSk
 4QhOwmmlUzIA38L9B7wU564cYbdhoqijpPSrsqPFkBwOL0JkWsfYQ2K
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

This series fixes a kernel panic in snd-aloop where a paused or suspended
capture stream bypasses format compatibility checks when playback starts
with incompatible parameters, as well as the locking and linked-group
hazards when stopping the mismatched capture stream.

Changes in v4 (addressing all 5 Sashiko AI review items on v3):
- Split into a 2-patch series adding snd_pcm_stop_single() in ALSA PCM
  core (matching snd_pcm_drain_done()), so loopback_stop_capture_work()
  stops only the mismatched capture substream without disturbing linked
  playback/OPEN peers or dropping self_group.lock under group->lock
  contention.
- Check cruntime->suspended_state (RUNNING or PAUSED) when matching
  SNDRV_PCM_STATE_SUSPENDED so suspended PREPARED/XRUN capture streams
  are not forced into DRAINING.
- Schedule stop_capture_work on err >= 0 (instead of !err) so delayed
  global snd_timer_start() returning 1 does not skip stopping capture.
- Fix the Fixes: trailer to reference commit 826af7fa62e3 ("ALSA: aloop:
  Fix racy access at PCM trigger").

Changes in v3:
- Defer stopping mismatched capture to cable->stop_capture_work taking
  pcm_stream_lock_irq(); return -EIO on mismatched capture PAUSE_RELEASE
  and RESUME; guard ops->stop() on was_active and clear stale bits on
  prepare/hw_free/close.

Changes in v2:
- Replace cable->running ^ cable->pause with cable->running & ~cable->pause
  and add copy_play_buf() mismatch guard.

Bin Luo (2):
  ALSA: pcm: Add snd_pcm_stop_single()
  ALSA: aloop: Fix format mismatch bypass via paused/suspended capture

 include/sound/pcm.h     |   2 +
 sound/core/pcm_native.c |  21 ++++-
 sound/drivers/aloop.c   | 197 ++++++++++++++++++++++++++++++++++------
 3 files changed, 191 insertions(+), 29 deletions(-)

-- 
2.43.0



