Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640133;
	b=WSv0zxPFNdn24P7FyD7+gjZ8XVrumA6DlYlZOywRecJE4FiUnlG8ZN2kQXkqmFOtFgnN
	 ykXyTwpCF3MTajc0jzx6ObF8E2rpodQe2BXjmzQzmtETtjMC9buIpnRNPQJEv/1Yitykm
	 ihW0rcIHEfqOKieU2MS6w2hZaSiw8b6Q3S3IjcuE6Oo9ItBeXIuZO2qnPDQFcTtDlp5lQ
	 ks0dqHhYazKCXuaPJWfQsoX55AidRXVfpJP9A7FrV3laR7KLZv1JT5GVAJbvmTZHiNMdw
	 MAc+frQeki72SMgv9601RCfTbM17h419JZf8aZE1YKTgDvz4saFTCigLMD37jEd/jAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NsI2U+/unfNUJQwKM90WzI7B9v/MiRclQop5a4e9uCs=;
	b=Epy1v0XbeIwAUC91HPtW5uquBVcMVV5y4wUE4mLqqIGGSKNVsIeZOE7yjWr4Wo6bXWsB
	 RTij4zUSmgKI5lOBQZ7U/3oD9bGbXs5UjvsngUhM3bfILhp3/rz0VzQSq3C5UYueTB5UH
	 kOCHnw4/UNn3JfH/Mkzw9uOdpQZHgIJMZuKDbFSetJ56OjpSaUTICrRSsfclVQmpilyxH
	 ov5Aw6wgzFLgzlQ7++g9NtwF+Gu7rJEm66Qa+UjhpOxaAA0im77d/EH7QqiHsAbArnm+c
	 46undKphbDAcYhnGIYBHLfXDmgov6HI1p1PoivPFSn6ISRVQdaAPRsIZbAySM13ZQig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AsUxGp3Y;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4280606A683
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 14:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4280606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AsUxGp3Y
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so4341845f8f.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 06:15:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798640131; x=1799244931; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NsI2U+/unfNUJQwKM90WzI7B9v/MiRclQop5a4e9uCs=;
        b=AsUxGp3YGCs3xM6M7yg+YiW+V63dHWjXl/ILX04MesTEc13TrcXJvMkD5y7kICE56a
         P4t33UddfKlb178BVjii6pJKMP2JXhsta6dkNqLUwYZPvdrZjJ8adTJwcmu6ah20WXJz
         v5aMG+oc40llLcNXVdDZKlsMPjvyiHWSv8zJBZ7YZSiY2unx64RcN6dHY2fz9aUNCgfe
         jMcpBDEhZ3XAjXeaN2jwMlhWI2G5gPVoKaKVBDr4wbP1U1jB/YCx5LdXL/IC0Vwl08qA
         kmPR2gL3gZc177t/hYLUiWRDMshAdt6PiZTZcPprwF1U9ZyiRhtiFSgRMtUNe/n5pBjF
         ExJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798640131; x=1799244931;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NsI2U+/unfNUJQwKM90WzI7B9v/MiRclQop5a4e9uCs=;
        b=GcRWZECVGP9y6l7NSKkxSJ5J72wli4BVgt2o8Tr/ljgXxIsaro7nQTwA/C1v/54YfV
         oCER6/BQJVzZ0Lem3Mi5LIaRSF4CV0l6lx/T3Hjpl0+YiNK/MJTOOGmK352Pj6SzLWnM
         9bt8jnynFurJAUH2KRNN5K8jurEx7/M62KNwdqpYp5Ruuw8KoPHfwEU3wckz3BFMenty
         rvENHyjOcn9ealSZcDpwgJ4QV+mYhaHVKpE4oi1LadzpnlMlSw3ArXlHS8zi5W2gSCsv
         pL0unXg/5aCYDyKS74WetC9nj8Bc1BVN0QJWtBRLClznnw/kNSFT8eX63LlJ8UzwTZGf
         6C6g==
X-Forwarded-Encrypted: i=1; AL+hErHXMiIRPwm3zw1ogE5Ueaq6MP2Kw8vwuY3/jujYlVUOo7TBYLrs5GiTSB/QKXw0kPd1lKuQ1w0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGthw9BIosK4UtGzhvNr1DIHE32PJcBEcdV8H0XtEs7DJsmhW/T
	vCeeMzgVjwVMq+aU20HwEQJmzKYL7h8TZR7i4Jy6ljp02lXywVOQ/efF
X-Gm-Gg: AZFdTZcNL7pAHlh6bAdF/XI4huyjm9N182hkJs1+Wm1tAK5BuQHP70XrcdPobu9yAsJ
	SiO+q/uDxs4CB6k4FQlbb+00jDi6uEDm+O7pi8aGDjFDi1lw+eNn/YaY8XUp5gV+x085ZjoaURc
	gDAHWgDqFms15/tnkilc6FZkBl0aT6LKnMS3ZA+svZpS3UJws9zHv6/K44PMppexx6R0xnBSl8m
	xsVVSyaYxTKgaP5KIS45JLB7MTP7gYbrIIvXtKrne35ea2zWcXtYJ5H3WR4Z8P8v7+JzN5zz110
	UGH5b9Fz0FI68ze9mBLYLZerxxkxLVMvYHf/NBh3e/9ocMYMbrOPbcF6xWJ/+oFV6h24EJwZLJ7
	4Y3c1EtlPobreXMap8vVeeN9rJht0VIJSVkDcTGZPT67hbfrzXAM7mdnIESv4XroGNUw6m6Ayii
	OVTtqamMgM4Xouj5PsBKEqi5lh/yehyCwGe4Hs7WEfcnhbIUPfgZNcU127caAL4W+Fvxrjpsayy
	8w+xtoWb1aaQWXOTwasCO4B141uOXFojX2N/Z/WwjQIUAgLdHhYBvH5Hjowcg8/2RV/0bIbVc7E
	gGNsRy4Yi6w9oEeNY6EJH9NfrRrSRhAjdu1EQuJp6LbPrpyq6RWv5Wq7BSraBd54PxPxApjyy4a
	AwmLVd0N6iGvGlOS1/ULyLmrmCZKP
X-Received: by 2002:adf:e942:0:b0:4b7:80c1:11bd with SMTP id ffacd0b85a97d-4effbcc9472mr34179530f8f.35.1798640130985;
        Wed, 30 Dec 2026 06:15:30 -0800 (PST)
Received: from laptop (82-67-47-146.subs.proxad.net. [82.67.47.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm71724125f8f.9.2026.12.30.06.15.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:15:30 -0800 (PST)
From: Dorian Cruveiller <doriancruveiller@gmail.com>
To: tiwai@suse.com
Cc: perex@perex.cz,
	linux-sound@vger.kernel.org,
	kapoorarnav43@gmail.com,
	kailang@realtek.com,
	rf@opensource.cirrus.com,
	david.rhodes@cirrus.com,
	sbinding@opensource.cirrus.com,
	patches@opensource.cirrus.com,
	Dorian Cruveiller <doriancruveiller@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: hda/realtek: Fix speakers on Legion Slim 7 16APH8 with PCI SSID 17aa:3876
Date: Wed, 30 Dec 2026 15:14:33 +0100
Message-ID: <20261230141433.30505-1-doriancruveiller@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The Legion Slim 7 16APH8 (82Y4) has PCI SSID 17aa:3876 and an ALC287
with codec SSID 17aa:38b7. It used to get ALC287_FIXUP_CS35L41_I2C_2
through the codec SSID fallback, which matched the SND_PCI_QUIRK entry
for 17aa:38b7 added by commit 99af5b11c57d ("ALSA: hda/realtek: enable
SND_PCI_QUIRK for Lenovo Legion Slim 7 Gen 8 (2023) serie").

Commit a7c800982bd0 ("ALSA: hda/realtek: Don't apply the Legion Slim 7
quirk to Lenovo V14 G2 ITL") added an HDA_CODEC_QUIRK entry for codec
SSID 17aa:38b7. Codec SSID entries are checked in the first pass of
the quirk lookup, so on this machine the V14 entry now wins over the
fallback:

  ALC287: picked fixup  for codec SSID 17aa:38b7

The two CS35L41 amplifiers are then never bound, no DSP firmware is
loaded and the internal speakers are silent.

Add an entry for the PCI SSID 17aa:3876, which is matched before the
codec SSID entries, so this machine gets ALC287_FIXUP_CS35L41_I2C_2
again while the V14 G2 ITL (PCI SSID 17aa:380e) keeps its own fixup.

Tested on a Legion Slim 7 16APH8 (82Y4, BIOS M1CN48WW) with v7.4:

  ALC287: picked fixup  for PCI SSID 17aa:3876
  cs35l41-hda ...-hda.0: Firmware Loaded - Type: spk-prot, Gain: 17
  cs35l41-hda ...-hda.1: Firmware Loaded - Type: spk-prot, Gain: 17

Fixes: a7c800982bd0 ("ALSA: hda/realtek: Don't apply the Legion Slim 7 quirk to Lenovo V14 G2 ITL")
Cc: stable@vger.kernel.org
Signed-off-by: Dorian Cruveiller <doriancruveiller@gmail.com>
---

Notes:
    The root cause analysis and this patch were prepared with the help of
    an AI coding assistant (Claude Code, Anthropic). I reviewed the change
    and tested it on the hardware.

 sound/hda/codecs/realtek/alc269.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 4c0da98cfe42..2681d9b647af 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8921,6 +8921,8 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	 * Pro 7 14AHP9; use codec SSID to distinguish them.
 	 */
 	HDA_CODEC_QUIRK(0x17aa, 0x3875, "ThinkBook Plus G3 IAP", ALC287_FIXUP_CS35L41_I2C_2),
+	/* Legion Slim 7 16APH8 (82Y4): PCI SSID 17aa:3876, codec SSID 17aa:38b7 */
+	SND_PCI_QUIRK(0x17aa, 0x3876, "Legion Slim 7 16APH8", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x17aa, 0x3877, "Lenovo Legion 7 Slim 16ARHA7", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x17aa, 0x3878, "Lenovo Legion 7 Slim 16ARHA7", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x17aa, 0x387d, "Yoga S780-16 pro Quad AAC", ALC287_FIXUP_TAS2781_I2C),

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

