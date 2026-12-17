Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510643;
	b=F5QGcRYURkGewmdPVCkXsp70oOvQfZ/ADIuBkxDu2QrKF3Q+q7EVdB6SpQ4eMVhL9OTM
	 rkuLN/38lgEwkYiHcIbcjsoxOOMA+qGeG5N5dX9BTsFnaQV3en0YCfmGajYVN71+WayAO
	 rRJAuU/TXcKIwwr3ksyk68VSfSRh/DSLURzm9TiRa/JmlYUaybezKj2YXx+UmO3wXcdPs
	 FKQljtapOkiq1FoA+w9HTtR3GYitpf6O46YQCC54HJu8ktizIPvliztscm/gOsEX/bb/4
	 BVabn4QymmkLbIJohu/spCPgVVoIs7n1GZyrIurBAot409w4ZaiJ/+Fwal8wTW6NugQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=R9hz+zKZzxcxpo4Lh4U6uT8hn8DChcLzMTZQO6QFWy4=;
	b=bqUZL+Yq0LSvr9aXX0i0Pz5GiACZ3FtaW1ZshBMHTE0CjGwekRxwq7o7SsK3OZpi+f6R
	 KLtOTj3PYnuw5acwdtzrnNYq8iYrEX4COBpwsi65pdGtI7hASSw7fEi3BivbzMlqdnDDh
	 9fzzO5TO87FxanQ60W+3uNJuQjVbqMIWqnITN5a0z9ed00rhrOiq8ApjhKK0KKZMfSR+U
	 0GzdCu/7XTH3pPWUjgxAVBPvbQ3n35T+tpBEm3ZsVUatTS9b+dghixLUJrIfLElWU61cA
	 Mlfh2lDrvJX/+lErA55Qa0bSZMpY5Nw9tFa+BFG5vs3hupvLwunaaUnGLOX34RnVM3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qRezPb5M;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD214606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 12:30:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD214606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qRezPb5M
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso6612945e9.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 04:30:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797510641; x=1798115441; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=R9hz+zKZzxcxpo4Lh4U6uT8hn8DChcLzMTZQO6QFWy4=;
        b=qRezPb5MN/EDEint1cYaXKVUv1dHvqN/c2ExNSoMPRApy5DngXTtWHnB2EzrJo7oY7
         DWz/bMNTkBdYis/8tI3+CqdcNtEFQ84lHMSuFmMsJ4gI0XRM32HOQ3lc3FFawLoBLrjn
         mh4fScBeIe65OghVQlF0NOG5m0UycBooQ9PUZkeLmrdgPiADN2gnOaJhEfWxNBT0x/iJ
         V58bqbRXkhX15eqlUJ7QCHZ7bT/ynjXK97TquHUhlioIR3xi9xst2riEFjPVwJGq+tqY
         Jid+Jke2W7fXEtOa8VsudKUAsCaEXmT7DBQtAhiWOmp6tC8qRvTq53bLOxHxf8edkCzt
         XKrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510641; x=1798115441;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R9hz+zKZzxcxpo4Lh4U6uT8hn8DChcLzMTZQO6QFWy4=;
        b=HMdXkZpHGi1mEQ6wEAwV3O56+SQb0bhvlTyo716STodBmc79+DYFCRn6wM2mRvHmtS
         EPf1/a9p2RQFLZG2Wl/bdvTOz46ZGlngdN47IkRDMQjYyX+SuLivzwBa16cKjxLAvdOr
         i60MHFn8ORl+7sN0vFIsL+h7KrK8DyiGGM/Y+3ZwJPv/akF8iESzlTG3bWjhYsnIIuQe
         n6lYnVIeh1YVknoQ2/pzq8a/7y4DfceOA00UJMZJRIRolmFZCopwFa4DoziSsHZ+n4t+
         IR3jyG4xn7lOKf0ysouCmS50vIi+GHJAXIu7646SbTrf+pS5gp2cLIPzKbKOanQwwKsm
         rAQA==
X-Forwarded-Encrypted: i=1; AL+hErFsQ8qwaUC97qAocM/tgX0TIEtHFADG5XwcV7G2p4XQwnNXftstK3YkQFWxNuQXG2QqDYgIzP0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEi8Lm7BLQ3CKjUIlBj2G2XaR3me7ih8VZwCKtovLaTNGVlJ0Tg
	gSxnrk7gWYTF7y6ezQPmdK2cGSiaL+C5vW6UWtNd1Z/wZaSpe56k5pIY+u90znCYRtg=
X-Gm-Gg: AZFdTZeOmIYAM0je5Cm4xWgNxN4UbgTPQEuCSaOpTfyT987ce7Xw9nqXQD/j2jifgq8
	CkNsV5ia5J3KroqNZ0y3t0TJ7cdeXFEVT9l1VEnkgY62b4TZpRWXzH/rUDRBJf0gvqW7DY19YBT
	5pJ2PHD5wwI2Oa5SqocmZ9Cquj/9SK9tJJSWT0vAwzMnCYWhCHlwK/A9rbtDUmIQ4SImu3Q2eTY
	XRTDtdC3huJeWCkPm5cIWlG7rbb2fYZW9iAty6wWG9SmohpYqz2/sCCbMShzaVz60yY0FNQyL5r
	1QqColCorIUMpmsSOgiCqOzX/GwRV3o4tNIhiYp2WuVdjEVJ3+2LgbWrImcRwfWVp/HjR0OZCpl
	LtueGTFzvP4jLt+YwqRUFrPMqYhDBFDx2lyqdf35k1UDfujKeLDiuT4tQie47XcMFj9WwLkWrgN
	YubQj01NUpT7lcyoRVEvZtc7R7NMfVOGNyvwLjP4DHNZS+dt1vskQ4ub/BnvK54fGpkiEV2WTjk
	5/Um4PQIvZ27iZDAj7cArYP8HpP5cOiUyQKSOcaihNT9HTeGetzGf5txDywOeJmjr235XYeUd/e
	+d/lWzVeZ+ES3ikv0H2kzvM86ctPFaPPztf+K0UUjBhBjoOZFIa8tgfWXzvqrA==
X-Received: by 2002:a05:600c:3b92:b0:4bb:db77:2a5f with SMTP id 5b1f17b1804b1-4bd9e0d8b1bmr30026405e9.28.1797510640889;
        Thu, 17 Dec 2026 04:30:40 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e60bsm11915148f8f.11.2026.12.17.04.30.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:30:40 -0800 (PST)
Message-ID: <7d629d389d0862d1dc96d191d3831e74e0bfddd7.camel@linaro.org>
Subject: Re: [PATCH 6.18.y] regulator: s2mps11: fix use-after-free in
 devm_of_regulator_put_matches()
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
Cc: Mark Brown <broonie@kernel.org>, linux-samsung-soc@vger.kernel.org, 
 Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
Date: Thu, 17 Dec 2026 12:31:20 +0000
In-Reply-To: <2026-12-09-1-daily-reply-0006@kernel.org>
References: <20261208173114.589411-1-jbt24@mails.tsinghua.edu.cn>
	 <2026-12-09-1-daily-reply-0006@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Sasha,

On Wed, 2026-12-09 at 16:21 -0500, Sasha Levin wrote:
> > In mainline (v7.0+), commit 5b3c95739d67 ("regulator: s2mps11: update n=
ode
> > parsing (allow -supply properties)") refactored s2mps11 to let the
> > regulator core handle DT parsing, dropping rdata and of_regulator_match=
().
> > Because that refactoring is a large feature change unsuitable for stabl=
e
> > backporting, this is a minimal stable-only fix for 6.18.y.
>=20
> Mark, Andr=C3=A9, could one of you ack this stable-only fix? There is no
> upstream commit to take instead, since mainline removed this code in the
> refactor above.
>=20
> The same fix was posted for the older trees:
>=20
> =C2=A0 6.12.y: https://lore.kernel.org/all/20261208173114.589411-2-jbt24@=
mails.tsinghua.edu.cn/
> =C2=A0 6.6.y:=C2=A0 https://lore.kernel.org/all/20261208173114.589411-3-j=
bt24@mails.tsinghua.edu.cn/
> =C2=A0 6.1.y:=C2=A0 https://lore.kernel.org/all/20261208173114.589411-4-j=
bt24@mails.tsinghua.edu.cn/
>=20
> I'll queue all four once there's an ack.

They look good, reviewed them all.

Cheers,
A.
