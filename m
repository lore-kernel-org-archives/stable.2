Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525337;
	b=zzz5DYOCa1ReRabhAaCZ1H59RvlpgnSfLBdoEUTAeVRx81Xo6hmwFO2Eg8wHo8Baz22c
	 qErqsPBvAciw9ynYXBa4SFnckTjrqLEKcRtdNiCxT02UFH25ArIFkO7j2wbFAjca3vMHM
	 vFTEMYl4HmL9c4gvIxONOQU9d+/Vyp5pHctOHEyz8i2iXxbxsba7QDKXugng2yzfS5aYx
	 Bpa8iQUPKhJ5osbj5ARzq//By0C1jA4lG5Ram9X9XYAAnSFV37gK9fjI6TtOMQeUJjn/M
	 XIGEiLNdxjUHh2BLtLvmKhnF3NCeUp2Cvl9odwqcwNmE09w4Dp5vjJj9BUjZ5+aYepg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AzRKsZicAVzVKHgry07Mr2HY0JzKVTiA3sjG4CENq10=;
	b=xErKQy8mCdWk034Hqqh0BgyguLnA2f+SnC0ToHZcPcwvcg5s2IdHBL5N5BORmsFpkNLG
	 KPX9xSawKsVwxH6DDPpXtRS5+a7k7FXEtmTtn57b6tx054Rhv4SYExafuPkrK7hKfrW2H
	 eyB4ynl8H3zPDrPC4n0RmXRjA4Dnn5RoQYWRYWXOYxyWKBlzqIEr6l+aMz+lSYDQWIRK0
	 EHuvkCZTf0OQzGGmoQPzfBWFioDAGGZlP+H2QSJ6d/k+26D1s08B881/cy5Q8VGQomRMK
	 4u9vyqYHk7XvgH/q5b0VwC3qiYUintOC7Pm+Kec3z7j/6LhMJmDLuUwPFcI3lyPzXVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6qKGA2D;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F03A606A32F
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 02:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F03A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6qKGA2D
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cde827b7b95so955564a12.0
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 18:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796525336; x=1797130136; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AzRKsZicAVzVKHgry07Mr2HY0JzKVTiA3sjG4CENq10=;
        b=K6qKGA2DMfQWbg7dLr0oSyTURVHh3ELhfNYueKGOmA7GD3B/7FSocFFISap380amcO
         DIXfb834MTG5RdTkSmynjnGnX6Uyf9/WaCjXQ6MWckkSctWuxqFm8J/QUmoBR3BakvpC
         bUDSQYvz+9TGAFj4qIIfwGuHl2vE4IW8X+C//gGTZGQZ0lykuJV93PdQx2S3UVIuPqe4
         Juuhcfy0eCz+26rJjYpJpIMMwKbp8ZbDDxFYf6AeeVHIg2Smn6AsfOhNrJY/ggnoPRcF
         SEBceHvlE+4LWA/PqsHP8JT3lIAzZPmcs8DtbS4iKJoEfbwCEAKrmqj1doq5LnsjWdLT
         0BCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525336; x=1797130136;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AzRKsZicAVzVKHgry07Mr2HY0JzKVTiA3sjG4CENq10=;
        b=BsXMjhdWYPcfQrXqY0BppjGZAPknrRGbAaCqJhyooDQhQFAtXrM3plgn0wz5RgPEis
         q00cs4EPQ2toWQ6gBTznZYr2TzEWBhrglp7LmqnaA9eUyKvG+vm3JnF+RbRzdlHPkpXN
         N/l7Dms5J5vOz86aQcnZv2QOAIi82IUVeXb4cI6KG15/MNY98oLmE7X95Q3ORZQrOE4c
         WPQn+u0QH3sVSO0Ry8OfbsQJgySv4uehQHVk2fY/OfZdNjpwDgdVmAXk3LxWkLogNacK
         KAyOUq4OZRrWrxts3ylXXMGwll0zeOxTELP8rDAa/mONtHfXlLfjhelNGB/m9k6iwQ6m
         k99A==
X-Forwarded-Encrypted: i=1; AL+hErG5Q2Co+IQzXC+5IEzUxAF9h6wFdN9dQ2QWgPkekkHwhBd3aFvUvQCmyFZ6kd6jAFT6AEcCl+A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mhsFWrZQLuJ7Ctoqrhi1SSO4RoHVFwEvY3ZHtjT8xdLPG/X4U
	YC+D3RCnlUoHLO6jcVA/nYchXTvpdO4SB5vbtzTV4MBB51zYuSLWhCbM
X-Gm-Gg: AZFdTZeLWim9K2sWQfRRo4ee/iOwWmLs+WKfR2knkW1N+ZdsqyEFkIaAh0nt7sBk/cp
	Ty1A4o0DHNGEoHuEUigedNs+bE78UrOUi7bnhYC58Xt52/tITn7LjVvRayAryiAzdw4fj+ZFitJ
	JCsFDnAdDY8QjOnkBwTl7SNjgARrXGO9pumXE8QobAVuaSG0ZHSegyIEN1m5PfFM/XyO/KsIb0b
	sQIQiKD8ZjN8/A2hx4F0dnK5kQaVFqx5joJPlVW5HUdZVEuxfwXqBEnWcA4YlM7IsIYZP3cXUSR
	LUKy2O6WtOG+wr2M9bfhPGUZckbbIoNuxALChfa2GA6Z3mMIZzJpnzI2rGbOVGkGO9YJ8OC9MhY
	W1pi/KAnx876ybRuZswb75AMBMKPOczB4q2NhUdMK5nERWFD9nNABda1VaMygFg8gOgBrfD2/OD
	rgJ0agFQH6V5KNABMbQ+WraXiPEZQMe0wuBNw8BxCj9l3gSZ/hYaCYNpY5SKc0KX4HOQdP4BIi9
	fLpPivLqfD2wpGQzRPfDELHeGuTXdr83zXrmCQmFZWA7RYWQc/y8F9i/uZz+0k3WlueigBgxlaI
	NFm4cvOQfOaHdrm+n7WyLNG8Yv3KXbEFzog8andeay7orEKLm3eEwKwJSBjVD0d2TkA/oAaAj3C
	ROg==
X-Received: by 2002:a05:6a21:7018:b0:3de:b95:d50f with SMTP id adf61e73a8af0-41561939178mr6171889637.24.1796525336522;
        Sat, 05 Dec 2026 18:48:56 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce14ac081c7sm37523a12.29.2026.12.05.18.48.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 18:48:55 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	rafael@kernel.org,
	Mark Brown <broonie@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	dri-devel@lists.freedesktop.org,
	driver-core@lists.linux.dev,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 2/2] ASoC: codecs: wcd938x: deselect mux on probe failures
Date: Sun,  6 Dec 2026 10:48:33 +0800
Message-ID: <20261206024833.37825-3-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261206024833.37825-1-zhiqizhangg@gmail.com>
References: <20261206024833.37825-1-zhiqizhangg@gmail.com>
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

wcd938x_populate_dt_data() selects the optional us/euro mux and records
mux_setup_done. If a later probe step fails, wcd938x_probe() returns
without deselecting the mux.

Route probe failures through a common mux cleanup helper once the private
data is available. Use the same helper for jack reconfiguration and driver
remove so mux_setup_done stays consistent in all deselect paths.

Fixes: eec611d26f84 ("ASoC: codecs: wcd938x: add mux control support for hp audio mux")
Cc: stable@vger.kernel.org
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
 sound/soc/codecs/wcd938x.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/sound/soc/codecs/wcd938x.c b/sound/soc/codecs/wcd938x.c
index 1c4833584b..0ceec20d26 100644
--- a/sound/soc/codecs/wcd938x.c
+++ b/sound/soc/codecs/wcd938x.c
@@ -3167,6 +3167,14 @@ static const struct snd_soc_component_driver soc_codec_dev_wcd938x = {
 	.endianness = 1,
 };
 
+static void wcd938x_mux_deselect(struct wcd938x_priv *wcd938x)
+{
+	if (wcd938x->us_euro_mux && wcd938x->mux_setup_done) {
+		mux_control_deselect(wcd938x->us_euro_mux);
+		wcd938x->mux_setup_done = false;
+	}
+}
+
 static bool wcd938x_swap_gnd_mic(struct snd_soc_component *component)
 {
 	struct wcd938x_priv *wcd938x = snd_soc_component_get_drvdata(component);
@@ -3174,8 +3182,7 @@ static bool wcd938x_swap_gnd_mic(struct snd_soc_component *component)
 	int ret;
 
 	if (wcd938x->us_euro_mux) {
-		if (wcd938x->mux_setup_done)
-			mux_control_deselect(wcd938x->us_euro_mux);
+		wcd938x_mux_deselect(wcd938x);
 
 		ret = mux_control_try_select(wcd938x->us_euro_mux, !wcd938x->mux_state);
 		if (ret) {
@@ -3487,17 +3494,17 @@ static int wcd938x_probe(struct platform_device *pdev)
 
 	ret = wcd938x_populate_dt_data(wcd938x, dev);
 	if (ret)
-		return ret;
+		goto err_mux_deselect;
 
 	ret = wcd938x_add_slave_components(wcd938x, dev, &match);
 	if (ret)
-		return ret;
+		goto err_mux_deselect;
 
 	wcd938x_reset(wcd938x);
 
 	ret = component_master_add_with_match(dev, &wcd938x_comp_ops, match);
 	if (ret)
-		return ret;
+		goto err_mux_deselect;
 
 	pm_runtime_set_autosuspend_delay(dev, 1000);
 	pm_runtime_use_autosuspend(dev);
@@ -3507,6 +3514,10 @@ static int wcd938x_probe(struct platform_device *pdev)
 	pm_runtime_idle(dev);
 
 	return 0;
+
+err_mux_deselect:
+	wcd938x_mux_deselect(wcd938x);
+	return ret;
 }
 
 static void wcd938x_remove(struct platform_device *pdev)
@@ -3520,8 +3531,7 @@ static void wcd938x_remove(struct platform_device *pdev)
 	pm_runtime_set_suspended(dev);
 	pm_runtime_dont_use_autosuspend(dev);
 
-	if (wcd938x->us_euro_mux && wcd938x->mux_setup_done)
-		mux_control_deselect(wcd938x->us_euro_mux);
+	wcd938x_mux_deselect(wcd938x);
 }
 
 #if defined(CONFIG_OF)
-- 
2.54.0 (Apple Git-157)

