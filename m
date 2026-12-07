Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648345;
	b=lyhWWG3jGZgCQB8HtYElmhSLQP8PIBok+kUPsycP7nQc/iBaJRSmEeKOUXi4Mz9t8lou
	 00zkqqsoTOiz+iKLn2qCqSF+vpqFK80KwovNhJL7ui80uaol2JiklC2duQlE8PD3XK7u0
	 tkKhAajuSCAJ0qSe5lv+WIGpxVw7UpD2/VX63Tefvwt1Z5Mt3ZC7c4KLhYTwwqIOkiHbr
	 5h0lQLxNMD8ufbdZUdpB2z0fvGgI6g5DBsCF2DdR83FGPAkyh4dS6Ibrwwgdcr5O/93Y2
	 EQHlsJme1h5diXGbrcqvZuT/cS4YYcw0uBq5m67P8Njk91YbxTc3VD6ExH2B/ya5OCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648345;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MY9Rb6qxyKavvHnB8iOKyje5YdbcQlfhire9Oyg6bQg=;
	b=GYb0IE97Ofdy3RgIk0ib5wBkkZ+T4sc1mKMaKXlPK1Kh/nbj8W1H8DaevjKIqgs0k7bn
	 sxOsTsODtCBvi1rCx0Rd2suWqFrp4Whf0z4zR/uq/XX2QJ0xilVfODnxOoa+7hxugjoTA
	 JsKynSsBuV7dNb/gw0gHpEhYCPtE29DBxXnVnsedEnpWgyaXYVXXTbXYznkplSu+oTOXR
	 57QJWTkRgpmQ56cOEBmbGoB0sWe9iIg8PJE9TubkqAXE5Wmu/HQkXe68Veldh3mN5jluu
	 A56QpAxx0j3esE5ZPsxp+LTOagXb/p9WpOKQsbrVVyMLxDqU4vkxQ3HG1Z6JYYZkhfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQMCl1P2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAEB9606A31F;
	Mon,  7 Dec 2026 12:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQMCl1P2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4AE41F0093B;
	Mon,  7 Dec 2026 12:59:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648345;
	bh=MY9Rb6qxyKavvHnB8iOKyje5YdbcQlfhire9Oyg6bQg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZQMCl1P2svQZH6BURedzM7OP0jxqDge3w/jxBB4Zm3WX9i33x2oVTlaWUzaDvHNrb
	 0Um1Vo0gbN6ToNNeB+gNSfVJAXxdmrTqUf40aVELE9g95ZUSww1zu5KX9+/JswyaID
	 K5u6BmYg+BdoqlCG27KBw4BKwFmEg7zvsPWJbdTH+exdvtbwc79jG4lnuoMEuOzpae
	 AeqI5txgf4zDeKTTdpgb8OEajcunqRMok+fiDG7hkhuhZh7pMk0uexd01/YXEG2dcF
	 2OwBLPLAWHtxGubD0IVfuZselAg22/7zyTSsYEwEVsSOtBn5urFhCkeut8W+oMcCnN
	 lxKy94EG+d3jw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Cen Zhang <zzzccc427@gmail.com>,
	Uros Bizjak <uros@kss-loka.si>,
	Rob Hooft <hooft@chem.ruu.nl>,
	linux-sound@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 5/9] ALSA: opl3: Reject 4-op voices beyond paired range in snd_opl3_note_on()
Date: Mon,  7 Dec 2026 12:57:35 +0000
Message-ID: <20261207125829.3434236-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207125829.3434236-1-lee@kernel.org>
References: <20261207125829.3434236-1-lee@kernel.org>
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

In OSS synth mode, snd_opl3_note_on() maps channels 9..11 to voices
15..17 (voice_offset 6..8) without checking whether 4-operator voice
pairing is valid.  When playing a 4-op instrument, indexing
opl3->voices[voice + 3] accesses elements 18..20 past the 18-element
opl3->voices array, corrupting adjacent fields in struct snd_opl3.

Return early when instr_4op is set and voice_offset >= 3, matching
opl3_get_voice().

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Closes: https://sashiko.dev/#/bug/linux-0e16be3b-13e2-4c32-9db6-b7426f0c93b7
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 sound/drivers/opl3/opl3_midi.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/drivers/opl3/opl3_midi.c b/sound/drivers/opl3/opl3_midi.c
index de611214cdac..36029e06c577 100644
--- a/sound/drivers/opl3/opl3_midi.c
+++ b/sound/drivers/opl3/opl3_midi.c
@@ -384,6 +384,9 @@ void snd_opl3_note_on(void *p, int note, int vel, struct snd_midi_channel *chan)
 		connect_mask = (OPL3_RIGHT_4OP_0 << voice_offset) & 0x38;
 	}
 
+	if (instr_4op && voice_offset >= 3)
+		return;
+
 	/* kill voice on channel */
 	vp = &opl3->voices[voice];
 	if (vp->state > 0) {
-- 
2.56.1.915.g69d5ec7298-goog

