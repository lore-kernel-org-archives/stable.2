Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856415;
	b=j46uJAWU1+Q4I58aXLDr9oL7/hw7fLGwoAix2CSeK7WJQpA+GH6+HxkeqQBrDcwW5VVP
	 2QgYECr9+9NhyIwyKDt/ebAJGrzj4o+ELPc2S9D9D8f+MqTBwKmeIEYYYqmmuR1wH1dqy
	 n1jG5rhXxPKayYpLoBRnx1KVt12MkiSwcGqoaKLg4FA4XOPquZOUYOCD3UmE3lLMQzYAg
	 G7i/a/GJeN8B5zjmFVlke2hVdveEhYnTNicvidDaDSbZwCd+veaTIfPA+pOisv/H+1iu3
	 mR4N45LVG657g9PT3Z0UjHBsop/1WkYO+BHQRrxw2F95UxD+xL9KymshhFVMgfMKnuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=afofDBhttN5eXif24VGRF04Dtu6SLb4ZczUuOpcXEeI=;
	b=GyLhV50sXnplROWkls+g41m5pm8PsDgvbxpSgFKDtYAykiOMhRzkPAvLriw3pLgO1GCk
	 TxbXFE3yvoLmzjyjVPSuKf3+kxxQN+t9dF6Jcx/G6sVkRL65q6WzO7srMq7sDFpKWOtgL
	 pdreHaePpF8Y2b6EmvM/DxwXjJ7rZsY2fopr9QFCFwgskYZQhGPYcBtQmNOPMwzTCeGKo
	 W+1mXK8E6o10J+WGVUBCWSmHZRtfvfbizOksKLsQ3Ktm1uUop1qzQg8WbgOIE0B0CJftn
	 9EnZdHMjK37SQKk6TuQ348vz9ndXx+f+W0XDop+KoMtNxQrmbdBY712n/Rt5tiOPrwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=csgz5uDg;
	arc=none smtp.remote-ip=209.85.210.228
Received: from mail-pf1-f228.google.com (mail-pf1-f228.google.com [209.85.210.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D3B6606A334
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 22:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D3B6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=csgz5uDg
Received: by mail-pf1-f228.google.com with SMTP id d2e1a72fcca58-8e0efd1bd5aso867395b3a.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 14:46:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796856414; x=1797461214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=afofDBhttN5eXif24VGRF04Dtu6SLb4ZczUuOpcXEeI=;
        b=csgz5uDgs2laOPQZhMOWpTsRqTQFQZORukQZ9JIDhQcsgNrA3Bh0IDxzWT6nZtCkbv
         Y0GuFPeHXYD3x0lYWV60e9ftFsbYKT3VNDyNfpjLGPBesBguoXvt2Ncsd9lWt0GlOJoQ
         MI3pX2Q9UG23ZeaAm2iS1qpm5zLiWX6RvVB+VJGK5+BJ7yQuiz4b/t/ZkvQvawjmJiSs
         An/DgZtsZnWzxwoIqy7s3p9BzEOKoVaIKLc9oCXbw3r15fxWj2lATNAdVro7AwfGzJnk
         GDn0jFnct1q2HyjCP1cb/V3Iwp1qEw26RchFDkMnmD7qJGvjmqO11zBYKitmnkkcFAU2
         FTKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796856414; x=1797461214;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=afofDBhttN5eXif24VGRF04Dtu6SLb4ZczUuOpcXEeI=;
        b=1uFeKPOLMc87es1ya4KyIt5uGA1Q4UBmgzOllSPcvstBcwGpGEqWAoHXqjonwFspuY
         nCwc7r5czc3LkNGhKkVI7bRaCcUWgNYtYKclSacMZkeerlg6fQmPz9TcMlSpReyuOJo+
         prWwvM4apXavW1DJ49tVi4V64z/3TQwXqJx72BQc3qi8hluyYV1QVuQiXw33S8UJF+R6
         c41acIeKACVsIP/dcmTmrR5u09coRyHMPvcgPNamVvq3iyp2tLXZsNwjVNv05wK8uZ8I
         6Si/PUIAMSPI3QS4H1Vpjq6tChxezTROHIFsGFagsCuVBbncMJB26aY4jr5ank7CHwHN
         OHZQ==
X-Forwarded-Encrypted: i=1; AL+hErFWc9QkvgqntyBJwN6FSrs1VTRscxxD1MsMm3/5Z9ZADEVIQvOywQsOmYJEUMZl3TCFC6qNoiY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6+ZJHH1+N+jVqrLgRO6zvCpWf5zCmYBndBLlyeSsUf3l48Gmv
	yZVkvRUN+a9w3ROafAzab9Znn58d6YeGvthr4qDHypzdRr0d6mJTBcMYS9he41yT6zkJsPs9kX1
	+KjpOnWxlIUOzI8rPvlUoTfyx2dmXI+gO4EnqFnaarqSND5LmZBuN
X-Gm-Gg: AZFdTZdZshIU2j4ScjZKz959afMpoG7Tm2ueNeqN/crfSWIboPvyAoUbzQ+tPKpyijM
	OKduqm1BK3IUUBfOh4yVGNOpJrVfgVP7Em0l+MkQF6WNGqhyDNnhSYFtYFpTsI2VE/1NHBjFagN
	pTohRakUg2K2UP+Dn/fv3IrxwjRiSmF/Iz7AVf/WJPv1axYUg9tGaVh7LGA1Tl5YlGUXndGaFnw
	ZWWY2+prottJ0LWmomgb6mEtM7H5WS5wwdVxajt4yuCrEKARcaF08VDuQ10Nrgr3wh+7G316kx0
	g8I0D3vo63qAPVQJUa2PtSr0lDqfo8QVMEAhx74L1oAfgKauW2LhrmTQkfIrK629QRP/V6OpMb7
	zS251S3NgQ1AUphl1dc4JqKwNJyo=
X-Received: by 2002:a17:90b:1c06:b0:3b8:6d65:d43b with SMTP id 98e67ed59e1d1-3b86f70c2efmr4104201a91.50.1796856414285;
        Wed, 09 Dec 2026 14:46:54 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8a0503291sm198419a91.8.2026.12.09.14.46.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 14:46:54 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>
Cc: Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Mat Martineau <martineau@kernel.org>,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 0/2] KEYS: Refuse two keyring cycles that are never freed
Date: Wed,  9 Dec 2026 14:46:51 -0800
Message-ID: <7ddda417-d788-418b-bdce-b36940c772c8@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Two ways to build a cycle of keyrings that the cycle check lets
through. The collector frees neither, so the keyrings stay
allocated, and charged to their owner's quota, after the owner's
last process has exited. Both take add_key(2) and keyctl(2) and no
privilege. What is lost is the caller's own, up to its key quota, so
I send this as an ordinary fix.

1/2: a link that closes a cycle through an invalidated keyring.
     Since v3.13.
2/2: a cycle made of one link and one restriction. Since v4.12.

Both were reproduced on mainline d14d00a5fea1 and are tested there
together (KASAN, panic_on_warn=1, and again with lockdep). The
reproducers gave the same on 36727e33dc6a, without and with the
series. They are not posted; maintainers can have them on request.

This series was produced with an AI coding assistant and reviewed by
the submitter.

Andrii Tereshchenko (2):
  KEYS: Check for link cycles through invalidated keyrings too
  KEYS: Check for keyring cycles through restrictions

 security/keys/internal.h |  2 +
 security/keys/keyring.c  | 95 ++++++++++++++++++++++++++++++++--------
 2 files changed, 79 insertions(+), 18 deletions(-)


base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
-- 
2.53.0

