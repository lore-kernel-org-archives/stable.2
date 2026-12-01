Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113367;
	b=CTSKmpexDhG4b+bZxSm+AZ5akhLrPyCpkqczf/4zOWc0eaa9mK8KZkJwWrA3lY4lrvOL
	 ZGgP9P0f/NUv734Gr18Al4+FWoYFr4p5Nj5xj99SgBxQApB05R0eq0z5O2emRkTDE5Rlu
	 BKoFYkvYnkF6/j7rIXBy7ZgqxFTJr+e7Ospv7g7L2XQSOy/CxXIuUcciVid9U+t7dHG9D
	 t/lqmyW36k/nE5gTB2mH0YQg4NhGeD3NyBfz5w95dqGZ96tJJ1RDkzwLtfrOF5g0vJkOf
	 6ujjAGD4/cwuL3kEmHYBwi3cotft3JKNQLdH+ZCYLKMIqZYFTVeeycgPEbfFvfIpv6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=uzMSPF4JkFFcrAkYms9jJgnGWx5OL12fRip30m0BK5o=;
	b=qvwyhXEMaAco8npzJaDkOV7s5XaR9i2Pyd8YFx8t28xlV28HHY0kNC7uLXgUK5WAHKss
	 AeuAMBaHPI7pVBI7t3yo4D3Xe7NV+HOgFqCspZTBhOC6qTO5XjEFZMNJWGhVRQPQGcnJI
	 uxBWFQasKhwx3++F/uu9Vejta8w4CVmUw+HovufQesjPZXW81fzeEtT/faY+2Hb+oHeK/
	 XCAHT1SSaMdkI3bcLHvWs23bWGiplLTPJtBuOSrJ5N5fxbflUbREaurJ6y8GPtUvHbgj/
	 ISU2i1dPvqf/vjCrZksVr2bgVDkqSA8IOUiarc23sxiwXqAhD2TGKavOQrt3izqCdpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=hHGyZM9s;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38902606A320
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 08:22:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38902606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=hHGyZM9s
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso55147485e9.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 00:22:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796113365; x=1796718165; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uzMSPF4JkFFcrAkYms9jJgnGWx5OL12fRip30m0BK5o=;
        b=hHGyZM9sok8/SwEeNHrDh8kjRlkOVRrcu+iTd93OQeJ4Ni4Tk0VxuqfO1mX1/HlWUJ
         OZHIlun5tTw7tU3Kuvzyu3h0KhWdrS2bxnu6gwiokSQ/krwQgOayHLiFtr8T4DvwC6JM
         c+8CI9XeZ8wiwZqC47acm8lajCROnMq5IlZpMc64IqYyz4KKR8AUo0OTdU8RMPDkHKQX
         ZtvihtkORnhsstFa5PEaP+itJAKVIo5tTVCwrEGeS660/j1k25HvwYXU2YO8EVYd3kGb
         tpcf3zw0oPLPj3mb4lKSIYNpZemgJ0viFxb2hEal0UOU4u3FXnbynqs6rXh9uXxur4Hv
         Io0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113365; x=1796718165;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uzMSPF4JkFFcrAkYms9jJgnGWx5OL12fRip30m0BK5o=;
        b=pD0OidaLihyiZEf/QTjE3pD5ZJ9y7Ryqwv3Pq1r11OWVxL8gVvqgGbpihjbIqIS0F9
         tj4Y1UoKKXl8KB18yCbrTL5i55VSwz2g8tIjzK2IlP85foE7qIuWQus+ZU8jFdo5ACIZ
         FC9fpTIKYG1ywQfpoDCoQHwpisTZLZD6JfTqnVfTKd6CzmGl83P2da5Hy4gj1LmHMeGD
         aVZh4pjmgWX3Gip185cVTV+vQhT2Yl8gKKRyylLTKJ/hT4wtWgdUqDgQ/UAH+w6OLdy+
         IRxwQHx1QqRrsPxEAWZ2EdBFZokeNFTLwY2EGwa5t1zX7OR4cZ79Iz1kwEtJQkC1aHzS
         GD4g==
X-Forwarded-Encrypted: i=1; AL+hErGLhGxQots0iKCiuUkb7io6NyFU/as1wGq8zC9+XQwBWWfeSaPUHBwobDySBwY0u1wuVAIiEgA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+j6mVOHePcSAGdDNu3/9q5trsjwkW4vOQa75/fVC8Idc+Xfw/9
	tlbu1QRRkKT5rDwtI4T4H3nutLHLyab0uI8iqrAlfoVoTLHoVxY3tcR2GFAkk/cG9Do=
X-Gm-Gg: AZFdTZdirCLoIkfJisWmtjYgWe7z6edjudNWkr4F1X2t9g8kbwhRuROl+sxKa5HflTH
	XLyNxQteUtv+y+h0VPaP7ocJEDObL8o5r4uN4lVYYRu/xrfVzGd746m42ozycxt9JhnWPtplh8E
	J0+IB53CaeIxFXVgEFRcO9GlY2/77GnDA9HpQhuMV6JWAOvT90X8yT2yQkxrAHJGVcSBiUdLLiJ
	Eq2CJLcqYcwiP3N5c2Mj0hlPg9TRLexi5qUEnQVOMxCYYJ+R2JaP5ScCnlUMfed5bip0UOYIKbP
	qpol9xTehC6PKxaJMeZ4KFtBJtqnKnbMZRaSg0NlRExZaJUmJ+fiY+lFclJBtaRqlFmvsXOfLwY
	BsldM5W5OduC262DyDsCouJt4rtYavRhlL0mP8E7vc2yFgn+R6QlcGqHGZHLE+ZZlPhlBPnEHFH
	EBG4z+C8JwDeem/T2mOmNNk22Ap27u3c77ixPtCxHaLklgynNykL18KnWVlMvJpbpaap01yKdVq
	qWOaDgiBsysmEpzZuLWYrCsKE8CteQjQaDVd4ArFD9q33C7Y/V4nl7aw/8LsPeSCN9NsykX6k+q
	mgwZ87EzxWc+yIGas+rJ
X-Received: by 2002:a05:600c:3491:b0:4a2:c2b:a91b with SMTP id 5b1f17b1804b1-4bb8880014dmr754817035e9.10.1796113365376;
        Tue, 01 Dec 2026 00:22:45 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm917698975e9.9.2026.12.01.00.22.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:22:44 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Tue, 01 Dec 2026 11:22:29 +0300
Subject: [PATCH 3/5] pkcs7: Clear the ->verified flag before checking trust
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
Message-Id: <20261201-pkcs7-v1-3-ace9edcd1a53@pereq.eu>
References: <20261201-pkcs7-v1-0-ace9edcd1a53@pereq.eu>
In-Reply-To: <20261201-pkcs7-v1-0-ace9edcd1a53@pereq.eu>
To: David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>, 
 Ignat Korchagin <ignat@linux.win>, Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 David Woodhouse <dwmw2@infradead.org>, Jarkko Sakkinen <jarkko@kernel.org>, 
 Eric Snowberg <eric.snowberg@oracle.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, 
 Dan Carpenter <dan@pereq.eu>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

The pkcs7_validate_trust() function can be called multiple times.  In
particular we call it with the .blacklist keyring and then again with
the trusted keyring.  The ->verified flag should always be reset to false
at the start so we don't re-use the value from the previous call.

This doesn't affect anything after my previous fixes are applied but it's
obviously the correct thing to do.

Fixes: 56c5812623f9 ("certs: Add EFI_CERT_X509_GUID support for dbx entries")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 crypto/asymmetric_keys/pkcs7_trust.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/crypto/asymmetric_keys/pkcs7_trust.c b/crypto/asymmetric_keys/pkcs7_trust.c
index 7f8b80c8488a..82ff3d2bb4ac 100644
--- a/crypto/asymmetric_keys/pkcs7_trust.c
+++ b/crypto/asymmetric_keys/pkcs7_trust.c
@@ -168,8 +168,10 @@ int pkcs7_validate_trust(struct pkcs7_message *pkcs7,
 	int cached_ret = -ENOKEY;
 	int ret;
 
-	for (p = pkcs7->certs; p; p = p->next)
+	for (p = pkcs7->certs; p; p = p->next) {
 		p->seen = false;
+		p->verified = false;
+	}
 
 	for (sinfo = pkcs7->signed_infos; sinfo; sinfo = sinfo->next) {
 		ret = pkcs7_validate_trust_one(pkcs7, sinfo, trust_keyring);

-- 
2.53.0

