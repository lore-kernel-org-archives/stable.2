Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797704257;
	b=1DOdtjOdQJLUcxI8/LNJXhq1LbGc2hgyft89ALTIQQHX5a2OqmNj1HGWFV6ChxJCkYGj
	 VVO3R/JiYtpvJeqZj0U+l0mDR3TmCRIkEQIlV7prIwb/vordwGAuaLVgwZs5n77EevXxP
	 yY2dTahQ2htc136fnutIJX7oGaNNm4ytWEcJX5hG2qPtnTyw/vF9soe7LnnzvYFhB6WQ7
	 RDKcdTktj38wlnINhOKNn19LCwgXsUX3D13+5lb+MPzE0ZByGkOMGyUaUjaTcKZipRTT0
	 5ql6Je1o52+mrzpjzS6nJX2gVO4oj7NtWa0rDORHKw+WaHlbQu2lqtvjyQxkTkcDR5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704257;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nUTAchqO3aKC5gvKcBdCEUXGrszFWPpFd0h672FstFo=;
	b=arnQTvcBMgPSYxCM0IVcTpzS2070G2/kaAD9pFVn+qux4AfP/7CuyHjbmbXFKOiQw5gy
	 ND72jVH2qBjb+xYA+ebIpSDHKflhTc5Y8eaHTdqQZ5rRIM3mGOcmAJTyQYZCXt/ueSiWM
	 KIL7NDPMAOhpPx05RqafJvA3XdTYbbv3gx0pt15Rhv7Z3JOqFYnYz8AfcKaGT1/t/p1Wu
	 ML1XJmFqmne7U2cAkHsYi07z45a5UkgVX/FDhdVZEj3kDpeDw77eRfVhU87oxWTfedaJ0
	 +AQ3N1+PbadjlC5aw5aTURPIny4IugRvSSky8/rA8+QcleQodCyGDRNQykHLwpIxhfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WZfGV281;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18226606A33D;
	Sat, 19 Dec 2026 18:17:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WZfGV281
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797704256;
	b=EFa8ri5O/iOPpNcH4HaEGUDsUIDCZyxblS5CDt/nMpST6nsVc/mPmyKXLQroSBskT6Qf
	 kDQf4Vnz/izfSFgoZwi7YIh36yJlpninm0XRqVk4KKqna5JPhXqY+aRhcv3ncjSXfmcta
	 GpPiEZW5xg9N+A1oTDCjOIUmV0S6gGeCyIWcuWOPXjlRH5naO2V1Ov5t7yEsvyvrhe7Sx
	 8nXyUM0XlKtAEOtvz6SZVvbsuRaQbql8AcYr2GbMtnlyENbDZ5HwFXqHizVRUfkEOMU6+
	 ojA0nkTaACs0uxI0Z+9zkKk43nOzY32OEzuuqR82NlK+NVWcigTKIMerMSrZVBdzDtg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797704256;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nUTAchqO3aKC5gvKcBdCEUXGrszFWPpFd0h672FstFo=;
	b=PK/1ajKWT2ij+9/INJEDRNex2F491X4Gd+R2AbGIZ7gsT7Nd5i4i6uWxIeMVUb+y9JgI
	 0y9njJJKRDqYcAIcC+5OjNk9zXBZYVXBPomklrdknSXKdopL9AdhBuMrB0wLpdfo+vQ8/
	 EgRSN1C1CMTKZnrI+keS2Q04howiL4XDuU5MVRlMFMFnuOFHOZwRkDfnqdj+I+BHMc7JE
	 d6adIHVfJ1KQNwE92PZbksfSA7xHrzWnCb862Gf0ZXpM8Vrpoqeurv8IYKBaXP8bPme9/
	 i32RQ1kwDmt1smg9YDfFAIKJJ77MbeKeqV9OykQo6FfSDZe/wu3GyQoSBf2CJRwJSHw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 283DD1F000D9;
	Sat, 19 Dec 2026 18:17:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797704256;
	bh=nUTAchqO3aKC5gvKcBdCEUXGrszFWPpFd0h672FstFo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=WZfGV281ZYBcSJBNQxSw3yhj+3Oz73hXwXeXNLvJ4AM+sSnxhqZ5EQsA4L23OU3bY
	 8z4ZeF2luW0TmyF78GiqqiMuPp/Ynf9ma8fyID1Ozbi8J7ZsUKcfT2ZnypLaaOJM8w
	 FSI2T+j8LhDEPAHs/zQRE8FgA293GVBg8vZ0wkNUtfIgVVqXRLNuZivVbsKmZdyiMs
	 QK8W35tomGq188l6iCyOQoO3G/nbbfZAFt3hcDJlHwDc8uEdGr2+jE2xileJLOyqOX
	 hYq7bXTKbapogig2XMZHISzQnPSME+rsiItZwOegcEgTJa7OeB6H3qqom39rvWQlpz
	 dZGVIhMGN82WQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7C79C55994;
	Sat, 19 Dec 2026 18:17:35 +0000 (UTC)
From: Demeter Barna via B4 Relay <devnull+me.fromdisposition.org@kernel.org>
Date: Sat, 19 Dec 2026 18:17:21 +0000
Subject: [PATCH] ASoC: codecs: lpass-tx-macro: Enable SWR mic clocks on
 decimator power up
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-lpass-tx-swr-mic-clk-v1-1-ecbab5e9a783@fromdisposition.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CQAxA4auQrmliRzDiVYiLsRSs8pcpKgnh7
 oyw/BbvLWASVAxuyQJBvmo69BGUJsBP3zeCWkWDO7kLOSqwHb0ZTjPaL2CnjNy+kbOcfJVn1zM
 TxHQMUuu8b8v7Yfs8XsLT/wXrugHrABGJeAAAAA==
X-Change-ID: 20261219-lpass-tx-swr-mic-clk-c451ad5483c1
To: Srinivas Kandagatla <srini@kernel.org>, Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>, 
 Ravi Hothi <ravi.hothi@oss.qualcomm.com>, linux-sound@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, stable@vger.kernel.org, 
 Demeter Barna <me@fromdisposition.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797704255; l=2426;
 i=me@fromdisposition.org; s=20261012; h=from:subject:message-id;
 bh=SBA5VD/cVHQWRQ6Ze1+ZjQB1ICaVELUHIRSowoHReNQ=;
 b=E7LGzLsobrhdrtyRlb6LFUxLpNmOMs9dOw6jbh6KD/1CTJMoHD/ZoS7C/mWreSwuMUXcvNNel
 enC7ifvOW5uAqf5hwm7r8iqyCSf5AywrdRVfMz4rwy80NrTRRiTl92q
X-Developer-Key: i=me@fromdisposition.org; a=ed25519;
 pk=S0QFlGq1BQEaAtPPdAH8YKEOXMeRuSkTgctXuvtU+1Y=
X-Endpoint-Received: by B4 Relay for me@fromdisposition.org/20261012 with
 auth_id=1163
X-Original-From: Demeter Barna <me@fromdisposition.org>
Reply-To: me@fromdisposition.org
Content-Transfer-Encoding: 7bit

From: Demeter Barna <me@fromdisposition.org>

TX_TOP_CSR_SWR_AMIC0/1_CTL are written once, in component probe. The
macro and dcodec clocks are released in runtime suspend, which resets
both registers. They are volatile, so regcache_sync() does not restore
them, and capture from a SoundWire microphone is all zeros after the
first runtime suspend of the macro.

Write them when a decimator with a SoundWire input powers up, as is
already done for SWR_DMICn_CTL.

Fixes: b9b23e72abef ("ASoC: codecs: lpass-tx-macro: switch to PM clock framework for runtime PM")
Cc: stable@vger.kernel.org
Signed-off-by: Demeter Barna <me@fromdisposition.org>
---
Tested on the Razer Edge 5G (SM8350, WCD9380), headset path, read
during capture after the macro had runtime suspended:
- without this patch: AMIC0/1_CTL read 0xe, capture is all zeros;
- with it: both read 0, speech is recorded;
- without it, but with macro, lpr and dcodec held from probe to remove
  (as before b9b23e72abef): both stay 0 across runtime suspend
  (3 of 3) and capture has data.
---
 sound/soc/codecs/lpass-tx-macro.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/sound/soc/codecs/lpass-tx-macro.c b/sound/soc/codecs/lpass-tx-macro.c
index 313b783de..9b41754fd 100644
--- a/sound/soc/codecs/lpass-tx-macro.c
+++ b/sound/soc/codecs/lpass-tx-macro.c
@@ -1067,6 +1067,10 @@ static int tx_macro_enable_dec(struct snd_soc_dapm_widget *w,
 							CDC_TX_SWR_DMIC_CLK_SEL_MASK,
 							CDC_TX_SWR_MIC_CLK_DEFAULT);
 			}
+			snd_soc_component_write(component, CDC_TX_TOP_CSR_SWR_AMIC0_CTL,
+						CDC_TX_SWR_MIC_CLK_DEFAULT);
+			snd_soc_component_write(component, CDC_TX_TOP_CSR_SWR_AMIC1_CTL,
+						CDC_TX_SWR_MIC_CLK_DEFAULT);
 		}
 		snd_soc_component_write_field(component, dec_cfg_reg,
 					      CDC_TXn_ADC_MODE_MASK,
@@ -2689,11 +2693,6 @@ static int tx_macro_component_probe(struct snd_soc_component *comp)
 
 	snd_soc_component_update_bits(comp, CDC_TX0_TX_PATH_SEC7, 0x3F,
 				      0x0A);
-	/* Enable swr mic0 and mic1 clock */
-	snd_soc_component_write(comp, CDC_TX_TOP_CSR_SWR_AMIC0_CTL,
-				CDC_TX_SWR_MIC_CLK_DEFAULT);
-	snd_soc_component_write(comp, CDC_TX_TOP_CSR_SWR_AMIC1_CTL,
-				CDC_TX_SWR_MIC_CLK_DEFAULT);
 
 	return 0;
 }

---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261219-lpass-tx-swr-mic-clk-c451ad5483c1

Best regards,
--  
Demeter Barna <me@fromdisposition.org>


