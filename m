Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.60
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024517;
	b=3eFZVqluUURK2KsZ0vsKNwK3u0tUULQfkAZTRWi3HUuNBUJtwvC8C95fMleVcLqoC8Gf
	 wee21qU/e9YhbHXLSPPNXPIYNrv11kPn1dksj52x7Y+6kvMQxSDurmiOcKny+zfJQyEDa
	 nErpbnowfCkcti8qqD/t7f6YeAQKmm3HiliD1b/CEGZ16D6h0X+KuA4uMOh9EfDlbHWql
	 HNjN1ihSlLO4PLmyf3NUD9AvsccObiO0Z5MsVR48ehh7bSbxviNcD8XzPWczVsbqSfhrj
	 eQURIB6ChZoeV2ARGn7F4eB+4x2eqajvvCVmkm96/TstrQEcCw7K1Wjpb1vqwwISBbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024517;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7UlboD2pYr+xyLC4QDI4/9VA4BQKAj2L/BcPINwQR0g=;
	b=wpEwYx6Ej+F4PqJDq8xfmElGpqtqJMdu3QmO59AKfZvqBFfCl4ozNJNjM7sYofhTZzrF
	 oPydYN07kOMi3/2AVxJytnps2MYetAx77Bbex1mcX+gNWB130PuHtj1TN18EeHpSWPVuG
	 4VqByXfUDaoQVcjQH+6oWAt9fmDdTfYwPNaSUY1i7wpXPNElKzcMXO5vGYkkQ3divQ01v
	 x73+ZB+wLnrgfoQvCUtbixi3kUve1JOeFjBgy/lGl//JVn1r4vQWxkxDZwD+z2nsDI6Et
	 DH2f9I+UR8GhGpCBhlQTTR6jBah5c/iq0GOU44ax7Ji7EGG20LCUEj49B6a4ZNcQZ6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Mr6zFL5e;
	arc=none smtp.remote-ip=95.215.58.60
Received: from mta1.migadu.com (out-60.mta1.migadu.com [95.215.58.60])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE57E606A325
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 07:41:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE57E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Mr6zFL5e
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=cRFgDkyPEjZIPT+p0Xtf/OD6PS0Fc561F1mVPTB5tSE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796024514; v=1; x=1796629314;
 b=Mr6zFL5e6GyTRT+6UNNjnALWWvccgSBORkpSCVZ4j6O8gQSM899YP3OKRu2pj9DWDK/lLxz3
 +TOdKVgxbqjlEqVrJn6CREVSAkRT9ae/WwJI7jrKC2xfkN1SCQReUxiQNJmr11yxbI7fx8zacOp
 t+rf8VsAeZ8tyDaPUMHulrdo=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 12098f572db6d5cb;
	Mon, 30 Nov 2026 07:41:54 +0000
X-Mizu-Trace-ID: 12098f572db6d5cb
X-Migadu-Flow: FLOW_OUT
From: Hao Ge <hao.ge@linux.dev>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hao Ge <hao.ge@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: pcm: derive the audio timestamp for the DEFAULT type
Date: Mon, 30 Nov 2026 15:41:44 +0800
Message-Id: <20261130074144.120573-1-hao.ge@linux.dev>
X-Mailer: git-send-email 2.25.1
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

snd_pcm_update_hw_ptr0() calls ->get_time_info() only when
audio_tstamp_config.type_requested is not DEFAULT, while
update_audio_tstamp() derives the timestamp from the buffer position
only when audio_tstamp_report.actual_type is DEFAULT. The two
conditions do not line up for a stream that requests the DEFAULT
type. The callback is never called for such a stream, so actual_type
stays at SNDRV_PCM_AUDIO_TSTAMP_TYPE_COMPAT, the zero value a
kzalloc'ed runtime starts with, and update_audio_tstamp() reads the
local audio_tstamp that was never written. This path never reaches a
driver, so it cannot be fixed driver-side.

  BUG: KMSAN: uninit-value in update_audio_tstamp+0x728/0x880 [snd_pcm]
   update_audio_tstamp+0x728/0x880 [snd_pcm]
   snd_pcm_update_hw_ptr0+0x189c/0x1c50 [snd_pcm]
   snd_pcm_delay+0x258/0x890 [snd_pcm]
   snd_pcm_common_ioctl+0x2ef/0xbc0 [snd_pcm]
   snd_pcm_ioctl+0x72/0xd0 [snd_pcm]
   __se_sys_ioctl+0x1be/0x340
   do_syscall_64+0x138/0x4b0
   entry_SYSCALL_64_after_hwframe+0x76/0x7e
  Local variable audio_tstamp created at:
   snd_pcm_update_hw_ptr0+0x9f/0x1c50 [snd_pcm]

The reports come from a PipeWire stream querying
SNDRV_PCM_IOCTL_DELAY and SNDRV_PCM_IOCTL_STATUS64, and from the
period elapsed interrupt.

Also take the requested type into account in
update_audio_tstamp(), and derive the timestamp from the buffer
position when the caller asked for DEFAULT, which is what the type
means.

Fixes: 4eeaaeaea1ce ("ALSA: core: add hooks for audio timestamps")
Cc: stable@vger.kernel.org
Signed-off-by: Hao Ge <hao.ge@linux.dev>
---
 sound/core/pcm_lib.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/core/pcm_lib.c b/sound/core/pcm_lib.c
index bb16738bb591..a243a91f9489 100644
--- a/sound/core/pcm_lib.c
+++ b/sound/core/pcm_lib.c
@@ -245,6 +245,8 @@ static void update_audio_tstamp(struct snd_pcm_substream *substream,
 		return;
 
 	if (!(substream->ops->get_time_info) ||
+		(runtime->audio_tstamp_config.type_requested ==
+			SNDRV_PCM_AUDIO_TSTAMP_TYPE_DEFAULT) ||
 		(runtime->audio_tstamp_report.actual_type ==
 			SNDRV_PCM_AUDIO_TSTAMP_TYPE_DEFAULT)) {
 
-- 
2.25.1

