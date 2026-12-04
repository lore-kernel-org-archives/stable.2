Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389444;
	b=l6XwyuGeMbLbi8WnAoP53sePrbLGdaJJGepQmsG03jZq1FOcdD4CJaSrRoG2WXA/5tkY
	 ZSgcHPUcPome7eVrH6deO6kgUHV+iCRUA/ROXJ/ESMqV6ERlLGoz4Getpp9MFgE/bFb/o
	 6/40DtNU9Qf1VGUjev/pL7cx/Iomeqio9FFZh9xugTL24tWHMA77WQjcygLdenvTEmMvP
	 bnfV7D5E8GYgnumB+nfY2OjgHergolzyROzvF6cig6NG9jnt48LZYHjuF8NCTbzx6HUsJ
	 ZxNC6A2CR6+2DiYTHQkBWMEiiKrwww8mXnKKKrKhRELbGnhLNzv29Hfn7FK6mNkbwzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389444;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+7tdokYJ4ihGGwM1h0hG7BoPFR4pQ4zJwfg1ulsFrco=;
	b=j4/0LfUK5n6P8Il/jaRKeyTCThX/bTa5IfSZESNL5lQJZZhqwqmYuirKmpTqXCKMH+l1
	 6jt4PZVztMAJ0WUuBFxcjlIUAE1SOF+IpZEycuWdPGM7Ou2/5+IQnFgzKpXudC743Q3LQ
	 9cg6lNhmKBWhq/LwoAUoHT0v9sdx4+pppN00OYYUAWTzI/FKyO4pwnrV+UIxhE+oN0I3I
	 yd9iO6vZ/GckNgzXh3PuPj8IVcuVmLE25NFqYuZjoPW+ncQkbKxCokwlOe+hRGivZA/4I
	 y83zIlXCjdrSuIzN97axiZZ2D4RhbxKTguK1tPCdorNYTUbXYgushQCBTVtuYes3RRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KkketZfp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6110D606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 13:04:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KkketZfp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8449F1F00934;
	Fri,  4 Dec 2026 13:04:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796389444;
	bh=+7tdokYJ4ihGGwM1h0hG7BoPFR4pQ4zJwfg1ulsFrco=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KkketZfp92oSEUpUxr8SWLxCFqAQm0JGBytirV/4x0PaT0av5aHQriZPYPzTZZDhx
	 pVrEelXHii0/CZfpt1TmO1jC56NMLz2PD7BbJrxAoOonPg2m5fyY+dSTuf/3Jsin1i
	 lS5xDKelb2eIvligR0ivN9RiqplUV7g1/Rfz3/sZtTX6x3Dy1us0djxSJOAF37DP4x
	 AXb7IttDOHgvRqBY+6BplMJ/Hz2uvET+qptHp7+hfbdLBKEUFAsoQKVA1FJ9Br2wHF
	 F4NZQpb+jsHBI/PsNufxgKkyi6Gdn13EWE2suGvidGnHRqZxiMITH7zCJi8RKsRsF5
	 4sjgYDTTR3dnw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Parmjot Singh <parmjotsinghrobot@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] ALSA: hda/realtek: Enable mute LEDs on HP Envy x360 15-ew0xxx
Date: Fri,  4 Dec 2026 08:04:02 -0500
Message-ID: <20261204130355.3104413-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120304-subfloor-volley-db26@gregkh>
References: <2026120304-subfloor-volley-db26@gregkh>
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

From: Parmjot Singh <parmjotsinghrobot@gmail.com>

[ Upstream commit 2c2f36d275fefdea7e1dfc251b4fee246298dedc ]

The HP ENVY x360 2-in-1 Laptop 15-ew0xxx (103c:8a2a) has speaker and
mic mute LEDs that are left unconfigured by the existing two-amplifier
quirk. On its ALC245 codec the speaker LED uses coefficient 0x0b bits
3:2 and the mic LED uses active-low GPIO 2.

Select the existing combined CS35L41 I2C and x360 mute LED fixup for
this board. On an equivalent Arch Linux 7.2.14 backport, both physical
LEDs responded, both native ALSA LED triggers followed the onboard
mixer switches, and both CS35L41 amps loaded their protection firmware.

Codex helped trace the ALSA LED controls, prepare the change and
write the commit message. The LEDs were verified on the laptop.

Fixes: aa8e3ef4fe53 ("ALSA: hda/realtek: Add quirks for various HP ENVY models")
Cc: stable@vger.kernel.org
Signed-off-by: Parmjot Singh <parmjotsinghrobot@gmail.com>
Link: https://patch.msgid.link/20261122061908.130239-1-parmjotsinghrobot@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/pci/hda/patch_realtek.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/pci/hda/patch_realtek.c b/sound/pci/hda/patch_realtek.c
index b99b18b4cf82c..2e5e7e647133f 100644
--- a/sound/pci/hda/patch_realtek.c
+++ b/sound/pci/hda/patch_realtek.c
@@ -11129,7 +11129,8 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x8a26, "HP Victus 16-d1xxx (MB 8A26)", ALC245_FIXUP_HP_MUTE_LED_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x8a28, "HP Envy 13", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8a29, "HP Envy 15", ALC287_FIXUP_CS35L41_I2C_2),
-	SND_PCI_QUIRK(0x103c, 0x8a2a, "HP Envy 15", ALC287_FIXUP_CS35L41_I2C_2),
+	SND_PCI_QUIRK(0x103c, 0x8a2a, "HP ENVY x360 2-in-1 Laptop 15-ew0xxx",
+		      ALC287_FIXUP_CS35L41_I2C_2_HP_MUTE_LEDS),
 	SND_PCI_QUIRK(0x103c, 0x8a2b, "HP Envy 15", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8a2c, "HP Envy 16", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8a2d, "HP Envy 16", ALC287_FIXUP_CS35L41_I2C_2),
-- 
2.53.0

