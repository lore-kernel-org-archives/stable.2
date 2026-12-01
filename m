Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113361;
	b=BoAKQi0CspTEt3sBc31OmlkrsxS6ouJYI6SXZ8qj1uX8SvTqTP0+Llgl4OK/WqwN9Lrt
	 NnGdMZuwJiDTaJ0tXRTAPKm560mj/uDuyWtT34maa2rob5rEn8VTnHeK2q9d3WeYCDbV4
	 bp5lyz4J8lJhjFiH5Q1tO+GapFJTOz2Px5ZJNBuKk4NkqY7UFOUCh8IFrgcK1iici6Nzq
	 bXAa7NPHxiywttIg65UT63pUpZ20uI18F6r0O+JvlrlFh4KfG38aNJbUnYXqLIeH3XNrM
	 /yK2oOndqvcn50nSduZJ+ujLQ02xibdg7G3Wp8quxjCYNf09iAFRGEeH/Aafz+b1L5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=r9Xhs+HNFlqpnrBXh3/paOqQnMrVHCZgywkOuDpe5d0=;
	b=WNvl/Nn4GoRUV8I58fLyYKQP/zo6JeDuni0ARFvwqCGQGr912rKNznw+SDFgXlJ76hk/
	 hnX05AEWwZqiSJ0IGTnM9fP9FlUJNDAc0H4iJ1q/zhahZ/2+Hv7P/tJmq9ZiEkoAOPVOe
	 3uIa/9Yju6WGoCCnxS9lGOPMzSWJ/+uE/xImzurI8eBIyT/gRdwkzDdMQcB3M3avnO6Oq
	 +pqKCFGl45UPyw5YvaPe6DOBCzGcWrKGTDygKdXKI0XE60DR1WJA43DNQiYSbjOtbmKEA
	 Ve56GekOqzmk5q8Eaa/6HPIki2yK+x/bgOrTp4pMPs5pSF4Nrj3Y87wgy5fY4hw3xTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=FWyJBUCz;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3140E606A325
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 08:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3140E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=FWyJBUCz
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so53419425e9.2
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 00:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796113360; x=1796718160; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r9Xhs+HNFlqpnrBXh3/paOqQnMrVHCZgywkOuDpe5d0=;
        b=FWyJBUCzLp3uZq7IfewA+j7g22e6N8RxXk0kT7iC4bOeTAvKDn8pIhPdfnVqFVL+Y4
         JihROhWdQ8oEY201tzc7XRmP2SFAJZy4zHBORCXbEzqK+LKI07Gien73h/aaW1slwRpq
         6FR83hUBySOscvx2kuXi+Z8D+RMsGq+ho7LYolchLbneUxzzpEviYLtQ6mUI/6hniRFw
         gRbLPgG+i4egRcXbNbmtVomFC6dy2CZT91ecjISi0nAyJzMwSy8KNpa9i5gFzTdxprtm
         gsjuxuFmHecK7nj30w8hfb0tT+QOcdbZflkV0o1QYC/G/7ptv8cqrsoymH6m3AakCW9R
         OgTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113360; x=1796718160;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r9Xhs+HNFlqpnrBXh3/paOqQnMrVHCZgywkOuDpe5d0=;
        b=sEwflLk33gV2+uPsLQWSsY+CFy+r3BfXMB0qDXFoYbply4u0XNwc1+dy0Z6TVuS9Na
         NOgjz3fqDkPjKs9Dkf4hJzUWBHUi2ZJzXnOdV8osNUZSDvqxwg0s/d/cBG6p7nSkD91i
         fDJ5zT2uKDodHbdsKFQ3smPLx8/+tYgHNsK0SAsTiz/j5CMKUH+k90kW7/suqziFBXnd
         +CU1FqD14qqcP9TVJZXWusghG5rjLeXqegvUC8BejUKWdWIWrcw7Ym/dH2SaVRRmGZ/c
         YIl6rriUtpsAiSbvuQJrft4iErgX2IK+uTWqUfiRZNfFksBKJqZOTYv7pbb38d68u+iS
         3cHw==
X-Forwarded-Encrypted: i=1; AL+hErG78FIoKLWJVFmXdMAKFjXq9k8ikzF1fOYPnyrMwETqfHv4SQZIufOnsihILr8pqI59tATZk5Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zWYnoiyiJDmemN5xV8TTbiyErB4D4KRcm7ZmLfnBGSVuR8gLb
	gSMoDJEBbbKJ/YSNBecaZnd4h0WgZiLzQSNuCyMXgYPVK4XNjrKjTSd/2/ICrqE1Vsc=
X-Gm-Gg: AZFdTZffaJWR7mYiKt7Bz2Yb3YJV10leV/2uPUrdjHWQw8oro9A1TQz7WzRaLsWSc/x
	G7icFqqCyxH6LEMiQ6eTYA+y6kQXyIV66YUSkJsA5m8YUmUmH9t4dvzMN2dWLKK1oszOsdEy+U1
	CGoz70a4lnbxM5Tn7FfMWI4d5n3ogmfMN5cgYh3fO9w1BiD9NhC1FJfxNmFQXgH6aEi4/05g+yo
	/U/DyoRJ1u7mGV75OGk9ezbiFfvPHVtW4ImvvzsmvW5UQiypXJO3n6GxQctzenbEz7XN5ux7aHe
	NS4jWRt3ISJeNmusWi6/Ltk+eBghG70Dn9+9fdrmRb34YKgsCzryMOC/X3xc98d9/8Wbj2sNvh5
	j1dnxfOUkMRi8T5bTLuph3WZ+GVUqeewL1UKfJSXMldrXtesyU+YSdbTKdOjNDUfO8kyVY8LIcO
	RYSJGlyOExbMICONrL/RbUVcJtlkgzUKxyK7nwltllYSUraI59VWFAniBJFwQ/BQXgrHNkI+STd
	Eb8MtE4u7hxhxCPEJZln74YQzUun7fCBVnvqus1JIahFFOrCPUxLZSnEEeM8QEqy6G59JkaoKot
	7R4WVdZaLV+ppDSpm4E=
X-Received: by 2002:a05:600c:848d:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bb88940f1bmr714257855e9.34.1796113359465;
        Tue, 01 Dec 2026 00:22:39 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm959027125e9.1.2026.12.01.00.22.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:22:39 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Tue, 01 Dec 2026 11:22:27 +0300
Subject: [PATCH 1/5] pkcs7: Don't trust a blacklisted certificate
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
Message-Id: <20261201-pkcs7-v1-1-ace9edcd1a53@pereq.eu>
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

If you have a signed module but the signature is blacklisted then it
shouldn't load unless you have a second valid signature.  The bug
here is that an attacker can load the module by adding a SignerInfo
that names a certificate which isn't in the message, with random bytes
as the signature.

The problem is that pkcs7_verify() checks for the blacklist but it
relies on pkcs7_validate_trust() to check if the nonsense signature
is valid.  But pkcs7_validate_trust() says that the blacklisted signature
is in the accepted list and accepts it.

Make pkcs7_validate_trust_one() reject a blacklisted SignerInfo.

Fixes: 03bb79315ddc ("PKCS#7: Handle blacklisted certificates")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 crypto/asymmetric_keys/pkcs7_trust.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/crypto/asymmetric_keys/pkcs7_trust.c b/crypto/asymmetric_keys/pkcs7_trust.c
index 9a87c34ed173..7f8b80c8488a 100644
--- a/crypto/asymmetric_keys/pkcs7_trust.c
+++ b/crypto/asymmetric_keys/pkcs7_trust.c
@@ -30,6 +30,11 @@ static int pkcs7_validate_trust_one(struct pkcs7_message *pkcs7,
 
 	kenter(",%u,", sinfo->index);
 
+	if (sinfo->blacklisted) {
+		kleave(" = -ENOKEY [blacklisted]");
+		return -ENOKEY;
+	}
+
 	if (sinfo->unsupported_crypto) {
 		kleave(" = -ENOPKG [cached]");
 		return -ENOPKG;

-- 
2.53.0

