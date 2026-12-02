Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235172;
	b=n3gRPcfPRD5VQM6O0A8/O/e05cFfiZvxBcI0EHZHAyGp+q2hYHypXzSsDHlW6dCe7f6j
	 omitQZ//QOnv0gA9TcFBqN70TIlLyvs39yJmM2ila2qtJ4k0t1StQ2KLP70y4FwzEITko
	 jeTqNEtyJfbRMbCPqRst6n/yCBPKqUJ8x6E5eHJ+S6eA6p6+6TlqezRUPqvNqx53xUTQm
	 4MF8QDdU3MfuosY6zF+yP/CI8Amxg2RnESNpLGGs8IPVlSvR/fZJgm8+RhTWODgq7qURa
	 RMzi1IYPJ5sFv2Dc7lQy5VRZu0bx+bjhE9lEk3BVD8ZzcWJJn99two+1v0xak7hYMqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IXXS5SXjPUr9RoLXjTkHtNQsSaTnQ9JLmSQc/BRecx0=;
	b=t8RHcrt88jCMvIP2vvZAi3WfmpT107TUKg8kdZmhfjTCmOxbTt5Oi/4xL2TIADuIGeRR
	 yuugwXzX0FSkL133gn2UbBmdb2zOvtce4vietUketGgwM3hkpV/Cr2vWwTtQSOz7DwAKW
	 USFR0f6H5n96qLC/tOdl3ZsKIY5JR0PVQx+1iGTQJUlgOP5cYv2iQjrVk3H7m/tsatx3c
	 2Zq/VmlG6ZzR3IbnhhS/pJOQugeFVbPJBfNq/i6+Ckd1BNxaJNqjxt4TfZCoeLw+4oY7e
	 f5SNEuyzJ5zPG0Ukih/dVWEMSTEfES6+xRC9dV2Krv4QOFbpv9RahqmOIQ/SrOj9WGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ymioqZxY;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A659D606A33B
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 18:12:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A659D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ymioqZxY
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5bcdae234ecso9190233e87.3
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 10:12:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796235170; x=1796839970; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IXXS5SXjPUr9RoLXjTkHtNQsSaTnQ9JLmSQc/BRecx0=;
        b=ymioqZxYFhAW7M8kto5edSG7/lIwIIBhIDe+dMVkcqeq4jq4Bwuyrgrdhaz/5XvkZt
         2TbfRqNFe3aKv5NpXOWr6ASZc5A5U9WO4Xct+asVqZ3gkKopzmj/EsA6GWmABZDjNTGa
         3oLvP/iBIxpOLFxH9GF9icOI5gwsDVFBPmvm4UZbEhkEpXSwcvu0CUFsXsVx5qcN+PEN
         3SdL8Nh7sUiMhlXvB2tCqkasLKNpJoTPnnvwguCSCJRMobUc/Y/N0HB19BLajXaZrk1r
         KVAXYM7PGyWMdJSaoGtbGBc8VLz2Jm4w7sqopNxd30sXWNjCLNlGt5cI+fOhp5C6fwwm
         XEbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235170; x=1796839970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IXXS5SXjPUr9RoLXjTkHtNQsSaTnQ9JLmSQc/BRecx0=;
        b=HYbvU9LopfZbYp5v6AccS4FayZfgvjI57e9++9cwNWV23B9J58Z9CBi0lkO+vhD/1A
         hLuO9S7WzCczwCcGoneLY11TypV3rmzDq/LrO3tC+2Cg+NkPetmO5dsKlo4nwbEzPnv0
         3xNRoYYyT8b+kUSL2FpX9Fkdh49k8qxYxLNFoAzhAtyGLiTm56b3QeazNJbTI3Eq0WpI
         3shoBJn5NMZyLdxOZD1ODzSr28/3ZpeTLsoGeBT7+LOCfW3ItRJ/jD4qURLpoMhc3Fo3
         TgIvkQjPxtC/pu1KGtXxiQAkMO0dYEeYG3ewddcKKO/rk86YxOdlMbEW/2PcS18zxzk9
         wLvg==
X-Forwarded-Encrypted: i=1; AL+hErGYUXyVSrBcHEqy5GULDuGLrjZcjKxw4sAT/GQkB+xAxOueYZbjQeuGWCKML4nf0E8xVa6YLpo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DV9NbzUEshA6CMBxyYcRW/1n/it/dQmlCdqUmthtYh0ZGb25E
	xwQKUsMH3fGS5wRTAU6luZfX/QlImv6MlHqKHM2ndHG8hgTfx0F1/pZb
X-Gm-Gg: AZFdTZfb3ykx5/8C2Zf4LNUY6m+/U6f5L3jAJ4vA6jUUOQXQTBV6WCXip3uDkGIiwum
	Fg1hA9i3tZHRrQFE5QZaPRoHHMWYmQ34Bu+hIt0DioQ0GMEkIbryRwISuGX6JGYDBQDi41kz2QX
	MF+6qC6UNKSxuMZCXyC6oUXKQwfXAfRDzIkjALja6k06fIIzb2A9YdOu3Cjl2tgp99YDSXOGd4m
	n70bSan0kooqKXfYEZIxYqiHf+KDsZi6YAw0L+DvIz5FK+4jge+Kcj/345EUQ9lfp+kQrUIqfgw
	LdcgjcwvG97BUPTGRA/C0/J/U7TQAc1Fbjcq4l/tlFAzRIJKzXpRIOAp0XE4qemtVoMrqwCiWui
	tWeW03BQjwiQlSHUkCGCyJFwcl67Wm62KF/x+PDXwMEhf7Ri1hyqtzxENCIDs/OL5E4FUXjoI4J
	kH7F/HuUJAP8e057CkLZp2dTgmHpKhFhO8PcCDJ699Dmfvo1LiepTHo41UgqgLYm2lShABqlOkx
	4p0m4nnkEA1b+JOGvozgKdf5lmleWHRScBUvbyiYb+NUztxijv130O3jxGzM/A04tChVKFh5LSA
	Ifi1pnclNoow6LDpNdpLLAq8gbjsa4qdHxcDBc7S1xlXSlZLQiICN1eMeAF8+nR8Qg==
X-Received: by 2002:a05:6512:3042:b0:5bf:cfcc:5440 with SMTP id 2adb3069b0e04-5c1bc67eccdmr12709596e87.8.1796235169880;
        Wed, 02 Dec 2026 10:12:49 -0800 (PST)
Received: from v-nix (static.209.21.27.37.clients.your-server.de. [37.27.21.209])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c36b51dcffsm850790e87.55.2026.12.02.10.12.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:12:49 -0800 (PST)
From: Lee Volkov <voilthuman@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lee Volkov <voilthuman@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] ALSA: usb-audio: Filter invalid capture rates on Solid State Logic SSL 12
Date: Wed,  2 Dec 2026 21:10:12 +0300
Message-ID: <20261202181013.145045-2-voilthuman@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261202181013.145045-1-voilthuman@gmail.com>
References: <20261202181013.145045-1-voilthuman@gmail.com>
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

The Solid State Logic SSL 12 (USB ID 31e9:0005) exposes three capture
altsettings on interface 2 (EP 0x81 IN, bInterval 1, 32-bit PCM), all
sharing the same UAC2 clock source that advertises sample rates up to
192 kHz:

  Altset 1: 16 channels, wMaxPacketSize 0x0400 (1x 1024 bytes)
  Altset 2: 12 channels, wMaxPacketSize 0x0400 (1x 1024 bytes)
  Altset 3: 10 channels, wMaxPacketSize 0x03e8 (1x 1000 bytes)

On a 125 us high-speed microframe, 176.4/192 kHz requires 22-25 frames
per microframe. At 4 bytes per sample, 16 channels need 1408-1600 bytes
and 12 channels need 1056-1200 bytes, exceeding wMaxPacketSize (1024 B)
and causing xHCI buffer overruns and stream failures when Altset 1 or 2
is opened above 96 kHz. Only Altset 3 (10 channels, up to 1000 bytes at
25 frames) fits 176.4/192 kHz. Playback (interface 1, Altset 1, EP 0x01
OUT, 8 channels, wMaxPacketSize 800 bytes) supports all rates up to
192 kHz.

Filter out sample rates above 96 kHz for capture Altsets 1 and 2 on SSL 12
using the existing skip_rate path, leaving Altset 3 and playback able to
use the full rate range up to 192 kHz.

Cc: stable@vger.kernel.org
Signed-off-by: Lee Volkov <voilthuman@gmail.com>
---
 sound/usb/format.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/sound/usb/format.c b/sound/usb/format.c
index e2219aeb9..51e60928f 100644
--- a/sound/usb/format.c
+++ b/sound/usb/format.c
@@ -309,6 +309,31 @@ static bool s1810c_valid_sample_rate(struct audioformat *fp,
 	return false;
 }
 
+/*
+ * Solid State Logic SSL 12 reports all sample rates (up to 192 kHz) for every
+ * capture altsetting, even though Altset 1 (16 ch, wMaxPacketSize 1024) and
+ * Altset 2 (12 ch, wMaxPacketSize 1024) exceed their 125 us microframe packet
+ * limit above 96 kHz. Only Altset 3 (10 ch, wMaxPacketSize 1000) fits
+ * 176.4/192 kHz. Playback (EP 0x01, 8 ch, wMaxPacketSize 800) supports all
+ * rates up to 192 kHz.
+ */
+static bool ssl12_valid_sample_rate(const struct audioformat *fp,
+				    unsigned int rate)
+{
+	if (fp->endpoint != (USB_DIR_IN | 1))
+		return true;
+
+	switch (fp->altsetting) {
+	case 1:
+	case 2:
+		return rate <= 96000;
+	case 3:
+		return true;
+	default:
+		return false;
+	}
+}
+
 /*
  * Focusrite devices use rate pairs: 44100/48000, 88200/96000, and
  * 176400/192000. Return true if rate is in the pair for max_rate.
@@ -470,6 +495,11 @@ static int parse_uac2_sample_rate_range(struct snd_usb_audio *chip,
 			    !focusrite_valid_sample_rate(chip, fp, rate))
 				goto skip_rate;
 
+			/* Filter out invalid rates on Solid State Logic SSL 12 */
+			if (chip->usb_id == USB_ID(0x31e9, 0x0005) &&
+			    !ssl12_valid_sample_rate(fp, rate))
+				goto skip_rate;
+
 			if (fp->rate_table)
 				fp->rate_table[nr_rates] = rate;
 			nr_rates++;
-- 
2.55.0

