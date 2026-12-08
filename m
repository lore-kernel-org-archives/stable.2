Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796712721;
	b=vJ05o3xE+V9G89tJZB3+V2QvCMOWw2NLYZMmWKp35VLlvHSPEver3AU1knyDiyOx4Sfe
	 wny/piJD0f+VzppNlGafAcGOmBMdPcfzAzIBLemrqDHweE6CQhIY/SHVZ9GI65ZjD8KmZ
	 A9GmVqJ3OP97gCiYg6U0ettGC5hS3fDrgWtAIWYfKHRu/TbCJpwrr07xSqPBtEwxajB16
	 C7ChhiQpNPYEZbYrwGBiH8EVtERjfDVjg3e4qW58CYbzni0LPkZ4T1NvL0BmwFgTqb95L
	 hX7IwgtAgGCG5rokNnwKXmMThjodDOoIbw84uZRFTaGpp8jZNQS44pc+tXSPEYpBj/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712721;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=redh7z/r4BngQYRfpMnBWKICH4ubAUcSEWLitl+ji7c=;
	b=i+jCOnvxa5jXiz2CYjV+w2TRiPVe8Qjgn3zPhvFXHn+cHBksPe732K4aYuLC4Y0qW1+d
	 lLEz5/x1BN6fcmUq+AfenjsUw28fjcLfS8Ce34nhPskjB1UPJ6jfx5bCa4j1TbEf+91dR
	 TWAB71xAY3CnlwEgerqnYkgiO7zs0PHE4NmAO65gzTMfOmsSuYuQHN1tX0nhNY7uCNdGP
	 rQ4y1H0GReIcWKhAIVb1jb6BMwhMggYH3zc+9N1efO/eTwYkjnlwVi5T7hRMvb51xgv46
	 g7hWCXdAZbcVmTThRY9CWQ0WTUVgZLJwXzy+PjUCzzpA9cdmByKlRmLweRbn6PN05/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b="GrKk78/P";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BEED606A31D;
	Tue,  8 Dec 2026 06:52:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=GrKk78/P
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796712721;
	b=0Ow4+9b7goTPIH9TCLAvc1zzR5YViSYDhRLkLm4K1W2JWmOFsoNh3aKu3q4bLOsWpPJO
	 3F1kOMbQ7nKmqGIxAeWXfwOHQbD5v4btyWNi3LyjTf/IPkZNagVLq51ILyG1qMx5mPrmv
	 u4wpytKVO9aSD04JfVvgANmZxkiTjgQ7GFcCEX6QmXjJ2VzmvoAJTDheJcB70VO8bLw5+
	 2FRgiZ0hTL3t8J4gKd7xj4oKtT6RwWoQ1H/dW0HuF7QN7Omwe/woujBni4fDhaPvPMLkI
	 BBLG/QU3aaKYgwx7As37s8yo8ljJs9p6lA7UU8qDO2Z+uow5cLoyO/rQDIvZTEOWgIA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796712721;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received;
	bh=redh7z/r4BngQYRfpMnBWKICH4ubAUcSEWLitl+ji7c=;
	b=OTMA3hmKr/ICkDn4LOqW+dDDnkfewN4UX/U7UhRLhwXHUZoAIZHQ8gL08jcJwRHw0wcx
	 QjXKPgrJJO/YaWY4JrhZoEBa7ZGg8iuorDPCuDCel0kx6bcCvaYvF2r+Y+5lEEQ0Z4rOv
	 +wgtgMoWIL3RVFl2K77ToE+O6d17ad7cjaC361OQ4HWSPD8EQcm0BdDY310YcTVrLkytw
	 VREkRjm20osjlOrt2UwldMorooAuAhh2YzWSlG5gAVtGZGoYQBFYdsTCOJevrwBIexRUY
	 G5gFvF359ZM3ozW7tUgXgppuSYm0Z2QyUM8zMIoBzDKSs9Ziypg2iKXddLKtbCjda0Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7BD081F0092B;
	Tue,  8 Dec 2026 06:52:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1796712721; bh=redh7z/r4BngQYRfpMnBWKICH4ubAUcSEWLitl+ji7c=;
	h=From:Date:Subject:To:Cc;
	b=GrKk78/P0yTVJBKrEiyoKXFguAjisMcGpKjSi57JFzjytb+xgY7YmT4y2F8ZpJgFx
	 uVn6p4D3x1e4SuBGcVOCv0fhsdbgcFVLS4kLl2gBuRcZVcwzKz55dSd5+5JdWwFX/8
	 5banVdERJ+L3AhWPgN73DMjt/FI0P86bjb+7YxTA=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EC7A5511AF;
	Tue,  8 Dec 2026 06:51:59 +0000 (UTC)
From: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
Date: Tue, 08 Dec 2026 14:51:49 +0800
Subject: [PATCH] ALSA: usb-audio: apply quirk for TTGK Technology ECHO-A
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-sound-v1-1-07249d6ccc40@linux.dev>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwML3eL80rwUXTMz05Q0S0tLc2NjEyWg2oKi1LTMCrA50bEQfnFpUlZ
 qcglIs1JtLQBpzwTPaQAAAA==
X-Change-ID: 20261208-sound-665df9997334
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, Kagura <me@mail.kagurach.uk>, 
 stable@vger.kernel.org, Cryolitia PukNgae <cryolitia.pukngae@linux.dev>, 
 zhanjun@uniontech.com, kernel@uniontech.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796712719; l=2257;
 i=cryolitia.pukngae@linux.dev; s=20260401; h=from:subject:message-id;
 bh=jQIdmbWnyfYh6ALz9JD9dWG/8wueCtYEfgSKgLUz18I=;
 b=atDQZq1c3mEx0ih7dMZ+t2Ax8NInIjghHHohZzzxev+e0utLXJa+mJPGIq4BoOPfETwoxvZxp
 wtWE3PqLDyZCbHYDRY8tMxiC5rucSWmpKDKIyoSMDw3U5oPYglpy6Ar
X-Developer-Key: i=cryolitia.pukngae@linux.dev; a=ed25519;
 pk=kF6wBkp7j9167keuk8Q9RvPgMRPuHlJztbLy0vbJ3K0=
X-Endpoint-Received: by B4 Relay for cryolitia.pukngae@linux.dev/20260401
 with auth_id=712

It(ID 3302:12c5 ECHO-A) reports a MIN value -15360 for volume control, but
will mute when setting it less than -14464.

Thanks to my girlfriend Kagura for reporting this issue.

Cc: Kagura <me@mail.kagurach.uk>
Cc: stable@vger.kernel.org
Signed-off-by: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
---
I suspect this issue is much more widespread than the number of
existing kernel quirks suggests. Many affected users probably just
look for workarounds on forums or IRC, rather than investigating the
underlying hardware behavior and reporting it to the kernel developers.

The ArchWiki [1] even documents this symptom and recommends bypassing
hardware volume control entirely. Interestingly, the device reported
in the referenced PipeWire issue [2] (0d8c:0012) is now covered by
QUIRK_FLAG_MIXER_PLAYBACK_MIN_MUTE.

Would it make sense to introduce a per-device module parameter to
override the minimum playback volume, similar to the existing
quirk_flags parameter?

This would allow users to verify the correct minimum volume without
rebuilding the kernel, and give us a more appropriate workaround to
recommend to downstream users instead of disabling hardware volume
control altogether.

[1] https://wiki.archlinux.org/title/PipeWire/Troubleshooting#No_sound_from_USB_DAC_until_30%_volume
[2] https://gitlab.freedesktop.org/pipewire/pipewire/-/work_items/1117

Cc: zhanjun@uniontech.com
Cc: kernel@uniontech.com
---
 sound/usb/mixer.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/usb/mixer.c b/sound/usb/mixer.c
index 7512df1c964b..696991ee1934 100644
--- a/sound/usb/mixer.c
+++ b/sound/usb/mixer.c
@@ -1292,6 +1292,13 @@ static void volume_control_quirks(struct usb_mixer_elem_info *cval,
 			cval->min = -10880; /* Mute under it */
 		}
 		break;
+	case USB_ID(0x3302, 0x12c5): /* TTGK Technology ECHO-A */
+		if (!strcmp(kctl->id.name, "PCM Playback Volume")) {
+			usb_audio_info(chip,
+					"set volume quirk for ECHO-A\n");
+			cval->min = -14464; /* Mute under it */
+		}
+		break;
 	}
 }
 

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261208-sound-665df9997334

Best regards,
--  
Cryolitia PukNgae <cryolitia.pukngae@linux.dev>


