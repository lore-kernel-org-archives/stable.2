Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797187101;
	b=4lrHWU62DjUuNgxsv3C2ps5SYO31qMwpGvpMazTCnp3fyYJLEXwJ6bhJtbLOxyKA4kzu
	 mvC0SOf6l/FWvv9WfGUE2bTPFEaQb/OdwbGQwmAhH4Qod/p3ZVzkf+3+sj7Oeioim8paL
	 muHVvnLz/YT8dXu8/hP1yUINvBa/HHukt1gd91FUmoGGokRuuP7DKwj3upwdjLKlZMnWA
	 cuUFzJAKLVMUZpHrG3ifdHPDvnXEPuhM9V3AeOeCzGGGz+AEp0eSgy3dH/6gbfSZ/AOfJ
	 /5w5G40Mx9fiKmRbM+e9BM3dMA+sYWseWd4Db7eoRVNsFe3axzW7Bm4O183sxJwjegg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797187101;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=j7jheY/BeT2avcXNg2uSxTFyyOUp7+0WczFtQNLCAnc=;
	b=FgKfdYUVfj59RGbt4bi0IkLVRVrHLJJoLXrj8KtRMfDlQShWayODPZIEBWiF7kXGJTLk
	 OYwAhdkD402cyf3fK5VErm3ygo8BUkcDUwd5UXkAYUY+r/mzLxlGYX7ckcOMCPR6NM3In
	 KdXopkgUx6IVs1NEYaQzE4eawfi7Gw1jKpBu8q6ASJy50oFOTb/Q3TGrLYTuiEdcYHxZ/
	 EiB9PJUbovnIDEeOv8/6ewLU2Q5p3hzNf24YD8s42qihMkkUYkSrCsUUNeiVPhNq+qZte
	 2/k7iDaDbEZOMYyoVXHz4rGKJVMTV1E+Rd+yJZ+iuP6f/nxJmxkB5j4CeoUwOQogxrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XlYbnF1R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E48606A33C;
	Sun, 13 Dec 2026 18:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XlYbnF1R
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797187101;
	b=s81kfvUC4xklB3bAvJRp8o2BfSkrzgJOzYSX+RcGVYcwzzlC1TZNnGsM/8jPtAaA4UnG
	 coAYddVpzqYTgKXn1Af1EqFeDF6wEAeJ30Vjq3GTxgvcyQQCBho0ZExML4JP4hNzNbu8/
	 Rz6zinWM5MDa1pzz/c3nYQOqbiWVlhDdOOkSyN6rIPIkU1n3a5FBJZtXU2bSV5s9xrdd9
	 M+eaUW3pm/GWaf2S1N8aPorQjkIwjfxsZSq+vK3fpdt/jDtRFXpWMWl71WkXVz0XAcwa8
	 3f13LwS2xHQrc+FOf8TiWbFsi1D44PzV1MCPSKsiDtpv5xH0DDILcRX3e1nky+9NqCw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797187101;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=j7jheY/BeT2avcXNg2uSxTFyyOUp7+0WczFtQNLCAnc=;
	b=qMWEri4wMvKzIVy+6D6/LjERufq8W0eBIu3wHC4Y+gJG0V8AjnwFg1LZ8RB3BAQgDxkl
	 nE6ZCKswl4HHzyIIKm2UkMAy0H6MTIaJQd/TR/N5fQAAdB50COLOJuVK7rlgK+4D0K0gd
	 MYsg5HYwhmthyBfTlg5cdpHBpCjCb5PmiTznaRr8a6M7hQctPHYZTKjcp4M1UY0llxOXe
	 tta98e11fIAIOl//dueGp6ggBmZ0dOckOCY8xR6KM1gowuhiBeKvkxABqCchkIAAIldb4
	 CMOW0ve0hVivENlVMQh8qVfOF95x46537PSUJE7wxKYlpjQMAH4GmWV7RMfyasiQXvw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7BE561F0156B;
	Sun, 13 Dec 2026 18:38:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797187101;
	bh=j7jheY/BeT2avcXNg2uSxTFyyOUp7+0WczFtQNLCAnc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XlYbnF1R3XQhlyPZnW/JuODY6lnM0E+G1uqQJ8q6OIYXSytGogQeTzP0nlDghYoVn
	 NWhM/mDz/x3xKoP6bf+ZT01gLjqj6OQi0ZjBiGJv3x3hTsivSq+/Iq9O8v2suF2F0q
	 DOM8IdpNjqhRpNKYTWtB40WhaDcWmYHY45yw5WVEohf+lZMx8j6vwZXj5rCfUHBo+j
	 SDEQaz5MJuPYz0pmGj2UjPOL8ZdLgzPbfLMcWlq1J8ZkcF/2LfNtqAhopJn9ARAU/J
	 GC6wh7SzCdVH1r0w1HVHwvULgyEe/NnA1szRjlK5ysujAxmRKuT97HE/mkB31PbEcH
	 SEU7qpEa0X6rg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 100D553660;
	Sun, 13 Dec 2026 18:38:20 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Sun, 13 Dec 2026 19:38:15 +0100
Subject: [PATCH 4/4] ASoC: qcom: sdm845: Only attach headset jack on RX DAI
 links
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
Message-Id: <20261213-wcd-mbhc-no-jack-v1-4-40a3cda068d0@ixit.cz>
References: <20261213-wcd-mbhc-no-jack-v1-0-40a3cda068d0@ixit.cz>
In-Reply-To: <20261213-wcd-mbhc-no-jack-v1-0-40a3cda068d0@ixit.cz>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3511; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=QlLFfAuKWn++DPwZ6xFvDXy4KevEkHh3ibX+pF5J+sM=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrHuYZLHKEKDR5PrLrFDljy3KsYbNyyF15f1LHI
 D6470r9VumJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCax7mGQAKCRBgAj/E00kg
 cq8dEACYAH7wEFRw3dH+X11YhpvBI9jW4yYnYhvqTAsaxHfSQ/9MhDF7IxSmgtdgEhCTH2hl7mv
 7KXorB5oAY1+zgU3fQI2Bv7nqhpdmYUejauWzG+GzC5kwczm9JPrjlYZcNNX6299mjxl4Pcf27c
 oaynMaidQaSUx+dnZPOSIzuxgR8t/nBhArtGVSPjRzpO1cTL8RZouvtS7kjvz8xB8oUNsl9n+4m
 AcIiZbU1MloeTW9xs7xa7Q/GgDkWPwSx1sALcg4MXrf3Z65ZhXq6EWejSD+A9JKZ5WHdrTJRRE+
 C13uO7iQnltwB+bSyf3PEOvTGBFSj8yeeuk+cvfkPR1ncX7VMC0zkWbszNQJKfpfSNDn3SkFehX
 cWzWGt4shSWAyIVQWDq6lWbBDrmF+F2xiFPgEELSVN9NJWGh82H7D3Sp0JjfQ5pF8HqRdfW200z
 VEurlEBdDHfSbS3nTKNDFNSZLe9gTfvXgWqDwPW5N4uhVRTUtCQc/owj+2AdQOfQzZE1/DDBaKj
 opuVrGJbbMnPUSWGxxjoKQ8fkMc9J+FSXh+M2cy48sf2mOt3lKfAcPj3jV4jDzzxCmcY6C/nYfr
 wIRbmhlML4gqZ5d4GvaMBPDyJc1Ug/Hv1LRkMPKFCbG4TbCTiCP37649bLIzZFeOsoY5ABqh9ms
 1YR+5xl+Cmi76vg==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

The "Headset Jack" is currently created unconditionally and
snd_soc_component_set_jack() is invoked on any SLIMBUS_[0-6]_[RX|TX]
backend link, including capture-only TX links.

On boards without a 3.5mm headset jack that wire WCD934x only for DMIC
capture (such as Google Pixel 3 using only SLIMBUS_0_TX), attaching the
jack starts WCD934x MBHC on unconnected headphone/MBHC pins, causing
impedance detection errors, false MONO plug detection, and spurious
button press interrupts.

Create the "Headset Jack" lazily and attach it only on playback RX links
(PRIMARY_MI2S_RX and SLIMBUS_{0..6}_RX), while keeping SLIMbus channel
map and sysclk configuration independent of jack setup so boards listing
a SLIMBUS TX link before a SLIMBUS RX link (such as SHIFT6mq) still
initialize both properly.

Fixes: c15d4b72098c ("ASoC: qcom: sdm845: add jack support for WCD934x")
Cc: stable@vger.kernel.org
Signed-off-by: David Heidelberg <david@ixit.cz>
---
 sound/soc/qcom/sdm845.c | 42 ++++++++++++++++++++++++++++++------------
 1 file changed, 30 insertions(+), 12 deletions(-)

diff --git a/sound/soc/qcom/sdm845.c b/sound/soc/qcom/sdm845.c
index 1da049a4a9486..49cea9085f85e 100644
--- a/sound/soc/qcom/sdm845.c
+++ b/sound/soc/qcom/sdm845.c
@@ -311,50 +311,68 @@ static int sdm845_dai_init(struct snd_soc_pcm_runtime *rtd)
 	struct snd_soc_card *card = rtd->card;
 	struct snd_soc_dai *codec_dai = snd_soc_rtd_to_codec(rtd, 0);
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
 	struct sdm845_snd_data *pdata = snd_soc_card_get_drvdata(card);
 	struct snd_soc_dai_link *link = rtd->dai_link;
 	struct snd_jack *jack;
 	int rval, i;
 
-	rval = sdm845_jack_init(card, pdata);
-	if (rval)
-		return rval;
-
 	switch (cpu_dai->id) {
 	case PRIMARY_MI2S_RX:
-		jack  = pdata->jack.jack;
+		rval = sdm845_jack_init(card, pdata);
+		if (rval)
+			return rval;
+
+		jack = pdata->jack.jack;
 		component = codec_dai->component;
 
 		jack->private_data = component;
 		jack->private_free = sdm845_jack_free;
 		rval = snd_soc_component_set_jack(component,
 						  &pdata->jack, NULL);
 		if (rval != 0 && rval != -ENOTSUPP) {
 			dev_warn(card->dev, "Failed to set jack: %d\n", rval);
 			return rval;
 		}
 		break;
 	case SLIMBUS_0_RX...SLIMBUS_6_TX:
-		/* setting up wcd multiple times for slim port is redundant */
-		if (pdata->slim_port_setup || !link->no_pcm)
+		if (!link->no_pcm)
 			return 0;
 
 		rval = sdm845_slim_port_setup(rtd, pdata);
 		if (rval)
 			return rval;
 
-		for_each_rtd_codec_dais(rtd, i, codec_dai) {
-			rval = snd_soc_component_set_jack(codec_dai->component,
-							  &pdata->jack, NULL);
-			if (rval != 0 && rval != -ENOTSUPP) {
-				dev_warn(card->dev, "Failed to set jack: %d\n", rval);
+		switch (cpu_dai->id) {
+		case SLIMBUS_0_RX:
+		case SLIMBUS_1_RX:
+		case SLIMBUS_2_RX:
+		case SLIMBUS_3_RX:
+		case SLIMBUS_4_RX:
+		case SLIMBUS_5_RX:
+		case SLIMBUS_6_RX:
+			if (pdata->jack_setup)
+				break;
+
+			rval = sdm845_jack_init(card, pdata);
+			if (rval)
 				return rval;
+
+			for_each_rtd_codec_dais(rtd, i, codec_dai) {
+				rval = snd_soc_component_set_jack(codec_dai->component,
+								  &pdata->jack, NULL);
+				if (rval != 0 && rval != -ENOTSUPP) {
+					dev_warn(card->dev, "Failed to set jack: %d\n", rval);
+					return rval;
+				}
 			}
+			break;
+		default:
+			break;
 		}
 
 		break;
 	default:
 		break;
 	}
 
 	return 0;

-- 
2.55.0


