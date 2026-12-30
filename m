Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798614690;
	b=Xd+ERTqc6SdTaeJr66XjfTW2DKrpcr5FZn2dwgAfAtv21+gWpFcDCzpRjf1qplQ+X8sN
	 hIyxoFhtYxDw6KaBnpxGRxOBmCWKbrbYeAlU/BzI/nqNaFCDd2nXoddZtEsWMBMliujPY
	 jqmjbti1mv/VIjn20sda6HQx3vXiHxRLOo1geN5T/rxWdjLxKtyAIdBrUgEzov7nNSWc1
	 82vbCd1tuyFWp7JE5oz600FOVDQAQy8aPnGQZVlkj1a6YiNbQQbHAC2L9PYCjGKxpfsGh
	 t8Mesd0DQfTaFmNoo6p2+UHgef3BqQRLrpm/MjrOby0lacrIHYCdIzuBVqUgBjHrMDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798614690;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mUcK64ALU5Nltk6UYsmiaae+jspLe2IE+82Tnb+1G/Q=;
	b=fSB69Ein31Did1IM+UVylyeoT10UMwPPZOevS1fBUO1mvkmnzrdQ57Sn1lkdP2zjFLnV
	 HUVaQUZuH2xwsLAlqu0yaOPNWQlYkDPu3Rg99AUuBBX1mgTNr3oAQqIg9Pl3FLDQK1pXa
	 cBZjKKPkqmpuPC3s75dHR68QIOEBQvsMFBD0XUjjPvgEjytD/qY2HybWpOy3A3gvljuX+
	 wDojZ8OpetY9vJRm+8ylRhmsfwBE0Gefo4sFVUBShu8tHG2wgpCVHDyakxBqlUqpu+jKZ
	 L0DY/N3IdDFjMCvL9tj6yW0nXmqC7DGKpkc9V55tFg/k6ejmPWg6pZnOMOcPPt+XGMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nbAy/s8y";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D76606A695;
	Wed, 30 Dec 2026 07:11:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nbAy/s8y
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798614689;
	b=Cz4zFE10kwNt2RTvS2ZRLDMq8gnHxrSTA/vR8+7Vb6pAhhOyzkEBdr7sGcqR/V5NdJfA
	 H9JphKRH0bYgFLEgUYq/epSRUcBWBD2ZQKQCHXFyOD91lVVTcx3ul13KqBhfW3VFxF1UZ
	 w5EfZ+X6Dj1PbTh/5ezGrONLsZVYBB3bQmhG3ZVQ2tsmjERdYtCXG0Gtl+6SsnWg0t65o
	 QThlqYj+NT5V3Bm+eSRexGvQfYaPxt9B6pJBu1IX9NZ3z0PEaWBcdj94lOz5mUueFlvWI
	 Yu7r4RMQZT1dNMp2W6inGv/kspTewVZhJt6b98NGkoJ/mLVjz1S9cGOsXFMokpdKZKg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798614689;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mUcK64ALU5Nltk6UYsmiaae+jspLe2IE+82Tnb+1G/Q=;
	b=2E7aG6/x9FgInOedy8uHBuyyzt5j7RlUhbw8G4u0KyLCwgCAAtdIn4bqCAecaX4KJiik
	 Z1zcHMkzOGqJaihmwA1X2lWk5G++tVgwjfutiYms6X85KIatof/aRFCnYR/VngvVpF35X
	 8mhDrlK4lxJl8tgt3To22CK+tkjO3oFgqdG3jfBO5nhi36XObDh0sRYH5Rrp2YQQGa4MB
	 EgiQaKxkbRiVg3wGfQMvFI4Yt+fHdZvbyPNBy4rR6xhALXv0+Tj7Rgs8gatXI9O5itLN2
	 yXdMbRRhcl9IFdMfYItLhhtKAd7YW5Gp6b2Sve/ggxklQBlZmyZfET069X/XQ34/enA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 42AE91F000DB;
	Wed, 30 Dec 2026 07:11:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798614689;
	bh=mUcK64ALU5Nltk6UYsmiaae+jspLe2IE+82Tnb+1G/Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nbAy/s8yXjT4lCaX34aL2TR37UFugA7eOOyYabE8rikM51nq/H5U2/OMXT8Zaq+59
	 oU/6Nc+Ffi0kZTthR9Kkdi02g2//UdCIyP7PgLnxhiDbaMpkPByRp2x4EDFEw2BUQH
	 XtE8l/JO6Zg6fLeQnjrnIBySF2Wy++7Z1ZttqR6PC3Eh/7vCallyadYnXw1Fct80AF
	 n8KvIEfwN/scNDmlD/MV9mMWaTn3BzlhcdTZRCi2/g+h8zqu5lLkqmxCY51CKK4RJ3
	 5bFb1KFnctl6MIcy9yCFRaIPIU48N/LqAUiWuE9uVshF2CHrnRO4eUndtVX+B/MjVg
	 VNEqUNwEUx9IQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C169258A28;
	Wed, 30 Dec 2026 07:11:28 +0000 (UTC)
From: Yongzhen Ren via B4 Relay <devnull+yongzhen.ren.0423.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 02:11:26 -0500
Subject: [PATCH 2/2] ALSA: usb-audio: Filter truncated sample rates on
 ThinkPad TBT3 Dock Gen 2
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
Message-Id: <20261230-lenovo-tbt3-dock-gen2-v1-2-92ace57bc860@gmail.com>
References: <20261230-lenovo-tbt3-dock-gen2-v1-0-92ace57bc860@gmail.com>
In-Reply-To: <20261230-lenovo-tbt3-dock-gen2-v1-0-92ace57bc860@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, Yongzhen Ren <yongzhen.ren.0423@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798614688; l=2118;
 i=yongzhen.ren.0423@gmail.com; s=20261228; h=from:subject:message-id;
 bh=so0h38gnxz5zZzEIsNLyUpXqrXWUj9rabkabC5h33tk=;
 b=efzyYSeuojHKGIUtVx1rn7oE/NQlwtA4On1aln6rrDYgEjDWLaAl/98FMN7uPxRuSvmCfFL2H
 MMnjQjMUKWpBDyYbjKCkk+4ThtuJWvI8LkDdUDrgGfyY67rIu5CUJEl
X-Developer-Key: i=yongzhen.ren.0423@gmail.com; a=ed25519;
 pk=CRKAQZmSd7CkvlmfBRdisfFN44IjL3u1USea610e/V8=
X-Endpoint-Received: by B4 Relay for yongzhen.ren.0423@gmail.com/20261228
 with auth_id=2031
X-Original-From: Yongzhen Ren <yongzhen.ren.0423@gmail.com>
Reply-To: yongzhen.ren.0423@gmail.com
Content-Transfer-Encoding: 7bit

From: Yongzhen Ren <yongzhen.ren.0423@gmail.com>

Lenovo ThinkPad Thunderbolt 3 Dock Gen 2 (USB audio 17ef:30cf,
"ThinkPad Thunderbolt 3 Dock USB Audio", bcdDevice 0.95) is a Full-Speed
UAC 2.0 device whose Playback Clock 40 UAC2_CS_RANGE lists 8000, 16000,
32000, 44100, 48000, 30464 (0x00007700), and 60928 (0x0000ee00) Hz.
Capture Clock 39 only lists 8000..48000 Hz and is unaffected.

30464 and 60928 are 16-bit truncations of 96000 and 192000 Hz. Playback
endpoint wMaxPacketSize is 384 bytes (Altset 1, 16-bit stereo) and 576
bytes (Altset 2, 24-bit stereo), capping bus payload at 96 kHz, while
hardware testing shows 8000..48000 Hz play cleanly whereas 30464, 60928,
and direct 96000 Hz usbdevfs streaming all output silence. Because ALSA
sees 60928 Hz as the maximum rate, requesting 96000 Hz falls back to
silent 60928 Hz. QUIRK_FLAG_VALIDATE_RATES cannot filter them because
AS_GENERAL bmControls is 0x00 (UAC2_AS_VAL_ALT_SETTINGS not readable).

Filter out 30464 and 60928 in parse_uac2_sample_rate_range() for
17ef:30cf so userspace negotiates working rates up to 48000 Hz, matching
Windows 11 usbaudio2.sys. Verified with a rebuilt snd-usb-audio module
on Linux 7.0.0: stream0 lists only 8000..48000 Hz and 96000 Hz requests
fall back cleanly to audible 48000 Hz.

Cc: stable@vger.kernel.org
Signed-off-by: Yongzhen Ren <yongzhen.ren.0423@gmail.com>
---
 sound/usb/format.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/sound/usb/format.c b/sound/usb/format.c
index e2219aeb9..b34fa6bc4 100644
--- a/sound/usb/format.c
+++ b/sound/usb/format.c
@@ -470,6 +470,15 @@ static int parse_uac2_sample_rate_range(struct snd_usb_audio *chip,
 			    !focusrite_valid_sample_rate(chip, fp, rate))
 				goto skip_rate;
 
+			/*
+			 * Lenovo ThinkPad Thunderbolt 3 Dock Gen 2 USB Audio
+			 * reports 16-bit truncated 96 kHz (30464) and
+			 * 192 kHz (60928) rates that output silence.
+			 */
+			if (chip->usb_id == USB_ID(0x17ef, 0x30cf) &&
+			    (rate == 30464 || rate == 60928))
+				goto skip_rate;
+
 			if (fp->rate_table)
 				fp->rate_table[nr_rates] = rate;
 			nr_rates++;

-- 
2.53.0


