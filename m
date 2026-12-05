Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796482448;
	b=UtreTzJBEwZMF9geHgija7lWls1/uvp1CYh7lD1IxFHrXOVg+mQD3ERbpC02KdiCs5mc
	 GlBO1mawpdyZekctSnKcKVhnhIcHiCpDAWsQwnIUEtvVBnT67SXlfKrCnd3g6O1Q5Ub7o
	 Xfr0BqYFuevWUdbKxQxQjoG4QrUxvPMxBlXWFqBP1MGedGdOkHEca2zNGnNzawEEa+Sdq
	 x2ptrECCfdyct4TPBFw6ulTeb4/ssPaJs4MPVtP8HwBKUCwQnlWH8Vwds8YZBdm55u5pb
	 SFwyxhG4/2/5payOSIHqVp2CQwF8npn6GYYXqQSisAMdUGBjX6K0FZUMCAqe6DlRWHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796482448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WN1/Zn4jR6tVeiUcjnbbskzOB4jJs3UBikNvLonuaqw=;
	b=HJG9YJZiVpjfQOoLjWX96NDAZn/F3q8GnfAtizNqe5Gyt7Z6cI8LAp+vzkQX4+fI6lZw
	 GqxwKeP2ZQdtLcRrblvDR4Tvwmls7EhfiU1PxGbYpL2I6vvYfzmOAqzapX0uVrQgqdEmx
	 yT4qqnLhKWxiu2J9XEya/G3WEaPy9df9FguaH/aAo+bwb1h81tUw1+FRQHxWMikyDpjdP
	 J81XsvrquIMY8JZfpMYbT3HgZ/GE5n8e9haI9XzYrgh20xPhANIaVWDCLdZqBQxW0uFuE
	 NczD0rPxEvGz9//dVwZW7/DSAkZv6zGKXHbvWQXIovneCahZ5b3ypArPdMloQzVsLVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m5uoFmDJ;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F81D606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 14:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F81D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m5uoFmDJ
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3874cf7625cso2379813eec.0
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 06:54:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796482447; x=1797087247; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WN1/Zn4jR6tVeiUcjnbbskzOB4jJs3UBikNvLonuaqw=;
        b=m5uoFmDJ7NpMqSM15jVtzOUijMXv+w/pZny2zbSmI4Cb3XODCkighUNnTOeNOYHrjr
         qK0SB8ohiT8NP/bOfOxTL/Lqs/x3u5004k1s/XPnep4debaPLufHq9jxZ60GfePju6gr
         aehtIWnTmXHgXQyCE3yDbi0TC6PwCKdINdr7vQWmdU8NS+1B/SfruKta23FX3UOf7RDV
         kdtsZj21Z90Htw8wbJvPW/ZtsiE+JgaslicbOgTwTZ+iJQy/AMk3LSaP39YDA5JRBews
         UViyb5akIZzDAuCmflLgjbTRMpq62cHp9BmO6ETHaMtmZFq8a/KT4eK6MIt23v4K3LyG
         Eyfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796482447; x=1797087247;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WN1/Zn4jR6tVeiUcjnbbskzOB4jJs3UBikNvLonuaqw=;
        b=conk/z9EF7z5mJYFjyKoib30S45D7DjuO1LVJ6ZdoR+GwXhOR7GySLS9ZXRBem54hs
         lQg0WKQBJReci4NrDPB2RSwPajmH7WXDASrxFWNIjc+xL6/8F2XGecxhBasFRH06/hPh
         TMlPoEkOY9J9szBTh6HbokOPZwJUcDUo4VQ2tYADYw4oVCjLALC0vLf0yZCAO6dbUnft
         uSRPSRA5GQs0No5X9UqYqIbR13cL53bjd6A138KyAe5j7PL1lZyxhR+JxbPUpiC2SJBx
         Tdd+iAuxLQ9467BmPa71uXxV4R8bHUOoTlgUew3Lhs9HG0t/1OyzOUiB7Mjg6l5emQtx
         2+pg==
X-Forwarded-Encrypted: i=1; AL+hErFI3POwjQ60evhzz7CfCq5iYUiFdXDbWWtc1o2QlAKrimieRA4qe+ZI2Rd5AlT/CqsGQXz1KUI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9LVIh6EWRnBBrdqJO+9olI0W7qgas3IadmuEP9TaTWt5f+SMbD
	BzzC+ZsiO3oB6MBYheCksflfFZLFzOO8P+AovFsc6Zb0iHkhAp/m/5hsagE6g18LauI=
X-Gm-Gg: AZFdTZcjYR7o/EaqbFhuHtS4P8OuW3W7c8f09PDcpwkGr5QBEyXuEXeAUYOzm280TTv
	7MnikrEDKHsKStyHQqBVnvA62jOdyryIfoC0VDUSw5gOv31PbWehb5Y/N4hWIl7d8lVIhXmL5+U
	iarvptXRymLnU4sEEXtZ2GihEG+3Cc/UVf0ESY0qBvrccGjEB5M/81TpJo+qPrZHdKBoyIGuYlN
	gCj0ZoJR4HLKwLMWxvRfQM1U7qdX18zGxGQPQ9NEZJLNYFBbRsV+kJxt2OIHyxOlwBwI0Kor08b
	PVxmxb0S/v+9M1bvEW3nhBNMVqzGHTvep93Dvx9PmhNT1sM+mUOHkaMoCraPdSoJP90S+AbcVjx
	ApIvjY49yrZWzeM0ZEadYMrtEdL/lFN432gVtNDvt+0yHXb4PL3tDFuZxm/ASeK9jgb6KryjqUY
	JlfZvkG13XH7NjIBQVS9IMmMLxTQGNsP3vTcrOqmLXH4hL42NXRhiD2TWCE0ZdCICZq9fX8xbvU
	r8wnnwMEAuoOOH/prnIqT9MaTnKbDGp/odAdgXo0RMgNPd4U7NVPkLKwq5jovK1L/z6mYGmpOl5
	3areyB5Wsc1dO0/nPv2s4aXfhamYphB7/sSdZyw9wY9+iVJINU+rtA==
X-Received: by 2002:a05:7300:d0a1:b0:387:490c:a366 with SMTP id 5a478bee46e88-387521e4fedmr5455647eec.41.1796482447315;
        Sat, 05 Dec 2026 06:54:07 -0800 (PST)
Received: from dell (pdf8686c5.kngwnt01.ap.so-net.ne.jp. [223.134.134.197])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm20256292eec.12.2026.12.05.06.54.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:54:06 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Clemens Ladisch <clemens@ladisch.de>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: firewire-lib: clear protocol pointer in amdtp_stream_destroy()
Date: Sat,  5 Dec 2026 22:53:51 +0800
Message-ID: <20261205145351.1712358-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

amdtp_stream_destroy() guards against destroying an uninitialized or
already-destroyed stream by checking if s->protocol is NULL, then frees
s->protocol via kfree() without resetting s->protocol to NULL.

All ALSA FireWire drivers using snd_*_stream_init_duplex() (bebob, dice,
digi00x, fireface, fireworks, motu, oxfw, and tascam) register
card->private_free (which invokes snd_*_stream_destroy_duplex() ->
amdtp_stream_destroy()) before calling snd_*_stream_init_duplex(). When
snd_*_stream_init_duplex() fails after initializing at least one stream
(for example, when snd_efw_command_set_tx_mode() fails after tx_stream
and rx_stream have been initialized in snd_efw_stream_init_duplex(), or
on any mid-duplex stream or domain initialization error),
snd_*_stream_init_duplex() calls amdtp_stream_destroy() internally and
leaves s->protocol dangling. The driver's probe error path then calls
snd_card_free(), invoking amdtp_stream_destroy() a second time on the
already-freed pointer:

  BUG: KASAN: double-free in amdtp_stream_destroy
  Call Trace:
   kfree
   amdtp_stream_destroy
   snd_efw_stream_destroy_duplex
   release_card_device
   snd_card_free

Clear s->protocol to NULL after kfree(s->protocol) in
amdtp_stream_destroy() so a second call returns early at the NULL check,
avoiding both the double kfree() and destroying s->mutex twice.

Fixes: 44c376b9596c ("ALSA: firewire-lib: suppress kernel warnings when releasing uninitialized stream data")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Compiled sound/firewire/amdtp-stream.o with W=1 on x86_64 (0 warnings,
0 errors) and verified on v7.4-rc5 in an x86_64 KASAN QEMU guest by
triggering snd_efw_stream_init_duplex() failure followed by
snd_card_free(): before this fix, KASAN reports a double-free in
amdtp_stream_destroy(); after this fix, 10/10 iterations unwind cleanly
with 0 KASAN, BUG, or WARNING diagnostics.

 sound/firewire/amdtp-stream.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/firewire/amdtp-stream.c b/sound/firewire/amdtp-stream.c
index 8e70da850..fd6d070cf 100644
--- a/sound/firewire/amdtp-stream.c
+++ b/sound/firewire/amdtp-stream.c
@@ -131,6 +131,7 @@ void amdtp_stream_destroy(struct amdtp_stream *s)
 
 	WARN_ON(amdtp_stream_running(s));
 	kfree(s->protocol);
+	s->protocol = NULL;
 	mutex_destroy(&s->mutex);
 }
 EXPORT_SYMBOL(amdtp_stream_destroy);
-- 
2.53.0
