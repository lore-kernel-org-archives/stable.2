Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798391712;
	b=V3UEM3XaFFp9blp+zx4x4x0A2Z7/zKbfETXf5UzpA6V7UmiJ65zy0vipc4XK4WHOebtK
	 VIgC8w0Q8zTL0ioqwik/WkV2kgF7ELWTeMm2txvRp1iGbSsJ8YghQOSwv0ppC70D+YAp2
	 SC0gzdkyqdW4Ye+cDIPFtTdCJNmrTgW4mvw/alkMJnAxbmZXlTc2zScV6lCSBiFBbyvol
	 FqjaRNXLtICgWScTSNbHS0InH0nKPlNIQo1hZrnvCYm0BojPv/0FRrDRH1FcXxR0/J1fl
	 eh7WGE+4DGyQpgQDLSht48OgQnpcxzMwpHU/MZbzKfXxIP6bB+i9zkV327zeiWl2xAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798391712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hLWaoTGsltu9uxXykHbvOFnHtiygaciA57Wrml671U4=;
	b=n6utpiLLtlWq+e04LIy4fNIegyAWPtWRe29LOrVfyJRrkb0YQJVd5QWdCmkdhqejMbi3
	 cBYeZrn9XeBu4TEwtJmhSPuMAwl1Qr38/PFVVsx3JBN0xEVw0zaa5nQWAIL9iTmFH9KjW
	 P3cxvzSfkitLmETZbXFAnGgna75hVUQ18e2RMkltNCZDHevZsuOPP7DS3V2v5iGgki9II
	 g5qxYQF6RJXkaaIVPWazrD8iE4+FJ4CGUpgE9qyhR/i7Lvvm8UyA0EoRmi9JtEXmlC0t6
	 FPcxNrF6Oif51x+JpT1s1+K/KpZZuNV09OnjhtdStsfgTuHpKMUAaA2EXgozgoNkI9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=au87j2dZ;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A40606A324
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 17:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66A40606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=au87j2dZ
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3282db206d3so7034296eec.0
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 09:15:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798391711; x=1798996511; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hLWaoTGsltu9uxXykHbvOFnHtiygaciA57Wrml671U4=;
        b=au87j2dZPfa2DFxDB5iweo0kkw2ROepZSRJMjb0073d/19sngfdWflFv8T4PEuW7Gl
         vTh0OPd76t63ke+KlDggZnxL2er/yjkvykr6O1EGQdbMtRc09wBA8yqR50syCj8dEXGM
         4KFzoJJjkjdPDHWB6bHttAkIk0ctQ4TVv+6NXWvOmnyT3EeCqRK8inCXzPrDpRZklcXy
         m2S1C2F9UY9S1j9rufZFUvFHl6MVfqe9Cjf0k69j/nwtbg0fOmWM81SxjWx/BEevH8u2
         +ecKGlzg8OBlxAAwLDa2dfy2pBbuvbXX8buMXt8NnmmLnpjeGNCmB72lqG9dOLUUzBXp
         ZMAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798391711; x=1798996511;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hLWaoTGsltu9uxXykHbvOFnHtiygaciA57Wrml671U4=;
        b=LReoBP/rOKH43ggNg94zO/Zz1QsdMYj9Agy9IFGki7VK6sZmHKWrlM+pojpu3L+PgU
         YC646I9Qz/EYO0loPpNj242VjnDU5t6FVevcK6Kmabwu7FKaNanego5haa0WiQOUwfJl
         MeIh7qs/smY8LCr5FTHET42tuqhMgB7pEYQmfjBszxaWashTsiuFwmHQ4y0Gw59ruM+t
         fAxnBKAq5gxEcCcYJQ+pk+XM/J0T+DhZ4p3/VR5EZ7aMZPMxikVeBzl+aHK9Vkjd/5kP
         6Mv/e52KukajaOBhawWvFjtZt1mERkhuckSPJQ6HFqTLf7jbaKA4ODS1izvXOda0UxIY
         AsBQ==
X-Forwarded-Encrypted: i=1; AL+hErEQEQqty9tX5A55y9k7IwwsGW3czfEKk3j7asKbIsr6DDFBTM0951J3zcrkehST9ncDQoTm8fA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXMer0rJL4xg32f7mthnA67wuUIvN9ubEmKbPbgkKhs5PhmqQM
	IQ1hFrD8eIKmdIv14nwz+0wUU166cr0ANXR4NxQ3jtOBvRlvacva4zYp
X-Gm-Gg: AZFdTZcyJMtuMC81koILwkcUd9Aqg50SPwZuST0G8MSM5sIpHUMuIP8QZUXJ9aAtx8r
	rBhUpS4roGO6N9j03jC7O6r+UkTZJeswBQDbwiEnV7TcbU6BnDwkVXruqlv0nlimoFGZ8EGDIqj
	bXEM7qS6Unb/lDXMyFZruk+VNY9KqEXPEw48oCb6RLJ9lrvqbNN7M2uTCCVWF2u20XOnHV5g3H4
	JUwNWpMdWCZDIUJiJ/ZrrwUzCUX91hQSFgNX+Yy0Yc5UwNzSOhIW4fjTaBMy3Rp13PxEkGqc0jU
	qQ6Bn7K6/6Q6qx7rXYcRXHSrS3r7ONGHjqKwKsTqXpozNhHPaGXSXrSNJa7ySMsF1uIA1hd0GB2
	KnS4jjdT/vX98+xj5QvZnxnuPwnyrT7et+v7bPDtJ8zFpZKBoXf/e/CaA+tiA/hTWtwxoc4G5xT
	2hyWH0aiQVNhERjzl63PnWUEBdq9C+Reirv8XHrLhFD2lHrL0wSl/rcZwNXgMZ8diRwh79kI9pu
	XJTwclodv3iikKcMvFnrFmnIXcryGjLMMe2lOBYolEfwCe9hb0tD5yanDX9jpzYdWoW1zl9W+FG
	MR5xOOPny0TNnQec3AhwTlpTgp+pwKqjx5NHnrWRb8U7H3YxGn4Did5XpJWE9JJPenq4B/6dQk6
	q7jH8lSZ3h1MzCZqVXTjZdH8=
X-Received: by 2002:a05:7300:6115:b0:38a:4c47:fecc with SMTP id 5a478bee46e88-38b2790c569mr26968641eec.14.1798391711458;
        Sun, 27 Dec 2026 09:15:11 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm35329603eec.11.2026.12.27.09.15.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:15:11 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Anton Yakovlev <anton.yakovlev@opensynergy.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: virtualization@lists.linux.dev,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+705c4b84e2357b9d@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: virtio: skip PCM-less entries in virtsnd_pcm_build_devs()
Date: Sun, 27 Dec 2026 09:14:48 -0800
Message-ID: <20261227171446.1873479-3-bestswngs@gmail.com>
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
Signed-off-by: Weiming Shi <bestswngs@gmail.com
---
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

