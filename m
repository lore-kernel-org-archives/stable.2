Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113364;
	b=tqTjR49dHAIMYQMFo3qSjYzsWHbb6VfKKD7mRjB+flE75b1uRCMg8q0c5OmsRNkfGzfQ
	 XgHRHmj6sQFn4fD0wnFNHG1Ckn6EVa8GEQnXSV1UQVzwWrO8mrKpL8OmStumYq5uAKihn
	 +om3YyUPgXABepQjOebNiX8i64HL1F5U7nkI5p/MNG5/1CzpbQh9LLf/FPFCMu3sX1h5O
	 65oyuBpgaX/QCh5nUgbwxDX2L4z/EkEUYI3sECzFQFWWKXzOsMzHBojIL8WDNqwNwztVr
	 rlWfyLadDWGCeM94Fo0csi+07RN5Gh3ns0Eeqv8S83aXUPkgI+AR10PpTOOsKxWOKjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7d3X5tW7Y4QFZ8Fl7oH222LRIYyec/L6gtLUCrE5Dsc=;
	b=Je2abKJf9ohHgG5VmDUAf01I38Vfx3GavfU1r39nmEZT1eDtWqdjerloQBl1JHoBXl2l
	 TzDp16dwvMIT8P25MDbm3kKWRSky+7rkNWUVvTuSFtzLUagJKHW2EJ1X1LBwPV25fjFve
	 CI+f6zk9y9NqcVHCQ7jnbQPxnMuc+QC3PHMdI0XWrKKcywdXLw/7IpXCbh/hu+aSWVRiy
	 1bvuoBbCWzdkvQGn/Myf4EXbtVmyh1RnhZZetrjkhTHSf6k7G8n/j6Bz+dwqNF2KOJReU
	 6j3V0f1Yc6Avtz3d8MIGLwQce6hnauNwPDRaENuLRSFKKj4dn548z4gEQoindSztz2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=U7zHZy4M;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D1A606A325
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 08:22:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25D1A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=U7zHZy4M
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so120291445e9.0
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 00:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796113362; x=1796718162; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7d3X5tW7Y4QFZ8Fl7oH222LRIYyec/L6gtLUCrE5Dsc=;
        b=U7zHZy4MiVl1B9iFn7/vH4tri5aXlK06WIXCO4CR26hZgo8DO9/qGD3hOThJOdaS1c
         P/+INTnp9z6oFK+RqZF/5gcrSgckuw4oCedf1K2upJnSVYTfOursTcGoOYvm2VrI7520
         jtYM/pwfG0FnZWL79AmCZmsgV0qDhiX9Q9oCB34QujVTaPqK01dyBmCnzK3RuSStTTcB
         ZLBWmOTeQyzVsp8FZ3c65rXSrC/SISEtKafewqvYiaUcLzdQItG7JswzDfPKSMnE9wue
         i0h8BcJw6GPik0izgyDQboFW+FODai2wHnXJc7rvz4iBhqYuLynVDcHz7NqvlfcPYo0a
         N5dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113362; x=1796718162;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7d3X5tW7Y4QFZ8Fl7oH222LRIYyec/L6gtLUCrE5Dsc=;
        b=KeTjEo6TnamdXnx8ikqUuoh3HUdZw5gHHmUa/m0ODPtZWdZsZrGZbcpChzh2Dx3bEZ
         MIj4+Ity3ayMYTpDVZjV+ZF3lv6y2KN9KMwyFbOHydpX9gB6Be4yqBSNzFyKhZ/LdYLc
         hN/bPk5nqGGxrpcnVfMTQul/go5Ndok16pW7NBFUBTTHtfUqI6J6N/6lhthnugFyqmOR
         DkzAz8PXCmhiom4p8U9AeQ2k/Tkinnk/Nlbe7wXZPYBUm0gQVx6VELtZjlUPJhObd81S
         77DPkXwRg9eJ7rMp/oQPRIKaHadcRmJj2g/TEJxKbfMTCUwVslYcWofVQqaS5UAC7/dN
         U3fQ==
X-Forwarded-Encrypted: i=1; AL+hErFlDvV4/hdp/SDmrmybaUHoVWXg7zAHlXdd59i6yLc0l1D00ZzI4gzphfyhkad0rj9CN4npp78=@vger.kernel.org
X-Gm-Message-State: APuU4Z/QnRszEq6O9Q4UxRwEZP+9RNXjdIDQX8d3BzZwNEyAF9WDeSZc
	k2WqLOOt+0/bX/g69zPNPvwUDF6i8IEKUzD+ug3Zo8xCb8LX2AeaZL26ARB7/4KjQKQ=
X-Gm-Gg: AZFdTZeAw274WTWBenB0wFr/IYr1fp3iiO2i5YNN3mCRCQnVUAYKCPshuc2vbOcVYIM
	YozxRlVND042f98Bq4nAZtUD2f++qC26exm8ZJ5S1TX5hnpTmSi7SDqMXsZ1KmiAOSGnI01o+9B
	9mrlSVP7p8t5/YIIVTBBxAd2Qt2XV8jPqjsqOsYlSVJ2SNEozEsoYx8c9heoGroU70UQxRCBwv9
	oA/kJtcA87Up1EYk34C/h1lPDr7nP2rMYynas3sKxHb7xHAEb20dZZ8YrtGSDtqi8aQZVcWAVyA
	OhqTKcwbMJb7+Adzv67zhvYyKdRL0+NeDg0dOPG4MxspbkWpjts3dZcqQ9Jk/psFVfwEQ9APlqJ
	uwgu8gq7rA0RthLcFB2koNrEXDbSruRnLHMy7WpLW9ce1GkOKOVBTffEFxbPxeaNhtMBc/Ecu9G
	pVPcSBcnofBzPVW1g7XacNwBukv89zdu4cv637BFQdVh6d+dyCr7dNRetRlUyGiEpvxydBl1R5o
	OOAAx+CzIuYklENpiOdeABqw8mCG+wl6xxw8gWUD2LgkvP6euQmov6iTKp1wdSNNGZFSIWCMA+T
	SK7A+MTBoHpS1uSOcGU=
X-Received: by 2002:a05:600d:18:b0:4bb:be79:2d with SMTP id 5b1f17b1804b1-4bbbe79011fmr156606535e9.12.1796113362443;
        Tue, 01 Dec 2026 00:22:42 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906d6a13sm602982385e9.3.2026.12.01.00.22.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:22:42 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Tue, 01 Dec 2026 11:22:28 +0300
Subject: [PATCH 2/5] certs: Fix error checking in
 is_key_on_revocation_list()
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
Message-Id: <20261201-pkcs7-v1-2-ace9edcd1a53@pereq.eu>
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

The is_key_on_revocation_list() function is a bit unusual because it
always returns errors.  An -EKEYREJECTED error is bad, while -ENOKEY
means the key was not on the revocation list and that's the success
path.

It works by re-using the pkcs7_validate_trust() function to find the key
in the revoked list.  If the key is found that's bad.  If it's not that's
good.  The problem is that pkcs7_validate_trust() gives up early with
-EKEYREJECTED when it encounters an invalid signature.

We could write a different function that doesn't give up instead of
re-using pkcs7_validate_trust(), but in practice a key with a bad
signature should never succeed so just treat that as revoked and return
-EKEYREJECTED.  Or if we hit an -ENOMEM in a non-malicious situation
then we are already scuppered so rejecting the key is fine.

Fixes: 56c5812623f9 ("certs: Add EFI_CERT_X509_GUID support for dbx entries")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 certs/blacklist.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/certs/blacklist.c b/certs/blacklist.c
index fa561c12eabf..abadeeb5baa7 100644
--- a/certs/blacklist.c
+++ b/certs/blacklist.c
@@ -294,6 +294,8 @@ int is_key_on_revocation_list(struct pkcs7_message *pkcs7)
 
 	if (ret == 0)
 		return -EKEYREJECTED;
+	if (ret != -ENOKEY && ret != -ENOPKG)
+		return ret;
 
 	return -ENOKEY;
 }

-- 
2.53.0

