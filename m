Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270594;
	b=wjuHzNUf3dGEUvdUI0HukXlZ/L2k4K4BljucASKpCSRiqCoCOt3J1a+eq2g0LH1ugLZa
	 YtNOQ79xtdiPZIce/2GbxVIizhqgIYNq81lBveFJ6/bz73IXWeMy25Jushd4KcfKtLF/k
	 WAQr2ala7BmSXDS63ikz77YMnCxzTaklSyS4Kp90xbw2WfIsEAQ847DhCpsgd+/Tf9BJo
	 RPFBhosZ4RuhZ8UodI1QWI28t6MjHlgcCbmGiSg2uIOclN7fEGdhK8v6NjZSxcrDz5lGm
	 st8+Wp3xiMRlDJkEVPY58OL3QgMl/jMJ2q7r2duFTU3YvIRV7Fmd97ae0Grc+eEwfkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270594;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=LJJrz4cLjE5G2iaB9+HodcxwCg2Z+qvv+iBT0oFWml8=;
	b=otY6u2EJLax/dYm84pIpS+ERr2AIeyx/Y9Tk1oDlpJ7KVmLYDO8d1FE9XpdtUDEEIAGl
	 e+X74SZljFlG3vkLK/GKSKQfs0xRMJiEU5llyRQrR+leifPehB6eK4AeCiPVYDfYkkEJs
	 20XrIhbm+bIM+WWqFaa390znpjPARdMXOBEaNgiWEQyyXI+hPWU1W2eupbvL1OBVK29xU
	 O7xjBucD5ED47OUJu8yscoamQEheECg3r4eGtNmOPviSMI5MO4mSUMx8RybA5csZ308+J
	 x0ZxTWs3yfVgf9ADrI3ZVxOd6BNg09snu+lVXeGdKc2ENTUU17z03plVJu1uvp8eeug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="t5BG/M2r";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D7A9606A689
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 04:03:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t5BG/M2r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F20EF1F0089A;
	Thu,  3 Dec 2026 04:03:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796270594;
	bh=LJJrz4cLjE5G2iaB9+HodcxwCg2Z+qvv+iBT0oFWml8=;
	h=Subject:To:Cc:From:Date;
	b=t5BG/M2rA/AmSUlng8nDp4xLi4j55Na0FJW1lzEqYk/WUG+1ZL/sAaaRAqBk3LCdF
	 OT/c3WJhGKyd4lcZpvQLkZOiAU3vWCTZ9WNPQo8RonUZg5kN32M25rrcPh0rNUKNB5
	 flqUSNo5MC5Kp6Gvzk4N1cY4zEmgGwjUmwu6Mv5I=
Subject: FAILED: patch "[PATCH] ALSA: hda/realtek: Fix headset mic on ASUS Zenbook S 13" failed to apply to 6.12-stable tree
To: oleg.b.antonyan@gmail.com,tiwai@suse.de
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 03 Dec 2026 04:44:47 +0100
Message-ID: <2026120347-endocrine-unstaffed-393e@gregkh>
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
git cherry-pick -x 896ec6bbe7dd2f29aff1a12eb318a6828be1edd8
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120347-endocrine-unstaffed-393e@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 896ec6bbe7dd2f29aff1a12eb318a6828be1edd8 Mon Sep 17 00:00:00 2001
From: Oleg Antonyan <oleg.b.antonyan@gmail.com>
Date: Sun, 22 Nov 2026 14:18:37 +0100
Subject: [PATCH] ALSA: hda/realtek: Fix headset mic on ASUS Zenbook S 13
 UX5304MA

The ASUS Zenbook S 13 UX5304MA (1043:1c33) uses an ALC294 codec with
CS35L41 amplifiers over SPI. Its BIOS leaves pin 0x19 unconfigured, so
the headset mic on the combo jack does not work.

Use ALC294_FIXUP_ASUS_SPI_HEADSET_MIC like the UX3405MA and UX3402VA.
It configures the headset mic pin and chains to
ALC245_FIXUP_CS35L41_SPI_2 to keep the speakers working.

Tested on a UX5304MA: headset mic, internal mic and speakers work.

Fixes: 61cbc08fdb04 ("ALSA: hda/realtek: Add quirks for ASUS 2024 Zenbooks")
Cc: stable@vger.kernel.org
Signed-off-by: Oleg Antonyan <oleg.b.antonyan@gmail.com>
Link: https://patch.msgid.link/20261122-ux5304ma-headset-mic-v1-1-80589ae749a8@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 508bcfd3afea..dfdcf8b98c9e 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8266,7 +8266,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1043, 0x1bbd, "ASUS Z550MA", ALC255_FIXUP_ASUS_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x1043, 0x1c03, "ASUS UM3406HA", ALC294_FIXUP_ASUS_I2C_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1043, 0x1c23, "Asus X55U", ALC269_FIXUP_LIMIT_INT_MIC_BOOST),
-	SND_PCI_QUIRK(0x1043, 0x1c33, "ASUS UX5304MA", ALC245_FIXUP_CS35L41_SPI_2),
+	SND_PCI_QUIRK(0x1043, 0x1c33, "ASUS UX5304MA", ALC294_FIXUP_ASUS_SPI_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1043, 0x1c43, "ASUS UX8406MA", ALC245_FIXUP_CS35L41_SPI_2),
 	SND_PCI_QUIRK(0x1043, 0x1c62, "ASUS GU603", ALC289_FIXUP_ASUS_GA401),
 	SND_PCI_QUIRK(0x1043, 0x1c63, "ASUS GU605M", ALC285_FIXUP_ASUS_GU605_SPI_SPEAKER2_TO_DAC1),

