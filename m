Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796499214;
	b=oCDddq3dWNFIRbJvYXvo+VVORoHH5qx7nsXQv1jsQ4SDJZKBCljwZWWsXF/t9vHxVFGX
	 WQjKSqcihX5dWH+hAidT6SPcUZgYh1jh+SXHQbHA+iNBhYS/5kwMkn3IgGJ+h59kDuCxa
	 OP8+OSJLeSP72HGvMmz6lveanBL1XVrmWTzpjNNv5VC5VG0QeCZRa4jeLfei1YuXDzTqd
	 d2DMrkLJGIwDsymOe7u07/xaJnTd/qAtc5+P+iE9R00i5vRLOfPQfP3Geq7P6MsGf1Mp6
	 6uvnToK+SLFjPHWbcfCJHjesIeO/YS7V8k9pW9iONlmg6+Qj5SezzBpckDkHSraF6DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796499214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IXXS5SXjPUr9RoLXjTkHtNQsSaTnQ9JLmSQc/BRecx0=;
	b=tVEZf3xYoTqqAJnsURWtLtmPkc1EnvLWnx88HuKKvffZZQBrMJbqdapuXAM+TxVss79q
	 hhbfSRUpswlc4Wnoj85EKWDWiT3vxfqkjwGgn9yG0xd3GJmN5B53rUErLDK5ajwUkrs0F
	 HPgJUsk6A12SMVTlMUWHTPKOvnFU1D2Wv95XkWmVLkqTx2Z5Dmejm6lbVC78cSkr8Av7D
	 I/1MtwrbcoR8EyC7rlqlFmw232Bq1n1gFJir78Wn35TeJ6+SEYT87+Xdq2gXbHSPZ2PQ0
	 AAMvU03FIkHjA+GqzxZflPJ8q4U2MpKdhnEeOfwnd2LwZnL6V9VwbzmlIxQtvQzMYEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XfNFhuOf;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 357CC606A330
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 19:33:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 357CC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XfNFhuOf
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3aff86b9d91so18250221fa.2
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 11:33:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796499212; x=1797104012; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IXXS5SXjPUr9RoLXjTkHtNQsSaTnQ9JLmSQc/BRecx0=;
        b=XfNFhuOfCjps1K3ufpN3jlWcIIZ4bS96hy2/rzhdjFkp8indjUf805RLPoLl0iJT4W
         Z/6+gTZPk2iCq+fo0FFeEgf7Nq++1y5trdoYBwL+hbatNCWvBYN8CnDvcQyBQCfmc0y/
         96LO83JdiCIfKToD0wIC7lhNyHhXAqbktvBczGHFdk1uyi4Y1ZgkKz4SKbJqVzQY4Pc/
         nTRGS9vWfzvMDuhC3nYsjeJ/FWlMgCZOhQq7e545zdq2gPxCNEm0eMVvjfxj21hSNOf6
         FrRL/0RSXbaJof/dboL1su0w6RSqFZmELNawVH+dwZckF78pFi7F0a209MkI9d1jsgUx
         eOmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796499212; x=1797104012;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IXXS5SXjPUr9RoLXjTkHtNQsSaTnQ9JLmSQc/BRecx0=;
        b=fcFxOirGFnRTDcl1WGNJKAlxXybJL3UK7lNZEA0ovWANfSqGVkYWXdTC5e1Rxv+lR2
         uzfECig6Bz4QllkFiMvUH1HiOsbcU7ZowcBZ1hbutLhSCO9agmjM5993Chv05XJyefgG
         t01mAfeVagH2XgV67QXnxuhXcKSKxMykD0VpScicw2FdzlnF6HDCljKGt9iCNuU0tubn
         S8b5OXWy4TkCBO+KCAbEsU0hR6YOgt47wq1fvBt4JYOJ8YWJ7yIvjTB5NeOMu/XqgjX8
         wHu/XUpLoa2gprC2xrPgLUJegT0PwrWpY7LjJmjBuGE1eNw86TEaf/HSSbef4xcf+bYN
         FwlA==
X-Forwarded-Encrypted: i=1; AL+hErH4NOLrd8cWA5oD2HaLcQfZqU2FBoEX+5ke7aKhCbusO3othAgSHPUA47Is0KieTi3N5DSwqPs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsCyKjsKvpcO0t1+9p4wD3c4+Ff1JzRKkY8h9fbVNZIDLl2VYO
	i+ObS5e6LVQjflKGPcQ14FjwKkqgi85R38oobqVR8nKzcptBM5E3lar/fYXFYnNe
X-Gm-Gg: AZFdTZcWRKeEm2T5bvtO/JAvhV7Le+wWoN7X/f48vHZk+lvnHHC2oDYKfarZqzLGgb6
	p7B5/R7DgoPowCSFSQg8IIx7J+yA+uiwi3QNESF6c5eLomfLKoxr8rpkqmlg1txa8j8P1bQ80nJ
	CN3u8LPqkTfg0t+Cc5vRWV6KgQpfHXiz0289jRfGWvjPkJHdokly5X9uRmKwqOVS6WZg+pm0J0B
	11kdrMEzz7WSxaPZy395YyBQnYFSYWiuA8OftgF7VRoBIsY4r2Hv82vC7z9ETcNZ7CYuU+V55O6
	okgh/v0v1U+xontIvF+8r7MRKVC81v3d+Vk5Ea2GtHS9ZohOYEa/Fc5m5ByQav2gI479bhqGcDj
	Bb9+slKh664KyNJw2oc4ZLF3r/H9eqv1HEYqN1FlJFIr5vomFUtXkD6JzQiBZvciPx+VuDrFqda
	ZJpraWm+NOKznykb3OaBQpefRUcZMxm1Iy0vEEbmYaiB2IyCg9szOjdoMLs8kawNl13ADK4lbi6
	9FmNpF3WWxVTAy5LEVFPntmlp7x+dtTHONXjkUdrbaKaxeLsXBz6jUf+MPi/Nat6Ykrq0WPOOdI
	lNosUD4ovxGMp1F0EH9FnHcIvAaI5ajUeEnOeDnTcefqvH90tNgX4ys0Ohr/ZtHXaGTa+sW1LvO
	3wb55SIk/35w=
X-Received: by 2002:a05:6512:3088:b0:5c1:57d3:9f06 with SMTP id 2adb3069b0e04-5c3861858a6mr1392526e87.31.1796499212176;
        Sat, 05 Dec 2026 11:33:32 -0800 (PST)
Received: from v-nix (static.209.21.27.37.clients.your-server.de. [37.27.21.209])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0035cd9cfsm19865031fa.0.2026.12.05.11.33.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 11:33:31 -0800 (PST)
From: Lee Volkov <voilthuman@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lee Volkov <voilthuman@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] ALSA: usb-audio: Filter invalid capture rates on Solid State Logic SSL 12
Date: Sat,  5 Dec 2026 22:29:27 +0300
Message-ID: <20261205192928.27775-2-voilthuman@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205192928.27775-1-voilthuman@gmail.com>
References: <20261205192928.27775-1-voilthuman@gmail.com>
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

