Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795937270;
	b=yrELLmCVv9sE+vG1e/1fQI6QIMqlZVkxePabTmqAla5s1Vil/fWtnqiMT4rvwYW7Xn+I
	 XS2rWniOnafnXRbmpvBy2mF47Cf9B5VaB0FJ5OfezKyJUJNpclceTMeFg65GrZu7ds9UG
	 oYgE2fhySrghL3GOfcIDAh6P/K/tF8UWjxAKhawhc1m56P2wGs1MAqtV/L20icuyOES/N
	 lbJZ9jK8gHDr0ahENWsxqSlCaX2ntRP+4qjI9eT4cSYwIU2x27b5jcWAyhtBLPYtJ5QZW
	 kdnRvM3h7W0VIUyjY9+KSSz+Si9v5IxCM1tqAFA4WGXE+TDFYmiAJgOdN51W5gG7ssA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795937270;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HwpU6mMTJ/fTBI26HBiX6jL61hJo1ZguubtY/WmNfak=;
	b=kZGmW6sFvYPs54Hn7l//sBfANzAYtw61J76eF0BEa3m7NoErS4GCCIXxa/KbEKhys8pH
	 9ORBFqdpNqZako5tIzHa11X4M/0oEnrnfECfrWaplXLpZ2Xens+fH9bs9EnWXxg+i+h4+
	 shQMxACacsw6eBOVktWdgSGvsALjNm3vLWmGsV5fKHLxdzo7BkwB7Mqa/W2MomjUvt6tZ
	 WiNoucSEKeGnbWt0NvEFQ4CoJnRORqu70aW/NXaWZfwPKJ4avXVAkoT/GtPDbVZA5vNXt
	 iuGPoK7todnGL3NfPd+hWihdRIphrXWpJz55Ys7mUjWve7jvx9jqdM9CrwbQOyIjwVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjuQf1e9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 157FA606A330;
	Sun, 29 Nov 2026 07:27:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjuQf1e9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795937269;
	b=zFDWApr4TjoiOuzixW0WWlX5XZz4BnBsOGSBXeIfQE9M48gJdpW9QA8Tdh9VIKaImDa8
	 cSGpvOZRa8uqa4Nf+iRah8sfUpBUc3AIGwRLgGosZgnsYF3VB/dQ3BC0CQxxEkBrm9s9w
	 wRRYEsZxG7Pi+ZmciBQSYnsWTLb+0p/H2STbAYJMmASeRpUGmQvmmahd1ldZNYRcl3has
	 JgToNVbtkScFckeQEjs6yfQfNClD0W4B2V6J/sMKbCNLOH/sed/yZhfYCUOf2DoDci8M4
	 TARjZardoiOg2voSVW/Wws0ylcn3Bxoy6GiyZc9qjRVl8stoHYlndIbg4C5o7YCJp6g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795937269;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HwpU6mMTJ/fTBI26HBiX6jL61hJo1ZguubtY/WmNfak=;
	b=KP3smIJmvEWgozckDcHHgtUJAbe0HHliMyYtrOgZ4WEQRIsPDsCEWrAddcGf1qxQ6SUi
	 +wiJ3o3mQB1IT2ir4zD+JgBS3RY4G8wGjnhY6JhLqo68xfUDQq/DTbPav6dEuD+1FSvCH
	 f7ZkSs8zAGJy5HOxduUBZ3LXRpZJLVq2WbM4aa/WuWws0kBdtFpiO7+Q4LFkxWslciocP
	 Oh0HhtCh2itVBxZ8gIbcDbRvfxwXlfT4EXzy3tyFSUxjnAQMrTMkXyUG0cBUrL2ZIdW7t
	 6b1A3xR0R/+obTCVN2b1lzzGfqGIegojYA59yxHKyV7A0QfcVWhsZwq9QdPXNK/s0GQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7AF4D1F00932;
	Sun, 29 Nov 2026 07:27:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795937269;
	bh=HwpU6mMTJ/fTBI26HBiX6jL61hJo1ZguubtY/WmNfak=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ZjuQf1e9RI8o3RnZdo38exxPRvbQ+9PrL/6mX/F9eWFarS6+MhZm6Jy8XZBn1j8P8
	 1ISjskC+8AOXrXhB/u+fHV9fAWM75Iss5IScLbE48TVqSyfKyM0liM6aVqeGV08fGs
	 A/wsBouK5IS4o3XbKy83FXMhN0KtDw2qpRbdpM7fOZ4AtZbEP2eIjROmf8iz4cXtIM
	 KCK01ZuEvEFT0rJO8oO61rnIrZ8JxDHQ+pUc/3BWrRKTjnihWi5foAmQI9MCGFXSLk
	 z/8y8+ckRXmGoZ/rgscb5XVLCY6Q1vGA2MJsgcL0XQz6HPBNJmfoA17V0nAiWSfSzw
	 wl1QNtzcjTbJQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 088464E39B;
	Sun, 29 Nov 2026 07:27:45 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Sun, 29 Nov 2026 11:27:43 +0400
Subject: [PATCH] ALSA: us144mkii: Do not submit a MIDI URB when there is no
 data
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
Message-Id: <20261129-s2p-c02-v1-1-b697e1fe317f@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQyNL3WKjAt1kAyNdQ4NEIwMDSxNj00QLJaDqgqLUtMwKsEnRsRB+cWl
 SVmpyCUi7Um0tAOeKnIhrAAAA
X-Change-ID: 20261129-s2p-c02-10a2009435a8
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 =?utf-8?q?=C5=A0erif_Rami?= <ramiserifpersia@gmail.com>
Cc: Takashi Iwai <tiwai@suse.de>, linux-sound@vger.kernel.org, 
 stable@vger.kernel.org, Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795937264; l=1543;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=Xo3QeaO3jnQzVTvxm6jGR/FFZlKUW4AeCDTf3Ivr24k=;
 b=6aAW/X6VQYf3aPpLShPF9/1nWA3G7fvk+Ot4eiHPTdjjqOVRhqdNC07ipuS8cWa2Wp9IhgLux
 7FkfeqZZb23AIby4n22mmcQwwF/B1eVUUF8EbZRNdo3hZawbX9m3Xfd
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

In tascam_midi_out_work_handler() the "No more data" break sits inside
scoped_guard(), so it only leaves the guarded block and not the while
loop. The URB is then anchored and submitted with the previous buffer
contents and length, without its bit set in midi_out_urbs_in_flight.

Return from the handler instead, as the "no free URBs" case already
does. The guard drops the lock on return.

Fixes: 67afec157fe6 ("ALSA: usb-audio: us144mkii: Add MIDI support and mixer controls")
Cc: stable@vger.kernel.org
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 sound/usb/usx2y/us144mkii_midi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/usb/usx2y/us144mkii_midi.c b/sound/usb/usx2y/us144mkii_midi.c
index 4871797b1670..15299c27dad8 100644
--- a/sound/usb/usx2y/us144mkii_midi.c
+++ b/sound/usb/usx2y/us144mkii_midi.c
@@ -252,7 +252,7 @@ static void tascam_midi_out_work_handler(struct work_struct *work)
 			bytes_to_send = snd_rawmidi_transmit(substream, buf, 8);
 
 			if (bytes_to_send <= 0)
-				break; /* No more data */
+				return; /* No more data */
 
 			if (bytes_to_send < 9)
 				memset(buf + bytes_to_send, 0xfd,

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-c02-10a2009435a8

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


