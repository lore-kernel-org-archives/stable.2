Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797580915;
	b=rdr9I7Nrh8xwUSeRakYbW/42abZ81r0djVQQM/rwvvSLKm0omjPDeI8u+45YA6bMlSg/
	 qfEctYoKrjKkwTFEcEbhzguVaQWond+NuYztqfLz8nT56m+hvIayE0xLk2utkURPQ+R6j
	 hwrrOjr+Q0z7ZErKpVBLb7zcsCobdeAr19Gr8DbMYy286+Mi35TNGSYnOEgU+evhdNs+L
	 jzqjsMliUor6CAyKI/7MfOe9hui+xbzLeC5BhPcj5TaGMgvScWLdXS0eiJe7yQLc7XtiT
	 gghIefLtZtljUS8TR/FQjcxV5XytFDvbZQsLTxYe3y2nNLDg5HYGyobWKEIdrNmV8NA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/1JGio/PYB14Sx6UIUtnwiPuML0JA6SdXHJuClMFe7s=;
	b=TkInVHqU7UNblx4RqpzrXKdZB5W0C/1zLJdjNLXD+hvT9eVC0FQwCdniAUWOBtauAdn5
	 imLwlR68ZrwOzcZ3uq0NsSh4Rgf0j5qnIBmV8hIgA9hF0VY8Cz1L3Siji2OGtnlNLEDJQ
	 KjuIuBV/8Esgrp3jbYP0qEk10H/SuK9pUH7JL5l3TxuWWEdPjGvx/iylZJLwtghJIJ3mI
	 /3Lsncj+3Tybn3fN948S5uCmKyVYgNWgHycCiLPMzOcIDmZzDGXbmst44VPXTdffDDxrX
	 Mbot5R4EPEUjGi97ajuxeST18WfuNSfiEojJYOrrRlRlJvL/kprdu6beYFVpIhP/Kdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HSFiDDGs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5DF3606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5DF3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HSFiDDGs
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc36889656so10655265e9.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 00:01:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797580913; cv=none;
        d=google.com; s=arc-20260327;
        b=pFzTf9xVetp1Zz59nV8qOQLg1LHZL+2Y4lcTQ+Y67NahSw6WFgl6l25TTt6GPa7o1z
         sh+GOyY4wFaG5B5/KPCXvYjSFeqUkaBxH1ikLbpEuMizKj/7C1szOrGYGsrfhPfWe8OB
         JeR+9AXuj3irGVUwvYhMqOpsrkpMTmgs67844nIyce9FVZVhW19FWKw4285/yokBQKCg
         uRVxreu/OQU9GCZWHNTHSqK5nOXrIy5E9fd5Cke/bwCGYAXE7uDPu2HpHS2WJ8gH4zAh
         74rNB5BIfoloVr3snrB7HZ2T4TFcEE67wRXfu1+Z2JbrQ4PLD0dGZs6AXN5rLmilrjMJ
         lDRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/1JGio/PYB14Sx6UIUtnwiPuML0JA6SdXHJuClMFe7s=;
        fh=36ZGXqPtn53SBTwlGgpyyAtPmbn/mc3LUrJAZYrdKfs=;
        b=TyNXd70og5xuFw4EAt4duPdayQaono+lvCUCPl4r/+slpGhWlaXMz3f+sthX1x1/XE
         9vd3/h+rqMJUccs5lTcstNQ6S0C1IW7PN+6rgfYhO4QV+jEF9/HUPe9l8BTDDIWPpbgu
         fqETULKZ1dPW3Ik4VbuhQty0TTnbP1/P6SWgyebEmJBNZVxTKx9qk5ddXJiRYYs7Ujk5
         nzJX4rQzpPMj5cNzrtBT24ze5UUDtzHKTFDUF78eOgvsw/HmYsT4ohzmQK4QP/m2iaJ8
         zwR6aA8YdWkiMx7vzkM3xBiT2AvioxmPCa5Uyr2IGHNSJbo992mRXXrVBxFModkxshA9
         MT0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797580913; x=1798185713; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/1JGio/PYB14Sx6UIUtnwiPuML0JA6SdXHJuClMFe7s=;
        b=HSFiDDGsFIHOC97JEKBuh8eRn9Gwf8H4AJu+yvko+Rx3H3yDiQkauXK4fGAJjWArtI
         Cwjy+QZ5WX+Tf1DUmPwawMqbvnSQdzKYDdcbCRS3EqWTqdiYbXv6YqqQjGIioGKm99Y0
         E6OC/XyAE4AQ0w+gvreQu3lrnkKOWCW+p6K8akW82wI8MwdDTdvbczwat6zU5Mai3ly9
         244xjv5kxo6AmWcvGnv8c+qOv7uv4QE789MjdWm1UQY1ZhaRI/+j72Yl071aSsJRWSrp
         2lA4e5Av2zb65ywYDUxyorH7m1CZmVAw0ebST8k/IAvWq8c9TLiYMLHpJx9J8emq3fNJ
         IxjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797580913; x=1798185713;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/1JGio/PYB14Sx6UIUtnwiPuML0JA6SdXHJuClMFe7s=;
        b=sA5OpIoE1d5Xom7Bq5Ez4eu+nkWx6BvgJhTVJkFxccvNsiPrCmvGIeiTntGl7/0clG
         q+HlVeft8g+QmMsAz83BcWBAG9vH/QqLCFGAes8w5OlV7GSeKPY7eGbRgH3PjJeCGuEy
         ySCVXDV0nUeItxry2BvSg6ZuTp4/w8XgJvG8Qi86lsW9t0K2JMsar7Iv7HEP9A6yaQ/e
         pLMN5RcNm/i66I9l2KF7yJx0QIj8cOeRpaDzJ6BjRFGsUXjD2u0oCDIX33ByiMD2Hbb+
         3CjdjJ7Xg7BMOtCD88Bqh1h5LR6FdiLnqttUjb3bJmNXaUFYmYCPv8bTRfjyQUlnJIwP
         N9Tg==
X-Forwarded-Encrypted: i=1; AL+hErFsH0CiwepbtGt36Pyzoild+9zDTpcVSVk3IzoOZ7tut6OcW79+Mmlx83WLO1vhwIwXzchpOis=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbtTTqxHrUvoWCkTixC1ZQ6dx/DL195S1qh+J2UdiFaSEe9sDP
	eDdQBKvBAp3t7TPfKb0t/N0yj4ifjXLOWqKKkBmifu+5w6CbSXD/hMC7tvTqxOb+lAkPuOnqmIE
	ZB/mzl6CXGd/WjzpXeSVaNJRio12x6Ls=
X-Gm-Gg: AZFdTZeqf2cefKFfz45iX5uYORrAmXOiNUq+b49rybYTkUjiY306j72Du2kg0L144hZ
	snvF2L9qONNFwTyPuY92viGRTJi4YrByd49PpB4vzwaWsBsu+7ew3sQRHcxF5eZQURvjDs1BRsx
	EX/yxl9MM/ZoWg4ggQd0QSXsDKlrFB0ZdbVPQ6qsdFiBmzygz8tr2mVLshivnr6TXbbCfazG4Wc
	NOWQGoWB3yXkuSuPZ+ZJPi/Tz00mmRKpZrWTU/mn8d968lMYKoA15yg0+CO616RGOM2N4CrNEJs
	XJknFd0vda/LFmOxi+m10KVa8g9f8OVpyDkO5tyjDY1onjlIbsoIYqDzZ+z0mpB7Jdffw7fpofw
	xM9FlDM3R1vKMVPR0YrcaBKI5vfGP8SYDLxSP310sJNy4Xg0t484qS+RRw9ElAWIicVlGxFY19L
	8bSC2K8sW9XofvN2HvnnZFQ/ssarz+mNuPuedT6rH5oB2DLq0+zVod36QrXEA=
X-Received: by 2002:a05:600c:3e83:b0:4bd:95e5:da5b with SMTP id
 5b1f17b1804b1-4bd9e0bf07cmr72376535e9.18.1797580910835; Fri, 18 Dec 2026
 00:01:50 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
 <ayRpm13gXXt7GPmk@google.com> <2026121856-landed-rubbing-0f34@gregkh>
In-Reply-To: <2026121856-landed-rubbing-0f34@gregkh>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Fri, 18 Dec 2026 16:01:39 +0800
X-Gm-Features: Aa3M54rMgYzwQ540zxiGKZmQ1yO5LFBAM8lyUpBWxFwCt-RG7B5eCUBLqW8lu-w
Message-ID: <CAGdLfDck6686sAXzTn=3WDFQx04VdQy=yVB9zEH41cAYafTn6w@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] rust_binder: align userspace ABI identifiers and
 error codes
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Carlos Llamas <cmllamas@google.com>, =?UTF-8?B?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Paul Moore <paul@paul-moore.com>, Wedson Almeida Filho <wedsonaf@gmail.com>, 
	Matt Gilbride <mattgilbride@google.com>, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 07:49:08AM +0100, Greg KH wrote:
> Clean respin please.

I agree with Carlos that EFAULT is the right error for failed user
copies. I'll drop patch 2 and send the other three as v3 with his
Acked-by.

Thanks,
Shengqiang Zeng

Greg KH <gregkh@linuxfoundation.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8818=E6=
=97=A5=E5=91=A8=E4=BA=94 14:49=E5=86=99=E9=81=93=EF=BC=9A
>
> On Thu, Dec 17, 2026 at 11:00:43PM +0000, Carlos Llamas wrote:
> > On Thu, Dec 17, 2026 at 10:20:12AM +0800, Shengqiang Zeng wrote:
> > > These four commits align userspace-visible identifiers and error code=
s
> > > with the existing Binder interfaces and corresponding C implementatio=
n.
> > >
> > > Patch 1 makes binderfs report the BINDERFS_SUPER_MAGIC UAPI value.
> > > Patch 2 maps copy failures in three ioctls to EINVAL, retaining later
> > > validation errors from set_as_manager().
> >
> > Greg, could you drop Patch 2 and apply the rest? Or is a clean v3 respi=
n
> > without the patch prefered?
>
> Clean respin please.
>
> thanks,
>
> greg k-h
