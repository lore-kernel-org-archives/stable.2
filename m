Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796358479;
	b=XaAAhtdHO/n3lOR/m+bOmnwIvJiBl5tscnFTOMJFQd75tYnO6cM3zE/4o2v6iS6e94fm
	 tQKlbTHoOuJn2IBwpwTSzYdl0nAaSRRm20PBkrhvpVuDU1lMoNIZtLtPUpDDx3eBymcZl
	 3C0VgbCAIGgOxAzpgP/3ooqvHv7NI35mzzxDyG0SPF/LZoYnPfjdYRbGF5yC8w2JvXXZx
	 ygFEinfXO2E8ajiO2tkmUACedtpy255g1c+AoNJcZnb/5sM56I41e2J4LXXYEWPKruQpQ
	 6EBEjNfK6zlzZB5kEcwQa0fQjh56oKicWOpRkMqacUZzbvjTiPthpWxrU9UvtZ9K0Mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358479;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1X5deNadNWlwfUE0xdnA+Gxi/B8Ctgooz686izsNXoE=;
	b=wETK9ByrrULXycyqVTbuegseppNCVb25wLvYflubTt8cbOGKnsxxJE8/H6jKMQkSH7HZ
	 ew71iBpFZI9Xt+PGU3mdTUHtMIfH9wSS9d9jWQ1y5sSTp+luxQd+WPJXPLZ2tYmh6jys7
	 fXqDVsoprL5PxXrUwxBkJdOzRRJ6+E97R43DhDJR1CeLpCFW0DJ/xJjdrTY3zWQ0RLqpH
	 ftYpV4DkSTaS0tVzyb61EW3ct+sIRAIooT67vdnowCN9wn1LXO9TdR4+jhUg66DFsETax
	 H/5dnDvazNj2fpntUBKCmMsH67c8Z1UGps7Tw173HV3X2ErUsYtOmu1ByHmo+TS7maw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KMBRKRvL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 904E6606A33E;
	Fri,  4 Dec 2026 04:27:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KMBRKRvL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796358479;
	b=MU2R5pdFLtAuInWvDFBbH3aLRAtnU+heRrRCGRuRksElLEkUbPeWGff0rSYInI6p9vKN
	 8mUJAzGNahmT9igfImSk3tqY72/xc3tiLGD787U1gk/38UqGt/GXL1MIfbeFpFntartEt
	 9+yeGaDUiiyyps/+MzkU0ndLYK3iSty4OdKMc3UPNEDWIOru++fS137HESN4ChFjDNk+S
	 xHMWROrMLu4iKWlfirAm+NrMOkawdzsCgtPUHV6dx5KT3K8P9Jz6DquIejyiXCgUpcY5X
	 pQ20Czcnuj+/1C7UFqqkPTYAtqrWnymg/gbtDK2PSTWSvFOEkDzPp4ba2x8gHhJMF+A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796358479;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1X5deNadNWlwfUE0xdnA+Gxi/B8Ctgooz686izsNXoE=;
	b=Xvpu9FMEvk8SiDteTZ+XNIcdzU8S3H20+L9w06Jaw1y32RbiqUNoiL+yNKrIPJojJ0RK
	 8rYUYJXpf/RLJ4fRi0UTPTZN/B9n1iNVqwV2RhIH/y2E0Kv95jMO8sT9rvpgbq30FS6wp
	 Oa2jKJyiqFgcBAWetPJkEoJWWeXUAr2ZEdLdkwKHz3OduVhsSh8eRxOoIPnye4fS50eDG
	 5JhcYnmW9Z4WidAU0M0OiJIWX3A7GyDhLGnMoUiOuTgrzJ62SJZCRx6zYzF+xqiIZQ1LR
	 uWCt/xlL+HDUBBietpqVCihqrcqUWc0Mm+F2xxARVsJcQcHWTOWbbUZxAYxahigi1IQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C791B1F0092C;
	Fri,  4 Dec 2026 04:27:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796358479;
	bh=1X5deNadNWlwfUE0xdnA+Gxi/B8Ctgooz686izsNXoE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=KMBRKRvLxZFB3l0rm8oH19vN3MMus7E3dihLQ3XFYNmjvsjFF/gK2yd2w6+73is4s
	 4hfCZJ+xqF9u6DkKWJ4THe5/0DT4IZm8qepC+1C6kd/YOM9t1g3cajTZYp8EVVcFsk
	 D5vgM3HHQ/M3czDS//q0iFQGA2qvg2+VYvErpJINJxyY5Jf7LftjOi2bb6pTy1Fj2C
	 gigQaJz6Rwpc/n1uL072nbdGtOdnKqADwdrz/wRUQ0p6pkWorHYwdnFYG9fU0LR4EY
	 mipw9tOCiKxs+4i418e2rLTLWowic8c+KOzZGos5im0R4cedmvQwsgBFALTvO3k4aV
	 TPngAiqy0k/4A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 547854D8FB;
	Fri,  4 Dec 2026 04:27:58 +0000 (UTC)
From: Ivan Novikov via B4 Relay <devnull+ivan.novikov.lv@kernel.org>
Date: Fri, 04 Dec 2026 12:27:49 +0800
Subject: [PATCH] ALSA: hda/realtek: Fix headset mic and buttons on Acer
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
Message-Id: <20261204-acer-pt315-headset-v1-1-de691e4afff5@novikov.lv>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw6CMBBG4Vchs3aStlw0vIpxUdofGBdAOtWYE
 N7dKstvcc5OiiRQ6qudEt6isi4F9lJRmP0ygSUWkzOus8407AMSb7m2Lc/wUZG5vvroGjuYG0Y
 q4ZYwyuc/vT9O62t4IuTfiY7jCx/79BB2AAAA
X-Change-ID: 20261204-acer-pt315-headset-37ad241b08ef
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Ivan Novikov <ivan@novikov.lv>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796358476; l=5219;
 i=ivan@novikov.lv; s=20261204; h=from:subject:message-id;
 bh=ewmRArCNUqNvNcZ7YhFgSni4C7213vm9ZWx2zdXncfQ=;
 b=1pCEHq3Q664ocGILJqY2rmyF7qc/+86XcMreFnm5OCfx9p/ly4QeoCCI7DGuBf0dnX3hvTHbC
 eU+zdD6tzhzBl76iwY5Dq4w1GOCAkV5mepTiQX5911JFh/zMuqE5qgN
X-Developer-Key: i=ivan@novikov.lv; a=ed25519;
 pk=Y1y7agMchVPTrOAvICkeJDz34HtdGN9UwuXEtfef3Ig=
X-Endpoint-Received: by B4 Relay for ivan@novikov.lv/20261204 with
 auth_id=1738
X-Original-From: Ivan Novikov <ivan@novikov.lv>
Reply-To: ivan@novikov.lv
Content-Transfer-Encoding: 7bit

From: Ivan Novikov <ivan@novikov.lv>

The Acer Predator Triton 300 PT315-53 (ALC295, SSID 1025:1540) leaves
the combo jack mic pin (0x19) unconfigured in the BIOS, so a TRRS
headset plugged into the combo jack has no working microphone.

Configuring 0x19 as a headset mic is not enough on its own: the pin's
presence detect only reports a plugged mic once the jack has been put
into headset mode, and the driver switches the jack to headset mode
only while the headset mic is the selected input.  With auto-mic
enabled the internal mic therefore always wins and the jack stays in
headphone mode, which records nothing but noise.

Expose 0x19 as an always-present headset mic, disable auto-mic so the
input is chosen by the user (selecting the headset mic switches the
jack mode and runs the CTIA/OMTP detection), and enable the headset
key detection so the inline volume buttons work.

Tested with a 4-pole CTIA IEM headset: the mic records with headset
mode active, volume up/down keys are reported, and the internal mic
keeps working when selected.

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
 sound/hda/codecs/realtek/alc269.c | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index a4b433387..30c09842d 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -3993,6 +3993,30 @@ static void alc2xx_fixup_headset_mic(struct hda_codec *codec,
 	}
 }
 
+/*
+ * Acer Predator PT315-53: the BIOS leaves the combo jack mic (0x19) unconfigured.
+ * Its presence detect only works once the jack is switched to headset mode, which
+ * the driver does only while the headset mic is the selected input, so auto-mic can
+ * never pick it.  Expose it as an always-present headset mic with manual input
+ * selection (selecting it switches the jack mode), and enable the inline buttons.
+ */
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
@@ -4608,6 +4632,7 @@ enum {
 	ALC287_FIXUP_CS35L41_I2C_4_THINKPAD_ACPI,
 	ALC287_FIXUP_MG_RTKC_CSAMP_CS35L41_I2C_4_THINKPAD,
 	ALC2XX_FIXUP_HEADSET_MIC,
+	ALC295_FIXUP_ACER_HEADSET_JACK,
 	ALC289_FIXUP_DELL_CS35L41_SPI_2,
 	ALC256_FIXUP_ACER_SFG16_MICMUTE_LED,
 	ALC256_FIXUP_ACER_HEADSET_MICMUTE_LED,
@@ -7288,6 +7313,10 @@ static const struct hda_fixup alc269_fixups[] = {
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
@@ -7661,6 +7690,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1025, 0x151e, "Acer Nitro AN515-45", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1025, 0x1534, "Acer Predator PH315-54", ALC255_FIXUP_ACER_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x1025, 0x1539, "Acer Nitro 5 AN515-57", ALC2XX_FIXUP_HEADSET_MIC),
+	SND_PCI_QUIRK(0x1025, 0x1540, "Acer Predator PT315-53", ALC295_FIXUP_ACER_HEADSET_JACK),
 	SND_PCI_QUIRK(0x1025, 0x159c, "Acer Nitro 5 AN515-58", ALC287_FIXUP_ACER_MICMUTE_LED),
 	SND_PCI_QUIRK(0x1025, 0x1597, "Acer Nitro 5 AN517-55", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1025, 0x159e, "Acer Nitro 5 AN515-46", ALC2XX_FIXUP_HEADSET_MIC),
@@ -9136,6 +9166,7 @@ static const struct hda_model_fixup alc269_fixup_models[] = {
 	{.id = ALC285_FIXUP_HP_GPIO_AMP_INIT, .name = "alc285-hp-amp-init"},
 	{.id = ALC236_FIXUP_LENOVO_INV_DMIC, .name = "alc236-fixup-lenovo-inv-mic"},
 	{.id = ALC2XX_FIXUP_HEADSET_MIC, .name = "alc2xx-fixup-headset-mic"},
+	{.id = ALC295_FIXUP_ACER_HEADSET_JACK, .name = "alc295-acer-headset-jack"},
 	{.id = ALC245_FIXUP_BASS_HP_DAC, .name = "alc245-fixup-bass-hp-dac"},
 	{.id = ALC256_FIXUP_HONOR_MRB_XXX_M1020_AUDIO, .name = "alc256-honor-mrb-xxx-m1020-audio"},
 	{.id = ALC287_FIXUP_LENOVO_LEGION_AW88399, .name = "alc287-lenovo-legion-aw88399"},

---
base-commit: 9cef9067672e1bdd71b397264d03515ffed099f7
change-id: 20261204-acer-pt315-headset-37ad241b08ef

Best regards,
--  
Ivan Novikov <ivan@novikov.lv>


