Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214044;
	b=LPGdfBGh09+2D/6jJhsuZV3eNS9Rdh5L94DLqonH0Ih6vqrlQBjOZUJD6lqS1dpghVRc
	 PzJT7njynctlBUPgrKDfSKd5SNZTiYlJkJUQZbZVzAKCr05jIKmWt6F08Zl82LgH1LiC/
	 hInEhU+niQha6wfCvVlVDpr1JuTriuNiKbV/up5w9lcnEpFA52FlRm5rTjhtTs+g17Its
	 8xnqFTAHsOxEM3WwC3frFP46aZSFC+zvlONlQoPNaM3d6c1ISb/556KnFXvpn3aeFlDjO
	 esHDLu4kkaVCvJ8alaTkrqDODW6vA9OoXAS3FwBbYH3b6nkcNJhq8lQa3cARNKOA8Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=9yhMh6eN9PD3SEIxtBSjiXvhZUyDrWWsplbJZjtjTm8=;
	b=ModI/a3kfVzyIb4lIEvkzoBr2FvHIVIOYujFqaXa2I1Tzi5kby6MTrViAHSLPnIhSkbA
	 Tna9O92i3ZPBSurFlbgH06LVEp2JD8fP3DPYaTUW/PYfcSPsD7iNNHOLKpAtL43s/n8ML
	 SmM7c1IsW5mOpJzihLw/S9kEigBNR4v5YMHnOnxKzeQV5VHRVBzHUNAGjH682x4rHSiAb
	 FAUIRelTZcpzghIOhYiadxn9RAsvFr2WX7li32ZRltGLrYPCS5NS4VkkcYsAtveZbXQmY
	 Yfo0LgvjBpschL9qXRNsb+JOHNl630IpXHntZPYDQNx5/jhwpIML/Vu8HiDtX2mECsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=B0AwKyyJ;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F054A606A682
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 12:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F054A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=B0AwKyyJ
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so163600795e9.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 04:20:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796214042; x=1796818842; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9yhMh6eN9PD3SEIxtBSjiXvhZUyDrWWsplbJZjtjTm8=;
        b=B0AwKyyJqbNQMvaYVktaSnwyZW+USLeptipVAzOPC6FQ1162LKj0Xi+PPCHoO2SMwd
         hI26A3z5Exz9rZSTE96t6UtsZ7lHd0QV1HNFDtrFUg+IcVaTIPmLCZZW5X0yKYmsoZsu
         3AobmeJILegUerseZyq//K9JG/xAdN2GIYC6TIz/v4Vv/fqDBjKq409/Qgo+ruDJ2NCf
         Z5I4xf7Ezj3qEz7gsM1ECLF7m4+PKq/chTHYFb3YZoGbdOT690W5dqXjMlsCCmkkwgfh
         sBELCj+IKKKtxz99Zy0kplqrBvRMcESgTiaTU/Ph0DkK7szDKlM8lcVRhP8dxwgDt1HO
         tDJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214042; x=1796818842;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9yhMh6eN9PD3SEIxtBSjiXvhZUyDrWWsplbJZjtjTm8=;
        b=QecOXCWOyr/pZrJNfKSGpA6Yshx2Ca5JPdbcxgTP0UE4fRDTy0b3uaentR1QyFIt/e
         tEYtlMeRg7DPVWwmP1LDFQO51dT0WlhCYNtPh6sw0wO4U/j3wy0sQa+9ntzE46cV7/YJ
         e3qPcThYx4zUt8sU93KQeZOYDIbtXp3YzkYwbzLmjLpP2uba0wdj7BYauszKS0hvVSho
         jfqJSQ1w8PEGCiPt/AHguLjhL68ZK46Ur34Z/aBQIuvcs8ebwEfdyeSnLS5gYYH/NlT/
         Ypc3yfQeyZAeAxP5eFSEJ9X8lpfE2XRGZY/Lx9Lnt9Fqu+rGnrkwnrcFHsHE8mVHAjCH
         lI5w==
X-Forwarded-Encrypted: i=1; AL+hErGq1a6llPd4o6nKJ+mdTemzu+NAK1mDikeFQmDI3dqCfB9AqApe+xMqSA/6h5w3vZseWVIaA8k=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IAicIzPXbAeal9mbXCvqGWyjhvR/zvtMY4m4FzMzp/xjilR5W
	20IWDAOdOLrXzbqHIJ57wSfluDL9mQu0eAO0Fl2M8DcBrssLMddq2rvbK728C8zlzws=
X-Gm-Gg: AZFdTZcK5nK6o/sP0xeZHYovFvuY6VP0cWtQAHAPA9+xK0zcUb2akwIX3C4MRT9Q4+l
	vLja/DaabF5PWQozZu6tDZNZKLM8uZ5KfJKlnQhL3I///HtKNB/b5PjAk3WnsWoezzjo7MmZ+k7
	vgig1H4Pg+W3Q0EfS+2zuJhb6Ofr3rS8hXzzF67ELIbsmD3AetbJBDN4ilywbxs7keQZ9EdQ4JB
	9+dlLv8tCujFgDVvNHyg2sJjHnQd9tZd7LZehvj9fHKhpL4vwZ/vshCAzhzYf0uOv+uqQYXXnNr
	f2Ey2vBMXrmEgjBFR6lRdrYFrBHRG/1RIIyNEyzY3VfnBSCsOGVJ4PYtP3KJIXAJN7oVRMR2O3J
	6AbQYfroBWjJQiYgXunDuIG1HAcCQznD45mNX3EoFTbx+AtRrr5KdKeFHWr4ChmLxaUHcAj7/gC
	IT4tCnHTkCR88siZ89TbOBEOVt/AxfRnvo2oTlYl1YCrZXC9M/RqN92xBWU1Rd7DfVu+ZB96P/F
	0H5KueJeLf/lr3X/g+w/mmMvDSW/ivJzqsFzHP6vh1bK/i9wrTjhruQTYe6PpPJYVUKZ4whMLB6
	v4OShrmZyQkwl5a41Cs=
X-Received: by 2002:a05:600c:a085:b0:4bb:85d9:156e with SMTP id 5b1f17b1804b1-4bb8880fe46mr788200685e9.11.1796214042236;
        Wed, 02 Dec 2026 04:20:42 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a1e8bsm889497655e9.9.2026.12.02.04.20.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:20:41 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Wed, 02 Dec 2026 15:20:28 +0300
Subject: [PATCH 1/3] lib/digsig: Fix error pointer dereference in
 digsig_verify_rsa()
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
Message-Id: <20261202-digsig_send-v1-1-2797f094dac3@pereq.eu>
References: <20261202-digsig_send-v1-0-2797f094dac3@pereq.eu>
In-Reply-To: <20261202-digsig_send-v1-0-2797f094dac3@pereq.eu>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 Nicolai Stange <nicstange@gmail.com>, Mimi Zohar <zohar@us.ibm.com>, 
 Dmitry Kasatkin <dmitry.kasatkin@intel.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-kernel@vger.kernel.org, Dan Carpenter <dan@pereq.eu>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0

This error path calls mpi_free() with an error pointer which will
crash.  Set the "in" pointer to a NULL instead.

Fixes: 03cdfaad491e ("lib/mpi: mpi_read_from_buffer(): return error code")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 lib/digsig.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/digsig.c b/lib/digsig.c
index 9dd319c12c7d..8ca6af0a8fd4 100644
--- a/lib/digsig.c
+++ b/lib/digsig.c
@@ -131,6 +131,7 @@ static int digsig_verify_rsa(struct key *key,
 	in = mpi_read_from_buffer(sig, &nret);
 	if (IS_ERR(in)) {
 		err = PTR_ERR(in);
+		in = NULL;
 		goto err;
 	}
 

-- 
2.53.0

