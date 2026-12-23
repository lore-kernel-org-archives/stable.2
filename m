Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039051;
	b=ZWAfUquH0qCJILp4hncgTmJmfZPtheY3wl5jxJ1BXSKRinn1AtEMkfEde/7ot95lzskg
	 +z18Rp7m6l4md51dckvaaAqRPLX6J/DQZXbJPDefcXcUl/LoaTGpcovxC5GDfPLdmeisR
	 Wd8d4N1VdDFBfKjJwe+PyHOn1yAskaI37hhzGmzluyFResp/R+CUeljJ5r7TUrVGI+Fq8
	 IytsMr56avdaPFn9UxJK9qOUqZrQv8KN3nXCgupHqvKvadxdy/CKP32ZKuvWd02DsSD3I
	 6hW8XRQm9Tu3/I9eJ6Hx/F8qzYC//NNZ9ngSc5//bYzgAk0CzCetSwnfMyw4si9PbsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=YfdgQXGIOEL3Gly+FoJxcZKPTgMTLW6f/l8X4e+oEOE=;
	b=Sbm1jguGUO7y0vXEMIoGwXwy9zxN96lEWdOkSAL/5gUFyAoapjhKa4KRAdrZhaIm51Ac
	 ULFO9iN5RBe3V2nt5t+IR4BbvwjjLZ5d4dJ9ZXNCi1xRROSzLg99a09LxDcbqDwFz6tPn
	 63EjIUEfJWFABpSdwLNJwdeRR1KssOtW3vDmlKXewHDc9yqy1hYg2iTk6xemU4M3or0F1
	 Q2DZ5Xyz1vN2G7zhDLzr4mPAR+Ivtusgft9Lluf0j3DSQj8HhYmBGOvREOSU0OXEJ8A4L
	 7UI9TDkTa+hPwdUHxJ8483N7h+gVGIerRKSGI/OwO/0L847LVkSV9RYSJ/8fLHcgtdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=n2RXlMpl;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C10606A333
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 15:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15C10606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=n2RXlMpl
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so18600095e9.1
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 07:17:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1798039049; x=1798643849; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YfdgQXGIOEL3Gly+FoJxcZKPTgMTLW6f/l8X4e+oEOE=;
        b=n2RXlMplIbeg/D+BJnBVAA92eAfthcq0M5b6jc1ap/wR/ia6do21lhW2VzTFeSBwCb
         9MeblKzHO5iIAIVHKesI2GYTLXKyT/8dB/Rzot1X9Pa/MM2cEzcdFgL4Vao6Z6+5JRJd
         7lwd8bBCvfVzY1etDPh4tOFPmiH8TPvNIVrgl0jN9b494G9OeKlYyZ/0lVSBrSuMdWfS
         eq575OtOmPWmW5fSBnsHp6WHP4eBHd2qZL20sS+ke/Y1UlevLYZtRpeIDM4tgPa1tP6b
         /cmKxv0lcQuBDWXR4aAgXhMy9xmN2ZrVRQtnwFpGDf4SAabdD03zfF6Uguw7s4nWDFSE
         FVdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798039049; x=1798643849;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YfdgQXGIOEL3Gly+FoJxcZKPTgMTLW6f/l8X4e+oEOE=;
        b=XFScpdyIm3Df0viJFNjhjfKfz3JLA4e6ZeJqtzbqywm+hAa3sdVtVrMhAap13P4oYS
         OwQzZ2sIgVQZahudQQXnd9naS2q+ObBgFOTl+hxnBESJSLg0w0bCTiRZ/9VurHKq2/4k
         leLh3kzO07jYv+9dSHTCMdkRj6Ec8owANNWL9A/CgV/oBTv7fBJwmu30wc+OCaafsWAx
         v4eE/dRWnJ8WVrcB9zyrqU7jTI6L4Y8Hi0VJyiXiPBsyKl5VWh7H8tIF+yINvrXnHKmB
         hPTGZ0VZrfu63/meatxilp09OSX/Wxb9H5dyB2bmHCL3GALDj72pKRFahQxh4sE9RLi/
         ZrTQ==
X-Forwarded-Encrypted: i=1; AL+hErFxiXl5AFkgasooyAIHEdkaNa9JP7guCIzoeVCq3NwwWEOj366y9LsPnUvWCUgZN48BwbhnWFA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4xJFF6/Q+W9O+6aTfV8Jp7iN+6jH8frAuky5kqpUl0x3XF7lh
	0YCsZniufR4ubiLgBXc216fK6tSMpac+8C0caMOcxuInLH/xyD1kLhOgnlzp65UfqZyA
X-Gm-Gg: AZFdTZda+mNYTwF/tQfSVJjqMZmv/9xMM0touOSIskykEikTF7hdCe3hN2iD++nFg9L
	sb7tlB0dWqf5izVJVZnla+qcnbKZ2v4aoAQAIDjRe9MS+EgAUlEKIe2L0jaHPdMNuVN3vdD26+s
	DwTTvkGag5fGeAdmTH/RJjNKepTfXGJGLm4LubquQXzZ+5TfL6iN01+GAKJwzNt5APNrMt/5kdU
	rj1HEbmbxD2SrVscoe25gfDJdhxYNSgoY4/2ksGdyMpdW802qhRjoKKdgAiEjqukpM5GGbTzFLU
	djx+cnnefjz2nCUaKP+N6t3CVCJguavEJlerXpz+9s5dFcQ4m2b4yFP0EywnOO1+WucYtBmmtD9
	luvaHN7k6b33qx1iJWDubsvtNd/rXkjm+XJX7Y8ceYad7KPAMrcc+MksfnUD60ERumAIS8JBWzq
	wzyjuV2rTKe0JkDkoVpsNmVXhtsOiKAMRlnGdg8750V3+5Z3vrQ+PiTqddDsDveQFxpmHIEkI/z
	UjhJJe2jXl3JYMSOgc/9HPu1IiMyAcfKbnw60pT1cGMYisQ5Sz3pomwIxmfNK/J9HHYNXvmFtWA
	/vY4x0wEqMCiDkbRXo9ivsezWdlxHL1iBKSjD1K/RUHF4UErxjBSNDRatL7NLqCEyYe2xZN7Lka
	fvlpD5iHVTjDsUGZZ5RGZeJsrATknCiujsxRWzn2gIAx38sUkd+YWQw5oqb62bp3XUM1D+x5Qkh
	+MtS/wCf6p4RpSPnNmBbA3NRk=
X-Received: by 2002:a05:600c:a0a:b0:4bd:a2c5:1baa with SMTP id 5b1f17b1804b1-4bdcf8abc58mr111107715e9.14.1798039049274;
        Wed, 23 Dec 2026 07:17:29 -0800 (PST)
Received: from ?IPv6:2003:cf:5713:9e00:93eb:9a9e:51c8:7407? (p200300cf57139e0093eb9a9e51c87407.dip0.t-ipconnect.de. [2003:cf:5713:9e00:93eb:9a9e:51c8:7407])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad3e6esm293814865e9.2.2026.12.23.07.17.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:17:28 -0800 (PST)
Message-ID: <cec8279c7ee66173494dbac3829a4ec7c0fe9d1f.camel@amutable.com>
Subject: Re: [PATCH] nsproxy: restrict setns() via pidfd to the caller's pid
 namespace
From: Alexander Mikhalitsyn <alex@amutable.com>
To: soovwv <soovwv@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>, Pavel Tikhomirov	
 <ptikhomirov@virtuozzo.com>, Alexander Mikhalitsyn
 <alexander@mihalicyn.com>, 	linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, 	stable@vger.kernel.org
Date: Wed, 23 Dec 2026 16:17:27 +0100
In-Reply-To: <CAHt6fQNAdLg1vewGw5oZ3n1EpS6ZYKN_L5=bFnZ_-J=hdDKxZQ@mail.gmail.com>
References: <20261222145312.54636-1-soovwv@gmail.com>
	 <f86abe388df8b1c260e6c9b21f120416bd1735e0.camel@amutable.com>
	 <CAHt6fQNAdLg1vewGw5oZ3n1EpS6ZYKN_L5=bFnZ_-J=hdDKxZQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-23 at 23:40 +0900, soovwv wrote:
> Hi Alex,
>=20
> Thank you for looking at the patch and for explaining the problem
> with
> it. You are right about the capabilities: the owner of a user
> namespace
> has them there, and that is how it is meant to work.
>=20
> > Imagine somebody privileged but sitting in non-initial pid
> > namespace and
> > holding nsfd fd. With your change it is now blocked.
>=20
> I see your concern, and I should have mentioned it in the changelog.
> As
> far as I can tell, an nsfs fd would still work, because it does not
> go
> through validate_nsset(). But a privileged caller holding a pidfd for
> a
> target that is not visible in its pid namespace would be blocked, as
> you
> say. I do not know of a program that relies on that, but I have not
> surveyed userspace.
>=20
> May I ask one thing, to understand the design better? ee8323fdc827
> and
> 0a5864ad213c return -EREMOTE to such a caller for the namespace
> ioctls
> and pidfd_getfd(). The pidfd_getfd() submission left setns() alone
> because it requires CAP_SYS_ADMIN over the namespaces being joined.
> Are
> the existing checks considered enough for setns(), or should the same
> rule apply there in some form? I would be glad to hear any views on
> this.

yeah, and I've even replied on the pidfd_getfd() one here:
https://lore.kernel.org/all/3e4103cbcf7b76535e2f957762174515ef00f08d.camel@=
amutable.com/

And my philosophy remains the same - pid namespace is not a security
boundary and adding checks like this just limits ways how people can
make use of pidfds. For us it's cheaper just to forbid everything, but
we need to remember about userspace consumers of all this APIs. ;-)

If you have a *real* security argument why we should forbid this -
please give it. But I feel like you just trying to follow an existing
precedent and I'm not even sure if that pidfd_getfd() check won't be
lifted back at some point (if a good use case appears).

Kind regards,
Alex

>=20
> Best regards,
> GeunSoo Son
