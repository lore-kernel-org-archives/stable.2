Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033629;
	b=XNgM/ug0R12cTkGd/kPDq5qEuyt1pWouTJF9DYl3tyHpqR2uL3QLhsx9n3TvhNbBgr4q
	 8hSejHEO/lBeWluTeZ6P5WzHfsvaWrz5itKCdjxMdTDxIK0Ck5jtc80XAftmFM9rGeYjI
	 HCipxARmi0f9U8XPEev/7a9CL5L3c2RXQgKvwDjNF7jqtWvCtx6tl0dsGgGt5YNm1ARQU
	 eslkEscOAzxP6GeDI6msgqlsshixgs2s+WvIHPJUNloNBBVY5e6oIfAOgEu2opxiUqx7I
	 F9shxj9v7zoBo2V7ZoPtoSPAxYKQIqBeGOB8jryiguWsvAqwAN3fCCs3JYNsmOGBX4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033629;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4fBtvI/ejmkHKDJKrSDhKV50S5/2rRTzXzPVaOQgah0=;
	b=cSF+93Y4EuW5+Bi84WgRRQdzoT3+69whfak4xjsDf5Y4dDAGqzZm0v83/xsCJtzz1aEy
	 3oJRb3p6HoMw85IDlaxCXa3mQhlPA6RQGrmsvumtbHRqdWGVokkSejwyBrqNqg1lvYTb3
	 aLh4mon0DSJYKepaLsFNQSsxlfZS/brlaI3EYcx2+HzAZPMGMQU+/9J8GFGMnGK2hUpDp
	 eC3EbU+Hl45/T9TYZRg1jQeOQkqtfEcAqaKz3BgenncdzJxUDCii6p0gnMYXfaiUsY8kF
	 UEXSz2bezgIvYPaV0aPtjVyhkGU0/IMhGQf88PzkXpuFaQTcznvFWI6lsvdPtNf8uQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HeXKF18H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F1D606A333;
	Wed, 23 Dec 2026 13:47:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HeXKF18H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 287791F000D9;
	Wed, 23 Dec 2026 13:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798033629;
	bh=4fBtvI/ejmkHKDJKrSDhKV50S5/2rRTzXzPVaOQgah0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HeXKF18Hy3LKe3RKQNZk2IzMSWCrYgOuOChEVZFBxDrMixqZWBFRHG8g0BM94nCYT
	 /zJDIpq8wL51QO0HivMUitMcsXZQXIN2UOPcbgml2fb3xvYca0+j9UZ4bBjmX+dql2
	 ajFdws5VSayoTzexnKOX4J5qahh1kAW+OxNtby30aPxj0EZS+Ah9B/GRMyI5ZU96wj
	 gItqdAtv3fKgP/lqKB3iZU+8NjLCQR2oUSw3c8bMYotOI/xl17TzXHS7iqp627Jwgr
	 nEViCFAAYnQuXPctNc3jAVbvpnXTILl1tA5qJiPeHp7AIUNo28vQHvLqmSAQFoSNIV
	 kciMpKrBiIzlw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/3] ALSA: pcm: Reject drain during non-atomic buffer operations
Date: Wed, 23 Dec 2026 13:46:31 +0000
Message-ID: <20261223134658.1910378-2-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223134658.1910378-1-lee@kernel.org>
References: <20261223134658.1910378-1-lee@kernel.org>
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

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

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
2.98.0.rc2.307.g244b56dba8-goog

