Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798736582;
	b=LkX7+dyxkejoasymkJBn/dWBUswaAlN3SUzMNfbe69iad0+gSdnw4JxCnw37KDHuYQyV
	 PVRlq1hwrIWmRm2pFGPouWpyUKisdLBvcun8Ia8ValtNAqOv65DbpJFv4I3lcyvR1F2Jg
	 fAONkiA0J1kl4hD4YeyDVy/lQeGd0rH6ExwOzKtB9qe3U1MKP8DfC0S/3IKMHxasBzIK5
	 grleKL5t1XoG7RcHiuHXvgaCN3Q0hYVu6m8++J7JBTP8SEpZlua3+gwNs3KsuCfuReNzt
	 FYmFg3CYCSi5FM78uOLPdfQHn0EDOTbeD9ngMI19+wFXgjsPooX13u4DL6ZLO77+JLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=biEUFO9KjHO4C6HUuDDxbc3eHNUrfJfIa/ro37uH9T8=;
	b=I8reiw18cl29x5eUejfoBbJ+K2gE7vfu3f9kdNnZK2HfwLrUChxAhluXlfXdFmBZ7F0G
	 gYpSp4ZBlysPtZqlsHNZZTC/rJGaCEKp72t77Lw1EL45pKjCioSeA5+mNqy2HvTe3yRUF
	 qtacPYy/9EjsdM0FvpVc0FZpzUq6va7zTIjVGiGBq5qv8SA4joVRZL8K2rNrQz2WlaGrJ
	 zNEDKcxAFB//3n9gMTGY/G5NhEYENbKQzT0NQGheCj3yKjebLHG5UcitlpzWd07Gtlin1
	 mFT3GWBVRoWdhE5s60mVRxDZ6ZcVeXmiJHNu2EwQxBC1QG66U9ZXsRIbunVkQ1LFJiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gAwxqoKI;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FDA8606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 17:03:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FDA8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gAwxqoKI
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so55116735e9.3
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 09:03:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798736580; x=1799341380; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=biEUFO9KjHO4C6HUuDDxbc3eHNUrfJfIa/ro37uH9T8=;
        b=gAwxqoKIbQnPySokhvvPPO66BsrXJtR62eqPK33rnb+6i0vvJ2O2mQ6qdWhxZpfRUz
         nCi6FLUga5/+WUoGQkL2bC3jHsholvXKwgD1cUHvemniGBu+rQCmtcbUc48qYn8BsRqp
         B/QC8T1wSEB7AJI2ZY4EnSWozZ1gTmTXLtBhcPYLsczjO9+jPr31PRt+v2pnJ0N0CKDr
         fjca7mS0C+42esIX3HsUHLntkid9UjZPEKBEtlxZ+ds3ACHIL7Jj9JwwOWW8k52CBwhX
         NqI/wGsZ6H70aSsTKd+i9pgMFHcwGjidPWIgJ30OT9LgM4dGq2wfk3pMQw2EwnLJSiKG
         kjqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798736580; x=1799341380;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=biEUFO9KjHO4C6HUuDDxbc3eHNUrfJfIa/ro37uH9T8=;
        b=RWBLWXvr8ARbXhF+iPx1Q0q5Pqf9jBm3J1yU5g1zVK1FqnmVX2H0XAlrwf1RuWKTBF
         CqxLrCfERu3hlY++2nVCwOyVxZAEzJuue8GXrG6kX6ugYJKl+nCXszK2E8CxsFVjKjn1
         OHEuD0rffI2Nlg4eGgt0qFwPd2g7T3iCg4DSqc55ZwfhbNPnZAxoDQe9OYYaDfbtIsvi
         QTF4zQz9rwQI68K6Fo1YRd9y+UptapCJO5b4HH3avlQlGGVgPlvbDKY0j2k8oL0DdDva
         kF0vknfdidyp7I4IhyDLaxZWfn8HGKAJw/b62eOe9Nld3qDtRJZkFZwc0x57BX8hGqiv
         WItw==
X-Forwarded-Encrypted: i=1; AL+hErHINB7g4IyVRbITCGpDdBtS4GzH4Cyv4FfT8uZogr9cx7oDcTQrIFNiWaLD34ZzKEFis6AAKAw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJ2NwjtWpaqyN0KJHXBK7eNsrL2bRRO97KkM0kTt8CHNngpI+C
	6aTcY/+XD4BiZCtrwjTgJ3aI6xGAadFhCIoZXp2cJwH4FEPNgRpnpDKa
X-Gm-Gg: AZFdTZfd/D7lNYWdBBGfiokOzgPyYcu+nmTz4h3xv2tGuyJysKBlUmEEk2kHcLATfi4
	7uWiGj9VqbO9ft5J9tLJhDbkZP172438opuU8T+EWiFadrnMN/lv6I4UtgcLDUTDz5+nauiAEye
	TMGfnrmCVFIVlgD+3tYKFApaLrguGTOJNog96JAq2fE+62xn/A6quS9FAyIBj1xdbc7X4TxyA+4
	aiF/dAHbO05rEz+vpFeIMVFsT89CsLifKd1vdrOcyw3S4E9R8VRGQonXOhAPqbdg1PPoRK+Qry5
	W0ucSs3+WtksLBDwEopR16tWK4Kz7fE+Ks+OMnUet5GV6dIRvQ9XcPlAI4BpoohB8OgTWMwNtIr
	nw0UjU3/aZtYj6kB2k062MpznWgkS7LQOqzPOOXXoeSbqfUWgoxz0CtjxtRv8w7ra2AAJXwY13r
	Cp08IA8j+R5nk/0DnsZpV6y+6SxD9h++Dyw4XUN6eAP1yaigw/PNWJ2EnxeU5YGjeoLxeshW+Gu
	7o5xy4XxRhio6Wuv0C7KZH+QmaU3LycSf1HextqePUWAuszRwa+x4qJxNti8cFLFlBLMoXuqGRe
	bZF0/a9dDohrbTl9JWTg/w/vnf+5rGT/qzoM3U3guh1/wkcmBdnjukgueFlFNjWb4a60aOEqDa9
	2KiE8J5bIIWYxwb8lk21rAQdV25V/MDLni4jfepitsN58NPkSb/pssCX+u8E3oQsbynNcO72fPU
	P3897rW/XsVtT+E1ePMOaCsP8=
X-Received: by 2002:a05:600c:3b9d:b0:4bd:ca55:7184 with SMTP id 5b1f17b1804b1-4bdcf85be56mr467399425e9.3.1798736580265;
        Thu, 31 Dec 2026 09:03:00 -0800 (PST)
Received: from lentagoniste ([2a01:e0a:d30:80d0:d4d7:dcd6:d4aa:c385])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm587134295e9.0.2026.12.31.09.02.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:03:00 -0800 (PST)
From: Julien Barbot <julien.barbot@gmail.com>
To: dmitry.torokhov@gmail.com
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vi@endrift.com,
	Julien Barbot <julien.barbot@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] Input: xpad - add support for SCUF Valor Wired Controller
Date: Thu, 31 Dec 2026 18:02:06 +0100
Message-ID: <20261231170206.3133-1-julien.barbot@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The SCUF Valor Wired Controller (1b1c:3a35) uses the Xbox One protocol,
but xpad only matches Corsair's vendor ID for Xbox 360 interfaces, so
no gamepad device is created.

Add the device ID, including its Share button, and add Corsair's vendor
ID to the Xbox One match list.

Tested on Fedora 44 (7.3.11): all buttons, sticks, triggers, rumble and
replug work. After suspend/resume the controller needs a replug or a USB
reset.

This patch was drafted with the help of an AI assistant (Claude). I
reviewed it and tested it on the hardware.

Cc: stable@vger.kernel.org
Signed-off-by: Julien Barbot <julien.barbot@gmail.com>
---

Notes:
    Vicki: the xbox_gip v7 device table also lacks Corsair's vendor ID
    (0x1b1c), so this controller would stop working if Xbox One support moves
    out of xpad.

 drivers/input/joystick/xpad.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
index 06a68f7a9..c945530ad 100644
--- a/drivers/input/joystick/xpad.c
+++ b/drivers/input/joystick/xpad.c
@@ -313,6 +313,7 @@ static const struct xpad_device {
 	{ 0x1a86, 0xe310, "Legion Go S", 0, XTYPE_XBOX360 },
 	{ 0x1b1c, 0x2b1f, "Corsair Novablade Pro (Wired)", 0, XTYPE_XBOX360 },
 	{ 0x1b1c, 0x2b2b, "Corsair Novablade Pro (2.4 GHz Receiver)", 0, XTYPE_XBOX360 },
+	{ 0x1b1c, 0x3a35, "SCUF Valor Wired Controller", MAP_SHARE_BUTTON, XTYPE_XBOXONE },
 	{ 0x1bad, 0x0002, "Harmonix Rock Band Guitar", 0, XTYPE_XBOX360 },
 	{ 0x1bad, 0x0003, "Harmonix Rock Band Drumkit", MAP_DPAD_TO_BUTTONS, XTYPE_XBOX360 },
 	{ 0x1bad, 0x0130, "Ion Drum Rocker", MAP_DPAD_TO_BUTTONS, XTYPE_XBOX360 },
@@ -567,6 +568,7 @@ static const struct usb_device_id xpad_table[] = {
 	XPAD_XBOX360_VENDOR(0x1949),		/* Amazon controllers */
 	XPAD_XBOX360_VENDOR(0x1a86),		/* Nanjing Qinheng Microelectronics (WCH) */
 	XPAD_XBOX360_VENDOR(0x1b1c),		/* Corsair controllers */
+	XPAD_XBOXONE_VENDOR(0x1b1c),		/* Corsair controllers */
 	XPAD_XBOX360_VENDOR(0x1bad),		/* Harmonix Rock Band guitar and drums */
 	XPAD_XBOX360_VENDOR(0x1ee9),		/* ZOTAC Technology Limited */
 	XPAD_XBOX360_VENDOR(0x20bc),		/* BETOP wireless dongles */

base-commit: 66636b9305904d97a0bb8ef9bbee2a8619f80947
-- 
2.56.1

