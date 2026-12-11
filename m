Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994540;
	b=wQSgTXWV49kURWaK86jSQsiYTuMAdQUyNp6FTwILNoZiK0dHVfm+fFicd9oDcBBIntXa
	 nuFQ6ziffSyc9VT3uCQIc1gvZqbRlcWsWqPLkgm9vXT7z6P3TqW7YgcJytTle/hVU7EBB
	 +US3L6Z6Vlhc8yMHqB6Sd1fJvgtw77pIOSqFpkKPMPfcDOfG/NXsPvtNYWge3OxTIhXH6
	 vQEO8FWgPCzjz2dKW1E1E41iSMDxQzG1wC08CHNSiuRzIIljTQxKJs/VMuq5lEVjYfFqD
	 DnInfeLEFP6HVuV3VSxZXNmRqKt/Oq+EzADQuEBRHqaSFzDgnmIRwkJramtgW4Pg4UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994540;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tO+GLyHfhyT2wAUF2zBX7pvqE+6KpAetIXzl2BujbfA=;
	b=Q/zkc+kD3une/vaPXds3mME8FWIgNmwS5QCV8XW4o3sCEtb3J2lLRNDlBPwIv2KjbYgb
	 X7MnYb3LI/KV/BZvqEgYwo7khBKyBC2jF0eV+1y8nja2PodMn/jzJQOc4KehZou/ch6s4
	 jutLdlhdVGj0E9IHH5G+Ez+WXxoUSXKYd3/Gp0cpFbR9wo972PxUINyqFFVOJc6MC4zFj
	 3rKlZzrOPzIZQ9CSiLAmiosqICiL63VQWpYrDtJt3qmjWY1KSF68VY4kRBfNFrQ+P5BYD
	 SW0SS2WPwQqDLEPZo0i8oEeUcLJxJ42WU3Xam2qjgWnfmwi4CzFRbIza1r9ZANKXeiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VAe23LGw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1986606A31D;
	Fri, 11 Dec 2026 13:08:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VAe23LGw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A25C1F00A04;
	Fri, 11 Dec 2026 13:08:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994539;
	bh=tO+GLyHfhyT2wAUF2zBX7pvqE+6KpAetIXzl2BujbfA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VAe23LGwccJRoV5VJbKfA3Vu9zAt94nz0zQo6P+H+kI4K6hvcnElqzLZF1qlMAx2+
	 /eeXGXtvomJmcxIlx80r97qTdjjJG4Z7s1uP8UecgbPU+hfH8f0OiPKlW+oitl6hY6
	 x5aqDMXA//OdeaYKOtOH8wZkL93VJo+hENdGwz7It8NedoJSv6Bf0JnE3CL2z/vhdW
	 T7glBx17rUeG+bAK8SmrL4nDLah3WmFv5b45/33IWJBY4vH36XDx3K51Wbkkp2xD+T
	 oqM1uqWEt4KMjgvbtGo21cU9CllJSRYq7fjewjXBdzwRB7f96Lv42LfE2ETVf+Xvd5
	 9nNULqJzvFp7A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
	Markus Grabner <line6@grabner-graz.at>,
	Greg Kroah-Hartman <gregkh@suse.de>,
	linux-sound@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 02/11] ALSA: line6: Reset only the prepared stream under its spinlock
Date: Fri, 11 Dec 2026 13:07:11 +0000
Message-ID: <20261211130835.3757133-3-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211130835.3757133-1-lee@kernel.org>
References: <20261211130835.3757133-1-lee@kernel.org>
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

snd_line6_prepare() uses a shared LINE6_FLAG_PREPARED flag and resets
both line6pcm->out and line6pcm->in counters without holding
pstr->lock.  Preparing one direction while the opposite direction is
active zeroes the live stream's counters concurrently with URB
submission, causing wrap-around underflows and buffer overflows in
submit_audio_out_urb().

Remove the shared LINE6_FLAG_PREPARED flag and reset only the prepared
stream's counters under pstr->lock after line6_kill_audio_urbs().

Fixes: 705ececd1c60 ("Staging: add line6 usb driver")
Closes: https://sashiko.dev/#/bug/linux-e2b6113e-42ec-41b4-a0bc-16e25f55ffa3
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 sound/usb/line6/pcm.c | 15 +++++----------
 sound/usb/line6/pcm.h |  1 -
 2 files changed, 5 insertions(+), 11 deletions(-)

diff --git a/sound/usb/line6/pcm.c b/sound/usb/line6/pcm.c
index 34d68a9ce328..620a185a3f8c 100644
--- a/sound/usb/line6/pcm.c
+++ b/sound/usb/line6/pcm.c
@@ -258,8 +258,6 @@ int snd_line6_trigger(struct snd_pcm_substream *substream, int cmd)
 	struct snd_pcm_substream *s;
 	int err;
 
-	clear_bit(LINE6_FLAG_PREPARED, &line6pcm->flags);
-
 	snd_pcm_group_for_each_entry(s, substream) {
 		if (s->pcm->card != substream->pcm->card)
 			continue;
@@ -646,14 +644,11 @@ int snd_line6_prepare(struct snd_pcm_substream *substream)
 	 */
 	line6_kill_audio_urbs(line6pcm, pstr, true);
 
-	if (!test_and_set_bit(LINE6_FLAG_PREPARED, &line6pcm->flags)) {
-		line6pcm->out.count = 0;
-		line6pcm->out.pos = 0;
-		line6pcm->out.pos_done = 0;
-		line6pcm->out.bytes = 0;
-		line6pcm->in.count = 0;
-		line6pcm->in.pos_done = 0;
-		line6pcm->in.bytes = 0;
+	scoped_guard(spinlock_irqsave, &pstr->lock) {
+		pstr->count = 0;
+		pstr->pos = 0;
+		pstr->pos_done = 0;
+		pstr->bytes = 0;
 	}
 
 	return 0;
diff --git a/sound/usb/line6/pcm.h b/sound/usb/line6/pcm.h
index 21e550948cd8..5330d1775e25 100644
--- a/sound/usb/line6/pcm.h
+++ b/sound/usb/line6/pcm.h
@@ -75,7 +75,6 @@ enum {
 /* misc bit flags for PCM operation */
 enum {
 	LINE6_FLAG_PAUSE_PLAYBACK,
-	LINE6_FLAG_PREPARED,
 };
 
 struct line6_pcm_properties {
-- 
2.56.1.987.g2ec0ab4260-goog

