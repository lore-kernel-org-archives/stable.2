Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751305;
	b=LrxTzm8V+Mh57EHdW4mfo/xJ4grSiib3fGYLGM99gpcqaotQzaZyeEolaTjsHwVzESvS
	 oq5D888l1j0uyUG/An7ZkjJE510q6tpLObudItjxZQdAckUPppD/UsBqmYfpOmKUctKrc
	 wZvKL0VuPDCMIQ/bZwZLbguZBWJq/WC1j+Zok4jYFTUHMwTeoVZSPPZviW8IEQW5sdXlc
	 9qI8a3XF40X3VJNnxi20W49JsabN9+yqp+6jUOESTOBCBsDhGtF0PD9CG+JEknmVig626
	 Dsybs7/awV3dzxyPIkHN9hWdBI9VGo4yAPYhu8rwQasGbwf812RDcN37p74HiogAnHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hI1kF3IAAqpBRMNczmshNl7Kmy66SU+EaQluD70sxgA=;
	b=Oys9QqKIDTpZFujDkZuOemj+uJ3RKMUMjVfQcTv4KdGsVt4JBKfK/ILtqdhrxV//3XB1
	 h/7lyq8aoX2UlJazvGUalM/6cVtOjh9A0poSiFk+JJohSNWKVthwJrt797KbZ76Bm7pG3
	 x8B1sVqPA9gIRzoiwYD+EWYkedXKhDAzyliPcB3o2VfjZQZ/ICHNplF/Q+rS9j9s9R+Iw
	 xmp4MSbNXHjzevgbOdQhnpZZDz0tdonT7Kjm637zeBUu8VjCJlf6pp3j8oHt4vGeEV/dq
	 gIMp+eKW5WJ8uC8OEhwmB2PoOZSVJKHQeqxktLLSZOJdU+3uqPvY6nnIvxYWe7xHjIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vAorOFDa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.135
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E14A1606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 07:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E14A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vAorOFDa
Received: by mail-yx2-f7.google.com with SMTP id 00721157ae682-8b7eaa6aad2so8747607b3.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 23:21:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751304; cv=none;
        d=google.com; s=arc-20260327;
        b=UiEcm4WksNIvf8lLMQ9F6TMsJ6NlyLxZtdD9NzAWBaEtxeAYp8J/ie6eNBEHYFuPGk
         v+MpVH60DEkYn87fGywm1j8eORtZwPCGxsQ4nHMGAljvvmrEUGROzcJCzmB3TXRQyx/K
         MsrFtcsrsTIViYLsyoFRp68HiDiYDI7J1gfOCAq3J461031Bp0KUsWZVMdjQdZoAdgpf
         uR8g7rgP+/gumzP56yrVYu55775CeG6q+TthZIv1CgOtyN4RjYKMXv4dOEwuZHjyyEs7
         5xBC2n8a0VuQ/vp4hgvUOKEy1H8Pt3bZnJ6TVzw1Khijlw7RAv63B5cwe0ZyAuLL+K7N
         hIsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hI1kF3IAAqpBRMNczmshNl7Kmy66SU+EaQluD70sxgA=;
        fh=UISWJbG17X0zvpAaGqNDOleihirICQo281KE9EhM/d4=;
        b=pUWFuBv+3EXqECFZg0Y8O/FRT++Bsg9hTlG3W8wjLUlbqy/+ERaeB27BsEMAlQCs+A
         Egu0Vd3P0FFK0g+SHdnvJDaH/hcy+W6sXwBw896LISq0PfPrLRDMGer8DLoN5aby8943
         vYJcIn4vOmoCMiv3IwlVuddAiL+G2ktF9nrb3fPKKbi2p9BKu8gBlRJMUsa2hSdCM2WA
         7hYTEcUZOSwHQGMi9NTonfVUELCQqYdVmnUIhw1xZczsVVmo0QdeokkcqKJk6M7Sd9/V
         +Wf4NH3cO4rWrJ1JrbcOup1vRKQ1tlXNVQRsfaw5i0s3wWSDejkp4gzglS9Qbjo5so9V
         bj7Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751304; x=1798356104; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hI1kF3IAAqpBRMNczmshNl7Kmy66SU+EaQluD70sxgA=;
        b=vAorOFDahPrIUUdvQHvpVmBAOw+p6EYxxgO7+wg8sp3WjUFzTun2SOi9Nq3wL70b2p
         yRYazsSiPMqZS5nYJB23hQn+ltYeR15ivNhEUgboXFuErfcv89BbDthGKDwvSGSKcwXW
         G7jCTsi56gCGcxfRjbPcXEnN+YTI1FEB05FRcCQW/C1XakusrO7S7ajr7YgDJ/Y1GSpb
         /obOACIX4WBXiJB4NwnIdB6m/XpyOdBzhs5BRVY1tLSUrgsk+Q7D+nYRqW5TzDVcrDYF
         3bcn72CbMt4++mdOPR5+WHeU1X++6oDkPeQOl/UE6pJouVAJ12trKl39VKCEZ1C8XnNW
         6MVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751304; x=1798356104;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hI1kF3IAAqpBRMNczmshNl7Kmy66SU+EaQluD70sxgA=;
        b=iwKBDR8JZdOAktI4PJlG3hktijujhPTpvZI8CTBzi7PwocW3HVSUXBMsjJlM5j03KW
         Cu7/PFWeHMiB76ocM+JfBOCWjhlw1gUzSCE5XXRDtC/cQYsetsR0VLhsNZ7wkjIM+ULv
         x57H8OGa1kOaHrh33l1GG1bpczQj41om6LhcM2TiL6x/T0CJlEqcchd/k5xzUrvx+CBo
         LX29HqWzqx21THzM0egI+rVxcCojqol+D/xB0BikVAYlH6uVLv5NlhnBBCLuxsKgOvCg
         XWndpKXiemT21jPhiicJjJrbcq3pXoJyHFYWUyC0zLpVRaAZh3BW39XmKUNZmaPHviP/
         qfDQ==
X-Forwarded-Encrypted: i=1; AL+hErGg5bFbJQ0NYuzfhAkt4reO5acTxlmOdXcSCD/mdtS6/x4RgAzky4YP5t6cyypgjwS0Dc1cOQs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVDesavELz5TOyGN/Otte/qGLYq8ojNLELCqSimGFxsZEEYvmS
	hAi2YKDkwrAA5Px/v+E5n1gKyA/OKigSfbv7OP8tFmOs6nAS/qrtxhOgMZ9d3a230v0IvCYnLmR
	2Ejdy1lPIVIARgYrqhUDljpxwCZ3IkI4=
X-Gm-Gg: AZFdTZdEO8Qyt9D4/TtZabdYMKnntA4aFgKQl3MpehY/rVQlkY+0ghMLux39Io5pW9E
	h0vj4p7IE2VqoEKe1cnOfAAhRkiBgJ9kGNiFc3CAc1IpMnD7FSbom8/jyXodl+ptx7Xb/SvtMns
	DfqZkIDRA3Ta6TC4oOyYupHlsZR1S+zTeV3bEt0K3ZFJqIBzsuZtFnx7Acq80Ate7F4yXid3OlT
	PweMwRtnOeOtK79S6vZmB+NY6EbGg3tfxf05dZmlYEetMIVr9f39J+sEZ0F7mH3TknPiwTwZTlq
	Jyuc7b4LbNpBKE9TKD83FYtDL4XfXVzvscnN92E8VOgAySKVNT2pmbhacB19JTTe+CCZKAzIhlO
	XcP8+YlhOTeYBgI8rZLR5C96cOPPRO8pabkIrHiyNLlWhzeTwCmHqaRnlmA25XzvZkjNliWIBLo
	5Rqu2i
X-Received: by 2002:a05:690c:e1d2:20b0:8b4:e1c1:2387 with SMTP id
 00721157ae682-8b8e33d2677mr7901417b3.52.1797751303737; Sat, 19 Dec 2026
 23:21:43 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219132150.2175111-1-l1za0.sec@gmail.com> <2026121928-frying-sway-3d84@gregkh>
 <efe495b0-2d97-4661-af92-a938316e1afc@kernel.dk> <CAAwbnpeo0e6yGw5jtSDh_KyEosek=jUTx7+YERaVNmfE2QrLNw@mail.gmail.com>
 <2026122053-private-poet-f2e4@gregkh>
In-Reply-To: <2026122053-private-poet-f2e4@gregkh>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:21:32 +0800
X-Gm-Features: Aa3M54rD4wiUcrb8JVyiBGzhUJ1spyud20lO4XXYnc5Q8Tl3HndJ0YbELm_pD0k
Message-ID: <CAAwbnpcuG9L5om+0VM9UHrY231LxuwCQMssqAuewrXartZBAWw@mail.gmail.com>
Subject: Re: [PATCH] block: count integrity segments across all cloned bios
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Jens Axboe <axboe@kernel.dk>, cachen@purestorage.com, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 3:15=E2=80=AFPM Greg KH <gregkh@linuxfoundation.org=
> wrote:
>
> On Sun, Dec 20, 2026 at 09:45:20AM +0800, Li Zao wrote:
> > On Sat, Dec 19, 2026 at 9:38=E2=80=AFPM Jens Axboe <axboe@kernel.dk> wr=
ote:
> > >
> > > On 12/19/26 6:30 AM, Greg KH wrote:
> > > > On Sat, Dec 19, 2026 at 09:21:50PM +0800, l1za0.sec@gmail.com wrote=
:
> > > >> From: Haocheng Yu <l1za0.sec@gmail.com>
> > > >>
> > > >> The integrity scatterlist mapper traverses all bios in the request=
.
> > > >> Counting only the first bio underestimates the required entries an=
d can
> > > >> trigger the segment-count assertion. Sum each bio against the lowe=
r
> > > >> queue limits and check the full count before storing it.
> > > >>
> > > >> This issue was identified by a tool developed by our research grou=
p,
> > > >> which combines static analysis with LLM-based analysis to identify
> > > >> potential bugs in the Linux kernel.
> > > >>
> > > >> The issue was identified through analysis only and has not been
> > > >> triggered or reproduced at runtime. The described failure scenario
> > > >> and impact are theoretical; we have no observed runtime symptoms o=
r
> > > >> corresponding kernel logs to report.
> > > >
> > > > You have done this for a LOT of patches right now.  Please slow dow=
n,
> > > > reproduce the issue with a real test, and then consider sending the
> > > > patch.  Otherwise maintainers are just going to delete all of these=
 as
> > > > you are are just throwing them at us with no feedback at all.
> > >
> > > This patch is also garbage, so yes very close to just blocking this
> > > sender.
> > >
> > > --
> > > Jens Axboe
> > >
> >
> > Sorry for the noise. We will make sure to carefully verify the issues a=
nd
> > reproduce them with a working PoC before submitting patches in the futu=
re.
>
> Please reply to all of your existing patches and ask for them to not be
> applied until you can properly verify them and resend them.
>
> thanks,
>
> greg k-h

Understood. I'll review all my outstanding patches, verify the issues prope=
rly,
and resend them only after verification.

Sorry for the trouble.

Best,
Haocheng, Yihe
