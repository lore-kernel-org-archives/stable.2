Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796416284;
	b=ixsoznP7cdQG98gXrqoxU7L140aUtkO/UTV31oQYQETl/AiQfTD6zr8IlB6ilz9FWJrx
	 iSCVQWUh2srnymNn4vzFCEALj5dXCDLfMN2tNBGBEvDNeSnDogkRtbyAEdxwlYXEqx4ca
	 OAbR6TNMQayM60/Rqt3xsM5iEIobXLZnuPu+sbNizWEqAM6Js39ac6m50RoDcmne8US0Z
	 gAMjFASdDEZBUoaNZkmJpJa29K0eaFMl5D8dblbaIXy237CJ91/sALJuuP6isR4torjbY
	 Sixpg0CwtM+IKtOKeZr4h2GVJS0V3gqAoKtv1Ph1bwSllraYwG/UYbIu+6+VDFm0RBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416284;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4RMod6AXFnD0izU0DN3QSu1u0f3K8w+/eDHxbcmSH9c=;
	b=pmZ8ypMt8e0w+r64agjbHnB+kP1JpcqAGGoj+4G+dEngvsYVHhpfXnAongqj+58nLhdh
	 xJ0/T5N4VYvo79WgMb+3PQj3e102lIjFM5vPr8wG/ZVV2N8LGOemHHmxPIGJxTZ80Pvxz
	 bK5n6hw256i+pLgJesMlUss4sojVC6Ix8rEIjAfHjDfxs2h+vNMFNI14IUwu7EIZmsFTL
	 kT9AFVHH08uPmdOjs1p6ent2OZvRV+m87OSH0gEKKd2/r2gEUyqefmb7T8cIsKX4khKBC
	 CrSJqh6mvuwxvr3lIpRo55HilvwNO3nDm35CHHPP5zgn20Fb6z5R1vwB4ZIBHk7lXEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LfZ3k8wc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F19BC606A322;
	Fri,  4 Dec 2026 20:31:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LfZ3k8wc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796416283;
	b=so4lJ8LCx2Bkx+g+NQAioN6NNk1Q3tQ7lUAKwWOKDHD7xsf6mVqtdcSEVETWqZtTKmAH
	 aSYGFUAPyzZhNUbMh2mHvbTNdct3lfRKF6+2dl8O8LX2wsd7iqeL3xwHwlf/HMwZnkWkQ
	 geAw0Sn3aDmQxw44OFKsppnfAHsd8r+TGAVPDdIZyX+FDtdKfMJNm6LHYi6hT5hFH6wVz
	 4RtUG8XgUwYPPeEQ2M7gtRj+vkadnQD0K28HeljD6gBjIiQSP5FGDBbtDIYshDa3t1+pD
	 1uXfu+hhRWJDeExor3ksM65QeuldwmKCL6pSDNnPb7sDON2y70ZuJAZxSmoTcjZe+HA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796416283;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4RMod6AXFnD0izU0DN3QSu1u0f3K8w+/eDHxbcmSH9c=;
	b=elqcYe+TMITLZhrhVF7ATBOBWj685CuTe74J3McMKZVmXs9Ew2jAuJ2NQscNntGLfe1X
	 CaoNhpwiljwHhYLLlkUOtJVlU8AHb5r5j/R8dr4KLZbxMWUAQANmZOwsHngsWXhO1nVXk
	 Mk3Z0D6pXuY2m7NoAe4WmUce740H/AEPZxuw71pmPjlsHnUt9YOOLS8NC70VjERQ655HJ
	 B3OCO0Q9PsN2Y9K6bfavzxHeLs9OfYEqPcRC7ZrtT1xZmpJ3Kay/WnC3WUaT/0wggcc3L
	 fi2pn72Pjl3g2UmUvdbUiagnmQbHuLHRlzDVkDMPX/ZJk4Pb8T3G9s2CuvsDgO3gkzQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 390771F00936;
	Fri,  4 Dec 2026 20:31:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796416283;
	bh=4RMod6AXFnD0izU0DN3QSu1u0f3K8w+/eDHxbcmSH9c=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=LfZ3k8wcMPCLX4xO/kMBojX0Gdg/IutDOEgA891DQc6RZL3O5j4MflQJX5bPfDmbD
	 xZNidmuwPrMraNK62YQ6cqBYxyQHREMi9G/3yA2CNMMD9NRIcR8nutzwQw2jja6hgm
	 Q5AYvl6VTn8Q8KH8iettcYaRIGWWwgsHwBdn/hG4n+nyi6eZbOhofcWQOfotnoDdO0
	 DBKlyUQlffgwZPE9i00EnnNotSkVFqUFJd4s1aFv2tefZOxxMYbSq4ZMtoxnSbhKwO
	 VpIcY15y+69E9vGZOYWf4QqigB/ghVW0WOFgC3NUFSxgISH5Jx8urpQpJ1F7wsMaY6
	 r8H/zxZ1xpF+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 995BB50014;
	Fri,  4 Dec 2026 20:31:22 +0000 (UTC)
From: GitMcSwig via B4 Relay <devnull+GitMcSwig.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 20:31:06 +0000
Subject: [PATCH] ALSA: hda/realtek: Fix woofers on Dell Inspiron 16 7640
 2-in-1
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
Message-Id: <20261204-dell-7640-woofers-v1-1-4366d1074041@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MTQqAIBBA4avErBtQk4SuEi38mWogNBQqkO6et
 PwW71UolJkKTF2FTBcXTrFB9h343caNkEMzKKFGqYTGQMeBZtQC75RWygXlYJ2WyhvvDLTuzLT
 y8z/n5X0/K5XWUWMAAAA=
X-Change-ID: 20261204-dell-7640-woofers-13ab412c7cb7
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, GitMcSwig <GitMcSwig@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796416282; l=3125;
 i=GitMcSwig@gmail.com; s=20261204; h=from:subject:message-id;
 bh=eyhsehoyjpdGtDfJKHqR0/d+XRiAmFuLFrxHd5AmjD0=;
 b=Klosd4ALsp9+GQQz0G9TQS2eJ/D0W9cx378JMa1UDM3UiJ54s4kOUM5DWuVuG1BTd6ftL1xM/
 xjXkWjt6uAND3AhoJmXNaMxfdjxjeobkMvxF3fDNxp3fk48LH8M+shC
X-Developer-Key: i=GitMcSwig@gmail.com; a=ed25519;
 pk=jlzhjRcoT66PkdXooHn7jApHBhMrIYPnioybYJ7wup4=
X-Endpoint-Received: by B4 Relay for GitMcSwig@gmail.com/20261204 with
 auth_id=1745
X-Original-From: GitMcSwig <GitMcSwig@gmail.com>
Reply-To: GitMcSwig@gmail.com
Content-Transfer-Encoding: 7bit

From: GitMcSwig <GitMcSwig@gmail.com>

The Dell Inspiron 16 7640 2-in-1 (SSID 1028:0c96) drives its woofers
from pin 0x17 through two TAS2781 amps. ALC295_FIXUP_DELL_TAS2781_I2C
chains to ALC289_FIXUP_DUAL_SPK, which ties pin 0x17 to DAC 0x02, and
the woofers stay silent.

Keep the TAS2781 binding but chain to
ALC295_FIXUP_DELL_INSPIRON_TOP_SPEAKERS, which puts pin 0x17 on DAC 0x03
as on the earlier Inspiron 16 Plus 7620/7630. All four speakers then
play. Also replace the "Dell Polaris 2in1" codename with the model name.

Fixes: ec8f26092e52 ("ALSA: hda/realtek: Add ALC295 Dell TAS2781 I2C fixup")
Cc: stable@vger.kernel.org
Signed-off-by: GitMcSwig <GitMcSwig@gmail.com>
---
Tested on the 7640 2-in-1 with 7.3.4 and 7.3.6: all four speakers,
volume, mute and headphone auto-mute work. 1028:0c94 ("Dell Polaris 3
metal") uses the same fixup and may need this too, but I have no way to
test it.

With this routing the generic parser exposes the woofers as "Front"
(volume) / "Speaker" (switch) and the main speakers as "Bass Speaker".
Master drives both, so it works as is, but I can rework it with a
dedicated fixup if you'd prefer clearer names.
---
 sound/hda/codecs/realtek/alc269.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index a4b433387..f2d6fdd64 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -4594,6 +4594,7 @@ enum {
 	ALC287_FIXUP_ASUS_ALLY_X_SPEAKER,
 	ALC287_FIXUP_ASUS_ALLY_X_I2C,
 	ALC295_FIXUP_DELL_TAS2781_I2C,
+	ALC295_FIXUP_DELL_TAS2781_I2C_TOP_SPK,
 	ALC245_FIXUP_TAS2781_SPI_2,
 	ALC287_FIXUP_TXNW2781_I2C,
 	ALC287_FIXUP_TXNW2781_I2C_ASUS,
@@ -6312,6 +6313,12 @@ static const struct hda_fixup alc269_fixups[] = {
 		.chained = true,
 		.chain_id = ALC289_FIXUP_DUAL_SPK
 	},
+	[ALC295_FIXUP_DELL_TAS2781_I2C_TOP_SPK] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = tas2781_fixup_tias_i2c,
+		.chained = true,
+		.chain_id = ALC295_FIXUP_DELL_INSPIRON_TOP_SPEAKERS
+	},
 	[ALC294_FIXUP_ASUS_GU502_PINS] = {
 		.type = HDA_FIXUP_PINS,
 		.v.pins = (const struct hda_pintbl[]) {
@@ -7769,7 +7776,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1028, 0x0c4d, "Dell", ALC287_FIXUP_CS35L41_I2C_4),
 	SND_PCI_QUIRK(0x1028, 0x0c90, "Alienware x16 R2", ALC289_FIXUP_DUAL_SPK),
 	SND_PCI_QUIRK(0x1028, 0x0c94, "Dell Polaris 3 metal", ALC295_FIXUP_DELL_TAS2781_I2C),
-	SND_PCI_QUIRK(0x1028, 0x0c96, "Dell Polaris 2in1", ALC295_FIXUP_DELL_TAS2781_I2C),
+	SND_PCI_QUIRK(0x1028, 0x0c96, "Dell Inspiron 16 7640 2-in-1", ALC295_FIXUP_DELL_TAS2781_I2C_TOP_SPK),
 	SND_PCI_QUIRK(0x1028, 0x0cbd, "Dell Oasis 13 CS MTL-U", ALC289_FIXUP_DELL_CS35L41_SPI_2),
 	SND_PCI_QUIRK(0x1028, 0x0cbe, "Dell Oasis 13 2-IN-1 MTL-U", ALC289_FIXUP_DELL_CS35L41_SPI_2),
 	SND_PCI_QUIRK(0x1028, 0x0cbf, "Dell Oasis 13 Low Weight MTU-L", ALC289_FIXUP_DELL_CS35L41_SPI_2),

---
base-commit: 9cef9067672e1bdd71b397264d03515ffed099f7
change-id: 20261204-dell-7640-woofers-13ab412c7cb7

Best regards,
-- 
GitMcSwig <GitMcSwig@gmail.com>


