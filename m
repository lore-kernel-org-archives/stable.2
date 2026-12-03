Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796282126;
	b=wiReLAwLTqp+9iNRPDXJ3NGj4fMydsYA4O7fN9ZIDA5ct23SWA6/8hi3QZxMoWk60jKU
	 qElhu7MoPJADqUzJ4//c5PMMMId8jJ5pp5V0Uo1a0wg/lhotIcEwzRNEJBDXjBU1Bid6Y
	 zIGZ+N0p5OE0MIKyOngQDuA7rZkBC4DKfu5S9F08wUVCida7nR2IgTH8WVnRzA7LDla9A
	 l6zYtYWigf72zBa+ekIX+gcbx4xfa/fqkOAoWt/M+sH7/EzHKYsb16frIIfBbzwfwxASg
	 CEPiZaTYzgP9HHe/nnNjTG5P7ndbj7LoJGgTZI5eP3usREEYH2zJkxzpRKvDiHv2/sg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=mnEv9LvRYRV/MH+GYwFzwc6B6TacGtwZuPLooICkcYE=;
	b=w0xd9DHUFAbpeUViuvdX8Pbq/VpaA7kAaAKKj/u7mSkM3jGEiVCmcZReg9XTlebHBNoF
	 pWaGNzMJvs6DtIAZBaJZHsE1gtvrLyTwiXqjXflqrJSjModE1ZGZQYWw/ItfB1gQNaqAU
	 KL8lDYOiNtQb2oiGm16ZRS9cRa3vYZ8MfjqKm4OuJ+wIE+aqjlZKBCS/Z8zNnewsuPd6k
	 k5VpoA/lxhZmBK6UlM2ohs5TqTZZ0ZYov54q6OIRM+gIJWKckwn4EMl5xyipUVYQCv1Eu
	 MEJqdgVo+I3/r4smeed1EQZTliWYecfMh4cnsHBHKoPJoUhWuPUZBy0BJ/VSRcdYiSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kD7OH5gu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA169606A33D
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 07:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA169606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kD7OH5gu
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3aff2ab0808so2429041fa.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 23:15:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796282124; cv=none;
        d=google.com; s=arc-20260327;
        b=JiEIp63bqyRRhDxw6XIMxdOoFTnMP2FC4Vs0mVdQPI4zUsqeOTjd8oRwzzz0BfSi77
         0GX5xXI8VJQJOUjcCZbIblCYPde3+kDSXuFaDXyHhWBFtnAwKQ+idJLXU+mgMOHarEof
         SaA76B4bAqSB352FxGqS3tfiNE4kcrxGV+7pRbG/FkLp16aP07xogNedZjgnZaFSxsFY
         UP9DxvXrubrk7YL+8Z9DMfHmH90GN+knggb4IQB2n4tKb+bGMnB77VlkMkUSdiA7QOXK
         r1VSCbr1cyzhsreS9MvYSfEfvHkOe9PSSTrCOPpHr+uehUWGih2clCpgbH8MfyjJN5Ug
         iH8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=mnEv9LvRYRV/MH+GYwFzwc6B6TacGtwZuPLooICkcYE=;
        fh=314YMVWRYImwkF9dQEsekclkzaWgh5A6Qz4OOzRuBnA=;
        b=mxenpWBZ1BzYIU2mWpOKJtFgkr/eIJk94k/mwlGRdMsAO2KiaXuGKy+T5+mtfY1lBT
         1jwfXreCwuIzKJ1gq4XWytJOB63EQhjpw9+koxg+00a8E+Sk1oITpDeICHJy/T9ff7jq
         nJcyFn7GuXpDPJ9iFC+08QCOzfqXVhHBfFlOZXgsaddjHuNus4W8bb3oww/69YLqZ3/b
         L1Z+hzElgDdrkvEI9meNZPCOBSjki9o/dUjUmyIh87eIsnQCztFKYXXTCDlMZYM559my
         VJFqjgOyCw/Qk+qj8A+YVOrOpreZSbXvepEDgVtFovuf//qjYqLlagQ65rmGFKMmN0Ws
         8IcA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796282124; x=1796886924; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mnEv9LvRYRV/MH+GYwFzwc6B6TacGtwZuPLooICkcYE=;
        b=kD7OH5gu90JvBQ0rE6QnAbsIafesVe5gwzI5/IyRbwtArLjQfnSBrP/HCLCcCXrHkc
         hYsqSaoSlxIqMS+Ex4ei7EcXoLXvIT9yjYfHt3GhkY4EVlrAwsjBI0qQb8nvgDUneDfc
         sK/1+iUnBbWtV7wgeHa6uesJnxRM1a6wNrsCMOmzRTNiVOp0SJbjy51DfsQukthBX2VW
         EkylIZ0WW2340CbynCAHOGoVAVBGRcyxcB0IVjo9fZ2bg5UuU+Kw+QgziUip0zPCXJ2p
         vsKV/3vl8gCTMifIvwaMSg5RXZ9uxa6lYarnkVA2exIHQP0iMBLhyn1QRiLxfkUxE2Cn
         KaiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796282124; x=1796886924;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mnEv9LvRYRV/MH+GYwFzwc6B6TacGtwZuPLooICkcYE=;
        b=VYivgYkzHwlagqpImI8dYd/xQedXio4iae/ixPXP2+Oq3+3mdK4n/FrsNvHX4D8NPo
         boYhHveMI1ZIUkiW2sn6hqdJhwi8Q0VqQbR+/aDzQ5fWYdLGUi8scVlvGiA10pMWgq6w
         jW+mGFERlQu/tiCOogqZUXudD9Rrw3lD/ATiZF1c3ifIbmo0MwpJIY3G8fhm0b4aD4o3
         bd5IXMuepxm9pilbT+dCPuRca0vW6F9yoVGgMMYUNJWmVUszvXja8VGMLyy4Epbrz7fT
         YlsFaDBzzHyYKgxKCdtayjXZRyWFGI2p3j3S3n1yeZhuR3xrRId2WqDHMutApsKMmiqJ
         jt3A==
X-Forwarded-Encrypted: i=1; AL+hErFSwaHMuOd+fswdxNfl1H7ls81ex/PZPqM6HqeN7Dnwk2ayU7dNDbxVXnkDrrs/oUm7m8vk5Ec=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZFjHWDBmbETkldeyyQrXUj4Mvu7GpQ3Ub8pfRlJULEUL77vm0
	TcFrTY8T8RZPnowHTVyHUce3fk7QJtneZ0MOSrSJrMTD4ugfjoNABtQcnY5RXhs6qi40yms5qtf
	+XxWcbm8CJqm+dUzaARf8Tng3hdntAfc=
X-Gm-Gg: AZFdTZfa8GaNai6hVpNrQhfOwQXzo35eG5ii5FCwRRSjrd/IUzueDmiLsbi1kOL/E/j
	hIW+r62tUw6MqDbvu8IzMwPAkJdnCpxt8mLab+GB5W7x/qcHeoCryA1MlSyuXIRYOPOXuj2uRlT
	LmFo/cI025ls7MOlZPrI3t/PDm0iaejmdjEWFaXHwSIRgHrC+TTPDWpWQXFsioC6E5vBBvSEaIu
	xQT4TMXxdaB9pl2U8rR+smWBw76PY8hxBCcvLg/TcNsxIEG+MhF52N6nAZWS+41WCFn+VvVlYGd
	+As4MJaBAvFX1WNlHjuurg7NkI6goyfmbGMKP9NqRp20QXIRgiM1K9hRfDP6RtJfU70YgtkkntN
	RLWxilzxihn0KvBQohyh368OweIdDk2K3oq1DAdBnpu3wKjOazEBb+jj34gIYRiafjw56G96B0/
	yJLivv7lpdHrzVfkfoyYHo4cZL+CpAkBccvlMo/RE64q75Bu6a8zn4lzO9WU8ifmFW5le31OafG
	/V1bVxezHFB/0Jm3Xm3P98=
X-Received: by 2002:a2e:be87:0:b0:3ae:bb4:ce36 with SMTP id
 38308e7fff4ca-3ae7fa43839mr126468151fa.24.1796282123777; Wed, 02 Dec 2026
 23:15:23 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 23:15:23 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Wed, 2 Dec 2026 23:15:23 -0800
X-Gm-Features: Aa3M54paqU6MmpoQOucMvwPDW665TYmDHjxcRZJB4EE09M1mCriANnshvlDI-p0
Message-ID: <CALa7h7EC9DV_3Y_gbQFZPKp4twti4=jPsvYFPfwwsMBPS0KXOQ@mail.gmail.com>
Subject: [PATCH net] nfc: nfcsim: stop link and works before unregistering
 digital device
To: david@ixit.cz, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org
Cc: krzk@kernel.org, oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Bin Luo (University of Electronic Science and Technology of
China) <luob87709@gmail.com>

Commit 5e7b30d24a5b ("nfc: nfcsim: fix use after free during module
unload") partially addressed a use-after-free in
digital_send_cmd_complete() by returning early in nfcsim_recv_wq() when
!dev->up, but it did not close the race completely: nfcsim_device_free()
still calls nfc_digital_unregister_device() before setting
dev->up = false, shutting down link_in, and stopping recv_work.

While nfc_digital_unregister_device() drains and frees every pending
struct digital_cmd from ddev->cmd_queue, dev->up is still true and
nfcsim_recv_wq() can wake up on an incoming frame from the peer device
(or timeout) and invoke dev->cb() -> digital_send_cmd_complete() on the
freed struct digital_cmd:

  BUG: KASAN: slab-use-after-free in digital_send_cmd_complete+0x76/0xa0
  Write of size 8 at addr ffff888007d9bb20 by task kworker/3:4/66
  Workqueue: events nfcsim_recv_wq [nfcsim]
  Call Trace:
   digital_send_cmd_complete+0x76/0xa0
   nfcsim_recv_wq+0x30a/0x6c0 [nfcsim]
  Freed by task 64:
   kfree+0x308/0x530
   nfc_digital_unregister_device+0x1e9/0x2e0
   nfcsim_device_free+0x2d/0x1c0 [nfcsim]

Mark dev->up = false, shut down dev->link_in, and permanently stop
send_work and recv_work with disable_delayed_work_sync() and
disable_work_sync() before calling nfc_digital_unregister_device().

Triggered in QEMU KVM testing without kernel delay injection while
unloading nfcsim during active LLCP traffic, and verified fixed across
200 nfcsim load/unload cycles with KASAN, LOCKDEP, and DEBUG_OBJECTS
enabled.

Fixes: 5e7b30d24a5b ("nfc: nfcsim: fix use after free during module unload")
Fixes: 204bddcb508f ("NFC: nfcsim: Make use of the Digital layer")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo (University of Electronic Science and
Technology of China) <luob87709@gmail.com>
---
 drivers/nfc/nfcsim.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/nfc/nfcsim.c b/drivers/nfc/nfcsim.c
index f8e5c4d..f3ddae6 100644
--- a/drivers/nfc/nfcsim.c
+++ b/drivers/nfc/nfcsim.c
@@ -411,14 +411,14 @@ static struct nfcsim *nfcsim_device_new(struct
nfcsim_link *link_in,

 static void nfcsim_device_free(struct nfcsim *dev)
 {
-	nfc_digital_unregister_device(dev->nfc_digital_dev);
-
 	dev->up = false;

 	nfcsim_link_shutdown(dev->link_in);

-	cancel_delayed_work_sync(&dev->send_work);
-	cancel_work_sync(&dev->recv_work);
+	disable_delayed_work_sync(&dev->send_work);
+	disable_work_sync(&dev->recv_work);
+
+	nfc_digital_unregister_device(dev->nfc_digital_dev);

 	nfc_digital_free_device(dev->nfc_digital_dev);

-- 
2.43.0
