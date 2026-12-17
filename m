Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519152;
	b=0CBbBWiYSjdWUG2l8/hYp1/shNgbMyHfqrrM7bnE8f91Qvf2/gf/QvzxRP1gKEKEvYUE
	 7IL5tdgLWoWSFIg0+gWIVQPwyMyA+pxN9D/eW7W/cRrbNh/njnHfsGV6KrAEoDR6/+QLx
	 kzrkNa/S/yv6EcRAFzzTsotPB0poRwFk8ogoEl41nwus88rkloMvBej+53DbbHoHfCw+l
	 ZF3CYGq+g3/utplIVHR94fGQOJjSQ/J7RHGZBcvDE8cwqjja68NMQHX4lizb0dcEB29Xk
	 ppe2XT/2jhEHq5j36eXHKBukABeIzbpe6Vo9UdNZ6MmKOWhzby+UnYxlbI3SasUmmbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519152;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=S69cGM7AHJp9ktCMWiCWBQRbyZJl3jOwOUAjRbvmkxc=;
	b=APEMAfxFImohfPo97Q+8LWWQTr1ky0mvi8qVSXbTPW9scxPxBR8XG85oU1Jf4/Z7s0Ud
	 0PwVLvacbfxv3fn0+i3qCOtOgabUd18TghUFOSGtnXOAX6L6NvQGciX6/R4kuZMKO9np2
	 khKrY9VRH5pGz5rZSUQx3snJG9iV9abBbRXBYxmwBw11+Folo+P1DNK8bVImous7klbCm
	 3fcD+jDe8jsIaet3lhw/Da1FCh0Gqu6hkapPOSvOIB5GW9KBENXV2o7r7NQguihJHj2eB
	 d1p5xjERNUd7ISQEJK3ABjbseF5Bk/TkC5wmZt8IzTUyXpPU3AKACbK6vaM9CA1Rf+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RAIk4TQ3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5917B606A31D;
	Thu, 17 Dec 2026 14:52:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RAIk4TQ3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 235051F01565;
	Thu, 17 Dec 2026 14:52:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797519152;
	bh=S69cGM7AHJp9ktCMWiCWBQRbyZJl3jOwOUAjRbvmkxc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RAIk4TQ3PkF4C8kI30l5QCZkx3mavUsYUuL5cwdXC4vu0k08u50imQD7taadZJHWs
	 +xuZzEpOBsTDvNMZ9B+IwNwaavARdxvE2p3GpNRfqV8Lk6AtpkZxXICubnmxV4IEll
	 KnSnJbZ2ct46XdlAd81KSSyETLRmeb6RotvQodZm/2GWkVPaHJ/gMBZR7QCk2NpfR+
	 JmEsUeCQgVUxEJpdE/aPJXhm1lGz4bgAS1GDaW+YwUiOGvbp5RROuKHZHwKCmUo3SX
	 reMZgQK21ztu2JORKGMs7ggPKlOXi2kWErrXZY4w53L0/Uv/KzmGOkaip5o+KS1Jbu
	 h6M/IMOY7+SwA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] ALSA: pcm: Reject drain during non-atomic buffer operations
Date: Thu, 17 Dec 2026 14:51:54 +0000
Message-ID: <20261217145221.2956327-2-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261217145221.2956327-1-lee@kernel.org>
References: <20261217145221.2956327-1-lee@kernel.org>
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

snd_pcm_pre_start() rejects starting a SNDRV_PCM_STATE_PREPARED stream
when runtime->buffer_accessing is negative, preventing trigger-start
from racing with non-atomic hw_params(), hw_free(), or prepare() buffer
operations.  However, snd_pcm_pre_drain_init() lacks the same check,
even though snd_pcm_do_drain_init() starts a non-empty PREPARED
playback stream into SNDRV_PCM_STATE_DRAINING via snd_pcm_do_start().

As a result, a concurrent SNDRV_PCM_IOCTL_DRAIN can transition a stream
into DRAINING and invoke driver trigger/pointer callbacks while
hw_params(), hw_free(), or prepare() is reallocating or freeing the
substream's buffers and driver messages.

Reject SNDRV_PCM_STATE_PREPARED in snd_pcm_pre_drain_init() when
runtime->buffer_accessing is negative, matching snd_pcm_pre_start().

Fixes: acac7b5e0734 ("ALSA: pcm: Fix race between non-atomic ops and trigger-start")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 sound/core/pcm_native.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index eea710ae59fa..270088628a99 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -2168,6 +2168,10 @@ static int snd_pcm_pre_drain_init(struct snd_pcm_substream *substream,
 	case SNDRV_PCM_STATE_DISCONNECTED:
 	case SNDRV_PCM_STATE_SUSPENDED:
 		return -EBADFD;
+	case SNDRV_PCM_STATE_PREPARED:
+		if (atomic_read(&runtime->buffer_accessing) < 0)
+			return -EBADFD; /* during hw_params, hw_free or prepare */
+		break;
 	}
 	runtime->trigger_master = substream;
 	return 0;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

