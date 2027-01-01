Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798776912;
	b=haxy391yTmVMB7pfprY3dePygcrFi6Jz4zDwFTElbV80ilJJpBpl4tqbi5jQlvjw9geB
	 IeIPMB33yLBrJVrwsk+ipoznGoQtmzmErFQUanZCXKL2mrFy0QqvwbygbwT5r9fJO8gxP
	 i3KM+XyZFVdFZTdpuX5kY74Pl1LKi0N4a7mPfUZhMYMAaBqLkYdExxj3txRjPEUSCXpCu
	 Qp1fzZ5OO1MBWsL5pAlhHwy2BFfEIGRZI0LodP07Bt6A3akAKGf7FpxXp0kAeHnFuHEX9
	 U59GBZ3CaNIm2IND9EDO88EFHMWoA90m5BtDqC39tOGOIaJwofHn6X8o1+d2beLSKpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798776912;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pYwSDxzuNL09P3g49xHjpvKSMDXGWhOx7U3FRewRwa4=;
	b=T8sW+pht0xk0JwhRkV0E/AVEyZZbX3fNhUdBRDse4LTinvOBmpSARogGGvVzIu4NRNTf
	 3ggbcZL0u3TNTee2TBUCN1LopFp3eDHSUKPt27SnLpmf3TWwZIwOJtd7GCOJH86OIWwH7
	 km/SSBY59ub0K+Th0tFlMDmV1RXrcO02a788w9YqXYjI+xZjiFrkoEiVenYrSgxsanVXM
	 xIb8z/KCi/mU3Sbm5sFcrMscu+YS/XZQnMuyZS56Gru0DwDALj82eMEODn/3jE3Wfxcgb
	 hjLCjQ1ujL/GR8yrRt3yf0AThoA/pC+X1ejGXWywHDc4G8aYHG0HAdBXW9u4LnSKNJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThP0CnsG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E9B3606A68B;
	Fri,  1 Jan 2027 04:15:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThP0CnsG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798776912;
	b=gHglU37JjR8a7eG5rbAeyimzZbVrz4Sl3niv8jgQBmS170/wAFTl8et9bAtdShnzyQbL
	 L6Ct+wXWdSQQblbjD4i05NE/vLRJqIRFTc/w4+024tMX7Ts9Yx4/7DW2rrUoG9m3reCt6
	 ivGTqSC/8xH86XoyoEpovXJtBc8GZjCpPvpV2eIe0U41uohvPVf3CPJWIfsIYWPESFAEt
	 3cIoCBkpqhB9OhLe3xPE3ELgqfpn5QUZK8qbvtXhjt82kO8xcLIywRGtTWuu3lIGcxzMx
	 zwU4y6kSvo8Eb4mSFLQDbB6xYrFqgDnh7yabIncMJrHE+mwrpjCjZo3UHa7n3nk5aHA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798776912;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pYwSDxzuNL09P3g49xHjpvKSMDXGWhOx7U3FRewRwa4=;
	b=UJ0xdGDO869HeOYLGsY/tbSNEYl0Xg+eVpTdBOzGT55kjqW0E461J0MVaexXuMfUWMUF
	 Mn9TCIQz3fSfcgOyVgLwAOC5r8mCkWSy4G41NQ4wnDIZiY3cguWJJPfnrnpX5Cs+BhK9+
	 E4ivzGiEE4OXEjGdJyVWAggJqvhergV4BbwuBOvN+SrSPkYYmlzfqRl64wfIBGt1COCrD
	 QEuZzULXnZrGY/7XtfiGTzaV86TXaLuRIcOZAw/owEo3BiIKew9dflGFt6roleGoJ4PgV
	 Mefe6RSN9HDbAchpV78lb/6U7lKn/KmCoOeshi1zGzrRDeer+YVPus9wYtF6nPEenBQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E47211F000C4;
	Fri,  1 Jan 2027 04:15:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798776912;
	bh=pYwSDxzuNL09P3g49xHjpvKSMDXGWhOx7U3FRewRwa4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ThP0CnsGrX+w440skh2DnkXyQWU+DHEqidvJlPfwsvBiXvifL7rlhaQZ+8zRRB6jc
	 HfugWCEv7MTjY7bvYQRkSwJ8zrEqHV4WjAuloZ/odzhYwYYGPGrPamF+4z60KIBPgv
	 kceFaunONYryS03TTExF5YoDSZDolwcDAkx3l7Lq5YDABWp3u+TW5UfPX3lhRmw60Z
	 1lSNj2KBXt1ICemCJ7Q3Gbq9Tnf1CC77Lc0GKNICltWgefxBFJZZ/GzR0SKu4YgkIM
	 UYG0H6/5zp9oJmzN4BRgcDMauq2TNkQc7xNLFVaJpy2jkSHYK3HBYGAhlKFQ8Rr3fK
	 EpXU/DNrtWlYw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7509B54F7D;
	Fri,  1 Jan 2027 04:15:11 +0000 (UTC)
From: Lewis Lakerink via B4 Relay <devnull+lewis.retsim.com@kernel.org>
Date: Fri, 01 Jan 2027 15:14:56 +1100
Subject: [PATCH 1/3] ASoC: codecs: rt5682s: Register the DAI clocks in the
 i2c probe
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
Message-Id: <20270101-upstream-rt5682s-card-rebind-v1-1-795f0f015a4a@retsim.com>
References: <20270101-upstream-rt5682s-card-rebind-v1-0-795f0f015a4a@retsim.com>
In-Reply-To: <20270101-upstream-rt5682s-card-rebind-v1-0-795f0f015a4a@retsim.com>
To: Oder Chiou <oder_chiou@realtek.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Derek Fang <derek.fang@realtek.com>, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Lewis Lakerink <lewis@retsim.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798776907; l=4654;
 i=lewis@retsim.com; s=default; h=from:subject:message-id;
 bh=x2CJsOav15kyAKF+eglsl1br9V9nwGoHj8BsesSDcww=;
 b=fDdBLgAV6h6v8R6MfliImBNp2MKjEPZzYtpFsKb+tipoDRomO1QLoAumJoeHkfz0a0uASoKh5
 aWJJkG0tZS3CrngOweJRiRgqH5X+H8ALlOwNvw1hC+CoD7T5Ij5RHyd
X-Developer-Key: i=lewis@retsim.com; a=ed25519;
 pk=CexlkDNYh7/WrDMRbcGAlwteGmxj/CqQNuMsW1iGNOs=
X-Endpoint-Received: by B4 Relay for lewis@retsim.com/default with
 auth_id=2048
X-Original-From: Lewis Lakerink <lewis@retsim.com>
Reply-To: lewis@retsim.com
Content-Transfer-Encoding: 7bit

From: Lewis Lakerink <lewis@retsim.com>

The DAI clocks are registered each time the component is probed, but
they're devm managed on the i2c device, so they stay registered when the
card goes away. The next time a card binds, registering them again
fails:

  rt5682s 3-001a: error -EEXIST: failed to register clk 'rt5682-dai-wclk' (...)
  mt8196-nau8825 mt8196-sound: ASoC: failed to instantiate card -17

The failed attempt uses the same clk_hw, so it also clears the pointers
to the clock that's still registered, and devm can't unregister that one
any more. If the codec module is then unloaded, reading clk_summary
crashes the kernel:

  Unable to handle kernel paging request at virtual address ffffc40469369d40
  pc : clk_recalc+0x28/0x144

Register them once in the i2c probe, like rt5682 does. That calls
recalc_rate() for both clocks before there's a component, so use the
regmap for bclk's register read and for the device in
rt5682s_clk_check()'s debug message. The clocks are registered before
the IRQ is requested, because nothing cancels the jack detection work if
the probe fails after that.

Fixes: bdd229ab26be ("ASoC: rt5682s: Add driver for ALC5682I-VS codec")
Cc: stable@vger.kernel.org # c580cd416b68: ASoC: codecs: rt5682s: Move mclk acquisition to the i2c probe
Cc: stable@vger.kernel.org
Signed-off-by: Lewis Lakerink <lewis@retsim.com>
---
 sound/soc/codecs/rt5682s.c | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/sound/soc/codecs/rt5682s.c b/sound/soc/codecs/rt5682s.c
index 136a0bffc7..bace0ad463 100644
--- a/sound/soc/codecs/rt5682s.c
+++ b/sound/soc/codecs/rt5682s.c
@@ -2517,7 +2517,7 @@ static int rt5682s_set_bias_level(struct snd_soc_component *component,
 static bool rt5682s_clk_check(struct rt5682s_priv *rt5682s)
 {
 	if (!rt5682s->master[RT5682S_AIF1]) {
-		dev_dbg(rt5682s->component->dev, "dai clk fmt not set correctly\n");
+		dev_dbg(regmap_get_device(rt5682s->regmap), "dai clk fmt not set correctly\n");
 		return false;
 	}
 	return true;
@@ -2681,10 +2681,11 @@ static unsigned long rt5682s_bclk_recalc_rate(struct clk_hw *hw,
 {
 	struct rt5682s_priv *rt5682s =
 		container_of(hw, struct rt5682s_priv, dai_clks_hw[RT5682S_DAI_BCLK_IDX]);
-	struct snd_soc_component *component = rt5682s->component;
 	unsigned int bclks_per_wclk;
 
-	bclks_per_wclk = snd_soc_component_read(component, RT5682S_TDM_TCON_CTRL_1);
+	/* This is called on registration, before there is a component */
+	if (regmap_read(rt5682s->regmap, RT5682S_TDM_TCON_CTRL_1, &bclks_per_wclk))
+		return 0;
 
 	switch (bclks_per_wclk & RT5682S_TDM_BCLK_MS1_MASK) {
 	case RT5682S_TDM_BCLK_MS1_256:
@@ -2778,10 +2779,8 @@ static const struct clk_ops rt5682s_dai_clk_ops[RT5682S_DAI_NUM_CLKS] = {
 	},
 };
 
-static int rt5682s_register_dai_clks(struct snd_soc_component *component)
+static int rt5682s_register_dai_clks(struct rt5682s_priv *rt5682s, struct device *dev)
 {
-	struct device *dev = component->dev;
-	struct rt5682s_priv *rt5682s = snd_soc_component_get_drvdata(component);
 	struct rt5682s_platform_data *pdata = &rt5682s->pdata;
 	struct clk_hw *dai_clk_hw;
 	int i, ret;
@@ -2841,13 +2840,12 @@ static int rt5682s_register_dai_clks(struct snd_soc_component *component)
 	return 0;
 }
 
-static int rt5682s_dai_probe_clks(struct snd_soc_component *component)
+static int rt5682s_dai_probe_clks(struct rt5682s_priv *rt5682s, struct device *dev)
 {
-	struct rt5682s_priv *rt5682s = snd_soc_component_get_drvdata(component);
 	int ret;
 
 	/* Register CCF DAI clock control */
-	ret = rt5682s_register_dai_clks(component);
+	ret = rt5682s_register_dai_clks(rt5682s, dev);
 	if (ret)
 		return ret;
 
@@ -2857,7 +2855,7 @@ static int rt5682s_dai_probe_clks(struct snd_soc_component *component)
 	return 0;
 }
 #else
-static inline int rt5682s_dai_probe_clks(struct snd_soc_component *component)
+static inline int rt5682s_dai_probe_clks(struct rt5682s_priv *rt5682s, struct device *dev)
 {
 	return 0;
 }
@@ -2869,7 +2867,7 @@ static int rt5682s_probe(struct snd_soc_component *component)
 
 	rt5682s->component = component;
 
-	return rt5682s_dai_probe_clks(component);
+	return 0;
 }
 
 static void rt5682s_remove(struct snd_soc_component *component)
@@ -3306,6 +3304,10 @@ static int rt5682s_i2c_probe(struct i2c_client *i2c)
 		break;
 	}
 
+	ret = rt5682s_dai_probe_clks(rt5682s, &i2c->dev);
+	if (ret)
+		return ret;
+
 	INIT_DELAYED_WORK(&rt5682s->jack_detect_work, rt5682s_jack_detect_handler);
 	INIT_DELAYED_WORK(&rt5682s->jd_check_work, rt5682s_jd_check_handler);
 

-- 
2.53.0.697.g625c4fb2daa


