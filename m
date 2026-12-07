Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648380;
	b=hBRTu053lsCOnDZI2bs3ne0n4F+Bc3clGI+twlRB9qO/HHBOph6m8Hu+9HDZ+Ywe91Sb
	 3n/ucMLbBy1k6uKk0JF9SGyi0DFvLVBfkv38sDxlBGgfp79/QeCRSIGafXbiSggGYpd9o
	 W1xEV+cR+0apFZrgWcWnvesI979Y5+2h+uxbMaUQhLxYfynLudx+ukKfTI+RjplbuZ89k
	 IK81nB9HL4E5jwEekK2iA0pC65c2Q01XxPm8xiQFUgyIBT+UabIGJpRxAkxSdcMtnroHs
	 O5dvbUDWxNRXaWmP5E9IJxOjVJu94boBgv8q95/H/C7+v10HhDL9xwD1eU8kV6PQnMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648380;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KMFHwpZQDfaEFOu6NeD78l/blGUI6M5rPlFmTTQEP8o=;
	b=vUylH08xnVlTCu9zjgl0dms1XWqBICR5RcUehxG9CmW0hSoyeLCf9E7kg0AU7U+5Yosj
	 CqBL/0BndtJsLPwdYZidSweHHDQfB6hcMsGfqU/xg2mMy1eSeGMKoLzQzfDmXbP62DpDi
	 EiPYJHjxqv1BsbcpzeSbo+nr6e7rujCoeaHua1osYN6RYViPUSFrbVqWAvcfyAju1SEWR
	 xjlEuUbyPOEZZA2KtrNd67VFQyAbbKl4Z8JPlYbEErJL7c7CT/3av6V/WBbIVsGECxuRq
	 kfOfWZc9irksP7Q1itCx2svQ9tkjUoqmdfN9pyO1MAeOHNN20+CGVnRQpws+BCUCQTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="h/Faf9CB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92FEF606A31D;
	Mon,  7 Dec 2026 12:59:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h/Faf9CB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A093A1F00936;
	Mon,  7 Dec 2026 12:59:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648380;
	bh=KMFHwpZQDfaEFOu6NeD78l/blGUI6M5rPlFmTTQEP8o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h/Faf9CBcvSGYZXxDxmCN/YZnNOrO/LzD6POI5XEjeLQPPn74XQLzlbIfEC1Pl2yn
	 L2TsIXiUtbvu7XB6aDHP2k94hjVdKgUB80ShbDZY58JHdHRFOdufHLJPnnqKGjVHNG
	 TqoNxfk8VFRCG+Tq6rTWW+J8LMtNUAmBVjofGsj+VapH2zlYqRwU3evrBufhbIRoH+
	 K8GatU7KtshL+mROkhJG4AHCfBj1XESqqXMbtz6rJXnXdDJHYEiewqKMhDjrzTpCSf
	 STbK2Icdb1oBnh88MvoQSsIg8eEJA+yi5WTT2A31VqZ/PuOThQGDW0CuyA7ihblbgB
	 RZH3j200Y8jRQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Abramo Bagnara <abramo@alsa-project.org>,
	Benny <benny@hostmobility.com>,
	report to <alsa-devel@alsa-project.org>,
	linux-sound@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 9/9] ALSA: cs46xx: Validate capture hw_params before binding hw_buf
Date: Mon,  7 Dec 2026 12:57:39 +0000
Message-ID: <20261207125829.3434236-10-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207125829.3434236-1-lee@kernel.org>
References: <20261207125829.3434236-1-lee@kernel.org>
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

snd_pcm_hw_params() invokes the driver's hw_params callback before
updating runtime->periods.  snd_cs46xx_capture_hw_params() tests the
stale runtime->periods instead of params_periods(hw_params), allowing a
reconfiguration from 2 periods to a larger buffer to remain bound to the
PAGE_SIZE hardware buffer and read out of bounds.

In addition, snd_cs46xx_capture_open() does not constrain
SNDRV_PCM_HW_PARAM_PERIODS to an integer, so a fractional period count
in (2, 3) still reports params_periods(hw_params) == CS46XX_FRAGS while
requesting a buffer larger than chip->capt.hw_buf.bytes.

Verify that params_periods(hw_params) == CS46XX_FRAGS, that the buffer
size equals CS46XX_FRAGS whole periods, and that it fits within
chip->capt.hw_buf.bytes before binding chip->capt.hw_buf.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Closes: https://sashiko.dev/#/bug/linux-b7b15499-bf4f-4fd2-888f-56e326b8dbd2
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 sound/pci/cs46xx/cs46xx_lib.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/sound/pci/cs46xx/cs46xx_lib.c b/sound/pci/cs46xx/cs46xx_lib.c
index 7d96a2b15946..8dfd30174bfd 100644
--- a/sound/pci/cs46xx/cs46xx_lib.c
+++ b/sound/pci/cs46xx/cs46xx_lib.c
@@ -1254,7 +1254,10 @@ static int snd_cs46xx_capture_hw_params(struct snd_pcm_substream *substream,
 #ifdef CONFIG_SND_CS46XX_NEW_DSP
 	cs46xx_dsp_pcm_ostream_set_period (chip, params_period_bytes(hw_params));
 #endif
-	if (runtime->periods == CS46XX_FRAGS) {
+	if (params_periods(hw_params) == CS46XX_FRAGS &&
+	    params_buffer_bytes(hw_params) ==
+	    params_period_bytes(hw_params) * CS46XX_FRAGS &&
+	    params_buffer_bytes(hw_params) <= chip->capt.hw_buf.bytes) {
 		if (runtime->dma_area != chip->capt.hw_buf.area)
 			snd_pcm_lib_free_pages(substream);
 		snd_pcm_set_runtime_buffer(substream, &chip->capt.hw_buf);
-- 
2.56.1.915.g69d5ec7298-goog

