Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898533;
	b=pD9WDUCswhyESm+odXOEi8xEB/4Ha/SUYyahsm9slpbBgEh/d87pI2bS+30S3zRjdBXa
	 yQhKcNZB04yv8jzdAAOhfI3OgswoVbraokZozcpbvn55py26CzW8OCH4YFuVpI1/b775m
	 nEjXqWFOdnvdP/vY+eWzjMjslhfK9Gp3IGZqacE+WOnvg/gxXlT7Tl3vIF71LvLMu9ICY
	 FsqwkQQIj56surausQiRoCxaQztr064JGT6oUI0ovOX8c/zrgJHqs0C4Jlj6KkMVVdMnK
	 PAnEBz8EOoJKBFRF7e1JMZOdrZtv764+yW0t793VIO/lgOD5YeiRR7rEgMXB3DH2AdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898533;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=bs8UdvzQKQb5IrCIccW6jJwIQKa3BzeEnD2TDBINqts=;
	b=066+AeegQxnhMAGdTrnDipAf/XHez91NgoabzToAqRUfxKliyODZpV3ZMH31Wg51zO5n
	 6fbBAh7SDGUjmcN8o2+MlzPP0n2EhkP6FVxrBYPi11OTExLHDyoo3qjHElZI8K8GX9P86
	 tzPb1/T8qndodMtT90hxuM5A/oIqalV0Ndoz3Qx3K3plkPfVBAhay8DcFKWaAaz8i1HZQ
	 2BFUowolvJEnyqzsJaUnD4CfJMvYwT9tVDtcnH//a2MGauWx+a/gpn5VSv3hRrkxbL9a8
	 AADjKv89TcvNo0POI1m/CFf+Sj2vN0nSacNxnHo/qcnvFbeiaBXCNLkzE3U3U+tkzdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jannau.net;
	spf=pass smtp.mailfrom=jannau.net;
	dkim=pass header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=5baVLjr3;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="IARr/eUh";
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE589606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:28:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE589606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jannau.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jannau.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=5baVLjr3;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=IARr/eUh
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id ECFC0EC04C0
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 05:28:51 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Thu, 10 Dec 2026 05:28:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796898531;
	 x=1796984931; bh=bs8UdvzQKQb5IrCIccW6jJwIQKa3BzeEnD2TDBINqts=; b=
	5baVLjr3kThX7Hk7hpQvBmtd/cQmL2HIHzYQ8PWhI/f9h+pROcL4bepShIuACcD8
	VCNTwbUJz85s/GS0zfFaZADTfRf7bjHN5yzxp2UngZKYVkciHcN//WFKQ7UxN1ij
	llZP9YBT2WOMZs8BB1ly9PUPJr800GtkQeXawFf/S42eAzTZgfk17BNXLP0V/2ne
	dEl3b/s4DN2GBE6DBxoV86A3OlsXFiblMP99imYSGPMdAEUwBMEmRpgafvdw+S+D
	SgeqnFIqU3yvP5hrr52V5B99GKoF+0/+yMYy/eLCBmKwAgong6tPM6PuDMimzXFA
	T5/7qopAE/zk+wJyGs5cjw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796898531; x=
	1796984931; bh=bs8UdvzQKQb5IrCIccW6jJwIQKa3BzeEnD2TDBINqts=; b=I
	ARr/eUhVqC/8SyjwxzQpmgiMZ1KdpTt+rEScKuiSE960xAAn81IRvXjc+0xpWPIg
	mF/lgG2WphC3w6KiuCTN0d0qopBp8Brk01W+oqv/InAsQ4daQ/5Y61ThfrthkvDR
	c9OTjwnD+zt36B1ra6/I4BKWFuHC1uWALDwOZb+3pUoJgBAPAOvCMjjzTkY0hkm2
	XXHjuUEuSxFMCjA5o6BU1wqT8YwqUUTbV3xBw0fmR5/AKvZncqGp2i6GNLFALs3V
	qbahsgoxk8UfI8HZHzbduYzod5MLDd4DRRAf0vh/fgJtdA/EqT6v8s6wVLs3FhrQ
	WJvyYxntxrzMqSdpCFTIQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796898531; d=jannau.net;
	mf=PGpAamFubmF1Lm5ldD4=; rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:FheItTpc0tQ/ewst8heN892K/71zTc/3FgEy7eoXPEkseXe
	1pe99IloLJ2x/i+au9crPgcSM6w1zc3v+AAWA9stTOoA8yWk2L24lzFefiNowr3l
	Zgrwk7VF76S3w1bNRvewRLzMXzu2SGsDB0ST3CKwT4PXNO0RIvwAazpjhh8ddvgk
	0d7aO6YbVslSliQtz1aSjAQu2Kt+hah20/1YK44Y/Q5OrwVbfh88EDkgx48F2sSe
	PsI4rg1ZdE229vAu4yg/KbrRB1hCxArR8KEn8l8s8fCDK0CaG0o9jRrDJ7nW4Dqu
	6OgrewYfsPMAWlk5hXYzRMe2WkNG5yT7Kl2JfEQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:M6VM/FldsFryYz6Bqwn3oa96JEyNirFnWFHS3K412dY=:LEcEqan/lTAH4hMTqOdx+pJ9+kVPCKgHVypFT5C2hIQ=;
X-ME-Sender: <xms:434aa-FUXh2qAso47P1ywQjzJkaoASW14Z4QuzDp-qOsNrDo-MlDgA>
    <xme:434aa6VatBDvd_4ie4D7_gOrCdxaEnavR1MvsUFVPWKJXnrMvvVJNXNRp0wi6fy4f
    07-9nySwwZS_T6T1R103KnNzOMyyswsKrYdTCLNFcC40JAcXBuLrg>
X-ME-Received: <xmr:434aa-woH5vMhOrwVHxfLXYTyTtdQj-99qQAg-TIti4QcE7QEq2L3P_HNZBWQUn4pyDYtj8Mf8f4M5x93XQaUUukhqngHYl32w>
X-ME-Proxy-Cause: dmFkZTEnu37HSGlvF2O1C+X6V3YWNXJepu3817jBwntYJ6GB+2WBCC0TG0cGDDlszK3Tew
    VHhUdmZI1TnWvswc56uIo1GNlPzln4siOMvCTuiGBozWkkufQ03LuLzwQHB9F+WyNgSqnU
    HUvlQaAGCxOgGZuQJah0nPOrtVstDKSBprufVy0vOoV9JAQp1/gawLX+0cF6ERRielZVBL
    MNOaE/COs9AnpHgjQlolBo8e/PHswYS4hyK9yRlW9CuiNO6RzOMy2U3LKYqAwZJIR1gZ3q
    KaRw34U7dqPES75OD43hz5xKjHKZr5bt1EkWkW3k+8W2MN+5Y28JmXUnjs263+kz8x+hB2
    woZYs30Nzk8TxvU2zPDymYcfwGXqq0L5HLLhJIsEUy9GRjAfxWsJ2J3cch/1UL+miMMUQ4
    wMwf+L3RXejwtKuc4t3IVYmpBcMkmZdSFJkZLEhEakk4dlhn1hiQ9vA9sSxArcyVcfldev
    tQi94al+CF0MP6yFAfe0v5sfNWnTqtUDDAB591kYaX4ZX2S3pXGhDKYmy1SvyzWpkbbG4k
    bvq5caZvuFbbijjJuTk+1A+389dPqz7VSjZYX7uQZUPKskWkAN8WLyQ9B+udBGKzjCOQqR
    jgmKKIR3VVPgMwtKWVESDBiuzSss5LYZ7fyKfx9MLAYUvSRUesGrytTAY5Iw
X-ME-Proxy: <xmx:434aa1uG4WsStzw8AZXf_HNeXAa3dhri2KXpgc6fcvhMQ9aAPPvNPw>
    <xmx:434aa_AckaPeT6m3FawVHXOtBgvgJj8gQbAwxeHljxEQaDmT0NKmEA>
    <xmx:434aaxohqypqFoUirO2LITQrkWEDISdWfx08dKCKVyal0SyJ4s7nFA>
    <xmx:434aa2bA3CKN4YykZOQikuVZr8ICuZlh0cmiUAtPwDi-IXiHiRUeig>
    <xmx:434aa5-b9Dj2Ca4GGr5LZV4Dg_V4XAH_QFo8RUnFlT9wknhzeCEMfzEZ>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 05:28:50 -0500 (EST)
Date: Thu, 10 Dec 2026 11:28:48 +0100
From: Janne Grunau <j@jannau.net>
To: Nathan Chancellor <nathan@kernel.org>
Cc: Nick Desaulniers <ndesaulniers@google.com>, Kees Cook <kees@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
	=?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>, linux-kernel@vger.kernel.org,
	linux-hardening@vger.kernel.org, rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH] compiler_types: Disable __counted_by_ptr for bindgen
Message-ID: <20261210102848.GD998229@robin.jannau.net>
References: <20261209-bindgen__counted_by_ptr_fix-v1-1-28c9b78d6773@jannau.net>
 <CAKwvOdkdfKomtSU-m_fbtAx=Cx2CsUJ1OTXoeyxffAKB0k9jyA@mail.gmail.com>
 <20261209205805.GA795583@ax162>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261209205805.GA795583@ax162>

On Wed, Dec 09, 2026 at 01:58:05PM -0700, Nathan Chancellor wrote:
> On Wed, Dec 09, 2026 at 09:54:58AM -0800, Nick Desaulniers wrote:
> > On Wed, Dec 9, 2026 at 6:37 AM Janne Grunau <j@jannau.net> wrote:
> > >
> > > rust-bindgen fails with "use of undeclared identifier" if the counter
> > > field is declared after the field annotated with "__counted_by_ptr". This
> > > became apparent after commit a1b818879100 ("iio: add __counted_by_ptr
> > > attribute to channels in struct iio_dev") added
> > > __counted_by_ptr(num_channels). The num_channels declaration follows
> > > channels and results in following error:
> > > ```
> > > include/linux/iio/iio.h:663:56: error: use of undeclared identifier 'num_channels'
> > > Unable to generate bindings: clang diagnosed error: include/linux/iio/iio.h:663:56:
> > >     error: use of undeclared identifier 'num_channels'
> > > ```
> > >
> > > This is not the only occurrence of __counted_by_ptr annotations followed
> > > by the counter field declaration in include/linux/. Work around this by
> > > expanding __counted_by_ptr only when __BINDGEN__ is not defined. Bindgen
> > > does not seem to make use the attribute.
> > >
> > > Reported as bindgen issue in [1].
> 
> Yeah, it seems like bindgen would need to implement the equivalent of
> '-fexperimental-late-parse-attributes' to make this work?

Passing '-fexperimental-late-parse-attributes' in bindgen's CFLAGS fixes
the error already. 

This has the potential problem that CONFIG_CC_HAS_COUNTED_BY_PTR is
based on the gcc/clang version but bindgen could use libclang < 22.1
which doesn't support this.

For clang it's an non-issue as rust_is_available.sh ensures the version
matches. For gcc we could add a check which requires bindgen using
libclang 22.1 or later with gcc 16 and later but I'm not sure if that is
too limiting.

Alternative would be to get bindgen's libclang version into Kconfig and
make the CC_HAS_COUNTED_BY_PTR check for gcc + rust builds take it into
account.

In any case rust/Makefile needs to add
'-fexperimental-late-parse-attributes' to bindgen's CFLAGS when using
gcc-16.

I'll see what I come up with for v2.

I closed the bindgen issue as this is a kernel build system issue.

Janne
