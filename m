Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796699543;
	b=cV/8S7nrCcY17sPfImBE3BpPIDKFdhyBj5qmsDPZkYIoQkcnMqG6cERnbRrDHUqTg0Xz
	 AtddCj8noyWcJx6R1QvP7vO5efZ+Oel4Q4NCwisEfHLL8soWqpHTDZkkWfhQkzd2IQJ1d
	 lrnOelPsdooLFSZGqJHXYsN+ziO1mjkc8K+eQ6aMSId0qnORtU5EHQYn+3q1m4L5fu7Hv
	 nAhhO4ixqANGIjRfoe3yupDPIuQKsrnL5UXA+Wk8zV1fPB6y23SmJEw+2K2kqnSu10qo5
	 x+szEJ0lSdJ9sDTY9Z/okBweLocwHsDV5KkOY+1Ts/FmqM/Ky96lrjt0CmRFPV8Wixw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796699543;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Eb415D/wx8cb2cVeOXbK8kM94HgKvShvz3lOP96z2zQ=;
	b=1ufX947Dhu7ehSpThuv/AaQ4ugBTYxUeA0z0j120ddUo9f/bmnpm8XBCSCaQaB9EjM7u
	 u9SWFRgUS/x5Ulr0sHgEJA5FjqF3D6QGpEG9BOaVVB9qyyuWD3rnD3hoHZ6ZvSc0u0nBK
	 c/eQG4r9K1HY/yK1F+SqeLo57B/U2QPPbZJHInrCM51njj/7wZi+oseJ/qeEO1UwEXh+z
	 v5FXGRoJ5u4eTYy0A4F+4mAgXWfwbAgW7ltYXuC236omjaObO3A3a/xcDVxFQE+lh0AH/
	 6kmYymWJjNffhY/kKHv2L3EVSMUJOdTKFBFXksWaF0tRd2u1KTD9OVn0uwPv3e1gQrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TVix4K5J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB06F606A31D;
	Tue,  8 Dec 2026 03:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TVix4K5J
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796699542;
	b=xn1DuPJ1YsLRaSHYL7oZKbeI475GkgdUq/vykRqQwTxBey+XiZlYTt4/n/vkdRJlUlXo
	 R/BNDMwqtMSIJZkKkWkgpTRV3+//lpUQ2qCv0lzcqpeoJ1cPFZX5lsVkxcwOBDc9YBa4W
	 DxkxpRsaMoWatGGqYHuDJcFfd0YzN+ErINAAWVBgOWMDuMnE7uASImpLNpnVsn4/p0Cmy
	 uI/Dto8VpUb0uwi6/iICmhLRVFL57tXOH3aoCiAZPQuJkLUXyjuiQlmyV5VDCrUBYdS5b
	 uLXCVMu/arnjkinMe+tCiIHOv/PjEnrsQErpxKHG3GDMg060IRpbeT2qcoIgQM6o/dA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796699542;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Eb415D/wx8cb2cVeOXbK8kM94HgKvShvz3lOP96z2zQ=;
	b=BmyYaIanCv/idbuLHJ5U5rkrup++LG+FcW1XfO6Iroh+/3OKJzHo/0IgExXkKIVIuAAA
	 bryjLBzr40YbaYmDCgoknGNRXsV6XQN/yj5kZ45nTBPRwfbNYRVfEdCpFQTup8wdJVQ1R
	 C8mzWA1U78b4HGlGGxayH3YJf5dQLS6E0comc5T5IV/Z2kksNAY9GTyIEvCJfGkiRSbAn
	 wKI1rAJHw0Cd2QRNIsiQWvmOrnHG0c13z+Czru0LaRm9xCzrcodOtx7PQFIU6/zceekM4
	 sZGlm26AEg2q/YRsTxRCyCBkZKJow5vTKG3aJnJJKC39COJcG0KUijBuyBH0Z6Zhpfg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EB0811F0092B;
	Tue,  8 Dec 2026 03:12:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796699542;
	bh=Eb415D/wx8cb2cVeOXbK8kM94HgKvShvz3lOP96z2zQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=TVix4K5JbOqkR4Uz89+fHHFr4jA2GmnAND48QYTqe2egcQfmIu92GdEq8Rx7YZUXC
	 pVLa6Ug6bdkO0amhq1Jwg4H5eR/LHDDuVXPmTIz8+ERDqwXI0VJ/Zv68+6OGjmyCzf
	 tVQC9rRhBI+aBkZfJXDl/kzZSORv/WpHdiXNSeriId1S9Pxfw9erjzrAlkOBJOq5Y/
	 Eu3jbCcY6VW/Ku271Q016tlKHnm8VXmVY5mm1ZIZ7oB9r4lEyr4EXhwxIamta7p1Hy
	 O0E+cetTCMHe7vNMXokUzrxZILDFtD0rSwOHlget3pVeP+Ea1Sub6bRm+e7sQAKQvF
	 bu0v4qKS/VRIA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6A018510DC;
	Tue,  8 Dec 2026 03:12:21 +0000 (UTC)
From: Ivan Novikov via B4 Relay <devnull+ivan.novikov.lv@kernel.org>
Date: Tue, 08 Dec 2026 11:12:14 +0800
Subject: [PATCH v2] ALSA: hda/realtek: Fix headset mic and buttons on Acer
 Predator PT315-53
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
Message-Id: <20261208-acer-pt315-headset-v2-1-cddb357826b0@novikov.lv>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Nyw6CMBBFf4XM2jFMefhY+R+GRaFTGTWUtLXRE
 P5dwL3Lk5x77gSBvXCAczaB5yRB3LCA2mXQ9Xq4MYpZGFSualJ5ibpjj2MsqMKetQkcsThoo0p
 q8yNbWIajZyvvLXptfhxe7Z27uJZWo5cQnf9sr4lW7+9BIiQ0XJ+IS22trS6DS/Jwaf9M0Mzz/
 AUcUhXuxwAAAA==
X-Change-ID: 20261204-acer-pt315-headset-37ad241b08ef
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Ivan Novikov <ivan@novikov.lv>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796699540; l=4255;
 i=ivan@novikov.lv; s=20261204; h=from:subject:message-id;
 bh=3Bs6i+wAHj8bWwPA1BYZ02iMFEWAys/UGcwwrEOlTpM=;
 b=wDw5jX8U39Sl85r0nynUc79zR4bYdo8mhpeNP/zDSlA7i0AmstpC+Hw48bTwxZ+5VZuxrH/jI
 98uB4HvQ5d7Dh4+rxV4Jd8w2Uarl8/+utSyg3QeMmlzt+92FI2UXNyF
X-Developer-Key: i=ivan@novikov.lv; a=ed25519;
 pk=Y1y7agMchVPTrOAvICkeJDz34HtdGN9UwuXEtfef3Ig=
X-Endpoint-Received: by B4 Relay for ivan@novikov.lv/20261204 with
 auth_id=1738
X-Original-From: Ivan Novikov <ivan@novikov.lv>
Reply-To: ivan@novikov.lv
Content-Transfer-Encoding: 7bit

From: Ivan Novikov <ivan@novikov.lv>

The BIOS of the Acer Predator PT315-53 (ALC295, SSID 1025:1540) leaves
the combo jack mic pin 0x19 unconfigured, so a headset mic does not
work.

The pin's presence detect works only after the jack has been switched
to headset mode, and the driver does that only while the headset mic
is the selected input, so auto-mic never picks it.  Configure 0x19 as
a headset mic without presence detect, disable auto-mic so the input
is selected manually, and enable the headset button detection.

Tested with a 4-pole CTIA headset: the mic and the volume keys work,
and the internal mic still works when selected.

The analysis, the fixup and this changelog were produced with the AI
coding assistant Claude (Opus 5.5) in an interactive session; I
reviewed the result and tested it on the affected machine.

Cc: stable@vger.kernel.org
Signed-off-by: Ivan Novikov <ivan@novikov.lv>
---
ALC2XX_FIXUP_HEADSET_MIC, used for several Acer Nitro models with the
same codec, is not enough on this machine: it configures the pin but
never switches the combo jack into headset mode, so the mic records
only noise.  The new fixup follows alc287_fixup_legion_16iax10h_aw88399(),
which combines alc_fixup_headset_mode_no_hp_mic(), alc_fixup_headset_jack()
and suppress_auto_mic in the same way.
---
Changes in v2:
- Shorten the code comment and the changelog
- Drop the new model string
- Disclose the use of an AI coding assistant in the changelog
- Link to v1: https://patch.msgid.link/20261204-acer-pt315-headset-v1-1-de691e4afff5@novikov.lv
---
 sound/hda/codecs/realtek/alc269.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index a4b433387..07b8b7091 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -3993,6 +3993,24 @@ static void alc2xx_fixup_headset_mic(struct hda_codec *codec,
 	}
 }
 
+/* Headset mic presence is detectable only in headset mode; select it manually */
+static void alc295_fixup_acer_headset_jack(struct hda_codec *codec,
+					   const struct hda_fixup *fix, int action)
+{
+	struct alc_spec *spec = codec->spec;
+	static const struct hda_pintbl pincfgs[] = {
+		{ 0x19, 0x03a1113c }, /* headset mic, no presence detect */
+		{ }
+	};
+
+	if (action == HDA_FIXUP_ACT_PRE_PROBE) {
+		snd_hda_apply_pincfgs(codec, pincfgs);
+		spec->gen.suppress_auto_mic = 1;
+	}
+	alc_fixup_headset_mode_no_hp_mic(codec, fix, action);
+	alc_fixup_headset_jack(codec, fix, action);
+}
+
 static void alc245_fixup_hp_spectre_x360_eu0xxx(struct hda_codec *codec,
 					  const struct hda_fixup *fix, int action)
 {
@@ -4608,6 +4626,7 @@ enum {
 	ALC287_FIXUP_CS35L41_I2C_4_THINKPAD_ACPI,
 	ALC287_FIXUP_MG_RTKC_CSAMP_CS35L41_I2C_4_THINKPAD,
 	ALC2XX_FIXUP_HEADSET_MIC,
+	ALC295_FIXUP_ACER_HEADSET_JACK,
 	ALC289_FIXUP_DELL_CS35L41_SPI_2,
 	ALC256_FIXUP_ACER_SFG16_MICMUTE_LED,
 	ALC256_FIXUP_ACER_HEADSET_MICMUTE_LED,
@@ -7288,6 +7307,10 @@ static const struct hda_fixup alc269_fixups[] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc2xx_fixup_headset_mic,
 	},
+	[ALC295_FIXUP_ACER_HEADSET_JACK] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = alc295_fixup_acer_headset_jack,
+	},
 	[ALC289_FIXUP_DELL_CS35L41_SPI_2] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = cs35l41_fixup_spi_two,
@@ -7661,6 +7684,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1025, 0x151e, "Acer Nitro AN515-45", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1025, 0x1534, "Acer Predator PH315-54", ALC255_FIXUP_ACER_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x1025, 0x1539, "Acer Nitro 5 AN515-57", ALC2XX_FIXUP_HEADSET_MIC),
+	SND_PCI_QUIRK(0x1025, 0x1540, "Acer Predator PT315-53", ALC295_FIXUP_ACER_HEADSET_JACK),
 	SND_PCI_QUIRK(0x1025, 0x159c, "Acer Nitro 5 AN515-58", ALC287_FIXUP_ACER_MICMUTE_LED),
 	SND_PCI_QUIRK(0x1025, 0x1597, "Acer Nitro 5 AN517-55", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1025, 0x159e, "Acer Nitro 5 AN515-46", ALC2XX_FIXUP_HEADSET_MIC),

---
base-commit: 9cef9067672e1bdd71b397264d03515ffed099f7
change-id: 20261204-acer-pt315-headset-37ad241b08ef

Best regards,
--  
Ivan Novikov <ivan@novikov.lv>


