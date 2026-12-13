Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177105;
	b=Sn5kU+ri7TNLxN6xAn2GiZy/XSHljk3k2oL1ox9BmoInnkdQc378UEEreDh9RgX2WkTW
	 aH8IohurOj6T3LrU9rl8TmIod1DR1NfnGFMNB7wt7RddlBAFdapWIRiY/G9m4Cq28zWRz
	 Bd8ki1E5dcN+fc8mCGjCGjJF9jcE2qqy3wb0cmD5Vu1t28/lZeLsz5SEi9PigCHxpZgEN
	 ULWhnd0RYeEQReXCodNGX/5za6HBeMColoDiGBdLXlX34zvxY0iRmkIFojQcpFUleIqB+
	 ZmoM8/x+Ww3Hpwj1oxaYs/2jpDytjtlMw4rSfHaXwgc6Elen44i+CNLR6+Px14BtWwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177105;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dR7jOC6aCVxRu7eL+3IqqPUXQ1FhmxCI39NyoOQjulU=;
	b=VsvLb/8IlQETZXREk1wpLZZUTTaaVtl5tK/QGLGcuZD1mHQ8ddiQX0l9Tgzd+mWg9ngN
	 yYM9kLSlsUZdGvOXBEiH6BXqGDR+WFA9/Wy3kBbaaEriLXRsO1O9acRkgCrjsehwd35kV
	 SxZlZhNrLH2TZYcM3He93MqPsCjZNrKz7ZsUTY1IsKFIjYzc70oJZBmRzElsSOwcs5BRL
	 7lS+9QdDDEfTdm58olKW25hNSZFXy31DKPsRuC4+QhHYPeLhtqlCqb3WCa4K6UdEsIcuY
	 ZjfniEvDuUvFLC2aUjhvEAQ5f0t9enHPcLot9/Xc6KRYqyFchC4DUuezfP4JJfMUA4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=doiiDxvz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C713606A31D;
	Sun, 13 Dec 2026 15:51:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=doiiDxvz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BF6E1F00936;
	Sun, 13 Dec 2026 15:51:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797177104;
	bh=dR7jOC6aCVxRu7eL+3IqqPUXQ1FhmxCI39NyoOQjulU=;
	h=From:To:Cc:Subject:Date;
	b=doiiDxvzybROlDNc55U1V03nrAHC03dZHH//sd3Fdq58RgYdmCueBdzpT2h06Vuwo
	 aTd1NqnVmAhtletAk7a//ptqf1ZayeQ/TGI7toMfNjoc+nUtukE8+Pq/f0SIv3JmkL
	 +pVbTRIqPUCTSa1DM3f9uH6++Ni8/agDI+rv3WvqL5G5kL922OxpAzo/149KX11aSC
	 rAhrfNck8kbyaKiDKdEMJNbCTTHT5jp7JsErxAFe4HEcMco9jTBxMai+uAwQi3XYjT
	 5cS46CHHkaBNgmfyw+CEEMz7+jncdvSReP9jBcrJVV7vFpCWl4ar+3cejH83W6X2vi
	 MDC2+u+Qggv3w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH] ALSA: pcm: Constrain period_bytes to an integer
Date: Sun, 13 Dec 2026 15:51:23 +0000
Message-ID: <20261213155140.2996081-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

snd_pcm_hw_constraints_init() constrains SNDRV_PCM_HW_PARAM_BUFFER_BYTES
to an integer, but omits SNDRV_PCM_HW_PARAM_PERIOD_BYTES.  For 4-bit
formats such as SNDRV_PCM_FORMAT_IMA_ADPCM, drivers that only constrain
SNDRV_PCM_HW_PARAM_PERIODS can therefore end up with a fractional
period_bytes where buffer_bytes exceeds periods * period_bytes, causing
drivers such as virtio-snd to index past their per-period message array.

Add an integer constraint for SNDRV_PCM_HW_PARAM_PERIOD_BYTES in
snd_pcm_hw_constraints_init() alongside BUFFER_BYTES.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Closes: https://sashiko.dev/#/bug/linux-55523690-71ca-44ff-a615-2ac0d215ba22
Cc: stable@vger.kernel.org
Suggested-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Move the SNDRV_PCM_HW_PARAM_PERIOD_BYTES integer constraint into ALSA
   PCM core (snd_pcm_hw_constraints_init()) as suggested by Takashi Iwai,
   replacing the driver-local virtio-snd patch

 sound/core/pcm_native.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index 4f7af9e2d839..eea710ae59fa 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -2683,6 +2683,7 @@ static int snd_pcm_hw_constraints_init(struct snd_pcm_substream *substream)
 	snd_interval_setinteger(constrs_interval(constrs, SNDRV_PCM_HW_PARAM_CHANNELS));
 	snd_interval_setinteger(constrs_interval(constrs, SNDRV_PCM_HW_PARAM_BUFFER_SIZE));
 	snd_interval_setinteger(constrs_interval(constrs, SNDRV_PCM_HW_PARAM_BUFFER_BYTES));
+	snd_interval_setinteger(constrs_interval(constrs, SNDRV_PCM_HW_PARAM_PERIOD_BYTES));
 	snd_interval_setinteger(constrs_interval(constrs, SNDRV_PCM_HW_PARAM_SAMPLE_BITS));
 	snd_interval_setinteger(constrs_interval(constrs, SNDRV_PCM_HW_PARAM_FRAME_BITS));
 
-- 
2.56.1.987.g2ec0ab4260-goog

