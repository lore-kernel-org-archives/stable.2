Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270871;
	b=TXCdzCsT610n7XBdIOBwd7yOHP23FvFz5IJPZTEpLlek0at/7S2CLJmrR+x5KV6yFdnn
	 OR2HdplzUg8Ixz19njRp2TAMk75SDMVufA0/ZA01kcs2ehXABpn34Z4j6OcAjFM1EEDPZ
	 rBRH/XFh0LeapuQEm7IHpx7Um14rYL3DoJopg3o836eZKs6wD5Ze7lagCYK7A0R+6cV31
	 nHlePvy3LAipI3fjZcLyr0GJ+cLkSQdD0QDerArvxCB3TjusqgXzcypsmOUv+M8ONpbk2
	 hiS2tPIoR0Lpwd66/Z5PZtGK6zJtSXhLM5wu32rFYFddOqt2FQYNnd1rzx68pZmkuYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270871;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uNoZaU9mx5kCcQm6uPl1lWqRmVg7F6eyCyqaGP5lNes=;
	b=eXkebi2RsoNot96bm4rx+BMG5tPpuTUeW9A2Cb1msMFXnc1QcXntbIwjATvS7aEAseJu
	 c2ReFHk0Zl+UoHM7NasAvPZsVBL9tFdhUVfni/nRHpNWS4SDNiKOZh/O5jDhO5YY7YzYz
	 DyuoCxDHfyIvwnlllL+b3twBjiXwn6ehTCd8oz3hhPPLJOO8FapZiodVlktCV5hQOThwB
	 OToAsgtcafshAg85WeQ4/poTixoUZdv5Rn5u+zcvU/fkUlgGbLELplbERrKrD8kSigmjO
	 pRTgu9JcgIzhLouIVWC6vBL6Fkc3XYDAugwFfZwn0GKBm2Mkh+07saicts+edfJTwAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=empyreal.works;
	spf=pass smtp.mailfrom=empyreal.works;
	dkim=pass header.d=empyreal.works header.i=@empyreal.works header.a=rsa-sha256 header.s=protonmail2 header.b=tFlYFRvL;
	arc=none smtp.remote-ip=185.70.43.97
Received: from mail-4397.protonmail.ch (mail-4397.protonmail.ch [185.70.43.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C18DF606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 17:54:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C18DF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=empyreal.works
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=empyreal.works
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=empyreal.works header.i=@empyreal.works header.a=rsa-sha256 header.s=protonmail2 header.b=tFlYFRvL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=empyreal.works;
	s=protonmail2; t=1797270859; x=1797530059;
	bh=uNoZaU9mx5kCcQm6uPl1lWqRmVg7F6eyCyqaGP5lNes=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=tFlYFRvL9iogGejDL77TrBtd3+cKYTZA3tttGrHWn353E0nESRfo/bMmVPKXhzh+E
	 p9W3EvSRoOhp+dIED44uJXMS7cOMIIW9aM8e5lWxf4XKxBqVk+P5Zt0vAAPBUw4Z+V
	 yTNeVHnsPFZT5W8rwFMYUhBEM5N4A4VLj+4s/V5NNpgzBmfX7e2A/QpvRD+UVG2u+O
	 59qNNHAwahrncwhdC60O7O23DjYVrfYrR7Ye++WNLLwC6zf85dKvYrnbB50cAPPyQo
	 JYnvBbAXzoPRHake349qLq5VqcjIgqC9gCJ+TgsOO4Cqm6yY1ZbIzvlYiTjvmwwSse
	 i0quQuLOQIzpw==
Date: Mon, 14 Dec 2026 17:54:14 +0000
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
From: Andrei Rusu de Castro <arc@empyreal.works>
Cc: Kailang Yang <kailang@realtek.com>, linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] ALSA: hda/realtek: disable internal mic boost on ASUS ROG Flow Z13 GZ302
Message-ID: <20261214-alc269-gz302-mic-boost-9a3f71d0@empyreal.works>
Feedback-ID: 182420409:user:proton
X-Pm-Message-ID: b06009563f2e07c3725e2132a6d07364b8793c4f
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On the ASUS ROG Flow Z13 GZ302EA (1043:1fb3) and GZ302EAC (1043:1514),
the internal microphone pins (0x12 and 0x13) have a high baseline noise
floor. Combining pin boost with maximum ADC gain (+60 dB total) drives
self-noise to full-scale clipping, and each boost step adds more noise
than the equivalent ADC gain.

Override the input amp capabilities on pins 0x12 and 0x13 to remove pin
boost while chaining the existing ALC287_FIXUP_CS35L41_I2C_2 speaker
amp quirk; the ADC still provides up to +30 dB of capture gain.

Fixes: 12784ca33b62 ("ALSA: hda/realtek: Fix Asus Z13 2025 audio")
Fixes: 59f68dc1d8df ("ALSA: hda/realtek: Add quirk for ASUS ROG Flow Z13-KJ=
P GZ302EAC")
Cc: stable@vger.kernel.org
Signed-off-by: Andrei Rusu de Castro <arc@empyreal.works>
---
 sound/hda/codecs/realtek/alc269.c | 35 +++++++++++++++++++++++++++++--
 1 file changed, 33 insertions(+), 2 deletions(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/a=
lc269.c
index d48c1ca7d777..d8c8fa41fd73 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -2628,6 +2628,30 @@ static void alc_fixup_tpt470_dock(struct hda_codec *=
codec,
 =09}
 }
=20
+/* On the ASUS ROG Flow Z13 GZ302EA/GZ302EAC the internal mic noise is
+ * already high at 0 dB. With the pin boost and the ADC gain at maximum
+ * (+60 dB in total) the noise alone drives the signal to full scale, and
+ * each boost step adds more noise than the same ADC gain. Remove the pin
+ * boost from the internal mic pins; the ADC still provides up to +30 dB.
+ */
+static void alc294_fixup_asus_gz302_mic(struct hda_codec *codec,
+=09=09=09=09=09const struct hda_fixup *fix,
+=09=09=09=09=09int action)
+{
+=09static const hda_nid_t pins[] =3D { 0x12, 0x13 };
+=09int i;
+
+=09if (action !=3D HDA_FIXUP_ACT_PRE_PROBE)
+=09=09return;
+
+=09for (i =3D 0; i < ARRAY_SIZE(pins); i++)
+=09=09snd_hda_override_amp_caps(codec, pins[i], HDA_INPUT,
+=09=09=09=09=09  (0x00 << AC_AMPCAP_OFFSET_SHIFT) |
+=09=09=09=09=09  (0x00 << AC_AMPCAP_NUM_STEPS_SHIFT) |
+=09=09=09=09=09  (0x27 << AC_AMPCAP_STEP_SIZE_SHIFT) |
+=09=09=09=09=09  (0 << AC_AMPCAP_MUTE_SHIFT));
+}
+
 static void alc_fixup_tpt470_dacs(struct hda_codec *codec,
 =09=09=09=09  const struct hda_fixup *fix, int action)
 {
@@ -4759,6 +4783,7 @@ enum {
 =09ALC245_FIXUP_MINISFORUM_V3_MIC_NO_PRESENCE,
 =09ALC287_FIXUP_TAS2781_I2C_DAC,
 =09ALC245_FIXUP_ONEXPLAYER_AMP,
+=09ALC294_FIXUP_ASUS_GZ302_MIC,
 };
=20
 /* A special fixup for Lenovo C940 and Yoga Duet 7;
@@ -7731,6 +7756,12 @@ static const struct hda_fixup alc269_fixups[] =3D {
 =09=09.type =3D HDA_FIXUP_FUNC,
 =09=09.v.func =3D alc245_fixup_onexplayer_amp,
 =09},
+=09[ALC294_FIXUP_ASUS_GZ302_MIC] =3D {
+=09=09.type =3D HDA_FIXUP_FUNC,
+=09=09.v.func =3D alc294_fixup_asus_gz302_mic,
+=09=09.chained =3D true,
+=09=09.chain_id =3D ALC287_FIXUP_CS35L41_I2C_2,
+=09},
 };
=20
 static const struct hda_quirk alc269_fixup_tbl[] =3D {
@@ -8467,7 +8498,7 @@ static const struct hda_quirk alc269_fixup_tbl[] =3D =
{
 =09SND_PCI_QUIRK(0x1043, 0x14e3, "ASUS G513PI/PU/PV", ALC287_FIXUP_CS35L41=
_I2C_2),
 =09SND_PCI_QUIRK(0x1043, 0x14f2, "ASUS VivoBook X515JA", ALC256_FIXUP_ASUS=
_MIC_NO_PRESENCE),
 =09SND_PCI_QUIRK(0x1043, 0x1503, "ASUS G733PY/PZ/PZV/PYV", ALC287_FIXUP_CS=
35L41_I2C_2),
-=09SND_PCI_QUIRK(0x1043, 0x1514, "ASUS ROG Flow Z13 GZ302EAC", ALC287_FIXU=
P_CS35L41_I2C_2),
+=09SND_PCI_QUIRK(0x1043, 0x1514, "ASUS ROG Flow Z13 GZ302EAC", ALC294_FIXU=
P_ASUS_GZ302_MIC),
 =09SND_PCI_QUIRK(0x1043, 0x1517, "Asus Zenbook UX31A", ALC269VB_FIXUP_ASUS=
_ZENBOOK_UX31A),
 =09SND_PCI_QUIRK(0x1043, 0x1533, "ASUS GV302XA/XJ/XQ/XU/XV/XI", ALC287_FIX=
UP_CS35L41_I2C_2),
 =09SND_PCI_QUIRK(0x1043, 0x1573, "ASUS GZ301VV/VQ/VU/VJ/VA/VC/VE/VVC/VQC/V=
UC/VJC/VEC/VCC", ALC285_FIXUP_ASUS_HEADSET_MIC),
@@ -8553,7 +8584,7 @@ static const struct hda_quirk alc269_fixup_tbl[] =3D =
{
 =09SND_PCI_QUIRK(0x1043, 0x1f62, "ASUS UX7602ZM", ALC245_FIXUP_CS35L41_SPI=
_2),
 =09SND_PCI_QUIRK(0x1043, 0x1f63, "ASUS P5405CSA", ALC245_FIXUP_CS35L41_SPI=
_2),
 =09SND_PCI_QUIRK(0x1043, 0x1f92, "ASUS ROG Flow X16", ALC289_FIXUP_ASUS_GA=
401),
-=09SND_PCI_QUIRK(0x1043, 0x1fb3, "ASUS ROG Flow Z13 GZ302EA", ALC287_FIXUP=
_CS35L41_I2C_2),
+=09SND_PCI_QUIRK(0x1043, 0x1fb3, "ASUS ROG Flow Z13 GZ302EA", ALC294_FIXUP=
_ASUS_GZ302_MIC),
 =09SND_PCI_QUIRK(0x1043, 0x3011, "ASUS B5605CVA", ALC245_FIXUP_CS35L41_SPI=
_2),
 =09SND_PCI_QUIRK(0x1043, 0x3030, "ASUS ZN270IE", ALC256_FIXUP_ASUS_AIO_GPI=
O2),
 =09SND_PCI_QUIRK(0x1043, 0x3061, "ASUS B3405CCA", ALC294_FIXUP_ASUS_CS35L4=
1_SPI_2),
--=20
2.56.0

