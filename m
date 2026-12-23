Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033640;
	b=RB5luclfrcqMfeXnjPI86J5fu/FjudcOjC/O5v/O9Rv/vovRqd8cnD+VIAPPGvrP0WI2
	 E16x/p7qf4qdhCzawd6dnwjMzhFlTdV3ekCbs9i5Sk3ZWfasNK8wvKhVYaveV75A9/5Pl
	 BEzLe1B0wslyFwSSdqT5wVJzHP6xT0t/iRT1hF0zoKqLQfppwfQ5yuYbcSM1xhOU2ExBu
	 vwaq4gigkssSFJu/ohyp8xTTm2vTyMLAoa63bFn94/lwj8AekykCts1qjH6yn7viiTz/+
	 hEA/mD2rdjVezn1D9WfqD34QZyV9fmF6y77IpT4lAUzjH4YzF57x9HHJkIJUYWcHIpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033640;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VpBWv7Yk3HHidvrdO5VxhPJ67sLAho1f/qVG9PsCFO0=;
	b=i+iicq8FS3Sq74yPPO+q1cCQrhI1FUFObQrd6CffFs+zZ+HvQ15LWlPKp5eN2fwN7fXk
	 OWCOkpPKoQuzKuE/0EXGVFLWuq9iIs0BIwfssupQmjQEM2Vqo2T1hGM8M7axg3CRhYm0B
	 4molWKh+WqWgGNtmmsa1TSvO61fGbA1qWaqEDDOJgq8RSCfSD1+rHZEhlDGq61gcdrYAa
	 mOvRgMjrns5oqIY4n8zD6R+vJDPk4FUdJIkEA5pMQDDk82zoUP9Fd0ZRGf+KgBgIGhwpR
	 05oXmJuE659kEh6aenSLHs+QmRbPENf9oJ70cUmN+hfWt5QYT6Jc2HbIpbVCp8d1R3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZmo03rM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4404606A31A;
	Wed, 23 Dec 2026 13:47:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZmo03rM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CADE1F000D9;
	Wed, 23 Dec 2026 13:47:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798033640;
	bh=VpBWv7Yk3HHidvrdO5VxhPJ67sLAho1f/qVG9PsCFO0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cZmo03rMKe/eenbbo+YIfStGL3PkVZt8phznYykHQ3GTgy4NPIpZYG2Gp5mioZxlM
	 1cVonAYb8nhBK5B465u8SEpL1H7bNWEIWlMkIxKOfyjRnS1hpz6lIo1GbdV5oGcIEV
	 tEMeumn7RFnn/DV0793g0pWiqDPpF7FCFJE7WhiUA8th/+n6EB6/NsSD7L98IAhv8g
	 y68gaeNhWJrgCvALBKd91t3Vlo9OVbFK9wIgRcmkh6vNoN8tIjUZAjrSf/CFRMXIr1
	 +ZzzUo1fr+l7uzcBAVJZ/kYV1adUWuYyq0q1BS8GK+AQAb3vYY+6PLX3V8fi5ExVr6
	 xkIFSmCfJiBwQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 2/3] ALSA: pcm: Protect sync_ptr ioctls with buffer access gate
Date: Wed, 23 Dec 2026 13:46:32 +0000
Message-ID: <20261223134658.1910378-3-lee@kernel.org>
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
before the optional SNDRV_PCM_SYNC_PTR_HWSYNC call and hold it across
the stream lock and DMA sync sections of snd_pcm_sync_ptr() and all
three compat sync_ptr ioctl handlers, returning -EBUSY if an exclusive
buffer operation is in progress.

Fixes: a25684a95646 ("ALSA: memalloc: Support for non-contiguous page allocation")
Closes: https://sashiko.dev/#/bug/linux-4d94b7ef-669d-4c8d-b8c0-6906a149d5a0
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Move SND_PCM_BUFFER_ACQUIRE() ahead of the optional
   SNDRV_PCM_SYNC_PTR_HWSYNC call in snd_pcm_sync_ptr(),
   snd_pcm_ioctl_sync_ptr_compat(), snd_pcm_ioctl_sync_ptr_x32(), and
   snd_pcm_ioctl_sync_ptr_buggy()
 - Update Fixes tag to commit a25684a95646 ("ALSA: memalloc: Support for
   non-contiguous page allocation")
 - Rebase onto latest linux-next

v1 => v2:
 - New patch protecting snd_pcm_sync_ptr(),
   snd_pcm_ioctl_sync_ptr_compat(), snd_pcm_ioctl_sync_ptr_x32(), and
   snd_pcm_ioctl_sync_ptr_buggy() with SND_PCM_BUFFER_ACQUIRE()

 sound/core/pcm_compat.c | 8 ++++++++
 sound/core/pcm_native.c | 8 ++++++++
 2 files changed, 16 insertions(+)

diff --git a/sound/core/pcm_compat.c b/sound/core/pcm_compat.c
index 924fd269dace..77e3561b7bbe 100644
--- a/sound/core/pcm_compat.c
+++ b/sound/core/pcm_compat.c
@@ -425,6 +425,10 @@ static int snd_pcm_ioctl_sync_ptr_x32(struct snd_pcm_substream *substream,
 
 	if (snd_pcm_sync_ptr_get_user(sflags, scontrol, src))
 		return -EFAULT;
+	/* Keep the DMA buffer alive through hwsync, ack, and sync below. */
+	SND_PCM_BUFFER_ACQUIRE(runtime, lock);
+	if (SND_PCM_BUFFER_ACQUIRE_ERR(lock))
+		return -EBUSY;
 	if (sflags & SNDRV_PCM_SYNC_PTR_HWSYNC) {
 		err = snd_pcm_hwsync(substream);
 		if (err < 0)
@@ -502,6 +506,10 @@ static int snd_pcm_ioctl_sync_ptr_buggy(struct snd_pcm_substream *substream,
 		return -EFAULT;
 	status = runtime->status;
 	control = runtime->control;
+	/* Keep the DMA buffer alive through hwsync, ack, and sync below. */
+	SND_PCM_BUFFER_ACQUIRE(runtime, lock);
+	if (SND_PCM_BUFFER_ACQUIRE_ERR(lock))
+		return -EBUSY;
 	if (sync_ptr.flags & SNDRV_PCM_SYNC_PTR_HWSYNC) {
 		err = snd_pcm_hwsync(substream);
 		if (err < 0)
diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index 270088628a99..55597ea3efc9 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -3277,6 +3277,10 @@ static int snd_pcm_sync_ptr(struct snd_pcm_substream *substream,
 		return -EFAULT;
 	status = runtime->status;
 	control = runtime->control;
+	/* Keep the DMA buffer alive through hwsync, ack, and sync below. */
+	SND_PCM_BUFFER_ACQUIRE(runtime, lock);
+	if (SND_PCM_BUFFER_ACQUIRE_ERR(lock))
+		return -EBUSY;
 	if (sflags & SNDRV_PCM_SYNC_PTR_HWSYNC) {
 		err = snd_pcm_hwsync(substream);
 		if (err < 0)
@@ -3373,6 +3377,10 @@ static int snd_pcm_ioctl_sync_ptr_compat(struct snd_pcm_substream *substream,
 
 	if (snd_pcm_sync_ptr_get_user(sflags, scontrol, src))
 		return -EFAULT;
+	/* Keep the DMA buffer alive through hwsync, ack, and sync below. */
+	SND_PCM_BUFFER_ACQUIRE(runtime, lock);
+	if (SND_PCM_BUFFER_ACQUIRE_ERR(lock))
+		return -EBUSY;
 	if (sflags & SNDRV_PCM_SYNC_PTR_HWSYNC) {
 		err = snd_pcm_hwsync(substream);
 		if (err < 0)
-- 
2.98.0.rc2.307.g244b56dba8-goog

