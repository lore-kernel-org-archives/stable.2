Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271940;
	b=NePMFBS7nxxXmiv4RIDPQ4KEASR6VZbvOuNcC4YZ/PJUBq+ys4SYES3TXl4qpyVnkCM1
	 BOyRuOs4UG030QURMlknbRLHnkXgoTsQ/8nv2XiMXeRtvkXUlws4eQzNz56pG8MDLMEnX
	 jp0tfd3K4cgDm2eIKPEMaGPkhFESMqt5iG7qMrGFVICXRo7DyJWC69sDrRbCwLeJOln3A
	 PIKpvpBGQ8KfgXl8tQOVCDkKR0jEWNzv6AiHGgGsVdLFw40Gqbs7tty2wqOHi0YR4OBvs
	 HEd0mfNhjQ1PYBCj+Lu34neQSboSnYX6CgkXEPJtywTVSeYPUiFo2USyi4GiBv+XiOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=MgAMvtKA5cLxAha+nfGsdl47VcnC38ef/Hpl8wRtZNo=;
	b=W3VeulEyG2aYU/YXAbVxp8428xY8F8F7H6kTMJjPTgxN+LxdM88VwCpgvix3KocjnMLt
	 BpjI0qkcGHx1tfG1cX1ewNzzp9psDR7qLO909/+8z+DSI1EpM5oui9Wvx+hE4RwcEg0c4
	 W3Z3c5mC+3NdAMMFsp+AJpk5HppuvyQhQSyLLsKe1icXX2iZt8l0+EoyGlwt7muxaP1JV
	 GLHsqSA4g9aJM9h+BrNxhrD8lbqPYMjIZGuK1W4fpfdUBp4yRHjsL5ubmzVgrhpIrGsNX
	 lXwuEfYJmovKP/rPRUpJ3Q2JVkrGRjCe2feztrVzcyavo1jt4DOyugt8XTehjY9yOLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HqoAlnc6;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 553B8606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 18:12:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 553B8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HqoAlnc6
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-383ec96a7deso6694015eec.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:12:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797271939; x=1797876739; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MgAMvtKA5cLxAha+nfGsdl47VcnC38ef/Hpl8wRtZNo=;
        b=HqoAlnc6yy4uOh2q4D3j3PpB9qxVwBGYhzgC7McD1Vf0yKDeMB3+Hrra1NLmIRcGqN
         SDtwCHpGlrOg7NmVcoDKpvfbQTc07pSQyyuJCHgKpgexfqHJ4efRYNrzgB3b+UTq1Zbi
         hYPzLMHpC5e8dlKo2FAwjC6dpfbv4xDYUMiAJ0tgDFmFLaSBtUGSU90QCEIvgCPFVbf0
         4ZZBTUqjBzHFVHv6V/4cA+f6ET9AI/dXx64da1ws2c75MbEBJDCLb3ZkbS/JvmeVHEDc
         0wwg4EyPpMgPa97W4r5aD8t+d/+iT1XvPauqknU5gPBR0l4sgz+4F7j+rBn9Hw6hpwD9
         VcBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797271939; x=1797876739;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MgAMvtKA5cLxAha+nfGsdl47VcnC38ef/Hpl8wRtZNo=;
        b=sxn3f4m4MxuOW09Oi3pwJiCoVDCF861S7NKPukkUrzcvKE2onhQnnq+ca6s9leZwCg
         pzeCXo0qLzOw8BE0dbp5ms+Jc/vCp7eEL3fWFWgSAxXBKs7BwfqCWraM4iuspg7/ZDKY
         8qIA30g0D1qzot7NBo8pF3wUuD47y3u5Js/f2E5QFITXv5daBQ82ytlVKG+13TYXe7sp
         DRbiULWhEv+zw/p666TcwyYlVrexxK9ZWIIWpkg2QONG55wA5PBWVySP3W0+uGWIXBLF
         eFV+RFBsE000nFvSXz/iGiSYvbvIBFVZ+jcjYrFR3fC1TNYbOCR22jTEXbE54iDqk5Pl
         h4yg==
X-Forwarded-Encrypted: i=1; AL+hErFdisTT9Bf0q9RuFMx2zHQrYMkKC8O4llafPRoI7nJ5QQpGDsrUJJ2FwEFaRw43WiRRaRDDn8c=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zo5EwvKLU916fjx1w0heEsLlN3A5zqxc4av9kAp3OOqUJu29z
	oV75jOv8hpSsWsKJuw5yeoHccs5nHc0B5Gh/rrFzhSOIzKNck6Mhki9l6Jwkou4aYooPZ1Jfm2V
	/Uxgfu1y5qw==
X-Received: from dyu28.prod.google.com ([2002:a05:693c:811c:b0:387:55a8:cf49])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:2152:b0:381:a3bb:f945
 with SMTP id 5a478bee46e88-389f63830aamr10851738eec.22.1797271939011; Mon, 14
 Dec 2026 10:12:19 -0800 (PST)
Date: Mon, 14 Dec 2026 10:12:11 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214181211.524793-1-irogers@google.com>
Subject: [PATCH] ASoC: tlv320aic32x4: Avoid storing stack pointers in static
 clock descriptor table
From: Ian Rogers <irogers@google.com>
To: Shenghao Ding <shenghao-ding@ti.com>, Kevin Lu <kevin-lu@ti.com>, Baojun Xu <baojun.xu@ti.com>, 
	Sen Wang <sen@ti.com>, Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Annaliese McDermond <nh6z@nh6z.net>, llvm@lists.linux.dev, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

aic32x4_register_clocks() writes the addresses of automatic-duration
compound literals into the static global `aic32x4_clkdesc_array[0]` and
`aic32x4_clkdesc_array[1]` entries. Once aic32x4_register_clocks()
returns, those static global fields retain dangling pointers to its
stack frame, and concurrent probes of multiple TLV320AIC32x4 codecs
would also race modifying the shared global array.

Make `aic32x4_clkdesc_array` const and pass a local copy of each
descriptor with local `pll_parents` and `clkin_parents` arrays into
aic32x4_register_clk(). The CCF core copies `init.parent_names`
synchronously during devm_clk_register(), so the stack arrays do not
escape.

Fixes: 514b044cba66 ("ASoC: tlv320aic32x4: Model PLL in CCF")
Fixes: fd2df3aeafa4 ("ASoC: tlv320aic32x4: Model CODEC_CLKIN in CCF")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
Found by GCC 15.2 (-Wdangling-pointer=2) and Clang
(-Wlifetime-safety-dangling-global) on an x86_64 allyesconfig build;
Gemini helped audit the warning and draft the patch.

Verified in QEMU (x86_64 + KASAN/UBSAN) via a temporary KUnit test
calling aic32x4_register_clocks() with a mock MMIO regmap: before the
patch, aic32x4_clkdesc_array[0..1].parent_names pointed into the dead
stack frame (object_is_on_stack() == true) and was overwritten by
subsequent stack frames; after the patch, the static const table remains
intact with zero KASAN/UBSAN errors.

 sound/soc/codecs/tlv320aic32x4-clk.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/sound/soc/codecs/tlv320aic32x4-clk.c b/sound/soc/codecs/tlv320aic32x4-clk.c
index 9ab794de823f..6d82c00cd819 100644
--- a/sound/soc/codecs/tlv320aic32x4-clk.c
+++ b/sound/soc/codecs/tlv320aic32x4-clk.c
@@ -399,7 +399,7 @@ static const struct clk_ops aic32x4_bdiv_ops = {
 	.recalc_rate = clk_aic32x4_div_recalc_rate,
 };
 
-static struct aic32x4_clkdesc aic32x4_clkdesc_array[] = {
+static const struct aic32x4_clkdesc aic32x4_clkdesc_array[] = {
 	{
 		.name = "pll",
 		.parent_names =
@@ -455,7 +455,7 @@ static struct aic32x4_clkdesc aic32x4_clkdesc_array[] = {
 };
 
 static struct clk *aic32x4_register_clk(struct device *dev,
-					struct aic32x4_clkdesc *desc)
+					const struct aic32x4_clkdesc *desc)
 {
 	struct clk_aic32x4 *priv;
 	struct clk_init_data init = {};
@@ -482,6 +482,10 @@ static struct clk *aic32x4_register_clk(struct device *dev,
 
 int aic32x4_register_clocks(struct device *dev, const char *mclk_name)
 {
+	const char * const pll_parents[] = { mclk_name, "bclk", "gpio", "din" };
+	const char * const clkin_parents[] = {
+		mclk_name, "bclk", "gpio", "pll"
+	};
 	int i;
 
 	/*
@@ -490,13 +494,16 @@ int aic32x4_register_clocks(struct device *dev, const char *mclk_name)
 	 * by DT nodes so that the connections can be set up in configuration
 	 * rather than code.
 	 */
-	aic32x4_clkdesc_array[0].parent_names =
-			(const char* []) { mclk_name, "bclk", "gpio", "din" };
-	aic32x4_clkdesc_array[1].parent_names =
-			(const char *[]) { mclk_name, "bclk", "gpio", "pll" };
+	for (i = 0; i < ARRAY_SIZE(aic32x4_clkdesc_array); ++i) {
+		struct aic32x4_clkdesc desc = aic32x4_clkdesc_array[i];
 
-	for (i = 0; i < ARRAY_SIZE(aic32x4_clkdesc_array); ++i)
-		aic32x4_register_clk(dev, &aic32x4_clkdesc_array[i]);
+		if (i == 0)
+			desc.parent_names = pll_parents;
+		else if (i == 1)
+			desc.parent_names = clkin_parents;
+
+		aic32x4_register_clk(dev, &desc);
+	}
 
 	return 0;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

