Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798049373;
	b=5kAvzEHyrkb0rMLyNzkOC35IpFRcoObWS092TXwVjqU9NvrYfn9vS5GQcgTpkwzyn8KE
	 G9v/OYBb6CmKtVJVhSZc38DXspNCKDH6bkiGpr0ZDSE4WgrM9mGuTlazgKK0FEPPTIFPA
	 CnrOM6YMDZDsh+6j7+4WSoCqaPsF1Gy6KZjAyrdAAWV8jpy1WlVmQ6PiYCMVnkvix4xzU
	 1sz0faSGd/3KTcElTbuB8Yl5SRxLY7QYzYSAMtTA/VNlzWnW6zBJ7CBU3rtLsjh6n9COv
	 wxhigmP/B7qqIcGLZxDD19ARx+K2ZBt4eZQ7okUcAuy/quSc/i9W8Cwg+kWZbu4+NMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OEaQCQn+b9vQbdCi20qjY2vakDlH0TABimStwbhYcXQ=;
	b=3kK/j5G3Bmq2kKlIECfQMOct2PMXOSFmf5x4DcWmBBjARivUgt2+8bmvtfzzH0C1/iOm
	 5bCbti8MdHbig5r7joevMG7pIsvpPAzqDkfT+F3xmVNbDmyLdv4sT7f9j4Fu+wBaDLUvI
	 sGltTW/uLJjC2UoSsuHzTYSpAHmLtczEHq3Qx4AVFOKuS6zMG4Dgy3uKnMXr83du/q8sf
	 5XvjrxdTCLVEpFw5JIaYn3AsaciSVIY74HKTraV1qzu7X2l5nzpQFcNkIvk+XI+uVi92f
	 zMVoChnR/ta1xRckhvsEjoKm73nIhGJb0UdtuF2t1huIE9hf/CvXGl71Yey69sRkiUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aKx0x1Ve;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15A73606A336
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 18:09:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15A73606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aKx0x1Ve
Received: by mail-yx2-f4.google.com with SMTP id 00721157ae682-8b921092397so1428797b3.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 10:09:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798049372; cv=none;
        d=google.com; s=arc-20260327;
        b=BSsihQaIqdE+ZNB/Cv3goZm6cpFMqbrDiETLusaivaN651M1IOSM0BE6HZwLqytJ+5
         DYUTJQsj2jE1iHd2t6CrhhKL6HyRYLPNSk+gRjvxJjU5X4redQv2JeLLFbYtUfHVowg8
         GTGpdxkfW6OgWpOWo5vF1ICWbfa0QGXH+C04QwtXDmGjEtd5cIQlCE9xPbno0v5oWJSw
         EoCXKP4OCUPh0igdyZQ9IINNKCO05EuDy5vQenf6mVhMsn/+fB6k4yKXCi74wJfWerLD
         TxmryxnIdbV2Ru0NwwdoFVyUgiuV3eo7ub4wb08sX/h5zcwfB7wzXneL3sPxacwAUKd/
         PX9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OEaQCQn+b9vQbdCi20qjY2vakDlH0TABimStwbhYcXQ=;
        fh=3e3vayxQZ8vTklcA+I7hGtrS+HFslAyqNm0JDit1ix4=;
        b=V83DM8uMzP1/TkHGNjST99NLmlPmUBt1hTmTZPETi46ntXWSFnR+KHakvB/k0DZcFB
         SpPTeKuMOfWkkasXFgZwtv/0fsHVa7fhPbRP5JLQEvxubK6PC3AxXRuFM7cutGq0G9vq
         rPN5Ilx9c/UJtl+KkAGlRDwD7Zxombl4EGWxKfszpBP5VqMwribo9/vsSAZvZ/3S/toX
         ncZQmA2jD9RWE5bxdliyt3NlzfY0w7DoYBzsKf7prNiIzioDQrNbFuMEhYw65gS3hrDP
         lSrMaMF1cCHke2RzexYeFpjJ/d3Rq+BHQ8yTLLSe7tcHnt3+QwFxDgKl/FTKZLvfhzF9
         xbRA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798049372; x=1798654172; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OEaQCQn+b9vQbdCi20qjY2vakDlH0TABimStwbhYcXQ=;
        b=aKx0x1Vet52ib3Fig1g5CXHMHf0uaCiwf/ljIe4TTIVivtFqAWJejx/sgc5pMT7YZO
         GYDPOpfdvDk/NfC5IDB3eU758JevLi9xd64biH1viV3dWhK9x1BTzrGiANPIlqwff0vX
         Ara4TW3gXs+cwysZOm5OuCtZrsdjeksldvpsCgSQpo8hYKoDYuZa5n4kLUfUDU1VrcHP
         9iK2+AgQZDEf5Lr66t46uksecVK0eLA7fhbMYqLHVWsguZGouNnLrKXQjrtP2w/Yg5nu
         4BrQ3UfOS3UYd0WbTI78au9WYYJUpP3Nc5BGAuPCB5XcO8tS2gQ/4utghjo+PSq9lLeb
         VX7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798049372; x=1798654172;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OEaQCQn+b9vQbdCi20qjY2vakDlH0TABimStwbhYcXQ=;
        b=NutUlGpbaoPPNh6B0XPPCzacVarJO+DNfOtf7nIccuCEk0p5QDNOhWbf7vwuDvScDp
         7ADDQXiglsepilNAcDbrQZaSiRDxjxI0hNrM9ihjgQ6kYEg73kZuLaHR65d789JpGMkL
         TywCNjxh+gt0viOMqtJNVfH3kaS0LKOrlGL5a1L8ReAcg+YRgcIqDgkKRRKZcazdUJey
         czcfdJ6bxGF1ktxD0ZflsbGPgYcgP992qNt9t0n5mVvXJs7ctpZ4T3RW6TyRWrfm58VS
         g/l9fPax3jv0e+Z/WmcueUcX6AJqmYbjeRnS2w57musVzjHoy28IC1Z5+hPK2O+9R9LY
         dtPQ==
X-Forwarded-Encrypted: i=1; AL+hErG4WvspqY8wA9x+OwvlysEOkCm6DaumIn/N/DPOdRmo3EU0E34an27TnVsaNhRIGq4EmRhWxXs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZVnco8pGCI499Rq4Pc72W8n1JkmG2PCj4afpxUxkhR1Csfc71
	fEZ4uerazGTXZl2/pSKy6kF4n//Az9AkzmXMFuJo5qhPq35lrTNiDFCo5zhAnBadcXhrtmEyxGs
	LEeXzY8XmPhP84Pr9qJh5l/K4D74LlO8=
X-Gm-Gg: AZFdTZc8BZD/6x0+NRv68nxmwQBU2UXBPwskmHIa2xml29cTIAxqs9L2Q7LPfMbZntR
	aWPpdBDPgF8mre/1SZxFEUGOeIJY+pgFvvbiaBL7mpFtXnBtmXOwO0L6l/Mb6nGkxKAl4/OgMvu
	WjULhSAC/40z/mqf3V+arV1ouOye2n79Oiqhec0Hk2S2VuFs+i82j6X8cuTWK0zYpFuugb7zeQy
	I1c9MsC6I/gd7qBuFmlwSR0YRPw0MGjw8gSMb7pO4BcJGtVTiLA/2IJ0HCOznO6d9L1xV6YDMbM
	jlFHaqfBFjQLL+mQDeDpsfqbon21lLaYt8uON/R/5iThNy+n9qWNCF1x0nIaO/kr0nqzz3NEzeV
	4teqXFdwqHsk+Tux0Lbh4sKbNQdEIZ+bGD57ZkzpWMKBae7rbbvVwX5W2a31VV601qAscFGXyzK
	1ULzYe/w==
X-Received: by 2002:a05:690c:4cab:b0:8b8:ff78:a8cb with SMTP id
 00721157ae682-8b919388764mr17347587b3.80.1798049371965; Wed, 23 Dec 2026
 10:09:31 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219081937.720847-1-l1za0.sec@gmail.com> <ayr5VmdfX23zpobN@kernel.org>
 <CAAwbnpfy7H6x0ZSpE6bGr3-fD6KWk+Z5BxiwYSLu4ZmHqzR73A@mail.gmail.com>
 <ayvxZYWqiM_gV4GK@kernel.org> <ayvxpTCxC6f7Onhx@kernel.org>
 <ayvyR6vufmwkMiyb@kernel.org> <CAAwbnpcb5ziEZ1p4ae2wKX_+qxBi=td-sB4xjO-gAWa_1t2SvA@mail.gmail.com>
 <aywKwRC94oKFdpMU@kernel.org>
In-Reply-To: <aywKwRC94oKFdpMU@kernel.org>
From: Li Zao <l1za0.sec@gmail.com>
Date: Wed, 23 Dec 2026 10:09:20 -0800
X-Gm-Features: Aa3M54p4nW1fuPy7lkCh-Q55KJD3aGqDnXlDCXaY85NxlYPqMyAok70IEEHuRPk
Message-ID: <CAAwbnpcaajhtFMADxt3DA6tFHbm0pz=P=01GWVSFYzrUsEC9fQ@mail.gmail.com>
Subject: Re: [PATCH] tpm: nuvoton: balance IRQ disable after a raced interrupt
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: peterhuewe@gmx.de, jgg@ziepe.ca, ae878000@gmail.com, mhun512@gmail.com, 
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks a lot. Going through it by hand really made it click for me.
I'll get our team to be more careful with LLMs.

Yihe

On Wed, Dec 23, 2026 at 9:54=E2=80=AFAM Jarkko Sakkinen <jarkko@kernel.org>=
 wrote:
>
> On Wed, Dec 23, 2026 at 08:56:16AM -0800, Li Zao wrote:
> > Hi Jarkko,
> >
> > Got it, sorry about that.
> >
> > I checked your table against myself the code and it is right.
> > The last enable_irq() is from the next wait. It only gets the depth dow=
n
> > to 1, so the IRQ is still off. That wait times out, disable_irq() puts
> > it back to 2, and it just stays stuck like that.
> >
> > With the patch we undo the extra disable right away, so depth is back
> > to 1 before the next wait and enable_irq() really turns the IRQ on.
> > disable_irq() already waits for the handler to finish, so it's safe to
> > check intrs after it. I think the patch is correct.
> >
> > Sorry again and thanks a lot for looking into this, we learned a lot fr=
om it.
> >
> > Yihe
>
> Thank you for the contribution :-) I keep a brickwall what I
> can cope and what I don't. I'd like to also believe that in
> the end of the day, some deamnds also make you by yourself
> appreciate your own work.
>
> We're all learning how this LLM works  for the industry.
> And this is how it the "define" part is executed (i.e.
> necessary friction).
>
> Nothing personal.
>
> Br, Jarkko
