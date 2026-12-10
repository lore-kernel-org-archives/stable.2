Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881593;
	b=O6WOg1amXDGB4fQCVBUTNHNcD2Ql8iVB6DmOTex/5V+WRFy/TF5oaCzVwcnRUr3ckyKA
	 hYnsfTXkBLbVE4dq12pcrws+/2QByb/Q6EDl83Vhzh2mZKp5o54fiqr86dxK6ckIRj0W4
	 jW6ETpzpXw/adqHZ5Q2LczpEKGctzt0o17jspWRjIH/24+ihnXo1GuvHnU3pKAUpmgqth
	 hu3/ewXaee7Dn1IbqKNPAlXUQERb4oh5+K1wcJAsorrAyZ8APqZ9i/jjz+Fjs1u25QsF+
	 nIYNuZB0i/Ko7EV15KYCTUNB9vT9tM84rs5ngbJE3x4A8kv3i54+kN5AUBk8IGiY1DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EqDwFrabk/spO2mZHwjhC9iAeMHpyMq2ouItcW4HhLQ=;
	b=Cinot3iZDoDprsHk1LwzXP32tRqBB05m0pdT3mQ6gGb9Lnaz3RvETI4essHj+Bd8m/Sd
	 KCnLopaL4fXdlaBRiex1eH86vjkGg1szN+qNHTC5ZC1bNYwyV8xBKnUNF+TKXOR5I0o76
	 mnZryAVibfH1BVPGRADnVQghGi21FVdqnj1OZbskBEn7WgDvNzDEer34U3IXRSLkcdWIF
	 Jj4p0WOY3QzT6owAfIsPHxZnIWahZc4yxpjIRimGIuyV0Rw38X9ZQ8ouiRQ6Ehh4HNqPo
	 5DId49PRqM6GO7AhZ/x3wTBrDUq1aaTapxSU0PblWLtbIYNJs1tTmXq6Mkfvq7DY9NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sVWx8gnA;
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56527606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 05:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56527606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sVWx8gnA
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7d88baba78dso523429137.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 21:46:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796881592; x=1797486392; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EqDwFrabk/spO2mZHwjhC9iAeMHpyMq2ouItcW4HhLQ=;
        b=sVWx8gnATDLtZPrTQcFifwNgIc4yf2CciI6hjzsKZheOqGr1OIgluLPkloke5PphyW
         7GJNbUuSqcZ0fUqRf4V9OSL9dNIhi+iQTiOL2jI6oa0dO7Zma9mfTt+NOTcoBvFQBLWF
         GxC5OHt0Rk8WO8u/6E1ryW0Ai1lQODQp9gu6c2iXnoA1IMrBsi+/Ksm1CtjKwKVSN3uf
         J9U947XwwMecZ5WHJQOrQlYkhEi6oaUUIjtzCFWEij5qrjO6AA/isTqH98gu5XJjxo0/
         zq1X6xnD/WPsjeKjTNQ39P6SPnzITy+IuXovnSxeWTeIzPp5sY47Qb5fJGdpVdTMReIu
         sylQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881592; x=1797486392;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EqDwFrabk/spO2mZHwjhC9iAeMHpyMq2ouItcW4HhLQ=;
        b=jutW0Xo/GfBVmr+BGPnNRXBqaH6YtJU7ILSyju9SNLjZSuHz3myrWEGRnrMkrZmy01
         Ox0JePP/tlhaY7s8R+uSfYz5JxQN6Aec4EqTc1ZsMVvx4ogTjxzaxqKo0y1AwNeqA9ZA
         X/ubxsOKeAdVJezMzuKh4ED72AxIy+l5ihxzRdGEo9u4BSaYFIZNZf26ejuiJPUV14Iz
         apcSxg0960xPOulQQqPe0MMp9wlNypfEkXKsGdyCb9YNaU5XSe1Og3whKMg5n2jPuF1V
         Q9pBP/L//cfORVpF3l5CJ2aH3bEzVr8Iva7SJLB0YTIBrB7RVZLUKm2xjMyNSvg3IjpY
         6X5w==
X-Forwarded-Encrypted: i=1; AL+hErHWZyHfqHMO6gzUpNcSuuYfUlnnQrnsALvE5Gdl+IzEQ8m+AcXvjatxbSLiX9J89yNZhTJfHic=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIYz90GOP6lPPv1wG95OTDlgawe+pxWTv7O2sxKFBTSJlGvKhD
	X8EIa1SPnnmLS189skvVNeEGjP5fSh8Ev+mZjXAXAe0qXZwczRZt2GlF
X-Gm-Gg: AZFdTZc98ZjQ+LQ599ofoKRT2mg6T/DCQNcZP/qJfdIZml/4/+OfPJJqvR5Z0hHWQFE
	kGca0t+CUa83Rb1cbj/a5K+cLOUWFQxW7n+8QMgQr22+kiriUKd5tvUOzCBBnEKwbpMSJuYOIPR
	pQbaoxBmQ20WR+zAms+pOjDEMhWnq8yMVad6/1MXhNq0mF7SmP3om+WuC2kSLCRV9v/xmBMA5sP
	tTyj7dlBuoUJa1BuPb5vBMZXsDjlmtgPRBzfE9uvqt3KaMRvfguglLH8Xpc0iCH8PBhS2oMnanY
	axPfjYgM93c4chZYZcxfvpZJpK9jlu+nV/f1OjWKGaIZq/LSHykjMPktV54l/wQC/G8uzprurC9
	/vuh/TsVrRVxvvt1OysQfyYOmAmjLxoSgMzEmJcwH++dzxFCkJZ0MIvLqxmpmEDd8P5iJuCqmhw
	xFfmlWZ+hPQNFesmJZaO2iSvfQmgww+qcFh8npCrRFsXcAEd2xj074ojMwyg1GPYntYbKk03INn
	xnD7Z+ozwv/nryB6/P0LQARqDDYm/MpMiuz/d/g4jfMKUvGnOdvjiuHy4JVrBChEs4gPD08U/ln
	RUoXG3xVjkSPhyrOSvIRtfEuoaGqC/VhgX9Kt8ynKBn8gVC2AMHjRKcAcIlSmb8HE8ky+UrJnzq
	0T3pvhn/MP63KZgc=
X-Received: by 2002:a05:6102:548d:b0:7cc:25bc:3b20 with SMTP id ada2fe7eead31-7db48ec8174mr2526201137.7.1796881592066;
        Wed, 09 Dec 2026 21:46:32 -0800 (PST)
Received: from fedora.home (bras-base-toroon476hw-grc-22-70-29-27-100.dsl.bell.ca. [70.29.27.100])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db4847de7esm1951239137.4.2026.12.09.21.46.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:46:31 -0800 (PST)
From: Seyediman Seyedarab <imandevel@gmail.com>
To: tiwai@suse.com,
	perex@perex.cz
Cc: linux-sound@vger.kernel.org,
	Seyediman Seyedarab <imandevel@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: usb-audio: Add QUIRK_FLAG_GET_SAMPLE_RATE for Razer Kiyo X
Date: Thu, 10 Dec 2026 00:46:28 -0500
Message-ID: <20261210054628.23447-1-imandevel@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The microphone of the Razer Kiyo X webcam (1532:0e06) is a UAC1 device.
Its capture endpoint (0x86) advertises the Sampling Frequency control,
but the firmware stalls every GET_CUR request on it, so each probe logs:

  usb 1-3.3: 3:1: cannot get freq at ep 0x86
  usb 1-3.3: 3:2: cannot get freq at ep 0x86
  usb 1-3.3: 3:3: cannot get freq at ep 0x86

usbmon shows that the request is well formed (bmRequestType 0xa2,
GET_CUR, wValue 0x0100, wIndex 0x0086) and is sent after the alternate
setting is selected and a SET_CUR has succeeded. The device answers
with a STALL (-EPIPE) at every one of its eight fixed rates, both at
probe time and when the PCM is opened. SET_CUR itself is accepted:
capturing at 8000, 16000 and 48000 Hz returns the expected number of
frames, so the requested rate is in effect and only the readback is
unsupported.

Add the device to the quirk table with QUIRK_FLAG_GET_SAMPLE_RATE so
the readback is skipped.

Cc: stable@vger.kernel.org
Signed-off-by: Seyediman Seyedarab <imandevel@gmail.com>
---
 sound/usb/quirks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index ab149b22778f..a0976c6c8fe9 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2739,6 +2739,8 @@ static const struct usb_audio_quirk_flags_table quirk_flags_table[] = {
 		   0), /* Doesn't have the vendor quirk which would otherwise apply */
 	DEVICE_FLG(0x1532, 0x055e, /* Razer Nommo V2 X */
 		   QUIRK_FLAG_MIXER_PLAYBACK_MIN_MUTE),
+	DEVICE_FLG(0x1532, 0x0e06, /* Razer Kiyo X */
+		   QUIRK_FLAG_GET_SAMPLE_RATE),
 	DEVICE_FLG(0x154e, 0x1002, /* Denon DCD-1500RE */
 		   QUIRK_FLAG_ITF_USB_DSD_DAC | QUIRK_FLAG_CTL_MSG_DELAY),
 	DEVICE_FLG(0x154e, 0x1003, /* Denon DA-300USB */
-- 
2.56.1

