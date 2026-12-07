Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796673438;
	b=UJ0qcQijiRX3sh7s5pquffWfAlJhjz0rCz3ExJ2vz65YfOz2PgC0xScph3Q9xj/lE0x9
	 gdH6xfAhfE8wkANcVrvZQI0h847bS5Ja9RrCqt0ALs/X/0oCqMknSghNAQjvMXQJYosno
	 jJqoHwFP5pf7grjsNCAwHDJg3tlx4f8VNMkq/9+F1YVMkHsy2Ur3qjbz6rOPBOJQrmcAo
	 pqHJUJjxbOL+oeyiC8/Owbh6XABJR03CF8wYWnkknjdxCylR/WLvS/hnoQqgBTVVcZmxp
	 bhlx5un2Zj9yRTV6hV4xtSojCE1M8mKNz32sDPDRquWgCGGx3NooLn+ea3r1YSRycXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673438;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2myN82oCQL4y2MuseLndgzGHVQu6YPCzlr148aLbORU=;
	b=iSLU7J+2tnI6NHJw74djnpOYuLB0Tb2xEyIXyx6GdtyoUTSlyOf+lY6z+FSLJlO3B9Q4
	 GsSsMXnDPqZIzSEIZb2Y1/nyqbpGu3mc8wDKPJkVv8zaih77yzxpmIDWdQrE4mhzPY2rC
	 ITxRhncOLnMUHviaE3bld/M7KsYIee7/9AkJ8pxSMjdhRSAzOG7i2tMzjvpLpmUv7jmyc
	 2zxqGiyYjw7Fp/dqEpTMGnJ2y5nE5epnJZFNmoDNwrUKlsp4Nt9X1KH/NBftqziPIh5DH
	 APopelq9ZRLZMYQ50EFLSKk95kNO70rJ202yAs2sfTSTF+4HSDSgpLNLM3i1Aghx1ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TO6tijy2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55A7A606A31C;
	Mon,  7 Dec 2026 19:57:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TO6tijy2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796673437;
	b=IAcSOZvIgPwY43nyufuKjvU1lurAjnK7Ie1qVrJimJEONlPjzLZceaC9cvs4i0X6QEfn
	 RNee8iFCCUkMMfPgRbEEmuir8V+DfgdFyd3SFWGHMw1Pu509m17L24tXjYAXul9f2ZwAP
	 Lwk7oLqAjwFKFSOjNSf/SxUkWBxkbXyPgt9yKJ8NOMuxOWzVYP0p3D0COw6QIHN2rqBEm
	 t02RTE5OqzBAhLqI8newUiFadiMamxgO4YSHwh/IANN8ngNN4CaOYNK3jCpuDyztrKXXP
	 KNHTvKjfxq3a+d1F6nkoJtrSyUX3f2qURaiS5cAgg2hWdJRNAYuFIknCIeGEJx6PL6g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796673437;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2myN82oCQL4y2MuseLndgzGHVQu6YPCzlr148aLbORU=;
	b=WZxmaGe00GcrH1YCEj3ysTrkK2b91ivNq0EJ3e0AhuTEH+NQp2zdInRlUa3c3DNq45Mh
	 CfBlROO32EUHAYvKV3doWZB4t0QtM4Ubnn79VQdyIq0OkKzJQKXQGD9LNzR03Ry6bb5Ua
	 b6HHB5LPqW/v4anAv0z1mxePRhtgQpYtcxmOzPkczMJAzrG74Of+N8NB6EVXKwa9lJ2G9
	 +Z1S5VVWo0JWIhB7jAJCl4XC2g6qbowlrOzQlWQPJZH38dko9CJsLQDWo8dLgvGN1DZxW
	 IGrpOURC90fOKXL9yfNSj4ip+ZQiCfaNW/M3biJHlfxCPsQAxpq7vMe9LmeGzAwfq9g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 526311F0093B;
	Mon,  7 Dec 2026 19:57:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796673437;
	bh=2myN82oCQL4y2MuseLndgzGHVQu6YPCzlr148aLbORU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=TO6tijy2Ef3VNZ+GfLbo916on+RiN74zRdP84xhisITVxbasWXULDoEWd66F6jfE6
	 Gfl4+JUqE7LhLWWEFCNer7ZQx0v+Mw+uMLV8qPGU7/GlZ4clchUBtkEGnXryvOZ0Ze
	 y1cY1CMLPQMN49B1pidAIoDeRZsyXG1SP07taICTBBgBPCJVTkLWAPfWwac1/VtH3W
	 tKQeQxCg0iMVa/dCGT5oT6oSMRQzTJwEWUXzLd9Og7Zv0Hw7Su0e4MPBimDxtD478B
	 Nt+/QRXEudqpUtJazGZaAIuOFIDHnMeLiTiWV6zuTDG49jJQLgbxt47vhQaHxR+nWJ
	 gekb/Zvi1FsLg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AB14350EB9;
	Mon,  7 Dec 2026 19:57:16 +0000 (UTC)
From: Phil McSwiggan via B4 Relay <devnull+GitMcSwig.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 19:57:11 +0000
Subject: [PATCH v4] ALSA: hda/realtek: Fix woofer bass on Dell Inspiron 16
 7640 2-in-1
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
Message-Id: <20261207-dell-7640-woofers-v4-1-f7146e97bf60@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33N0Q6CIBTG8VdxXEfjAB2sq96jdQGIyqbSoFnN+
 e6hV665Lv/fdn5nIslF7xK5FBOJbvTJhyGHPBTEtnpoHPVVbsIZR+BM0sp1HVUoGX2FULuYKAh
 tJHCrrFEk3z2iq/17NW/33K1PzxA/64sRlvWfNgIFKgViBUxJJuHa9Np3Rxt6smgj3wqnPYFng
 Rl0pUEwCsyvILYC7gkiC5UVyM/nErXRW2Ge5y/4lgaFNgEAAA==
X-Change-ID: 20261204-dell-7640-woofers-13ab412c7cb7
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Phil McSwiggan <GitMcSwig@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796673436; l=6811;
 i=GitMcSwig@gmail.com; s=20261204; h=from:subject:message-id;
 bh=hudkyZynXSeJhm4iuh7+Ecbdw3SDSt/Oy5faFwIpCsw=;
 b=C3kFCW5NRj6eXngTsvC+VD2yDDVaK38R58rHFpcliDEAQlkjRjSyOzOnYIrftj7qqqySROwWR
 rRMKzqXM6eND8Eh1T6RhBb7KLch0mtqtJzXoQGWlWXPUNHqVDH44AtD
X-Developer-Key: i=GitMcSwig@gmail.com; a=ed25519;
 pk=jlzhjRcoT66PkdXooHn7jApHBhMrIYPnioybYJ7wup4=
X-Endpoint-Received: by B4 Relay for GitMcSwig@gmail.com/20261204 with
 auth_id=1745
X-Original-From: Phil McSwiggan <GitMcSwig@gmail.com>
Reply-To: GitMcSwig@gmail.com
Content-Transfer-Encoding: 7bit

From: Phil McSwiggan <GitMcSwig@gmail.com>

The Dell Inspiron 16 7640 2-in-1 (SSID 1028:0c96) drives its woofers
from pin 0x17 through two TAS2781 amps, next to the main speakers on
pin 0x14. ALC295_FIXUP_DELL_TAS2781_I2C chains to ALC289_FIXUP_DUAL_SPK,
which ties pin 0x17 to DAC 0x02 together with pin 0x14. The woofers
play, but with all four speakers active the bass between roughly 130
and 200 Hz is clearly weaker than with pin 0x17 fed from DAC 0x03. With
the main speakers muted both routings sound the same, so the two paths
presumably partly cancel when they share DAC 0x02.

Add a fixup that keeps the TAS2781 binding, puts the main speakers and
the headphone on DAC 0x02 and the woofers on DAC 0x03, and orders the
speaker pins so the switches come out as "Speaker" and "Bass Speaker".
As DAC 0x02 also feeds the headphone, rename the two DAC volume controls
like alc285_fixup_thinkpad_x1_gen7() does, so that PulseAudio and
non-UCM PipeWire leave them alone and use Master only.
Also replace the "Dell Polaris 2in1" codename with the model name.

Tested on 7.3.6 with level-matched tone sweeps (woofers alone and all
four speakers, in both orders) and a blind, randomized A/B of the two
routings, where the new one was picked as fuller in 10 of 10 rounds.
Speakers, volume, mute and headphones with speaker auto-mute work.

The issue was investigated and this patch drafted with the help of an
AI coding assistant (Claude).

Fixes: ec8f26092e52 ("ALSA: hda/realtek: Add ALC295 Dell TAS2781 I2C fixup")
Cc: stable@vger.kernel.org
Signed-off-by: Phil McSwiggan <GitMcSwig@gmail.com>
---
Tested only with PipeWire and the UCM HDA profile; setups without UCM
are untested. 1028:0c94 ("Dell Polaris 3 metal") uses the same original
fixup and may be affected too, but I have no way to test it.
---
Changes in v4:
- Rename the DAC 0x02/0x03 volume controls to "DAC1"/"DAC2", so that
  non-UCM setups don't zero the headphone's DAC when switching to
  headphones (Sashiko review). Speakers and headphones retested.
- Link to v3: https://lore.kernel.org/r/20261206-dell-7640-woofers-v3-1-dc3629986aba@gmail.com

Changes in v3:
- Fix the comment above alc295_fixup_dell_tas2781_bass_spk(), which
  still said the woofers only get audio from DAC 0x03 (Sashiko review).
- Link to v2: https://lore.kernel.org/r/20261205-dell-7640-woofers-v2-1-0b6e8b61b71b@gmail.com

Changes in v2:
- v1 said the woofers stay silent with the current routing. That was
  wrong: my early tests used tones below the woofers' range. They play,
  but lose bass when they share DAC 0x02 with the main speakers; the
  commit message now describes what was actually tested.
- Use a dedicated fixup with pin 0x14 as the primary speaker instead of
  reusing ALC295_FIXUP_DELL_INSPIRON_TOP_SPEAKERS, as suggested by the
  Sashiko review. The headphone now shares the primary DAC and the
  woofers show up as "Bass Speaker".
- Drop the no_shutup setting that came with the reused fixup.
- Use my real name.
- Link to v1: https://lore.kernel.org/r/20261204-dell-7640-woofers-v1-1-4366d1074041@gmail.com
---
 sound/hda/codecs/realtek/alc269.c | 52 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 51 insertions(+), 1 deletion(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index a4b4333878..aa41aa81f0 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -3952,6 +3952,42 @@ static void alc295_fixup_dell_inspiron_top_speakers(struct hda_codec *codec,
 	}
 }
 
+/*
+ * Main speakers on NID 0x14 share DAC 0x02 with the headphone. The woofers
+ * behind the TAS2781 amps on NID 0x17 go on DAC 0x03, as sharing DAC 0x02
+ * with NID 0x14 loses bass.
+ */
+static void alc295_fixup_dell_tas2781_bass_spk(struct hda_codec *codec,
+					       const struct hda_fixup *fix, int action)
+{
+	static const struct hda_pintbl pincfgs[] = {
+		{ 0x14, 0x90170150 }, /* speaker */
+		{ 0x17, 0x90170151 }, /* bass speaker */
+		{ }
+	};
+	static const hda_nid_t conn[] = { 0x02, 0x03 };
+	static const hda_nid_t preferred_pairs[] = {
+		0x14, 0x02,
+		0x17, 0x03,
+		0x21, 0x02,
+		0
+	};
+	struct alc_spec *spec = codec->spec;
+
+	switch (action) {
+	case HDA_FIXUP_ACT_PRE_PROBE:
+		snd_hda_apply_pincfgs(codec, pincfgs);
+		snd_hda_override_conn_list(codec, 0x17, ARRAY_SIZE(conn), conn);
+		spec->gen.preferred_dacs = preferred_pairs;
+		break;
+	case HDA_FIXUP_ACT_BUILD:
+		/* DAC 0x02 also feeds the headphone; keep PA on Master only */
+		rename_ctl(codec, "Front Playback Volume", "DAC1 Playback Volume");
+		rename_ctl(codec, "Bass Speaker Playback Volume", "DAC2 Playback Volume");
+		break;
+	}
+}
+
 /* Forcibly assign NID 0x03 to HP while NID 0x02 to SPK */
 static void alc287_fixup_bind_dacs(struct hda_codec *codec,
 				    const struct hda_fixup *fix, int action)
@@ -4594,6 +4630,8 @@ enum {
 	ALC287_FIXUP_ASUS_ALLY_X_SPEAKER,
 	ALC287_FIXUP_ASUS_ALLY_X_I2C,
 	ALC295_FIXUP_DELL_TAS2781_I2C,
+	ALC295_FIXUP_DELL_TAS2781_BASS_SPK,
+	ALC295_FIXUP_DELL_TAS2781_I2C_BASS_SPK,
 	ALC245_FIXUP_TAS2781_SPI_2,
 	ALC287_FIXUP_TXNW2781_I2C,
 	ALC287_FIXUP_TXNW2781_I2C_ASUS,
@@ -6312,6 +6350,18 @@ static const struct hda_fixup alc269_fixups[] = {
 		.chained = true,
 		.chain_id = ALC289_FIXUP_DUAL_SPK
 	},
+	[ALC295_FIXUP_DELL_TAS2781_BASS_SPK] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = alc295_fixup_dell_tas2781_bass_spk,
+		.chained = true,
+		.chain_id = ALC269_FIXUP_DELL4_MIC_NO_PRESENCE
+	},
+	[ALC295_FIXUP_DELL_TAS2781_I2C_BASS_SPK] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = tas2781_fixup_tias_i2c,
+		.chained = true,
+		.chain_id = ALC295_FIXUP_DELL_TAS2781_BASS_SPK
+	},
 	[ALC294_FIXUP_ASUS_GU502_PINS] = {
 		.type = HDA_FIXUP_PINS,
 		.v.pins = (const struct hda_pintbl[]) {
@@ -7769,7 +7819,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1028, 0x0c4d, "Dell", ALC287_FIXUP_CS35L41_I2C_4),
 	SND_PCI_QUIRK(0x1028, 0x0c90, "Alienware x16 R2", ALC289_FIXUP_DUAL_SPK),
 	SND_PCI_QUIRK(0x1028, 0x0c94, "Dell Polaris 3 metal", ALC295_FIXUP_DELL_TAS2781_I2C),
-	SND_PCI_QUIRK(0x1028, 0x0c96, "Dell Polaris 2in1", ALC295_FIXUP_DELL_TAS2781_I2C),
+	SND_PCI_QUIRK(0x1028, 0x0c96, "Dell Inspiron 16 7640 2-in-1", ALC295_FIXUP_DELL_TAS2781_I2C_BASS_SPK),
 	SND_PCI_QUIRK(0x1028, 0x0cbd, "Dell Oasis 13 CS MTL-U", ALC289_FIXUP_DELL_CS35L41_SPI_2),
 	SND_PCI_QUIRK(0x1028, 0x0cbe, "Dell Oasis 13 2-IN-1 MTL-U", ALC289_FIXUP_DELL_CS35L41_SPI_2),
 	SND_PCI_QUIRK(0x1028, 0x0cbf, "Dell Oasis 13 Low Weight MTU-L", ALC289_FIXUP_DELL_CS35L41_SPI_2),

---
base-commit: 9cef9067672e1bdd71b397264d03515ffed099f7
change-id: 20261204-dell-7640-woofers-13ab412c7cb7

Best regards,
-- 
Phil McSwiggan <GitMcSwig@gmail.com>


