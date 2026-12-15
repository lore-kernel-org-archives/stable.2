Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307360;
	b=YCD01cnaXANwumVpYckUbrhQmn2Qz8fGhHDKVccfbZzhzLhKrrLFxxuuDJ6MWAcumFtw
	 vc2rLpPmTZv/hjbrEBKuujs2NW178orXGqT4J8JE8Vb/Az4pbpSYed88anQNSrry8Jlzk
	 pM8KJb7VWFDNCrdEnwkzMsN7WYPai07AZm3i980pHghKZ6wpsoRepidJWmwGydUzdup7T
	 xxriYQiI8uVDe0cBAn2znaP1G1+zUlSiooofFTmT1pzW7VyxdHBFCCvsZ7OEsLg/R3LDt
	 ev7TE4sLNbvGlmZSMTeAJHAF9HQkfj8tqPw19nnY77U8lFwyt1FEMGXU/HcE2Ed1H2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aMz8scuMc7S2q1BpE41kYsZnAQvGT1dMKDJ3Ed4729k=;
	b=vLLel3DGSUPj05W3OtU57EUPmW8BVzifBzfu6SljlZIwRDrsjefT8P7vvQ7Z+33xjzUf
	 7caJDUSMS/NYotROCdlSSfAeYZJ2saiXqPtZ8pCgI54DIGDWdnzsFdZiLbhgKwYhlQSft
	 uX2mBMsDywg0/NyA+V9TPoiylEfPA9K9flWyPmtBrDjSIF2CNhDzjnfR3Qsu/fJ62TGYE
	 /umlyunvoLwHtXz6Z2F7r86pCoJK2vo8I8uXxWs8ig0sT0y1M9x/0ZEZ+ViSW107sVBV3
	 up06ODuvWewbU1lmceKjARyktjsu4s8N3JOKuxjSXOQP5cUxT6HL1zqPLVBSNb+wjKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jeyT4Jeo;
	arc=none smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5168606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 04:02:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5168606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jeyT4Jeo
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67be9601f31so322403d50.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 20:02:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797307359; x=1797912159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aMz8scuMc7S2q1BpE41kYsZnAQvGT1dMKDJ3Ed4729k=;
        b=jeyT4JeoXiT0ZwWVmNCIK3hNJLjnc3wWdXQl+p+6U0VJiDCvEWvTaR3JlZxwXdvSzz
         b2ig8LE1HeaNVhv2xVwT8AiZqiiIMcXRh+lq6uYEG7xMZYuGXF87eUIgVsXLAh+QK5xN
         4YLAXO0MQXhrQWCk92Eu2uL6GJDJKmL4aTc1mSmTnpT5deGboQU8fpOW+WtNLKQDTM6J
         HBec/VfQhY23T/dn9drXNWUke8R/ZUbuFmoztjNiKKSameffmLcAehwJKz98huddwlvg
         7Qj7r2e9SO5dnS8o6oIaAd3sSV59ACUnRkNpQBX8o7csslTuaMKh5ReGMpav6OLnOMIQ
         kebg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797307359; x=1797912159;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aMz8scuMc7S2q1BpE41kYsZnAQvGT1dMKDJ3Ed4729k=;
        b=Mpw4MaV4gfcqlCzwL3RXyMMomvgNKt0F1XS1+355BTWJdzTImpFGp956KgY/PSBahc
         W1/+cY8MuNq5LnGETlXp+pe2mz/fcYNp32dTnHil03DKJvM8gkYn8vcgUfz8Dh25z8Wl
         czkRKWhCmCIK3cOviX4OJJZ5EBjAd/Uj6uiqJ718muJTaBXxRfzzsap/v7eFFPlvVxHr
         MqPLi0fJ1KplP5Hh/bw8pSdtkSjzACa5/lmM9y5AQ0AGscGWtmMBN8AzA63NIfo9N8xM
         TCrtkPCpO/El04ioyIxzVYcVXmVylEjJV4NgAU/2tI+RIh2bY3ufZ7lnYOqDCywfF14g
         6eJA==
X-Forwarded-Encrypted: i=1; AL+hErHPGTpsqVzGYYq7/4PASm4dmYG8xapCjeet9/7r+CSiudEcEeCsiZrnkKUCPqn/GklMX5wzS1s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEj/qBNKIz5edIhCtYzT7kjeTBVeat7NZIwS0JuSRv8KipnV0l2
	QmTcuFn/Dzj+hDhqkuL0dSEITo9WiEHu/NsQtJHKulFeQm24yweAFVOc
X-Gm-Gg: AZFdTZcen+vTEnLFlq6izSlPDHfU++o/2uJl3n5dPi/NDm39nSTeZM1woTHUZxZ51g4
	ipaBlLlc3uV970Vn+v1bY5F2gN2mNIvvlE24XndLdqskYEP51+CcWF3pOs/O917zhqEAnHYNB7Z
	JAR/23vrcvJAk37zsnTVRWx9L+jWjnKz5CECoHC3KxUqGbV/ntoRpcquQKzDPt36USjDIAsaC38
	l/b0Hdh/DiOUuG0DXbeGEfbbFe2SKUCIOz27v1vMVRipaPj6a0lxruztSyqY2ppuZedktU2gNIx
	eEU37x4N6q5n9ry/pXIc9CKjgQWk8IradG+F7g+jqMQygenCy8Kj0lzAQPAcUAfCt9xKBC/DJQg
	jPIlwWidOjMnpv6aIOsCoXcwPhJUroA2kmLZ/KvH119m55VWUVR2INidk0OhiutI8DHUAi3k8r4
	oHKzZO8B2H0W4tpoq9f0A+lC8a2TC+Elgb3xzlwqq7IOGevMqvrNookOJeiqTMSedNVyOf4soSB
	IOk7Ale+SaSCvDK8M79E2HEKUP8rUXNUxXEV1M0Abgk3y6PBASbNZB+mURxy2Xt2s7uH7s0kHea
	8NfLUwt7uA5GMXhK4Gn8o8NCTUj/FxfNc1mL2wkwPBh8Urxbx0Y3ByT5q4B2evq0E8is0XfM0xP
	p1IAflEGiOq1CItfvH4rKHG8/TqLZfN+ywWnYc7pkQnUViZOH6MkIVcSJ5ZFexM1DY+0eKfIm7x
	ewj40HxIEqoWhVd5DxqM2YOm23wrWQHuI7pZeLCvO65Ce2xFiAR2gYzsJ3MSmERvQyGqcIuQTpj
	0mLynea6YfrH3/dEgEqxZewFKs+DjUqRSFbVA==
X-Received: by 2002:a05:690c:86:b0:8b4:f6c0:c80a with SMTP id 00721157ae682-8b7775ffff7mr37507517b3.79.1797307358687;
        Mon, 14 Dec 2026 20:02:38 -0800 (PST)
Received: from tokyo ([2601:c2:b00:663::c746])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8482d70sm3361167b3.36.2026.12.14.20.02.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:02:37 -0800 (PST)
From: 0xAtharv <atharva.a.vartak@gmail.com>
To: perex@perex.cz,
	tiwai@suse.com
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Atharva Vartak <atharva.a.vartak@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: timer: re-evaluate read unit size after sleeping
Date: Mon, 14 Dec 2026 23:02:02 -0500
Message-ID: <20261215040202.165948-1-atharva.a.vartak@gmail.com>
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

From: Atharva Vartak <atharva.a.vartak@gmail.com>

snd_timer_user_read() computes the record size from tu->tread once,
before taking any lock, and keeps using it after dropping ioctl_lock to
sleep.  A TREAD ioctl issued in that window switches the record format,
so the reader wakes up and copies a record larger than the size its
buffer was checked against, writing past the end of the user buffer.

Compute the unit under the locks and re-evaluate it every time they
are re-taken.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Atharva Vartak <atharva.a.vartak@gmail.com>
---
 sound/core/timer.c | 44 +++++++++++++++++++++++++++-----------------
 1 file changed, 27 insertions(+), 17 deletions(-)

diff --git a/sound/core/timer.c b/sound/core/timer.c
index 50e31827d9ff..3357a020b81e 100644
--- a/sound/core/timer.c
+++ b/sound/core/timer.c
@@ -2434,6 +2434,21 @@ static int snd_timer_user_fasync(int fd, struct file * file, int on)
 	return snd_fasync_helper(fd, file, on, &tu->fasync);
 }
 
+static long snd_timer_user_read_unit(struct snd_timer_user *tu)
+{
+	switch (tu->tread) {
+	case TREAD_FORMAT_TIME64:
+		return sizeof(struct snd_timer_tread64);
+	case TREAD_FORMAT_TIME32:
+		return sizeof(struct snd_timer_tread32);
+	case TREAD_FORMAT_NONE:
+		return sizeof(struct snd_timer_read);
+	default:
+		WARN_ONCE(1, "Corrupt snd_timer_user\n");
+		return -ENOTSUPP;
+	}
+}
+
 static ssize_t snd_timer_user_read(struct file *file, char __user *buffer,
 				   size_t count, loff_t *offset)
 {
@@ -2445,25 +2460,19 @@ static ssize_t snd_timer_user_read(struct file *file, char __user *buffer,
 	int err = 0;
 
 	tu = file->private_data;
-	switch (tu->tread) {
-	case TREAD_FORMAT_TIME64:
-		unit = sizeof(struct snd_timer_tread64);
-		break;
-	case TREAD_FORMAT_TIME32:
-		unit = sizeof(struct snd_timer_tread32);
-		break;
-	case TREAD_FORMAT_NONE:
-		unit = sizeof(struct snd_timer_read);
-		break;
-	default:
-		WARN_ONCE(1, "Corrupt snd_timer_user\n");
-		return -ENOTSUPP;
-	}
-
 	mutex_lock(&tu->ioctl_lock);
 	spin_lock_irq(&tu->qlock);
-	while ((long)count - result >= unit) {
-		while (!tu->qused) {
+	for (;;) {
+		/* tu->tread can change whenever ioctl_lock is dropped below */
+		unit = snd_timer_user_read_unit(tu);
+		if (unit < 0) {
+			err = unit;
+			break;
+		}
+		if ((long)count - result < unit)
+			break;
+
+		if (!tu->qused) {
 			wait_queue_entry_t wait;
 
 			if ((file->f_flags & O_NONBLOCK) != 0 || result > 0) {
@@ -2491,6 +2500,7 @@ static ssize_t snd_timer_user_read(struct file *file, char __user *buffer,
 				err = -ERESTARTSYS;
 				goto _error;
 			}
+			continue;
 		}
 
 		qhead = tu->qhead++;

base-commit: c283b6cbdd9cc1c8e658d629297abf7a8a309273
-- 
2.56.1

