Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113359;
	b=vbqXn3IoriwIF6Niobbh+BmnQet4HFFUEL8upsdJWQuE4OsLaGlbegDO+0EmvzKUoLaj
	 PvwZIdD0d4mS/oQaOOC9mJUXTO4x5c7ozIoldFffD1w4FNRmTDdXWOOiKpjxBTvHtHh+0
	 wksx6+BVDDlJ5wS7MgWN2nyl+BjIrseLVSZeu+GKjZsMn8jvgFRIpByC/XtQXyWz4+yiY
	 wQo2ztNTNbrBG1fQBdw9yWYzAI/KtTNa0iyXPSDcHuQg+b5wLYKTMbgHVPFN8yXyn5PNw
	 qrymK9mIgjoh528GptNu0CeyVNb4cgrMLyVLTqfJIN2AtY/SLC6NJlAEaRXQXnrAeRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=jOcM/bkhfbS9oR04wKAFxnYb7AxoE+AFXbX+F06v+e0=;
	b=fpHotNjEEIcxovmboYIqOUEak2QBB23lgliqa7nWKJ0vwmcs+OPbezMYeknaEjYyxVSq
	 weDdrxyLXxWRo5BqrdAYffkHVlU2UUHwas/AidbsIJHw4mb1UjlHSRKeJSEX+KXILa00k
	 f0v9kmqreBUonuxePkBLoDKX27d19F/C+PoX5/X0Sym3h9Ys/9iE7qp5uTR3QKCW1EH5D
	 eMsmPqD1Z3EF3Z87p4FgUHsEdkAoLhMETOtGdC8VG7R6sIaqGe5y64xMMKij0vCXKwoH+
	 I+DZweHwLhm++2M/UOXj1Ml/HIV8jrhWQDSHm2l/rGNf0a9mrsC714R2VNuFBeCJWpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=RjWHXKUG;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74090606A320
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 08:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74090606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=RjWHXKUG
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so117569815e9.3
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 00:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796113357; x=1796718157; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jOcM/bkhfbS9oR04wKAFxnYb7AxoE+AFXbX+F06v+e0=;
        b=RjWHXKUGeJ5FvAyrBu9W62iBYg5WFsO5zMFpRapBY0hSGnv9bzosdsJ1JJYG+R/6ZK
         VikWpxLnVIzajv3+WO7IzwkGYixHWpjtluO9WACH/9/BCJjIsjSCKeCSM5J9Hvavqzur
         fRTAcE7CuVgn8NL7HTbLgUTipDqTpBbLx5HyDTOAN3jL8WlQ7F0OLvI9bFJ224N7oyJb
         YfPfENupO0o+IgEZ+APjwagRBzC1tf0HCkG7NxgIWY9iNjlsMczVKt9l8h0mZGc00UPu
         41RV97aUvpQiBMz/Vd28juaxiTjrucDwFJBeBYoFWJ43G4IjBNYZ9JkmnlU4Bl+woyZW
         oR5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113357; x=1796718157;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jOcM/bkhfbS9oR04wKAFxnYb7AxoE+AFXbX+F06v+e0=;
        b=nmUEHlqmDFI/+Nnkth/M5J1URA6Up6ZCoIR2CwhSiOwVN3O2l6PXLCWrL50uRssM+M
         3AU2fFD4AkB6kwltDt8T5qyTxAvVRZbtcJlNoqeKNIKjOQsFI5+bEAmkzYsuqLXolGTs
         XU/NxITBoOYIymNtUw1LHEmEuv61nwiWNrLoIx8U78/oMJo+txBPjhZdPPXBXXuZfyad
         Dku7TWiXSihA0jAV8h/KYShLXzA/h1qevdHOUZThgI2GdXsyFIV6K6/9IrP1F4yLYnUJ
         TRIJrPXNSa0AV1AoKuAqFftsNRFsMWlfAKhsUoONlTK0cYqDIif3x2shh+Q2ABVNZNDv
         Tk2Q==
X-Forwarded-Encrypted: i=1; AL+hErGCFG91M4grVFgIMXu0PpYRwdweTKgCdZWXKSdAgMM3xjJ41oK96/un5cXP/dRv/DBX5USTnqQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8UBZD6szHhj3wh36zQZWQem/F4rT287vFtU1PZ4OuISxaGSrEk
	Xz1do75Fgth3X8MU+lE5M/wZrwGSMLAKHSQrTjDc5PjIJh4isIDueOWZDd89N0udeWWrWf04WXS
	2qrbhxw+DiA==
X-Gm-Gg: AZFdTZfw889SrXxqN9kX9+LRjU7cjV33sPYdylWQZ5hXToDCn/MSrxRl++HqlXGuLgv
	tFX4k/T3WkYReZWwPW1eXIaD0NNj61QFrQUBovlEkBK6pe//bXIKPJ4akCo1J3AdpXDiRDO1Q79
	qoBZkWSCzDt+CNOvEzErsxz3D0hHLrXKD1tKJRNwX2TGijVa1PAToAGY05LqXiuMTW0b62ffjFW
	GgSii2TOKYUgPbZpK1Ho5SqpaiHjODuR5MHBu654HktGL5py/XosCKLnhrYTW4Oulizmr8i7bwO
	ep72fkOytn6rAVlz1OakCOfrvu32M7QTxgUrK+vTGe2Q06nF6TkRMS9xvxPl2wW+yArIr2CXSJX
	z5GLSaH0S3r8nB94Yn3bRiZUiNdlVghB4XdiaSoz6TpEL7WZDMxrCEhFVRciKB/Q+2DYle9Jpew
	0Lo6TXBsIXoR14oT4d27Eiu0yzOquzBNUpcV6hsDgaq/TC5qRn7IvgijeIdF5UK2CJlKEtLeTQK
	E5dXxeYVQanZEp5H/wYDgKD0Ub97uAgu21Fu3vA+Q8oyky6fgsBEaum1f2Y6GT3+uH1FTgRPsHv
	gfkWVg/5z2qcSFde9DpvadJEIb0SXhF76bM+379kcA==
X-Received: by 2002:a05:600c:4e0c:b0:4bb:875b:f23f with SMTP id 5b1f17b1804b1-4bb88827f0bmr689806765e9.33.1796113356580;
        Tue, 01 Dec 2026 00:22:36 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865a2sm1039322965e9.3.2026.12.01.00.22.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:22:36 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH 0/5] pkcs7: Fix some certificate handling bugs
Date: Tue, 01 Dec 2026 11:22:26 +0300
Message-Id: <20261201-pkcs7-v1-0-ace9edcd1a53@pereq.eu>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQqDMBBFryKzbiAZqJFeRVwkcdRpIZVMFSF49
 ya6fI//XwahxCTwajIk2ln4GwuYRwNhcXEmxWNhQI2tQW3U+gliFaLvnrbVk0UNZbsmmvi4Ov1
 ws2z+TeFXz3XhnZDyycWwVHVnqoTz/APrxUL2hgAAAA==
X-Change-ID: 20261201-pkcs7-22b85760f720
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

These bugs were found through our formal analysis work at Pereq.
I tested these my loading signed modules.

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Dan Carpenter (5):
      pkcs7: Don't trust a blacklisted certificate
      certs: Fix error checking in is_key_on_revocation_list()
      pkcs7: Clear the ->verified flag before checking trust
      pkcs7: Reset the signer identifier fields and check them
      pkcs7: Fix support for subjectKeyIdentifier signers

 certs/blacklist.c                     |  2 ++
 crypto/asymmetric_keys/pkcs7_parser.c | 14 ++++++++++++++
 crypto/asymmetric_keys/pkcs7_trust.c  |  9 ++++++++-
 crypto/asymmetric_keys/pkcs7_verify.c |  3 ++-
 4 files changed, 26 insertions(+), 2 deletions(-)
---
base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
change-id: 20261201-pkcs7-22b85760f720

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

