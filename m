Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498830;
	b=rjBZM4xZuzfsy8Q0mpTYnq75eRu9mjzSSzM/W0FhbagODisfa6e/7XHzjtz7i15Ly8tk
	 SfoCy7013AWszY62L1cmzjIjK32QnzJnDsQY/ngJWnkBWTcefzd0outcVeSJ25aBt497N
	 dBKpPY4/CxQmuFbZTwtPU055HRLe8oIPOhpzaZHf57iR5NLXTcKn7alT0xat0f9ZcGA0t
	 k5zuZ9d0ZeFeRtv5EERHGQYjaJJjtxcF9GA/ko9dHsEuQkqe3LdBlWtKm8/NYvGh0GHEa
	 9sLKJKtwiCP2NSMHqdyQIYCInLVlodtCE2Ofp7rlI53ZZlTGRW0qUEt41KiCd895Vyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3qf3ky+LZfYsgSWbwHWDgRt/YUCHsDAs7E2Hi6gTKMI=;
	b=ieV/vU4WdoGPehmuu+rELjqhl6E9w7PmDMaq/jyCkZE8jqUiAaOHv+JIB43IRyVyoK0g
	 SUcWMWcqNvjV3A29kjJxsqyigBkRjmjHspsBtypqQO9yh0bzIfx6cWF72xnLvAXPE4Von
	 +hytkRMuFVdeaI2llOVR1bcpz3+OAUAKcCrSCyFLb9kcu2muzDtmIMTivUPa3U8FsOMlP
	 NGobv/zKk41pQ1aZACfbkN7W7ds/yA7IC0mF3plYsQWYMz3wRbx9jj4ltmKM1GN6JDzBp
	 43fIDlIb+LteXAwuqSuXXOG2zPzPZlR+3O+U6XWKikNyO4iKFZkJM2oHjblc4R3Epkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cdGTENzJ;
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0061606A697
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 23:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0061606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cdGTENzJ
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3c334d36a4bso44861511fa.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 15:00:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798498828; x=1799103628; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3qf3ky+LZfYsgSWbwHWDgRt/YUCHsDAs7E2Hi6gTKMI=;
        b=cdGTENzJ2UiIj+ijG3RDoaEnac1Sqmbhs3h8nYjSO1Vp5eanHd+bOLMI7tXz1hk0Mj
         akJ1FMPDZx5fMP9uUoEGoebyCdTfNMxa9cOSfPAx6Gsfpdvy0rJxYM3f8FIbXubRXW8h
         7KJHSho/zruNsHkKMUpr48MAqqmhGlyTeuGWO9eI4alMeF87Xos0KkdwPMZ5xAycbkQ0
         l1bgFcYRWY61lexpiQY5FSYfsduatUY2bVq346dQnmTQmpIVRB+eI1glaujMqZukGCIe
         x/lAjfOi/gf/yVpPseSoiEFmmDPFtbLTT/Vih7fNG/TRhHnMouOeB/lnNbkR300vZQWS
         5nNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498828; x=1799103628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3qf3ky+LZfYsgSWbwHWDgRt/YUCHsDAs7E2Hi6gTKMI=;
        b=eM//nolg+Zkl4vjzoGtLbR0mISGHQGW/R2m/e+sMmnV6ZMMIVwheE/ZhJk3zh655iM
         dfvgaDfhO7CNq/LLEeAneM9rFDZEYzUJGqtbLvL8J2LJlxBy4ZgZCp0J0ICYAVj9i2OT
         s7xFg3QtSzwgyEjiJazN/e8DR06/8xGe2d8Vs0FwHBr6xj5ZZuF9f6Ab3Tj5S+qK9Ud9
         cbtFxzCv97lNpGkt01lH75Ie1Lm9+FyaNmPO+OLNOcFRLwIF1VRO8sx4Wf/6N0a2hnd0
         4IUCHXcZ0IQyA4aDmF6xZfdS6lFKqCV7eiVAcYpU1LjwxtqJEFwlWMQroP5BvkQuF7UO
         4zHw==
X-Forwarded-Encrypted: i=1; AL+hErEv4u/OPv5Zvw4VnQZ12Xp9kX08owFR6eTuFkQ2PPisrSfXzOxbordS0hfgA2goivsD86g4crQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGA2hXZhpnNS0uCtDiM76hQQB9QJzgpF2QqwyWqNqPDaj1qGmoC
	oGQljgtGz/zGo1FKsp7aUdu0/ZoLxsWPyBzp6+aMyx98J4neYP+TWcnC
X-Gm-Gg: AZFdTZckuR2EaTc2T/njSuYeGeY56SrP+xxvv8NxVdP6P4wLvpluDwQGU3cJaTARdYf
	Q9AD4enlVpnVfHyJKnUo8xTvwcBt4nynp3Yk9PLbSsx3EtfdEAkWVBiVMaAAPNRoGLaOiD8iTMz
	hwacxIO17uREzddPb2CIdpQJaRD7TrReeBfy+/tlo6fKYwFrtQKjrap9vSLL3/yqy25WVQMGqb6
	RYdopL875PvW1jmQPd9fVdQRnk/X4pM9cXbuLA13wPOgpTHh8t7etfowriNJ5N8gUZUQdxiZs5s
	58UEiyxC0V9NvapYYqTCm8N00IbPp4bear5HevxhCKOl+GiCHKcxGq0nz2NVbaw13eCjMEPJyOl
	Sk3i81RHYT3Vr5KgXUPU+xhwMftFc077NKqor9XhXFMh5enIUw/8exOuUNLYdTzKTqt7x/8PLz+
	b4GYgjNwhoKmDfJXJY6vQxJLVGa4Cy6yTR3vck6iRiUd/RngiGCWLEEY9oMlCiyHKpiz6jyRjGb
	G9A4Rcp6pG78j0fXDVPhatbSAmsuVchLeWJVqXTtOyWiWOzNky2PM26pVF2fzKcA2okfTroAlty
	5cd/QwKO1xYQ7Vl4vmfNI6bhE2xVSOERnuEBifFDtRx1uHX6OuEcNb2mp+MeZHNJiiyQW0ZcMdO
	25LjVhjRLC+SJKFgFtx0+a5H2wz3pik39su5wCVyAkhVLKlWpdKzDF2xYeNgzQzNgiy+1EsBQ/1
	q9okgM6Z1upQ73mgfK
X-Received: by 2002:a05:6512:2246:b0:5c5:8672:f6ac with SMTP id 2adb3069b0e04-5c5a3d07c8dmr4346901e87.43.1798498827865;
        Mon, 28 Dec 2026 15:00:27 -0800 (PST)
Received: from nitro-v15.taild78ab1.ts.net (28-74-201-46.pool.ukrtel.net. [46.201.74.28])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a040sm5551209e87.68.2026.12.28.15.00.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 15:00:27 -0800 (PST)
From: Oleg Kucheryavenko <oleg.kucheryavenko2018@gmail.com>
To: tiwai@suse.com
Cc: perex@perex.cz,
	kailang@realtek.com,
	nguyenthanhnhat397@gmail.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Oleg Kucheryavenko <oleg.kucheryavenko2018@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] ALSA: hda/realtek: Don't restart HP JD at each runtime resume
Date: Tue, 29 Dec 2026 00:59:28 +0200
Message-ID: <20261228225928.17700-3-oleg.kucheryavenko2018@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228225928.17700-1-oleg.kucheryavenko2018@gmail.com>
References: <20261228225928.17700-1-oleg.kucheryavenko2018@gmail.com>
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

alc2xx_fixup_headset_mic() restarts the HP jack detection at
HDA_FIXUP_ACT_INIT, which is also called at each runtime resume. The
headset mic pin reads as unplugged for about 700ms after the restart, so
the microphone disappears and comes back whenever the codec wakes up from
the runtime suspend, e.g. at starting a playback after 10 seconds of
silence. On Acer Nitro ANV15-41 (ALC245, 1025:1758), the jack input
device reported this at 4 out of 4 runtime resumes, and disabling
power_save avoided it.

Restart the detection only at probe and at S3/S4 resume, like
alc225_init() does for alc285_hp_init(). COEF 0x45 is still restored at
each resume.

Tested on Acer Nitro ANV15-41 with 7.3.11 plus this change and the
previous one: no jack event was reported at 4 runtime resumes, recording
works after a runtime resume and after s2idle, and a headset plugged in
while the codec is suspended is detected. The other machines using this
fixup were not tested.

An AI coding assistant (Claude) was used to analyze the problem, to write
the code and to draft this changelog.

Fixes: 097bfe692361 ("ALSA: hda/realtek: Restore headset mic COEF and restart HP JD on init")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Oleg Kucheryavenko <oleg.kucheryavenko2018@gmail.com>
---
 sound/hda/codecs/realtek/alc269.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index c1ea5093462a..4a331ea60138 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -4076,8 +4076,16 @@ static void alc2xx_fixup_headset_mic(struct hda_codec *codec,
 		break;
 	case HDA_FIXUP_ACT_INIT:
 		alc_update_coef_idx(codec, 0x45, 0xf<<12 | 1<<10, 5<<12);
-		alc_combo_jack_hp_jd_restart(codec);
-		alc_wait_headset_mic_detect(codec, 0x19);
+		/*
+		 * HP JD restart makes the headset mic look unplugged for a
+		 * while; do it only at boot or S3 and S4 resume time, not at
+		 * each runtime resume
+		 */
+		if (!codec->core.registered ||
+		    is_s3_resume(codec) || is_s4_resume(codec)) {
+			alc_combo_jack_hp_jd_restart(codec);
+			alc_wait_headset_mic_detect(codec, 0x19);
+		}
 		break;
 	}
 }
-- 
2.98.0

