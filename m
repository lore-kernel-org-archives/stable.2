Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270597;
	b=D3+naGwFFRjwE3+FFTHlfSbtf4p5C4W+a/c9utzBGdiXm3mATXuZpvu7OozDYoglEH98
	 QQ2Eh3FnKZ/K/5TtSsi8ww2EsG6SKQfREL5rJe5nvXilUhpljI3NwIbu670+vxgNJi5Gp
	 XaYKe6ArrUan0MDEDEt9NMRKs1/FZM8q9nxPYbxOKuy/G1ejVRJAjkK279z4KIU6MIdrP
	 Am3xJgl3TVkARj4kpexBF4Xt9GE6jQ3ZWHuGrp8umIAh3eYv9ItIVIo+A8FOrctRAbKx8
	 9TmI0ly55liWwrOqv+7H1rV4c8H9g6dhPenjIWtU/Fkubtl4n5V8+F8gYN0XcRNmKFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270597;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7Es50RzjLV2s1Jv3sGSnzPYqHwAK8oJwgYJy1ri8FRY=;
	b=u8qm7y/lty3J9pm7UNEoI7el9L/GaVIwquaolaBs2YWhJW6MZ1mQIVhWYl2wbnS8CffF
	 FlOICGYVVBkA4PzvC9pS21tv4IupnbJA9q+BydVqgSu2M9PGdfxqnwi3RQTdHoqEF+93f
	 V41mYQ8JL447zB4e4kpCxcSElXRzOVz0WpRvAw9JEMoJH7RFGJq5hsnvx7Dofq6/qyTfY
	 PMB5FPHygik4gH2dhJ2Su4tjBch/iaek+Ns+lyhytR3lQ7rCnWy1aW4OVxqL1QHbJkUQo
	 bJZp83jGX01VSMYxZgPwYlCHMLlUDnpbQldINdezbrJV4LjvYzeBzT5J1glfUMu+y6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZSyIldo3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 701BE606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 04:03:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZSyIldo3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2C4A1F000C1;
	Thu,  3 Dec 2026 04:03:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796270597;
	bh=7Es50RzjLV2s1Jv3sGSnzPYqHwAK8oJwgYJy1ri8FRY=;
	h=Subject:To:Cc:From:Date;
	b=ZSyIldo3ysy4L0AD0Iia72rQWpCeEkcjASaSrMQnwvlsxiJ63oNzejYoQAbPYxC4+
	 hIe4xqOyJF0yRfu3jLj7luKi6NrSSnxi99IAuyFzrv7qEeNIpgX+kvXew9MwiWlCKM
	 wqUsK0GhMSxPZSzPyZbLsr0oyiQj/IrDa3h3zGXo=
Subject: FAILED: patch "[PATCH] ALSA: hda/realtek: Enable mute LEDs on HP Envy x360 15-ew0xxx" failed to apply to 6.12-stable tree
To: parmjotsinghrobot@gmail.com,tiwai@suse.de
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 03 Dec 2026 04:45:04 +0100
Message-ID: <2026120304-subfloor-volley-db26@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 2c2f36d275fefdea7e1dfc251b4fee246298dedc
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120304-subfloor-volley-db26@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 2c2f36d275fefdea7e1dfc251b4fee246298dedc Mon Sep 17 00:00:00 2001
From: Parmjot Singh <parmjotsinghrobot@gmail.com>
Date: Sun, 22 Nov 2026 19:19:08 +1300
Subject: [PATCH] ALSA: hda/realtek: Enable mute LEDs on HP Envy x360 15-ew0xxx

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

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index c746aa3a5c11..bcbd7edac415 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7912,7 +7912,8 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x8a26, "HP Victus 16-d1xxx (MB 8A26)", ALC245_FIXUP_HP_MUTE_LED_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x8a28, "HP Envy 13", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8a29, "HP Envy 15", ALC287_FIXUP_CS35L41_I2C_2),
-	SND_PCI_QUIRK(0x103c, 0x8a2a, "HP Envy 15", ALC287_FIXUP_CS35L41_I2C_2),
+	SND_PCI_QUIRK(0x103c, 0x8a2a, "HP ENVY x360 2-in-1 Laptop 15-ew0xxx",
+		      ALC287_FIXUP_CS35L41_I2C_2_HP_MUTE_LEDS),
 	SND_PCI_QUIRK(0x103c, 0x8a2b, "HP Envy 15", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8a2c, "HP Envy 16", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8a2d, "HP Envy 16", ALC287_FIXUP_CS35L41_I2C_2),

