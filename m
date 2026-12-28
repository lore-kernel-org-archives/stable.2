Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798497487;
	b=v2h+zt1+DlNKB3PJnCv8Uc1JHnaFqJdEzR9lCDKbz8zQJPwLkc6Op0rkxxBFcTGMWf1G
	 dLcj15ou2Boo+2J8AMuCN2tHs+o98JhO1g2YMMuDyG/6cPL7SiCQmGnilUt+dmE4V3F6f
	 ZalDhtPiHbiinnPProlRODNB6EpbQ6bEfuqHGRZkKmUW8wnmFcJkz6u9U9ytol7oXKUl+
	 WDeXzkHwmYY4q/jXiaWo6FoB98GP4WyRzagjQCkAXxJ8gpNKY+0wB2mAdDKTAR7tw/785
	 1RVjuSdEXg9iq3JaWYHwa9mV1QZZ0wfxa7s2Nqeb7Bz7Qc8uWY19FpzM6aeS8ZOkSYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497487;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0ztHzegBZZgKEVYjYUYASqbNJdGQ8ZeeK+mG2Q7lfvE=;
	b=IURPkFUI1YAGbNg9HVPDsacfmXtizr9nHTnryxWBY3qMxSuTSIn406dME2s0IHvczC0z
	 VR3abYMuGRUjv9C4xMjcYcfXWC6VYWYLoJaFHO+nqBBAN6Rr6kBUAGdihenffFLv+d9UX
	 ajzeLiuF2kRZCN2DIHnrZjQsjX11FNcfb/kyIJNna8SG/lQzsP1iHi20npD8tAG7OEvyl
	 n2lpBb0r2wBLa9jOoLwNJdsxoKSBT+ivWBf1Yzkxd68rM+x9Bxk5NJMLvyASa+X5zpH67
	 lp24WqYkkM29yZaYoH02MwxeyVt3iADY1vrvaHKzxu40K09Xq1NxQ3j982zHq8rij3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fbedtXuB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 548AD606A31F;
	Mon, 28 Dec 2026 22:38:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fbedtXuB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798497487;
	b=zj1u7Ls4h9nRCEwSqpcYERzqfaD2PRJZkyxMxehuobkgOIHAl6unhPagPswjqHMpEDl7
	 QBxiZiOVkV5wheoo719875A26sipGV+IC4kWaLcvOn+/DEhobSgTKjheaktswyN1aJq6n
	 1wrJzosQlVgvPsIgZ7lub9vj8QpHpKfzM0Gcu7KNNH3AlAwWAGYuFnkvTKqwcpWr+mtK+
	 dMVYVuv1SzuctgajJwy+JAWHxaZUFBT6nNcA1J4JxRQKhaNwzUQR9q6n7FcBq88jQElaj
	 CN7RfLFL7P81kP6WOp8yGrrxxI+oyrpX+/b3g4h7BRXorkEjMg9eWyDJI3VBrhtETNQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798497487;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0ztHzegBZZgKEVYjYUYASqbNJdGQ8ZeeK+mG2Q7lfvE=;
	b=XaEoIBvoBxUuhzHwJ/WWq5TIwSMrnktFGybif93u20GH+UzbXcQ3wYl8SHJBAc2a92bi
	 5EB82eH1oowIkuBilASFe7njCFndwsPP7TDdud86kS5s5ZJOBcZFNxTpcsl7MR3JH6M7d
	 JBcxrGF3Rw1gPLrFT5KDhGSaRvuFQmpfs2Eq1JuZexnNxotNBgWZLfv1FSX+CWrKFsBZp
	 mhsSGEIazs6G7qsm6U+n0IC/kulwgeQnQJvogaea1HJgC6hMBMApcjQVNxbsxEpa4L+ET
	 1qCrrUDObWvgmM4Svxez9Wkz3KGRRKiC8Q2zXoa3MNgkki2tdtTK73UmlwQFnYMYWfw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C19811F000D9;
	Mon, 28 Dec 2026 22:38:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798497487;
	bh=0ztHzegBZZgKEVYjYUYASqbNJdGQ8ZeeK+mG2Q7lfvE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=fbedtXuBiSUTHIvrxsI2bc5qYTiDNtQ+M2gQY6Dtw7Rsa0PSQMwUdYd44JbJsa/Hx
	 WdBCzzwqMOEYSduIF0bNFb2HxsN2ufiBAmn1ePHskV24hOZdcXQ80AQ7JLbF9TNd6n
	 ST8H6FL1D0PNGXWRa9WN0Z8K3VALt15uX6qsdAn4SG9ARykuJfWFPWTsIij424IKnx
	 nu6ZrueZ7Yh+N0OJBgbCziaul5h0WbKnMYMDfBntdLwnxb9FkJkZ2cOk943JPmh6KT
	 tQ5a4g0Qru2pXISvsvI+zV09GCU4Fq+IKTKLlaSsVeGC5d2GrOscmPL8q+jZ83vw/R
	 oNO5aWWYrtsUg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 51576584B1;
	Mon, 28 Dec 2026 22:38:06 +0000 (UTC)
From: Yongzhen Ren via B4 Relay <devnull+yongzhen.ren.0423.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 17:38:05 -0500
Subject: [PATCH] ALSA: usb-audio: Add min_mute quirk for Bose QC 2 HP (USB)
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
Message-Id: <20261228-bose-qc2-min-mute-v1-1-130b3e4a1f7d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MTQ5AMBBA4avIrE1SEz+Nq4gFYzALRYtIxN01l
 t/ivQeCeJUAdfKAl0uDri4iSxPguXOToA7RQIbKjMhivwbBnQkXdbich6DhwuZiuLJsIHabl1H
 v/9m07/sB9NnLRWMAAAA=
X-Change-ID: 20261228-bose-qc2-min-mute-0c584e0c78c0
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, stable@vger.kernel.org, 
 Yongzhen Ren <yongzhen.ren.0423@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798497486; l=1669;
 i=yongzhen.ren.0423@gmail.com; s=20261228; h=from:subject:message-id;
 bh=oSwYEupLJwKOtvATJ27dM+v/ZhJxmfcl0/0zYHbsHA4=;
 b=SaRf4nxqiW6uxT6k1meEKGjgBYJUzhcwQV2wv68wxYMbYDcIaz7nUximZ5mAdt6GHXR6inBVo
 OFBB2lNA72VAXj4ujm8QBpQcXeDUz5kbROwD239Rpc+rlkzbj604hLf
X-Developer-Key: i=yongzhen.ren.0423@gmail.com; a=ed25519;
 pk=CRKAQZmSd7CkvlmfBRdisfFN44IjL3u1USea610e/V8=
X-Endpoint-Received: by B4 Relay for yongzhen.ren.0423@gmail.com/20261228
 with auth_id=2031
X-Original-From: Yongzhen Ren <yongzhen.ren.0423@gmail.com>
Reply-To: yongzhen.ren.0423@gmail.com
Content-Transfer-Encoding: 7bit

From: Yongzhen Ren <yongzhen.ren.0423@gmail.com>

Bose QuietComfort Headphones (2nd Gen) in USB audio mode (05a7:4083,
"Bose QC 2 HP (USB)") expose a 16-step PCM Playback Volume control
(0..15, -45.00 dB to 0.00 dB) without a mute TLV flag. In the headset
firmware, however, step 0 (-45.00 dB) actually mutes audio completely,
causing PipeWire/PulseAudio to cut off all sound at 17% system volume
and below.

Add QUIRK_FLAG_MIXER_PLAYBACK_MIN_MUTE for 05a7:4083 so ALSA exposes
dBminmaxmute and userspace keeps hardware playback volume at step 1 for
low non-zero volume levels.

Tested with snd_usb_audio.quirk_flags=05a7:4083:MIXER_PLAYBACK_MIN_MUTE,
confirming TLV changes to dBminmaxmute-min=-45.00dB,max=0.00dB and
low-volume playback works smoothly down to 1%.

Cc: stable@vger.kernel.org
Signed-off-by: Yongzhen Ren <yongzhen.ren.0423@gmail.com>
---
 sound/usb/quirks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index c6dbe5457..76d2063fa 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2604,6 +2604,8 @@ static const struct usb_audio_quirk_flags_table quirk_flags_table[] = {
 		   QUIRK_FLAG_GET_SAMPLE_RATE),
 	DEVICE_FLG(0x05a7, 0x1020, /* Bose Companion 5 */
 		   QUIRK_FLAG_GET_SAMPLE_RATE),
+	DEVICE_FLG(0x05a7, 0x4083, /* Bose QC 2 HP (USB) */
+		   QUIRK_FLAG_MIXER_PLAYBACK_MIN_MUTE),
 	DEVICE_FLG(0x05e1, 0x0408, /* Syntek STK1160 */
 		   QUIRK_FLAG_ALIGN_TRANSFER),
 	DEVICE_FLG(0x05e1, 0x0480, /* Hauppauge Woodbury */

---
base-commit: e98de5351ed1f153c653cd434b09554201607764
change-id: 20261228-bose-qc2-min-mute-0c584e0c78c0

Best regards,
-- 
Yongzhen Ren <yongzhen.ren.0423@gmail.com>


