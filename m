Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037918;
	b=SutFPXWZNOSMjx71Zt8Fw7mx1KHIkjoupZJsG63xBQgXHwZR+E+zvn4d0dd/ppSe2FEq
	 IOTCUx3Br/EjLI72o3YXkZT9YqLqMnIrkNbeMTxERLa85lkTgdpb9yNCi6VgXyX/VtlBg
	 40NLH6w4Jceaw0JpHNOswdVA1aiM5Z901jDLHObXZpWGi4bL17/NprUDrTexWADpq9e1i
	 hefDk++G9rAa+4BFuSlGnfHK3+Tll7b6p7Ncjjpa9saCFpNQeRh9CZvM3WZ/JKnsVXZyl
	 EPC92hLbIzUA0d285quVbq9jXY8Pm6JdIaMcyaFJrFawYc1+zNXBh7QXnRYkTBLqr+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q38diJfz4O6CUVA5+U1VCpKwO2pP1Ma5LzCERuEKS00=;
	b=P5+AuPxSDnsgPuVmEQvi0nKLq0PZ32ULoWJgfFV4cijpsuifgEmztNukjb/h8+8TARca
	 R4mrQzCbhrJIjb253qdjfNSCdoVnZocrD+KdO/9AdS+i0K+XveDoZwyvjJEmc9lWdS9qs
	 oFNw6yvqTxMU8b/fTcMLtK+K7v15SBmdd3Y1YeU6Z1Sw7wqXwMbr/qrpnR9VPK4ANB7ck
	 zIByoxZpz6Hm+GGsEWF2VVwnW9iB5jSfbK6hcnIbpxFu1S1PyOM/L4wkqmB3IFNVnirfq
	 7+6/qj0XfzERzkIv5cY0s+0em3aSqPSmQr285tt8tTyyZoWrrACTTUBmQiHs2BLiH1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zIhlSDiG;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F13B6606A32F
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 01:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F13B6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zIhlSDiG
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-862b76e3c8cso838003a34.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 17:11:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037917; x=1797642717; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=q38diJfz4O6CUVA5+U1VCpKwO2pP1Ma5LzCERuEKS00=;
        b=zIhlSDiGAGL3q5KP5sNs7o2knKnYtb4qqCPI2o69+jFvDJwZrBn1/ItO5CCFBOdPcY
         7clq7GVtJyWd8NNKT8Ru0rxujYCThq0R6vsb53uHfLRhlI48g5r+7AOYd3SsRjUFWqnl
         1JmiQ4lP+kLSuLqrRjPRiRzjrmS0hd+olJFlm6Tn/njFR9zRebrPUI/JU9WlWK3opjEI
         GLTmBqN7JmDcizWBUzcXWb44Sj1lkO335OIjMZbRCbtiNp2syJeRFRoSRNqGzbBGAGvP
         IerkJ1VAWDBRa8htYEEnwet93FVUnBdMKDsy9FakMvqmL4DOHdNnzjgG7nnhGCijbF7k
         P3Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037917; x=1797642717;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q38diJfz4O6CUVA5+U1VCpKwO2pP1Ma5LzCERuEKS00=;
        b=DrOuNgXN4njT6/zIVFro6Hr+auR0meopDHREn44P23lgz/nt8OqeZWRmVlbZgUJsW+
         fv8bu6Ni3s1hz8jdGa4Z0hR6vsBtzcPfsPW+j51uKuBT5ImiGbAXXmLjrpicZ+cVJ5Uf
         RJ+UvO3C34zEumO2JEcd55XfrQddzTYA8Pe1hNL01PHjZNVUn/gGxPVPf5drB+aBs3fq
         e3k+T/7SvHoI+zk8efwolwQNXcChtr1IRqrQASNTVYI4F67BzaMzCgXJ8levdBgA+3UH
         4OnBEj0TSnmTTjvsnKZfHYMbLr9g6HI1bIAnWJTK38mXKy+DWy+XUaX0rDSQeMC2gGGY
         km5w==
X-Forwarded-Encrypted: i=1; AL+hErHaGw/q1DgZX9Y7goulsoC2FqpX10qiw0rcO+I378lWrumSl88iDIViBOM31fC3yvH2tSzSLjo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kizcvkfqq2Fm2DzJwfkQq4ctvpfZaYcdi79O9ZMfFQ/Dhk2Yd
	9/gcHpbrX0FUxiMG3USNN/ptc47HuCppKKCfgyoQldOxXtgR7CyqOcko
X-Gm-Gg: AZFdTZdgzGf/tw2sxPNdZiPHrlRzy1mOsdcVPliPBBDH1Z9S8awQFlMH81STthf1vg4
	zTRdWI7NnHpEMvJPHXBR5C7i8Z4jTIqw64FtRKWSPRjx9zQ/JjDdRuFHBgMUYdqrUAs3fGtw0xv
	U77FyejH3wkA9mWGjwYQJhT5ljnQF0i7bjeQ+xRn3xAUKA91spo4My4sVwC50I61EAz5/MkiSO1
	xRYImXClnI5oGCGsKV4B01YRgXIJaBc7Yb0KdwA5620r7qbjcq7Y90AAro2OuNIjLpuijlvGypG
	vIoLAAK3Pf822iCx47jTAbDJ2BttG1a9sAP1sFyUl/CiBaFkgLS9jKx1W8EDGxMc5KfDQ75GTkc
	LovbB9ULC2nOos8Kfo0tpa1pL222LMjVXZo5ZbPqtm+V5r7pGgr/Giyuo69A+I7aOiAYKxZYWaK
	/kUQKcu+QyxiAdiqVtyDLsncG7fducVhmjvWKTD4cVhluRQeJjCNS3HMbJW6yX0sO7kU7NTnHNQ
	FJjOcCSU4OnRVokavP/ogBHbmn7NQTCYGkG/wWUWeQBg9liA77rkV5YXzbqA/k3eQPhgpyfPXcN
	DKxsJPGV4JQASKoDhmtAZ7oCzjL9LzkQONkZu1e0jzbbm8DiP39P33mHXwKNUPFQJfP3XA2e21m
	kRkdcTWAPhtGoPZYozWED51ng+a0BZXMccnl0EwYPnxuLYFGRfSdzpBL1rrG0oxQn/qM=
X-Received: by 2002:a05:6830:25c6:b0:862:c6cb:2e09 with SMTP id 46e09a7af769-8646f72d3e3mr459884a34.13.1797037916929;
        Fri, 11 Dec 2026 17:11:56 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd967e4sm221223a34.20.2026.12.11.17.11.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:11:56 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	"Michael S. Tsirkin" <mst@redhat.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Joonho Lee <mynameisjune111@gmail.com>,
	linux-sound@vger.kernel.org,
	virtualization@lists.linux.dev,
	Yuho Choi <oss.patchbox@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: virtio: cancel control messages after resetting the device
Date: Sat, 12 Dec 2026 01:11:49 +0000
Message-ID: <20261212011154.759806-2-oss.patchbox@gmail.com>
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

virtsnd_remove() and virtsnd_freeze() cancel the pending control
messages before resetting the device. Canceling drops the queue's
reference, so a waiter can free a message the device still owns. When
the device completes it before the reset, virtsnd_ctl_notify_cb() uses
the freed message. Cancel the messages after the reset, when the device
can no longer complete them.

Fixes: 9d45e514da88 ("ALSA: virtio: handling control messages")
Fixes: 575483e90a32 ("ALSA: virtio: introduce device suspend/resume support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped me write and run this reproduction test.

Tested on sound.git for-linus b4b83f473002 in a QEMU/KVM guest with
KASAN and virtio-sound-pci; a local, test-only QEMU change answered
control requests 300 ms late. With PCM hw_params in flight, unbinding
the driver, or s2idle with pm_test=devices plus a test-only sleep
before the reset, gave without this patch (3/3 each):

  BUG: KASAN: slab-use-after-free in virtsnd_ctl_notify_cb+0x1e6/0x260

With it there was no report (3/3 each).

Joonho Lee's series ("ALSA: virtio: Retain queued messages through
device reset", v34) also fixes this as part of a larger rework. This
patch is only the minimal change, in case that helps for stable.

 sound/virtio/virtio_card.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/virtio/virtio_card.c b/sound/virtio/virtio_card.c
index 06eefe612f4d..8932d327e7fa 100644
--- a/sound/virtio/virtio_card.c
+++ b/sound/virtio/virtio_card.c
@@ -349,12 +349,12 @@ static void virtsnd_remove(struct virtio_device *vdev)
 	unsigned int i;
 
 	virtsnd_disable_event_vq(snd);
-	virtsnd_ctl_msg_cancel_all(snd);
 
 	if (snd->card)
 		snd_card_free(snd->card);
 
 	virtio_reset_device(vdev);
+	virtsnd_ctl_msg_cancel_all(snd);
 	vdev->config->del_vqs(vdev);
 
 	for (i = 0; snd->substreams && i < snd->nsubstreams; ++i) {
@@ -381,9 +381,9 @@ static int virtsnd_freeze(struct virtio_device *vdev)
 	unsigned int i;
 
 	virtsnd_disable_event_vq(snd);
-	virtsnd_ctl_msg_cancel_all(snd);
 
 	virtio_reset_device(vdev);
+	virtsnd_ctl_msg_cancel_all(snd);
 	vdev->config->del_vqs(vdev);
 
 	for (i = 0; i < snd->nsubstreams; ++i)

base-commit: b4b83f47300256700a727bf3a5fc3b18fa42ae87
-- 
2.56.1

