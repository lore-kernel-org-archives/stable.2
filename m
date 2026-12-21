Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839592;
	b=myvvh8uTpPp4PnhAIQbJFe55qDH3VaHfPWAfgFwH5TbV90KLFvskLTbIRSfN873svZXf
	 Qbz6/GxI0Bj5dCewxaJJt9cPJ7Lrkv7hvkX6gNFx97utQpDC9TTcYnCY0ZtI2POL/j2bW
	 bjdfjlWSyFy856LdHRBfB8lllcBF1D5c7dFlmNvL0pmUv0cMOGyU4ZZ5P1p5+RZ0wxMdf
	 HNbcEHKpJPQgz9hRyV/4q21Lp5uOZQnglPSxi6oCY+7bSp0Tb9kvl8Kjh0zNRJNR36T4y
	 +98bI5WSjsU5jUTcEZQC1XKIXIC+pIB+M/mUCRu2jqV/v/UunKIyRKkCTUi6FYuSmcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zWa1YVa0x/LEo7klWov8Rd96lS5igd5ugz2usgtVyaU=;
	b=vk/Q+4w7Tsirieep/mWFoRd/UVJYAUo1mej1En3NBdbLdiF/SNEQ+8V97fZKZuIGnKss
	 fvhS7QkE/2kUfzu6GZCh6rBYrdWhTjpPqGbcnY+wjcNWILbXoXrdUEHQaKXgfaA3/GaHZ
	 6iE7/1I/749FVx6WdFYUNwR5fJau+6Sq6PwBrPIsC9/fhfmznjInv4qj/7WNQowMaVQVx
	 R7jZuLJSQcPTxS/X7MVD14OqB7Povl30mfU4l5rvf+wmvbVTm05JAc/lOG8G8F8kAWEOt
	 w9np4Sc9cPNwlHs0ZVhyW4tTWnGJBtwh3fdnv9A26A7xgHlUFTYUmkIXSuMWRJbv2zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MLtpI5z1;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC7C06076B6F
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC7C06076B6F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MLtpI5z1
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so29631635e9.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:53:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839590; x=1798444390; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zWa1YVa0x/LEo7klWov8Rd96lS5igd5ugz2usgtVyaU=;
        b=MLtpI5z1QIfoN/l+bqBFEq094tsebzEBNZzmn88hN7ogmO0N9ALQ5FRjHHzr4go9zM
         MA3XKZ+Y9fk+/kkFqUWa4nLMsqHJ67q2Ln8IkxpsWJNo1yepHvNBWo1iNqy+y1pfpdpy
         nWpug7JjEnoUbRYAH7zZLWycyEZsJFwMqq9erayOR5JsRFGh67ZoWxPG0iF2Kth4HvAj
         bvlZpI6lZsFZ4OMaRZ8AcRZYOd5F1QJ6cHdcsjEGJiSkUASzJ7DidHcOONoWWLw9xm7H
         wJklaPnpiHqyDfWReAe8HkQR38kNWGhW3pidfEMaFZRehrbXAN+8iFsH2QOekzpXJ40Q
         42vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839590; x=1798444390;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zWa1YVa0x/LEo7klWov8Rd96lS5igd5ugz2usgtVyaU=;
        b=ecu0kKDILY31raeY54UAX3AyDEsaeKw6K9XRz7T6E41GsSFaprEw+JV2Z82CejBISA
         KzmL39EiD5lNaMcr1s2QRx8v6UU4bauCvEcxn/6/HJqNI5jGMFe6LF9QTjxqk6NGj3hB
         gyU67ZN/LhgVG3bonu0T2ncQ4Oz+dI3zpZobPbhdnmVtzfr8DEhr8ex7S6Gfp/7ST5A3
         FUtKYW5lDN0lmAknNBTaIPBjfAXuMNjQWfZc3Z7aWGpRtLE0mje6x76KtPv4GFiEbWdq
         etuIkHmvzAwb3mt4AHRMFgY1bBTYPosMMn/soBDynrBIdBI3boxFzls5KJ0dBfnmIgzZ
         e78g==
X-Forwarded-Encrypted: i=1; AL+hErFq/y4SKFlVPb/3Ru3bbManXqeCLiyd42HSjLjngMIihsqp3O+ES4ONuXHXpoX770bHCIV6/J8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFy/Da1X4dF4T4eZj0NN0kYoO2hoo54QgSYAjoBOwD/+VIeCFmk
	EmYee8Je1j4nEa4bg3SqTW9+VtuwXK4OWsH6xfORe4FnTQBCvE4L0vBIYsSJEhJyxB0=
X-Gm-Gg: AZFdTZfYj9OW/tO18f+KOLzjRJcmqqlhtwyAwgtLr2vaW+G/xWmYdr1fo+fV0MnsDwG
	jIS4YIzcsI1O7Ic3grz76JilJIws+lJ2bpuGUZCObjWLjr3nGBaDksKjS+QhU6h0lVGDxqg74wy
	Khpyxj83XGhX1AqwTLL63Jvbn/ggGtNNqH4YbHwwR98GWJVGVVJi12B2oyUms5c5fRGmhdWp41G
	707IdHG6C+MhxTM1q1pWyucLG892f0Og7Zu07i3oe3SSQwTr3BZGNoSorpAUF+9ysnn8xxCUGJk
	uY+LsayOSUlCXI7T+LHaymhY3ZntSInQqBFqJix8ZbhYoY5Kw2FYXk13ReA6ZP/iTaWSAkKVDRI
	sU/1FGA1NcK0YTK9WSvxACrI10Fz8SboR2tw+Ro+ClOVYaOBCCWtRnNOD8FDHMdAXct9r2nOR6b
	6wZ8LPWrBOOxXc/M7d86ofTRvXL7hRsS6pT65EUkqL8TJwjQs14SI1bjH48DWUFdUuq6XsyQ67z
	qfjkj/dDvPM1ld0U3561X8Gf/E9tHpA4QUIAAaZVyQYEmu99VT1g6m4ZDYlvgF9Vt7DpYO3gFqP
	YDUUfv0KelGO9ngtO1ZodjuHmxECI3Ft84it1EUJtR120PG7vS5OQFaqasCvFWi46hk5d81YCDO
	IeKSbpBJO0juZfwnqYrGkW+4nD/9Ajo9Fhq943Ccrl8Im2NGwk5H/bFG4aerDcMb+2Ifis7A=
X-Received: by 2002:a05:600c:8a18:b0:4bd:828c:2304 with SMTP id 5b1f17b1804b1-4bdb27346aamr74893805e9.1.1797839590383;
        Sun, 20 Dec 2026 23:53:10 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:10 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 63/64] ceph: put the split realm if the snap trace is bad
Date: Mon, 21 Dec 2026 08:52:08 +0100
Message-ID: <20261221075220.308494-64-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

For a SPLIT, ceph_handle_snap() holds a reference on the new realm
until the snap trace has been applied.  If ceph_update_snap_trace()
fails, it jumps to "bad" and leaks that reference.

Put it on that path, too.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index a8288f2a49c4..9e8823c1b5f3 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1183,6 +1183,8 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	if (ceph_update_snap_trace(mdsc, p, e,
 				   op == CEPH_SNAP_OP_DESTROY,
 				   NULL)) {
+		if (op == CEPH_SNAP_OP_SPLIT)
+			ceph_put_snap_realm(mdsc, realm);
 		close_sessions = true;
 		goto bad;
 	}
-- 
2.53.0

