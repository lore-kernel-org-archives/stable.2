Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519163;
	b=D7OPBkXwXm5sEXCwkq34PBhHlMyekdrC/XAYVq3+3KVVhS+xwp2ZWXxMGFdEXcbDkx8M
	 EOileUnoticzpF8VOpo8lkyKFp6kWoU/miTBqR22dfJEcmH8YEPZvOlJjPI+1TOhYY2D7
	 i9w7RXAxIKFmpN0ZcKPSS16w1Z5TWuxqIe5lFNYGH2KFjAI53h1NjjuNLox9fZVRpZZc1
	 b5ZYeiygYX+9GpOKTO1nJCbKpwZNN7HJGacZgw/YYqKXNEy/S9OkMJtSAlzciXb4VezIG
	 DpkmqCTph9sbh6zM8PGXgou1EB1TX+hB1trqCC2SHu/oxVG1LpnWbttschFBblymL3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519163;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LnVzMxshWqsjAqwomocWDX6rVEuOuumXrOZw2dfst4Q=;
	b=s0PLMQHOpzIdx9UiAdm+3ggrTZdpOZaZafimZf6ehM3BxpBGG4sEmlf3y/j0MtznwvLQ
	 IhGnFL5j80wpPekkRHIOuzssXbiLoegZpc0QJN2BhWVnyKc30aZFo01QLzqtIDnhNYjW6
	 lk8+ZiDe/OvbIecZFBZE9UoDLQMuSChITkdojaf3Ym2rHnqjvN4pOj4e+tSkVNjidXFYD
	 y/bnN4NcFI+asww6+ZeTtPljV1qKx+XP5461s35tlTNbrSpGdjCS3t66+8LEpQp85TBa1
	 3ZeAci5I2maAzuev8C0mW6FHyd9W4vgSkYYwvcNE0Cr88VICLX9SGUQ9olPTPVl9TCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FM2K+NxP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9508E606A32F;
	Thu, 17 Dec 2026 14:52:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FM2K+NxP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 249711F00936;
	Thu, 17 Dec 2026 14:52:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797519163;
	bh=LnVzMxshWqsjAqwomocWDX6rVEuOuumXrOZw2dfst4Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FM2K+NxP0/xxO1JtFWA/I1Ct76j5+xyT8IEeE+gKzAkUv82N9TBKUxVMurbZRitOQ
	 JgTHaiC2kHr2PN7CJr2YGq4xDPtz93ZWkprghsNVHIGHEMYA1fQFq/fntR7I292Zzf
	 pcZLc3FRS9+GOerKNWJv5W1KQAp+BaMoVPX3u3POK5cdZxms1kMKZzpUc6ptQseXV2
	 5fCNXs46iY7TVyuJAxX9QrFLo+mUkLGEabqdl+I+bAZPxNQ/afAOkfrzPxC/mWBzKE
	 5VT09y1FRuxZR9tnlbMKCaOfDfxVd74mMgHWbg2s8vZvBVoX5gK6gtq8ap/LTZxEBU
	 0ZB1OqwH9ZXoQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] ALSA: pcm: Protect sync_ptr ioctls with buffer access gate
Date: Thu, 17 Dec 2026 14:51:55 +0000
Message-ID: <20261217145221.2956327-3-lee@kernel.org>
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

snd_pcm_sync_ptr() and the compat sync_ptr ioctl handlers
(snd_pcm_ioctl_sync_ptr_compat(), snd_pcm_ioctl_sync_ptr_x32(), and
snd_pcm_ioctl_sync_ptr_buggy()) invoke pcm_lib_apply_appl_ptr() (which
calls the driver's ack callback) and snd_pcm_dma_buffer_sync() without
acquiring the PCM buffer access gate via SND_PCM_BUFFER_ACQUIRE().

For non-atomic PCM streams, a concurrent SNDRV_PCM_IOCTL_SYNC_PTR
ioctl can therefore enter the driver's ack callback or sync DMA
buffers while hw_params, hw_free, or prepare holds the exclusive
buffer access lock and is freeing or reallocating buffer resources.

Acquire the PCM buffer access gate with SND_PCM_BUFFER_ACQUIRE()
across the stream lock and DMA sync sections of snd_pcm_sync_ptr() and
all three compat sync_ptr ioctl handlers, returning -EBUSY if an
exclusive buffer operation is in progress.

Fixes: fe27fb7f1204 ("ALSA: pcm: Cover buffer access gate in all read/write ioctls")
Closes: https://sashiko.dev/#/bug/linux-4d94b7ef-669d-4c8d-b8c0-6906a149d5a0
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - New patch protecting snd_pcm_sync_ptr(),
   snd_pcm_ioctl_sync_ptr_compat(), snd_pcm_ioctl_sync_ptr_x32(), and
   snd_pcm_ioctl_sync_ptr_buggy() with SND_PCM_BUFFER_ACQUIRE()

 sound/core/pcm_compat.c | 6 ++++++
 sound/core/pcm_native.c | 8 ++++++++
 2 files changed, 14 insertions(+)

diff --git a/sound/core/pcm_compat.c b/sound/core/pcm_compat.c
index 924fd269dace..8e8ef4cd077e 100644
--- a/sound/core/pcm_compat.c
+++ b/sound/core/pcm_compat.c
@@ -430,6 +430,9 @@ static int snd_pcm_ioctl_sync_ptr_x32(struct snd_pcm_substream *substream,
 		if (err < 0)
 			return err;
 	}
+	SND_PCM_BUFFER_ACQUIRE(runtime, lock);
+	if (SND_PCM_BUFFER_ACQUIRE_ERR(lock))
+		return -EBUSY;
 	status = runtime->status;
 	control = runtime->control;
 	boundary = recalculate_boundary(runtime);
@@ -507,6 +510,9 @@ static int snd_pcm_ioctl_sync_ptr_buggy(struct snd_pcm_substream *substream,
 		if (err < 0)
 			return err;
 	}
+	SND_PCM_BUFFER_ACQUIRE(runtime, lock);
+	if (SND_PCM_BUFFER_ACQUIRE_ERR(lock))
+		return -EBUSY;
 	scoped_guard(pcm_stream_lock_irq, substream) {
 		if (!(sync_ptr.flags & SNDRV_PCM_SYNC_PTR_APPL)) {
 			err = pcm_lib_apply_appl_ptr(substream, sync_cp->appl_ptr);
diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index 270088628a99..203b1fff2e1e 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -3282,6 +3282,10 @@ static int snd_pcm_sync_ptr(struct snd_pcm_substream *substream,
 		if (err < 0)
 			return err;
 	}
+	/* Keep the DMA buffer alive through ack and sync below. */
+	SND_PCM_BUFFER_ACQUIRE(runtime, lock);
+	if (SND_PCM_BUFFER_ACQUIRE_ERR(lock))
+		return -EBUSY;
 	scoped_guard(pcm_stream_lock_irq, substream) {
 		if (!(sflags & SNDRV_PCM_SYNC_PTR_APPL)) {
 			err = pcm_lib_apply_appl_ptr(substream, scontrol.appl_ptr);
@@ -3378,6 +3382,10 @@ static int snd_pcm_ioctl_sync_ptr_compat(struct snd_pcm_substream *substream,
 		if (err < 0)
 			return err;
 	}
+	/* Keep the DMA buffer alive through ack and sync below. */
+	SND_PCM_BUFFER_ACQUIRE(runtime, lock);
+	if (SND_PCM_BUFFER_ACQUIRE_ERR(lock))
+		return -EBUSY;
 	status = runtime->status;
 	control = runtime->control;
 	boundary = recalculate_boundary(runtime);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

