Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798610298;
	b=lfbTqDOYMd5ybTglxZ3PjbTXkQL4/VtCTPBLvxkwDDGMGfGuB2Kf0fVL6UMLcCiXt1zM
	 Z5ByklzSLKV90963wxalWTFQdUoGIps8/yR1HMhKNiVFYtnS3HsKvzO0wU8XQjefEB/Rb
	 58jicPu7vsDl3+eTwYJ7KSpyxDXdtPa6x5rsjGieb0KcOiHzxQTX12lgPTKbsqQV7tO6P
	 dHHHK0Xz9x1gBFdrJigwIlVHYni4+mRyGcuYe8cXeXyrdRpO4EvRx8MDgL7wol5siSw9z
	 o0IQ4Gxijy5RA0PHMsPSDUUReJnJEqj3f4OTq7gZs781mVhG1P3yEGRl3j6xBT+O8cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798610298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A3pypV3etwYIRHf//R1X3aQL7iXttILGNVIfoHL4vd4=;
	b=i1K9e2G+En3uCjfkOau70LxNpNGHwM/ZsvxoDpmYvbjA2outqozVuKJhWbImwCPfgSQx
	 ntwVdyRCaRFxIbwOHUSAuEQcOivxBm2+7MDuehGIOIb2zRWVuFQH27Tay+fx7sUjqzrPh
	 x4SCbuysoyB9PZKplve2bRjM92G02AkhuV9eL+7KX7d8iMOOS4ZyMah7VfpyjY5tZIshe
	 quN0YqTlUFStMtn0dkhZirNe/+KEYf6tx1gK0FgoxlOZDSRq4upvYV4Dyh7wZ00q7lavB
	 UQZMdtP6dObgvBaLT2KKTXZepdXxyU56S2JJRe1Qcvvj23sqcOBpn9x9dihZHM2HEDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vzJmcI51;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F17606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 05:58:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69F17606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vzJmcI51
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a3a7cb097so12951080eec.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 21:58:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798610296; x=1799215096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A3pypV3etwYIRHf//R1X3aQL7iXttILGNVIfoHL4vd4=;
        b=vzJmcI51f240CQSFtf1rquc8amDO5Qp8H1VfwPeXBXGHa+YI+xlQKuGV+85d2HL/z2
         putQ/sCVkd+ICcY2dQlM7O4gsd+dbtKWHP3EuOJjvXBI89N3BGL20AtpVFLpDM2YgVGX
         pANXE7CJ4DCJmTi1RT19i0M8gzz4C+s+W5WcGhJ1uw9xcCRQ1QODPas9xBkCKoxk1vd9
         ByUvpkWLsuzJ5QLZxYlQ8celqalgHbDRuhblV3Uo1qrAkS235TqrwM2vJi6KdOIFO+QV
         rNYYDe3TGEVtdnGXeaWEvXraSTkvGzLZoB+fvSDdUud0g0Q78a0+y51rDy8SPcg8hVRs
         q7cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798610296; x=1799215096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A3pypV3etwYIRHf//R1X3aQL7iXttILGNVIfoHL4vd4=;
        b=CzXVXUOZmypz2uWuWlMYtOkJoP1GL4SwCECrzsAda0aTwREjTCC5BsPfLlwvCOhjcL
         foil9YoDNdzaYffwSe27lmK50ZpIj3CSWf9LnU5d6JxyBq2m35qwzliwmp0oiuzvkkNj
         ViVsb30sAcE5wU467oxd5vN566cTd25SwS2wUlV6bhZRBANmIJSR6Jf+5fznOEqKqNq7
         vMTV55pJL0KOOno0I5NJlXbmMK+pzPEoI1DXEyio4rg6sEja02nt30GMvmFtS3+wYifP
         yaNVBpw/ggb8ByTwADIWduWRKfS0MlVVBqzT/8jxG1247Dqe6IdF9xf8xURxmHo1iwAy
         blXg==
X-Forwarded-Encrypted: i=1; AL+hErG+PjFYtAyMbQE2kXsAnHauEgv5gksxjnRA7ReOZ/Yay3+aKoSfqhIO9TFPrntsDz37quWNSHQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGU01Iyi0sS8BAmL6oq0XwkNr/edFvTfr3av8YHcj2r23Zutb5Z
	V3/351WOi5/mpOWUUUDFwUQ/LPjNce8PSW6Xp4UMh9yXDcp3XE4jRALz
X-Gm-Gg: AZFdTZdzSReqkIRwGFK7xaBdWLyUs/rUoLqKtjMtBJkXIwWlg/O713CmZ4pfJsSxtRQ
	qlDGjQW47cSAyjwseqH0UY1+VBkWItxupE84fjnhXzKVbS3rnBhcX78ib48ZJuTQD/5v5y0Soyy
	70DFjNEXkFx7wVjTjPZ6FTHcpeokw5jsWB/EP4RpQSOMLAm9WePmhBedTtsNwYbCSN/e2nZffe3
	q7Ra/xjYcRHj7PGXKv6VENskRD4VeZz/T0Tpgj+eRsbl8bYo/SRC+vsnMnEJwJw9dCAIbS9SIiW
	ZRmhpNNFK+0fPPBpIpcZL+30anxBcVyDEhCYaMB+ovRKBcJcQfgPMqE5a9vbqCIsTWqtdsRrQQt
	FUgg1550Jr9CkJeh/GxwLpzbLEXHgaymnQ3hJ9qtbwQixe/wOYdOdCswQ/Iu82bxso9kHrXMYAO
	DTyengNvxpp3PJGNDZG+hDUTqWaJ275pbO0FfgFM9DF+JAeYLfCL0YSzwGLKwe5TMnbtvp0c2t/
	H7GsSzNDZnbvNcD/ENTd69ycZP7NOADzDQwAKi42m1aISzNEJUpjjifRkKHRYNmZfrg3owbaP+L
	ZQYAUlNxTbJsOaVg4mKZDjfY3pyqJ1D1kYcUJzzG1YvuDAzQAD7ahZN25LdRoVP+yaLmJFVg77T
	DcFRU96MHYHNAeFdZLG96VW7P4p230Oa8uhA=
X-Received: by 2002:a05:7300:4349:b0:38a:ae80:a496 with SMTP id 5a478bee46e88-38b278aff55mr34775628eec.12.1798610296385;
        Tue, 29 Dec 2026 21:58:16 -0800 (PST)
Received: from Gris-Laptop.cdoffice.cucloud.cn ([112.193.201.195])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm106907158c88.8.2026.12.29.21.58.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:58:16 -0800 (PST)
From: Gris Ge <cnfourt@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Gris Ge <cnfourt@gmail.com>,
	Oder Chiou <oder_chiou@realtek.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/5] ASoC: soc-card: clear component jacks before card cleanup
Date: Wed, 30 Dec 2026 13:57:54 +0800
Message-ID: <20261230055803.9701-2-cnfourt@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230055803.9701-1-cnfourt@gmail.com>
References: <20261230055803.9701-1-cnfourt@gmail.com>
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

Codecs can outlive the machine card and keep a pointer to a card-owned
snd_soc_jack. Card cleanup calls snd_card_disconnect_sync() before
component driver .remove() callbacks run, so delayed codec jack work can
still call snd_soc_jack_report() through an unregistered input device or
DAPM state freed while other components are removed.

Track jacks registered through snd_soc_component_set_jack() and detach
only components whose driver opts in with jack_cleanup_on_unbind and has
a jack attached. This avoids calling set_jack(NULL) on drivers that do
not implement idempotent NULL handling.

Detach jacks while card->instantiated is still set so DAPM changes
requested by codec set_jack(NULL) handlers are synced, and before card
cleanup disconnects the card-owned jacks and DAPM state.

Cc: stable@vger.kernel.org
Signed-off-by: Gris Ge <cnfourt@gmail.com>
---
 include/sound/soc-component.h |  6 ++++++
 sound/soc/soc-card.c          | 15 +++++++++++++++
 sound/soc/soc-component.c     |  5 ++++-
 3 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/include/sound/soc-component.h b/include/sound/soc-component.h
index a662ff446ab1..8e3c8bc4272c 100644
--- a/include/sound/soc-component.h
+++ b/include/sound/soc-component.h
@@ -195,6 +195,11 @@ struct snd_soc_component_driver {
 	 */
 	unsigned int endianness:1;
 	unsigned int legacy_dai_naming:1;
+	/*
+	 * Driver handles set_jack(component, NULL, NULL) safely/idempotently
+	 * and wants attached jacks detached before card cleanup.
+	 */
+	unsigned int jack_cleanup_on_unbind:1;
 
 	/* use DAI link PCM ID as PCM device number */
 	unsigned int use_dai_pcm_id:1;
@@ -231,6 +236,7 @@ struct snd_soc_component {
 	const struct snd_soc_component_driver *driver;
 
 	struct regmap *regmap;
+	struct snd_soc_jack *jack;
 
 	struct mutex io_mutex;
 
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 5cb6d11ce60c..84ff12e3e90f 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -923,7 +923,22 @@ static void snd_soc_remove_device_links(struct snd_soc_card *card)
 
 void snd_soc_card_unbind(struct snd_soc_card *card, bool reuse)
 {
+	struct snd_soc_component *component;
+
 	if (snd_soc_card_is_instantiated(card)) {
+		/*
+		 * Disable component jack detection while the card-owned jacks,
+		 * their input devices and the DAPM widgets are still alive.
+		 * Codec jack work must not report through those resources once
+		 * card cleanup starts disconnecting them. Only detach drivers
+		 * that opted in and actually have a jack attached.
+		 */
+		for_each_card_components(card, component)
+			if (component->driver->set_jack &&
+			    component->driver->jack_cleanup_on_unbind &&
+			    READ_ONCE(component->jack))
+				snd_soc_component_set_jack(component, NULL, NULL);
+
 		card->instantiated = false;
 
 		snd_soc_remove_device_links(card);
diff --git a/sound/soc/soc-component.c b/sound/soc/soc-component.c
index 09a62078a561..ce5705f56000 100644
--- a/sound/soc/soc-component.c
+++ b/sound/soc/soc-component.c
@@ -350,8 +350,11 @@ int snd_soc_component_set_jack(struct snd_soc_component *component,
 {
 	int ret = -ENOTSUPP;
 
-	if (component->driver->set_jack)
+	if (component->driver->set_jack) {
 		ret = component->driver->set_jack(component, jack, data);
+		if (!ret)
+			WRITE_ONCE(component->jack, jack);
+	}
 
 	return soc_component_ret(component, ret);
 }
-- 
2.98.0

