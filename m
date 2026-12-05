Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796476154;
	b=XNHdL2v6FTetAs/9CNNfRuC79gVJsZttcii2Al8gAH681zSGU64B4OjFyPGMfGIsVomZ
	 mVjoeCcx5YPBINPuBkZ607RVXUlmxVLxielI5vSHPd29YDvP0c31OWMrHCm9ScTXUZW3p
	 an5XbyauflUyS1vf7rh6uz2KwabeIbk1B6eWjnCKWgQAkJ0JqE/Xns4Wt2KsbPmTY+jYq
	 AmcucFrQovXZ3b8DGVjTxJfNJ1TlpNyfPQeiqHSJHwqH+05JE8bdTc8gaobc/i4MfZ2go
	 iXjrVbCk3YK561sNx+oyH0pUc3/P2BbXPqAjK1d+NuOjE9I4T6sLnonITf9Uw33zWOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476154;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dh5Q+osuaANilnckaXgzKZPi/QCZ46wVIryC+0H90Os=;
	b=g9/JreZpXfvnFqQjZPqd2LjNE097c+Yq7Ipp9IqvZ3KAX2rP8BZMi4DT0HdOQ+dlNVBf
	 4keIt4dAd/L4iBoWxqv9cz8Tca1bum1ILAq024i780Tw7tYEfm4OzGfetF84b8Iu4lGPq
	 tKUSgAM1TkjaoyrBKWRgFK1+KFTw53+20cZZq+GrgLy4nPTFdkYiAIcgj+FrqxeW3nbZD
	 UP/PThvIgvuxqUSFf+F0lCJatGTP7DZk8N60H+BWuCXBRX2e9F9jZPjJ9W+RJAfzpBGsH
	 fdOiElw4QY96rjleqJAZVAFo02/s08uJlH/aLzrH9R27RTdTGXU0gfzu571YaIv74YQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hsLXIf1W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A2A606A322;
	Sat,  5 Dec 2026 13:09:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hsLXIf1W
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796476153;
	b=y5AgyAE8ccrg5kbooYfeRKhtUKEXZXJQpK1fnKX9FZ5IMceAD3/+LZbRLV2ga8kRiiCx
	 it7kYOp6vq8vtEOL+fCWn5SoSRUux4X+ZNA4syaaT6hpkZD1ro5eLYFj4gPqLwy2Q1UQf
	 qj/dflDhzQB7t37W9a5qjhwMl5TXWLAuiaM+6J7SYYXcH6Gs+6leadTgnNQEmro/VRV9a
	 jOzNuyu7y2gQPWlsWDep2TCSpccbgGFsQ/9PkU1OuwDuqB9KYI+RWXhFSu1IDu3T342bo
	 zeOQNO54UZXrVkyZ7HeBITP12jpIg0e0ckaXOwSgaAnij+s4XfEOoT/cZgCUVB2AVwg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796476153;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dh5Q+osuaANilnckaXgzKZPi/QCZ46wVIryC+0H90Os=;
	b=3o/z5It78HnxOSccEHZ2aiP3DGTJbaxyIn6FJU0aqLFkhbF5EWCF/zEosSVcC7TrC6kH
	 Utkhgy7eGUaoQclfgckVDdjlwi2tzicXNhQguOHNQi7QyI1XDBfqfpwJ+fzuiNdCLPSJ3
	 mhZL5UkjfojLr2pPaqy/TmObQR38omw54DGSf2KueoxKfebcuoH5xcFAQUOwm/mY/uaxk
	 LnLZeB+x19wdNRfrdQYJWG4+2cuwdJ56G3fJ8KaPw3WFDFljGrjU/FposX9s6H48jOrTl
	 IpozqMQ6Q+WHdjW4jQrZaL9K8WzUourEbQxYRfMoY6yiPZBG/3g6u4Ed8bNqTZmvcjg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EAA2F1F00936;
	Sat,  5 Dec 2026 13:09:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796476153;
	bh=dh5Q+osuaANilnckaXgzKZPi/QCZ46wVIryC+0H90Os=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=hsLXIf1WXACD0gS2HhQFhS8SSNJXZvV4Imt7iG+oOaIjz72rkUqO7X5qepnQRfgjH
	 CUK3++1o0JGO3T3zLmvkYu6YCMTvZDyWuElBd4qV5OSi5vDV5+CQpEyk00qfnWiZ6J
	 rxdTs4IO5sxuwDSht78RWzBr43DKRgvfQUhq7u6RnZwb6JB36Ys7sLAuZNLd5LTibU
	 AzT7AgiOs5TVRI1STmGGtNAJ2xwjJW/BNNah1r46msA6E+bhC40h/khBzP4C9GhvUm
	 Lm6EUc525x2lj+/07qNeXcgU3jzNTwWoj4aBQ64nkreudnZrmDZ5qgbPIHfLSUvZLw
	 C5cFfLl3dkGHw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 507D850328;
	Sat,  5 Dec 2026 13:09:12 +0000 (UTC)
From: Phil McSwiggan via B4 Relay <devnull+GitMcSwig.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 13:08:55 +0000
Subject: [PATCH v2] ALSA: hda/realtek: Fix woofer bass on Dell Inspiron 16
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
Message-Id: <20261205-dell-7640-woofers-v2-1-0b6e8b61b71b@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NQQqDMBBFryKz7pRMDAl01XsUFxpHHVBTEklbx
 Ls39QBdvgf//R0SR+EEt2qHyFmShLWAvlTgp3YdGaUvDFppS1oZ7Hme0Vmj8BXCwDEh1W1nSHv
 nOwdl94w8yPtsPprCk6QtxM95keln/9UyIaGpre1JOaMM3cellfnqwwLNcRxfjnRPl7IAAAA=
X-Change-ID: 20261204-dell-7640-woofers-13ab412c7cb7
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Phil McSwiggan <GitMcSwig@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796476151; l=5722;
 i=GitMcSwig@gmail.com; s=20261204; h=from:subject:message-id;
 bh=QKFnHhBPlsosal66JchSYbEsvqscbZQXx74fjqH4ARw=;
 b=Y/26FxfwmlSKc7BtjoGuzNnG9sZ6DVQMPPPGvq9VVwJZpOaVARudw9E6iLhkcvRRJwfcO27IK
 zGNBj7yE2kuBoHroUPAFGyJ4bk/3OHFVaIBo4kbCOL5a2Yb4o3tDIJa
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
speaker pins so the controls come out as "Speaker" and "Bass Speaker".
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
 sound/hda/codecs/realtek/alc269.c | 44 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 43 insertions(+), 1 deletion(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index a4b433387..b6c36238d 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -3952,6 +3952,34 @@ static void alc295_fixup_dell_inspiron_top_speakers(struct hda_codec *codec,
 	}
 }
 
+/*
+ * Main speakers on NID 0x14 share DAC 0x02 with the headphone; the woofers
+ * behind the TAS2781 amps on NID 0x17 only get audio from DAC 0x03.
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
+	if (action == HDA_FIXUP_ACT_PRE_PROBE) {
+		snd_hda_apply_pincfgs(codec, pincfgs);
+		snd_hda_override_conn_list(codec, 0x17, ARRAY_SIZE(conn), conn);
+		spec->gen.preferred_dacs = preferred_pairs;
+	}
+}
+
 /* Forcibly assign NID 0x03 to HP while NID 0x02 to SPK */
 static void alc287_fixup_bind_dacs(struct hda_codec *codec,
 				    const struct hda_fixup *fix, int action)
@@ -4594,6 +4622,8 @@ enum {
 	ALC287_FIXUP_ASUS_ALLY_X_SPEAKER,
 	ALC287_FIXUP_ASUS_ALLY_X_I2C,
 	ALC295_FIXUP_DELL_TAS2781_I2C,
+	ALC295_FIXUP_DELL_TAS2781_BASS_SPK,
+	ALC295_FIXUP_DELL_TAS2781_I2C_BASS_SPK,
 	ALC245_FIXUP_TAS2781_SPI_2,
 	ALC287_FIXUP_TXNW2781_I2C,
 	ALC287_FIXUP_TXNW2781_I2C_ASUS,
@@ -6312,6 +6342,18 @@ static const struct hda_fixup alc269_fixups[] = {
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
@@ -7769,7 +7811,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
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


