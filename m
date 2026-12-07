Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626550;
	b=LpPPogNRGSlJ6K+0PVIJ6mOWmKzOFeZM5Tje2luxtMSu2rac/FwFDlo5LsKCSrhZVZHF
	 elD2iAisVuLogFJUZHw6ZiQQM3VB4ZvshxuF4TT3G7BVFZjUrS6HJ3kecOmxhnKdyHrzt
	 ntZZHziMO6IveDKjsL3AoSzgLr4/9uLbX0f7Qqpg+asOW3AE2kjJgWbW78rWhQkaa/4KR
	 7wDG5I3PdZZWnZ2ZpFmvGUDPmd8A3gd3+FpI8DxPeSAx22k27Hces+SJZUAkNTsOD6/6R
	 q3sAuahzDXQ6jBoMM2A8OvIO4akDSGxUaNWyg/snfZjDI/OLnaVtpvlZSiVxjPNZK4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r6JtLAWpIV0hTQN32i9ZeGbQMcC2XLPaFF4WcoddZx0=;
	b=tdZZwcLeYfOJCP9vXMmhMYdN5rMf1BKpjr2zPyWZXSdd/KIo4cgFlR0D3n9BZZFzcgop
	 q+rxWGTHl++80sanISx7AjzHK7bCgmIqgk3wP32EpcLXR/W1fXVDn1GQLWnKIuOz7hsH2
	 LVvKXKYGK8DG0ePuLteG43TzGWcPp8SToKsIcAWXXEhE/qS0mvcmUn2fk8sBttWAohigJ
	 pJa0dvophIuW65G5b2nHQqgl1pKpM/iif4hgbmNXs0/0oUhnweyqJTYmvu9jmRxx1efXR
	 nFZk+1F+sglOx5RxFXvi0cadu5rUfvv4Lp8SpwRvG9Z1gbMEdnmYJuPOVp/zIPSlihg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=owPlTIhp;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D941D606A31F
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 06:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D941D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=owPlTIhp
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38747f42472so4865515eec.0
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 22:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796626549; x=1797231349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=r6JtLAWpIV0hTQN32i9ZeGbQMcC2XLPaFF4WcoddZx0=;
        b=owPlTIhp1GZ0SjI3hj4bLq+UhJ3Q9g62YZrg9up9pS7jAqok+Bh+WTm+lNwkuqXH2/
         wBIRYBN15QZGn2+Gjs8tEDF926nnPQeaTKVjqloYwQUxWgYg2nWjlHtEZ0YHELxrBDSo
         me/sgGoroxkSICfd2dPpMJ7ci27oUFO44Y0RVliCEhscwmFtE+G2l04JftpMHpVDnqyg
         pEl4ZA49J0LIaQ+VueP2RqJ5BqewHp5Ez+MKburcu84IX06veN5Qv6erkWRVlAXgKo1r
         NwQ270gh91kjTeWU67TNA55wsZi55PsDBnof4KQRXZJLOGsyX1EtBRmESq04AIAFTfDz
         1bQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626549; x=1797231349;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r6JtLAWpIV0hTQN32i9ZeGbQMcC2XLPaFF4WcoddZx0=;
        b=FaRIE/pJbhOaNYIHpwMf8cWzrOKxBR0Rk3ympZOYATvMzZDmW3xIvGP5n6cELdl0lJ
         MvuYsiZaieW5hyO9u1UhC45KrQfXp1umUh7eJh6cjuWR488ETL+DFSTv67hv/D+mc8o6
         HZ5yxWX9QJQ0FGkUgGs4wqLxv96ndWET23L6I8goP371T5I8TTwYo4tHvj4iydj24kGt
         FgxTbYj/zwPaky5bK/BCrCm0PoL38Cm275TtFDXwOEs8vDfBit1Tt1PYOZpkp6T6bQnE
         jhz7ub/pjjXFJMfOFFRDbVPMHYTxlvBUYywpHJakVMYaotr+PYB9uDnZqkkoI0rRmYW5
         GMYA==
X-Forwarded-Encrypted: i=1; AL+hErEzEqoeDMqsjiJVZVMKSH2You7U5/II88xYS/Sm6mCgkWaepHg3S7/Q2FUPqgPH8S/IykcfpqY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdNBbJCjQ1NgGHOD0L4aLTZQinJIGt/eycfqn5icBEhREYa9mq
	z2aLFBKato8Hdj8RQuj1HUgSUTD2CQGgH0UeduDyvrIAaBrF/5WSDDYp
X-Gm-Gg: AZFdTZcIX8zsntSUJjo2uwF5ILHn4HcmPN3KcqjSp2qlsOLy6EGL+eHe6f66cBQCVXy
	U6DGLXu7VZRFQIFC83rEE1AINPJCeV3JMpzc7lK1lUDHnOAVTc6ixKMpbpHCQ+SBKliBjgAGSDB
	VCAg/VMODw7SjrYwHOd+pagkgK5Fmz4QeS8mztch7T/jCtsLLXusO6A/1ieUndgHQDlqL0AgMa5
	Hn4BoxuCAsNZS0IfuWRzh4DOBLNtGepmPB/eB7MY5mvE2gFoWMkUHklq4EXYftkHag+toQl0EVQ
	oOWI/y1+Z/4T4numkeMaIPte5RXscijEWGKnn99lZ+kaPHgzU08Au0ODuhwt2oNRZdD3CQrANqE
	Ke3n+btniHZkss4Rf6HlkAAoR49HMB4MLhc/0xvI3URpRB2U2+ackG7xXBr7HfCCloXoVlXORSk
	Ypn1SZlHaMfS6NOvBi6EbF0l5FYHrAHiDfe5hYJMD8JbduDQ8z8hDFrT/nMt1UW/HvpNWEipxlA
	B01RMLm/KoI+uYshVx8/4bGLqsqOMsE6yhv5ums9M/hmeikVNpnRUqufEcsULO8MzhGERbLc8JH
	QvwCfPxTWU4luR1DAgKfuGq2MqMsQA==
X-Received: by 2002:a05:7300:2690:b0:36c:a44c:1763 with SMTP id 5a478bee46e88-389949ce29fmr3490517eec.32.1796626548879;
        Sun, 06 Dec 2026 22:55:48 -0800 (PST)
Received: from raiz ([45.251.35.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm43345060eec.2.2026.12.06.22.55.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:55:48 -0800 (PST)
From: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
To: herbert@gondor.apana.org.au,
	davem@davemloft.net
Cc: linux-crypto@vger.kernel.org,
	Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] crypto: cryptd - fix cryptd_aead_queued() return value
Date: Mon,  7 Dec 2026 12:25:40 +0530
Message-ID: <20261207065540.16376-1-raizudeen.kerneldev@gmail.com>
X-Mailer: git-send-email 2.53.0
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

cryptd_aead_queued() subtracts 1 from the refcount to account for the
caller's reference. If the refcount is zero, this causes an underflow
and the function incorrectly returns true.

Fix this by removing subtraction and checking whether the refcount is
greater than 1. This make sure the function returns the correct result,
even when the refcount is zero.

Fixes: 81760ea6a95a ("crypto: cryptd - Add helpers to check whether a tfm is queued")
Cc: stable@vger.kernel.org
Signed-off-by: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
---
 crypto/cryptd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/crypto/cryptd.c b/crypto/cryptd.c
index d8dbf07ab426..fe03376916ac 100644
--- a/crypto/cryptd.c
+++ b/crypto/cryptd.c
@@ -974,7 +974,7 @@ bool cryptd_aead_queued(struct cryptd_aead *tfm)
 {
 	struct cryptd_aead_ctx *ctx = crypto_aead_ctx(&tfm->base);
 
-	return refcount_read(&ctx->refcnt) - 1;
+	return refcount_read(&ctx->refcnt) > 1;
 }
 EXPORT_SYMBOL_GPL(cryptd_aead_queued);
 
-- 
2.53.0

