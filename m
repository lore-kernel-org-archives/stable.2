Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796305763;
	b=YTv0X5HX4X0O1Oy5kqjf7/Lui4rZbwoqkZQxDtRNO9vhS4748y/QSOTQ0L1wzTay2brx
	 tnrcMaI23TrX5znCJAf6xl72krvNGs0DAz2bchY2f+kWybr49gTp1Joj7OHg9jP4DYZWy
	 5slDrkoJ7f7wQjCBO/8AFBiqyqvtAS6GXW0MTMBcG2oC2Vy1etnoEU6B1ZCJCrrEPCa3C
	 6cRFt2642wEfdnTu+T3tHfIl4LaKGrIqWYahqEuB99vjo493xRSiegZjs9JJykqara7W3
	 OkAVSLJmnIl0u/RuozqIwj9BEAy61E/h+jDLGzScNzAAHW9mseUeqQGf/gz/ePxgSpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=wmlLTbruoo/Vx35xZfztaOw/o7bIqcO8IW6BslhSq6U=;
	b=d4oSUU3q5f2MhHEqeTDqlWteLTkhfjfY/eHWZWYvV1tZvrfNgIpiXHF1D0rA90sxwd8U
	 9UFV4EHxNdcGlannKKqqtrvuoaunSsjNEmjuvBI4zdWoGNm7SP/r4rE2k4oWBjb15k9yy
	 ad42n/MGUS6duR/ag1LyPWOHYKE9qv+uqgNAZooHgOAMYQOPToYJynn9BmAKvhD8TehXL
	 svgm7tkiJBeFNL/U2s6gwpLZkMOVNr1izPGh4riGwOdnFzOBwfXgEyd+4RtxMIRTjirzE
	 aOx9d1Yn4Y3dMmORV70GYyk3617Xm48GhGH7ZrHYbEQAhXJfyDpOUuf6M2WOXiRgS3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EXTUboom;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03EAC606A32F
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 13:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03EAC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EXTUboom
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38431138772so19466462eec.1
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 05:49:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796305762; cv=none;
        d=google.com; s=arc-20260327;
        b=ajCxvX9KLnkdtvDGF7TbkRORXWwf06DL/VZ/t1cfLwkBLJZYch9fqbOqJaQ8E7iCQg
         xtpdHbZcQA460mzSc11TA1AZEadCbMfwo97Y4aEUT7chRpzEhT0wdH5XvcXWYMEa31xA
         SNWNP6J4Wh/hF/plnYvcOtOzcrcryLVnO3ENc2PqOV/6JM1NeN59RUPW5gPI8vpsYRtY
         JUWSLCjX6wIceWOeObyT9c5qaEj90m7QAShJsYuoOOQ18h8BxYNqsQkaMkYqpCun8O0k
         yJFriEeCBpCpIqu85qqJdZLnlTbfSuxNvpNSvx3zjXM5gfbl1eY5Foc5Dh7JmyKk/0FY
         bw3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=wmlLTbruoo/Vx35xZfztaOw/o7bIqcO8IW6BslhSq6U=;
        fh=wvjAGHTB61/t2LJ08ioRrBIMtlDguUhRCUx2S6TSWMg=;
        b=kDGQ7vAX2Si5+gltDLHe7JgxtL1Hf5YfGLeV9LmIKuM6pvfOK0ibsgsgVs4Kq7Gmjn
         8bYYi/hfEuJfj9S3kp+SNTrcJe4nAji+CTcIdA+ztgUYXGKAVd3N3CoGAFCdFe2MvTcC
         2tjh1tm08zjtbw2QRVUD7oMaRnsmoUAjOvFsHKS/ir/C2RnqSr174srO5FvZ0S5NqOR9
         VKehWVGGGq11hI0woEZb8/Bs7m2YkEoEZRCeUKoAn0vIQhprfHbbp96CR96AnqL4AKiH
         BWlKLRT9MG021g8tSbZHPOJ2nUUBL3VVvk/6Xnosm/99qS6zVd9udtrta/RL95qe7ulL
         Enjw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796305762; x=1796910562; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wmlLTbruoo/Vx35xZfztaOw/o7bIqcO8IW6BslhSq6U=;
        b=EXTUboomZktu1wLefQH3ppFkQl3ePAfIPg6V4kvngqb5QMJc/KWU8vhQ2u8Cnavcaa
         OTE5ppP39sShe80GgG9BZFg4ziidLreSQuwiEliZGhY5S9wz8XIcKR/ARWN1JYvyfKNG
         1gxt627WK5pj9tK1aHCjMdzgUX8Exr5NDO1Wx1dpmDh9MxGlRZN4EUDoB001GdeQnZMY
         EVzYwUB1RTJi6pkTDdyffqG9QHFIZiqLehj3nNv3IHpiiDCJ9noZer3bDYoeQtVPwvOb
         HxbBvHqtwVraYxwMihJZiGyT7YB5nk0CU0T2uJ1We2AeGBDQqg/drGb6wXXWcRD3e1+f
         lA7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305762; x=1796910562;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wmlLTbruoo/Vx35xZfztaOw/o7bIqcO8IW6BslhSq6U=;
        b=2Q4t8lQaMKhnAwpAl/LnuU1LQRdPOrLlvBN8KDLLFUgBbx9evMPwL027AOv+xYCHXH
         JmhJn8UwTzM7abn5Xsm5MidCSsHb8XJWUAsMbtWKc7nyO5nAt04A3DyXrh0Mm+/4YYFe
         pJYfNcGOSpn5Lr4a72auNpFR84YisFdL3Rpty6Tu67F27EdNHFw5dmttKsMsevAyFPVe
         LeWxOMyoWRo6rxrleKqXR7O34m5SKxC5i8GYX3tPZlX+p7QJy8boN10kwXXIqwD+bdQu
         cOMutQbHjqxVf6+JcnW4BD5P1y6yN6BgZg1Kn+wmvGonrAXHz9/A86eeLDYi8qjo8gkT
         qtIw==
X-Forwarded-Encrypted: i=1; AL+hErGwaDnr1yhDMjU6jVwuszmp6tK6OXSK7mDrpcZVpgbAKHkFv88Iw1FpuxQxfjWc4IV3rqBSMO4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kTee5kYU46eFpmsJ3BMMABzoHnC935GdivmhDki9s3mDFJu5P
	Xw91kkOuZPPoNUKYSyQm9mexkrKSrxPyUBuvbNMyssakS+xUoWaYwJOqOjPuedDVuaqn1AgjD2T
	oKuewc1RW+fEyLuo+G2qQc8kJY7W21i8=
X-Gm-Gg: AZFdTZc+cZnZDoF86AWP+JHe5qXX8fwgIOY8Z+uaPDC2sPL61uSdPTnHnj+M0Gs3HA5
	cFdGJ2tXOLLJDweBr80Bbz5a6hip5Qffe3dSHRG8Dx9DUryRbMtqn8xPbdiFuIKtRt/OsM7r6ir
	n5nHDOoemGLdKmBUGWI4yvc6Aw2BE4x5n7v+PvGHy3jXhJKBBCEGOQP34KNv3qElI1b8EoyJqJV
	Po8Tx9yikU0HFyKAsC1JKUqoJCEIVeG9fFHJEYElEMM9mFHLPRmaDnJk9S/w6HoTiNGud4zZYhG
	JA3z5n2dx9VRqlXdIx6bXvGS4cWth6AYRpbvZXYdCrQJrOWtGFfxD+UYSwYCO1hNJ6hq3zaQgBO
	0XvQcBwFoRSM4YvWSyf4MMCSUkm6tTK47YOkARJc6DDgiXd8n+4J8TyNR9Q0pN/sdddKCpOQ5pk
	K7ECsB/nAhZrnZ9w==
X-Received: by 2002:a05:7301:240a:b0:386:de41:be4e with SMTP id
 5a478bee46e88-386de41bf8fmr23639305eec.27.1796305761941; Thu, 03 Dec 2026
 05:49:21 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-digsig_send-v1-0-2797f094dac3@pereq.eu>
 <20261202125716.6d3b02ad55f627a480550617@linux-foundation.org>
 <axEJzXaPNmEYtgSG@stanley.mountain> <20261203064437.GA69004@sol> <dc14dcfbd1a0ff17aabc36593276341fe78e3cf4.camel@us.ibm.com>
In-Reply-To: <dc14dcfbd1a0ff17aabc36593276341fe78e3cf4.camel@us.ibm.com>
From: Dmitry Kasatkin <dmitry.kasatkin@gmail.com>
Date: Thu, 3 Dec 2026 15:49:09 +0200
X-Gm-Features: Aa3M54o4OqgOgeukuVjKz1uw-JVxbKlloQTi1JEQdP-dxa8Ms8tAyI2i2LvbP6Y
Message-ID: <CACE9dm8jofM_ciQF7hyjkEBh_JECQCGVWMiNhWKGsUphsM73_Q@mail.gmail.com>
Subject: Re: [PATCH 0/3] lib/digsig: fix some bugs in digsig
To: Mimi Zohar <zohar@us.ibm.com>
Cc: Eric Biggers <ebiggers@kernel.org>, Dan Carpenter <dan@pereq.eu>, 
	Andrew Morton <akpm@linux-foundation.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Nicolai Stange <nicstange@gmail.com>, Karthik Bhargavan <karthik@pereq.eu>, 
	=?UTF-8?Q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"stable@vger.kernel.org" <stable@vger.kernel.org>, 
	"linux-crypto@vger.kernel.org" <linux-crypto@vger.kernel.org>, 
	"linux-integrity@vger.kernel.org" <linux-integrity@vger.kernel.org>, Roberto Sassu <roberto.sassu@huawei.com>
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 at 14:09, Mimi Zohar <zohar@us.ibm.com> wrote:
>
> On Wed, 2026-12-02 at 22:44 -0800, Eric Biggers wrote:
> > [ +Cc linux-crypto@vger.kernel.org and linux-integrity@vger.kernel.org ]
> >
> > On Thu, Dec 03, 2026 at 09:18:53AM +0300, Dan Carpenter wrote:
> > > On Wed, Dec 02, 2026 at 12:57:16PM -0800, Andrew Morton wrote:
> > > > On Wed, 02 Dec 2026 15:20:27 +0300 Dan Carpenter <dan@pereq.eu> wrote:
> > > >
> > > > > Pereq is doing formal verification work.  These are some bugs we found.
> > > > >
> > > > > * Dereferencing an error pointer on the error path
> > > > > * Not implementing the RFC correctly
> > > > > * Allowing garbage bytes after a signature
> > > > >
> > > > > Fixing the last two bugs is just about correctness and they don't
> > > > > actually affect real life.
> > > > >
> > > > >  lib/digsig.c | 11 +++++++++++
> > > >
> > > > Thanks.
> > > >
> > > > hp2:/usr/src/mm> scripts/get_maintainer.pl -f lib/digsig.c
> > > > Andrew Morton <akpm@linux-foundation.org> (maintainer:LIBRARY CODE)
> > > > linux-kernel@vger.kernel.org (open list:LIBRARY CODE)
> > > > LIBRARY CODE status: Supported
> > > > hp2:/usr/src/mm>
> > > >
> > > > Someone please change this!!
> > >
> > > Someone needs to summon Greg.  Say his name three times.  :P
> > >
> > > Realistically, it's probably going to fall to Mimi or maybe we could put
> > > it under crypto?
> > >
> > > regards,
> > > dan carpenter
> >
> > lib/crypto/ is for standalone cryptographic algorithm implementations.
> >
> > lib/digsig.c is a high-level keyring consumer (using the keyrings
> > subsystem, which lib/crypto/ has no dependency on) that implements
> > support for the IMA/EVM-specific obsolete v1 IMA/EVM signature format,
> > hardcodes SHA-1 hashing, and uses a bespoke implementation of RSA PKCS#1
> > v1.5 on top of the MPI library.  Only that last part is a cryptographic
> > algorithm implementation (of an obsolete algorithm, of course).
> >
> > I think it should be moved to be alongside its only caller in
> > security/integrity/ and renamed to digsig_v1.c.  That would make it be
> > owned by "INTEGRITY MEASUREMENT ARCHITECTURE" in MAINTAINERS.  Likewise,
> > include/linux/digsig.h should be a local header in security/integrity/.
> > Documentation/security/digsig.rst should just be deleted, I think.
> >
> > Mimi, Roberto, Dmitry: does that sound good to you?
> >

Hi,

Sounds like a good plan to remove it...

- Dmitry

> > Note: at some point I'd like to fix the kernel's RSA code, in which case
> > digsig_v1.c would have something better to call than the MPI library.
> > But security/integrity/ is still the right place for this file.
> >
>
> Thanks, Dan, Eric.
>
> Eric, that sounds fine. At some point, the original IMA v1 signature format
> should be deprecated and removed. It played an important role at the time, but
> was replaced relatively quickly with sigv2 to support other hash algorithms.
>
> Would you be willing to review Dan's fixes?
>
> Mimi
