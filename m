Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478803;
	b=Pvo+JSfK3AX7agR2LOE+ugJTzcvZkKxpPTJHtrf2UUNXuGlCWZtOxAY/0XdSPjGi2PmD
	 gY7MZHSo23kMomTIXXxTijO3NByNmenUMrSov1MbO8erL9oXBwkJXLU5IPppEzF4B1dFo
	 65qdcwH0iVbD0g8z8cxCGQvHVQKKguSQGuG+DoJ7lnn46y6eyuk4xXl++kzyhQ8QSgJ26
	 vVMuRKxmFt3OKdd5RdQsvrV0yrlvpIzrHjHbtHnicfLm989g4ZHB8Fg9qFiicM+beml5c
	 BtaYvZRNcPhufYl8ipifKh2BFqRn/Z+quBxtx8YVXDTjUWcLTa9K4w9hXjf/yD92s4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZFY0B/XJ4YG7/A38qXzLyElEIJbSTv+kWfftsQrvNsw=;
	b=sqCzQdd/7ld1RIKJrNDpNfo+DnN7k0RKO0BK39fPRkl0uPzWJxANjHAEU6lTiA8pUyr1
	 8G/DK3B9kJ8wMMdJ7ljjdsPlmNp+BREVbkatoqFTqDO4clQYs0VeKiDce3ZJXGoMoY+jS
	 YJ7bINK7fe3MU3qCxrmm/TV6RupsP9npLNdTTsZ3vWYsivLTRKunw19mjW5aqbfCKxxGi
	 SFweueGMYdrBpuhjli6VtiKPq/S9gkhVmgnLdIkdly7AyNWbA9XAbGEx82XkV8JT2fN4E
	 ktIPVlhx12G03wkW6AKPBG9cwbKPRVvmEVwdHGgoUIvSVCRwXDo/jNP1QtX/NmBoO7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yGpHQtWB;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 963E4606A683
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 963E4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yGpHQtWB
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3144405c88.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 09:26:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798478802; x=1799083602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZFY0B/XJ4YG7/A38qXzLyElEIJbSTv+kWfftsQrvNsw=;
        b=yGpHQtWBfuC4UJIVNMEfN+lgK2XXSWqxOXbA9SSttGvn8tS2pRE+48QHiQohuCZtrR
         2KOGIjpDxzeUhCAqs1NNrtEwhipiB13H8YnwRnl2GeTjAOWRdvaiUQcwzZphLbcb/Zma
         0YRrvm6Yns1QEXpBu2lV31+uezEy7WmUgd5DIIoKacPh05D+TZIYdlnJjaOIuX1jAq0W
         VPYTtuJqr5hbYA/qJZO4v1eY0Csp3KL/ehD5b6Xw9e2LEgV3vJJEyLXiQ/0+js+WeES3
         j90Udh2w2g2LPWEl5bQICv5gQi1gn02gPn6PTHd6HDudKeskqppGui8biwcod7Up6w9D
         afOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798478802; x=1799083602;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZFY0B/XJ4YG7/A38qXzLyElEIJbSTv+kWfftsQrvNsw=;
        b=g0zjKdyyEIYCPfBu+BxiKyumM9uUW1+B8eVGh1NcwJkOcMvzifbK02DCxibVX5lNWC
         jcyZJybQeahRBgAXpBQrl71rsSnOufck3hwB8Gm/tXCXXfQpMwMeLgXzDrw3abjz7hN3
         crY2n2Ir4RqSkcSmMZwqf2zQdT2KhhbYapuoGLTc7s6NsDfd6Z+ZI2r3ju/v5O34yjRC
         pEII8whYGi7d3wKglVik5LCdQ62TdeXfrjh7fcBIyxUsXIvHWocOml+3hWTa/xUY6rTO
         XD7kB84wuLlMM+mE9RggBPBhoJwwa7Q0ViAo0rcM1c6ZkXoj7GHd5KTMauRpfXMQmiKF
         c4LQ==
X-Forwarded-Encrypted: i=1; AL+hErHffIrVJEUiEcfPYgB6YmninMzLzsXsrzGOG+ZRSFvxB+YKjdlnI9VJdtwDWtpI6ooNJexFGko=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuNIr9si8EWvMcky163SKJg5Def18/EwidPaCI2hVBXEwxB6W6
	0KxILDH1HKCF0EDCg9/jDObmmn3Q6DEuc2RReNk21/Jc0vLkKjt2p1Y3
X-Gm-Gg: AZFdTZd5ZuOYoeWzam7wXtD+awageewXiLU8lnY8cjRPk6NeXMsUDJ6ehzjgaoOdCfD
	vEikNn4m0oiupQLGArZDt/eVnVumhwhKAvjp1MJk24DIMiXHNqkSu23/JchlEgitR9t3OpF/uBU
	gyaJsbke0LCPUGbPo9cb7kJ2ZKyVGb5m55CnLu6PJrph/qjhuAc5H9xfgvmmTngDey0wn3rdFwu
	7r6f1I4CjFrXpEX3dYhrNj6VmqhG/6p6UQc10O5OrwGCxsb/3qGrpARmZ72urWlrU56Qmw9lRy/
	0dvJj1Lkc3N/RUdOGv0g3fYXDEGDkMNwam+66jAlsisFFVMRAEia+MDBxDq8J8T43bzAGMfY+z2
	2HLarHq0a4Ai+eyiuPyO5Sy7gLrGgq9tEdDRGyXHREvbjEOQL+ff/eljozL/PtxmQ8zr2Ie6amv
	YSKQFioCgcprJCUWdoMxDg30DOv5Yd/TKnfrSdIbv15cqQWFKcc/u1niDPBXSg3WMFjMvPxcrzS
	QCpcZVZzIl0WXoD6ZQnGDxkm/nwIFo/YGgrLR3OpbW/Olo78nWfRNmakQki7zpjK1QQWYjgLuMv
	SHho86VllMcAsQE0VboYhzO2iFGdb7FZAZgANhfMP1FnTOZT9fFdjVswtMprOwpr2TNvcFZ57jm
	+bPgFhz/anezp6/JLF4b/tew=
X-Received: by 2002:a05:701a:698b:10b0:1b6:2693:9d1d with SMTP id a92af1059eb24-1c9b96c9121mr17849390c88.29.1798478801540;
        Mon, 28 Dec 2026 09:26:41 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm84163430c88.7.2026.12.28.09.26.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:26:40 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: virtualization@lists.linux.dev,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+705c4b84e2357b9d@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] ALSA: virtio: skip PCM-less entries in virtsnd_pcm_build_devs()
Date: Mon, 28 Dec 2026 09:26:00 -0800
Message-ID: <20261228172556.1463887-5-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

virtsnd_chmap_parse_cfg() calls virtsnd_pcm_find_or_create() for each
channel map's hda_fn_nid. When a device reports at least one PCM
substream on one functional group node ID and a channel map on another
node ID without PCM substreams, snd->pcm_list contains a virtio_pcm
entry with zero substreams.

The first loop of virtsnd_pcm_build_devs() skips entries with no
substreams and leaves vpcm->pcm NULL, but the final loop lacks that
check and passes vpcm->pcm to snd_pcm_set_managed_buffer_all(), causing
a NULL pointer dereference in preallocate_pages_for_all() during
virtsnd_probe():

  KASAN: null-ptr-deref in range [0x00000000000000d0-0x00000000000000d7]
  RIP: 0010:snd_pcm_set_managed_buffer_all (sound/core/pcm_memory.c:404)
  Call Trace:
   virtsnd_pcm_build_devs (sound/virtio/virtio_pcm.c:489)
   virtsnd_probe (sound/virtio/virtio_card.c:244)
   virtio_dev_probe (drivers/virtio/virtio.c:349)
   really_probe (drivers/base/dd.c:637 drivers/base/dd.c:715)

Skip entries with a NULL vpcm->pcm in the final loop of
virtsnd_pcm_build_devs(), matching virtsnd_chmap_build_devs().

Found with an LLM-assisted code review and reproduced in QEMU; fix and
changelog drafted with AI assistance and build-tested.

Fixes: 29b96bf50ba9 ("ALSA: virtio: build PCM devices and substream hardware descriptors")
Cc: stable@vger.kernel.org
Reported-by: <co+705c4b84e2357b9d@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
v2:
  - Fix malformed Signed-off-by trailer missing closing '>' (Sashiko)
v1: https://lore.kernel.org/linux-sound/20261227171446.1873479-3-bestswngs@gmail.com/

 sound/virtio/virtio_pcm.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/virtio/virtio_pcm.c b/sound/virtio/virtio_pcm.c
index ec2a0a883b2b..629104d7072c 100644
--- a/sound/virtio/virtio_pcm.c
+++ b/sound/virtio/virtio_pcm.c
@@ -472,6 +472,9 @@ int virtsnd_pcm_build_devs(struct virtio_snd *snd)
 	}
 
 	list_for_each_entry(vpcm, &snd->pcm_list, list) {
+		if (!vpcm->pcm)
+			continue;
+
 		for (i = 0; i < ARRAY_SIZE(vpcm->streams); ++i) {
 			struct virtio_pcm_stream *vs = &vpcm->streams[i];
 			struct snd_pcm_str *ks = &vpcm->pcm->streams[i];

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.56.1

