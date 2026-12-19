Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668389;
	b=1ivcP1XvLkTo7ivrk7rKnZsuOR5jBE5/Mhlvln2jMTLneZrOiEaVKEg4nJc7Ljg+pxoH
	 nG/SbrJ1Smh2/75aUWaDxNZTD/wtcB9btC9BLEkHM1MMgxUsOWeWvH1QypldM0nGw6KN5
	 bDcGChtdBOETtitx0qegGbn4x3j01MHEgaUj4HpEnZ0aV0WAZtNMfQHV0B/mGoL1mJSqh
	 Sf7/HmIbpTgWnPX55++zhlgRWpNn0WlH12V15phP6YML+GC4VvQmBodcP5yn8PUBI1xcU
	 B078hjWv15vkOZeVtDIUEinaE8EMfy7nJOvRKbfFzIvV9rN8jMYuS50/efwNzkPUBOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bachpKpsTlZRp71G3xudYlZ6CQqTCvd9+08XqA89bFM=;
	b=es0N7GOM+q+CKXD2aLSpLNnIitOOzxCS5RCkNfdarHIqr0JjSjty1GuwmpZOUsFskfBB
	 NqgyIhh6uWHw43XgsAgwaIjcchEbQAa5gCte68IHPg6EV+rEE7S2yni2WKZFht0DQMILX
	 ahehzHkDDJO5pH0DuHxMGCdFQP2bazZpeN8sPi5OvFV8MDPSF5f55wg1TukY+ntjHnRib
	 /YTaZ/MWHJFAl3ELclMhCrVe5vF1D7HVc1TRIjLUWgmiJv0gq56s19jMmW2nS3pFE6u3D
	 B+NFmt+Mqg3I4ceuc5rOj1t9KYfBOkk2LRwCupAiHO18Pv5PoQfE4+JPIXmsilz0pmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=laIVeQ14;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE94E606A332
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 08:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE94E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=laIVeQ14
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f547c20a19so20737635ad.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 00:19:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797668388; x=1798273188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bachpKpsTlZRp71G3xudYlZ6CQqTCvd9+08XqA89bFM=;
        b=laIVeQ14xCU7l0jsdgI9WwS6/QiYVVQtFQeg53GrqZdTFXpY+NaQhCb8Pa8WNBiAZ6
         1mDVCeMj62e93Qplu1bdRDd2HfxOOwk1WTWTLF28PnrWLADmD3t5WHy6Ee4AwO0mVAJw
         ShQs2dZA71oU56pbx9aSXGeseTk56HvxTblRHOvQZ/DghicW+2lyaOHrs4OPLFkl07li
         S58hKC+5GJUyww7unwg9MuFcJCN7cUe9AiBcJ8xstL2zba49Bzm7+MAJiBDCoUUtin7R
         3pu8E9euL/WCFF8RD4LkGM4hcmnKKYRPXZKdEzfLcretpCkfAW2D1f2H/wQXY1sPIr3g
         i0jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797668388; x=1798273188;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bachpKpsTlZRp71G3xudYlZ6CQqTCvd9+08XqA89bFM=;
        b=TKnNtYYGWx+7/MfFX6u5FJa6TmSR79ZTlLZ/O+N+hkXB6TL0sB8xBWmZGJRnc1fgEB
         MJtYG81Xx+sZOm/sdZt37To/qCDp7L13+DPkeu2VAVKTzOcJYMGE2G9AJECbB3j6Ztx9
         CmXkZIbvthN8bZ8QsOhuN9m6oabQrNEvON+PJ5TrvMkLL6zDqXeQQISYj4D7xWmr7n9Q
         nbsD1LjNhgxceZmZqctpWQ6az8qOc7v+sloPbUSb2tfCfj76PeBQOeWz34Tro31Fqam9
         0qKMWVujmZnyxbcnbC3RLTOEWJaUZD9V2d5lbnox+1j/0KEEfQZC8o/wi6DB1O2t5+Uv
         UjcA==
X-Forwarded-Encrypted: i=1; AL+hErGDvr0CKDTf0USinOQ5phy18QtFeygTJP0rBvkwFbt5Pf1O6fXQYuyYQBa627/jeAfeI8pCtHg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKcUcDrdfdPPNVoHbDhp5X4cO4ArbeVO069bzEjhXT8hvluD2+
	qO4Ky56YAKQCNgQyfCq3paWLujQGicAT/HxeETkWCeNge49PQkC45idO
X-Gm-Gg: AZFdTZde3ntZSQYLR6AuDUw/mnk0EdNaxtFf60aUXnZGP8m2GfxAjDB++KVk2Cn5urS
	rt2u+W37psGmt+LkzPXnazsW+JJW3LMta5jBWO4+OcghjLCnLcQSwLVIWSSB8QJPY81Mhf0e57j
	ePfBye6g6MQUqSXdp8OOn6w6uDjyFeQBWsNNUpts4mp5TcqRYA0UME4D3vcuBe0YdR2Oh4dzP/1
	U1/O+ea4cANGnItNv64qUhX93nY/Wk2kOgHpGNfK8fKVovsDtf0aalLeGKKMBdetk4T4Rl29xyk
	tBZLwsb4Zes4IrCw5AmNZH/SrTppMEEmGFiKaC5SrLjyCU9CTJtTLEDiYLYzGaA7c1N7B7ot5VO
	ofRY9+03GxvfQisnnDDnBZzRL5Uil9XVvztkiLbu/ta/biqFb782/EbnxHmBoNCyq+GfhDGuerL
	6yKmyhXgKg/ebt8r/bMxIWxYIp+73QZBi3zJ1ShVmsssdw273xb0qsVeKhUL6kS9z1g4laIHEFx
	dfIkDkQehbQwkSaTLu/1b+Q2/Hcpqwlk937xrpGa3U0NeyxXi0g4NHSWQ/lBoLyCRxiJ75r/H+M
	yh/7os5hfUn3MRJK1scOv6PpgnhJOGWIyi3JVIUQrkR00ZE2a7G1zqaJkE0=
X-Received: by 2002:a17:903:3d05:b0:2ed:352d:c619 with SMTP id d9443c01a7336-2f590dc57a1mr8162255ad.46.1797668388221;
        Sat, 19 Dec 2026 00:19:48 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212a6dsm6934095ad.16.2026.12.19.00.19.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 00:19:47 -0800 (PST)
From: l1za0.sec@gmail.com
To: peterhuewe@gmx.de,
	jarkko@kernel.org
Cc: jgg@ziepe.ca,
	ae878000@gmail.com,
	mhun512@gmail.com,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] tpm: nuvoton: balance IRQ disable after a raced interrupt
Date: Sat, 19 Dec 2026 16:19:37 +0800
Message-Id: <20261219081937.720847-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

An interrupt can arrive after the wait expires but before disable_irq().
The handler also disables the IRQ, leaving its disable depth at two.
After synchronizing with the handler, detect this race and balance the
extra disable so future commands can enable interrupts.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 705c4ed06433 ("tpm: tpm_i2c_nuvoton: disable IRQ on wait timeout")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
diff --git a/drivers/char/tpm/tpm_i2c_nuvoton.c b/drivers/char/tpm/tpm_i2c_nuvoton.c
--- a/drivers/char/tpm/tpm_i2c_nuvoton.c
+++ b/drivers/char/tpm/tpm_i2c_nuvoton.c
@@ -184,6 +184,10 @@
 			return 0;
 
 		disable_irq(priv->irq);
+		if (priv->intrs != cur_intrs) {
+			enable_irq(priv->irq);
+			return 0;
+		}
 		if (rc < 0)
 			return rc;
 	} else {

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
