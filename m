Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899349;
	b=z4tmWU0s3k3bmnPUYjNZHKLDlCrmt9qnMjQ3rvT9Zm8ze9upINjDU2TUNeMl+/T3Nwkz
	 Etm8dt7lU9oICO0zUTChZQ6oARM0V+eIj7JToPv6PQHO2hvdmCjZuHSunMIzFIX17sPpF
	 GVP3Jn437maYyGIJzc67Bh5j917g6RQ4OZO6drtvoqCQym3gKY1EgQQB2tC6VdlObM/mV
	 vi9o11EWBvuLtO6f14BMNpKQyc7b/pmsuEk7LgE0lwoPYYAnOM74fetdbNortdp15ICaE
	 iZg82xDNjl05qaNGRebHEuK5GjNEGTxWwanHV4xRCU2fGp7ITN4q9HPo2H+djHJrkTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899349;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=YjwGlUYC5aL5M9siGgtZAVnSAmzKf8YnpA3jEw1pLGA=;
	b=db40nOXoy9mSz8bsEmZ32nIclceJu1CzeEhcvlPzEU6Dv0A5CYr/KcRGnY0IXfAoroHG
	 Xj20B6681PI4z64Y0X9evv0tlQ6GFK8h0r6eyP+zIVPI6l71VLO9uoW9r8rC42kTyH9Cx
	 XNYBbu+oemJqB1dbbK8yzoTCuRXgaXZ1mVTg8CdXR4RRYeLHXfU43vztmZ0IWxdsoXUM4
	 WgTMfi96vQFFCJwss9bhf3v1/RSt5aGqqpMp8TqS96m9zrY1MpfwssGMN5fehyzKeoJqB
	 K/g3emHo8vbNqOGpSlhgueU7evqXmShrcwGv8p/HV/esHkAj5aEhfPUtWFCE3ZQV5FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jannau.net;
	spf=pass smtp.mailfrom=jannau.net;
	dkim=pass header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=AKGUp6N4;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=jGz64vV1;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CFB3606A327
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CFB3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jannau.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jannau.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=AKGUp6N4;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=jGz64vV1
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.phl.internal (Postfix) with ESMTP id BBCD4EC0095
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 05:42:28 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Thu, 10 Dec 2026 05:42:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796899348;
	 x=1796985748; bh=YjwGlUYC5aL5M9siGgtZAVnSAmzKf8YnpA3jEw1pLGA=; b=
	AKGUp6N4qMganuSU3E007sNtBJz2zhYgqvbr+JkP7ZBd9IQcdawFBOw9bWESlWbi
	uhu+vplWRisaVpA6ghYSjY5JAI8+RZ5z7fLxdgBlOw7y9HNQg//KTzaRPtzU5Vcq
	J4JPXgwOhOf5Hx1FL5hk5gQ6LdTRX2HEI6LeAxNMs81Vkx6VuNJwoWuCOO2SZUtp
	7Bi/fYGLbjNMKxFdF84UzJoBO3Y+NhBZ58UPM1rDTR6PecPsMPNrIeU/9j8bFL5L
	DRrIZYgGf5MgxjyHHGvoer4nj3rOrm27rMFRlc8of1IW4UtMC9s4cjS3rMx3O0MC
	kSQYsxTxDclnEa9XEUXF3w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796899348; x=
	1796985748; bh=YjwGlUYC5aL5M9siGgtZAVnSAmzKf8YnpA3jEw1pLGA=; b=j
	Gz64vV1JecfyR2Naf00ZKMvlNSOcWV4bBZe0q5EyzR4KDCocmQoGdrR5mngc3dOT
	WGTaEyIgso4rjbWotNufxa+WJ7gBT+Xgjkz+iHtBKLEBTFGVo5QbQk9AVHoFHQ7a
	NsuvGktuykFKE3DJXERxcVytMwz6uMKs7Xn8QGR030zYhHUom5oD+cqjaVk5dOGW
	xP6C8Ldo4s5rLWzl/luYEYKg4PwsJoMFFWwe1hld1IdCrvJNMWpJLp4AawU2COW1
	YHJXp08LgS0YCHN8L4fAPRun3kamlY4aUzgk/Hxr1CxMjLSF67hwNJfUx0fL6GRl
	vs5DPgJb5/R39HhJeAqtg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796899348; d=jannau.net;
	mf=PGpAamFubmF1Lm5ldD4=; rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:iHe7zo6fzA4ubHUqGyROG/q2fHIWw3nkYsYfSMny7Jdc6/I
	5+GOaravvgOQUV3i+Fw2vfTaHSduRuIueEZFLYUsdLoqIaZRbtjrng+cO/CkPy7z
	xn7CFxBgTJc8ifR5KBxep3g9+pkmInLOBHgq1VNSe0iT1idNmWyodxM46VnaRYj+
	0uIo714wRM7hD5SxgFP0wosakdWbOfDUuHjAZDFF4qT7TnUWoaH7Qo2YCHI3QXL8
	NlPbMMuD01f4gz+SQi6/ToZpYtqt37iNhcoxb3aOybCqrGIVgCY65LWoB/pNKgXS
	W7PokM8oSvKRa7YYmXe99mUvrE5Qw9LMvzUDb3A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:QpsULtERqHRSdZ1ZF/jMfaC9Vemfqw9GNf+vEUYfov4=:wFaZCRfTMICI0ySjXpOWNvyDKXxfSDMfQe0dbzS5Va4=;
X-ME-Sender: <xms:E4Iaa0jiaYCSG9CVzqpQy2dCo2KrgJQQuvWdcXhbweBoJXNfqFb08g>
    <xme:E4Iaa-ujHmzCzUtq59bresG_Ue39w6LNULIJm5lfOh_vbE91RzvYri62oPhXK1_wI
    UWZhuTKOpHxJP8krWctwI2uDPg6OqLyB0fkczPDA6A6rvCK4tijr3tQ>
X-ME-Received: <xmr:E4Iaa_id83OsE6urLru3RFxdGJZSV1DxgQRFptJW5p2m1j4KUTUpGhiUY_PJIySDpvWXNaG-9qC4fsC8iLFGf-83ajP_mS_kHA>
X-ME-Proxy-Cause: dmFkZTFfYBX/Yj5lM7AvRRaG3MPy8KVTkrDHgmUSLoBYrZQVBsTFukHyhYdmmiFh+G4d3K
    25vYFQasuv+YJvZVL826Gq5O8Hfw28sGCfRnZAN3gN9Ci0YS0F5FLSXVQ5IjTkduX5ua7v
    xJ31woSyQEEbbYF/yGypQ9bbPRzb1ywBoGKHDSc7fsk0GMnKPMKbImnVn4GTLhWCySeJcD
    We/nz42EL2IcieI3NEywwX1FwLQuAryUxgOmvAOLUo4j4/P6AcSxJQiOHVnlD9O+VCJqqY
    HmrTy9pQAqvZa/aC7N2JWKlolXeTBHjvkLjMCIlKBU/0H5Ape74eHVbgfmRnkeSkLefosD
    MxEieBK7FDoP1yGOKGSYq9tmRmPcGjw1LNUqzav/2LlIRxc7qC55ffR2FLiXE+8JP4T+IJ
    LWvCuLpF1Rv0nKvx3Mp4UVZkbWKViMmnlO3G02lS5GChHlZ7uYlAdJkydMEqhv2x3cv7Qw
    Nv6ess3HMV8F9DlUKXVP8uNf/xER5ibuEEFHpyb1VA+qZzeKAdrOhkBxB7fvuO9FW4DIfn
    orySrrfx6mbD2n0ABnxKxLPZi8p1XJ70ow26l05NxCt4XWLR0Q1bfwNirGxihbxNpT+9rl
    Ttkzqaqr4mCg/dyrMNMx8ikHJgF6RmfmWPCxACcvnVBcVJxy07pp2OVVTaPQ
X-ME-Proxy: <xmx:E4Iaa1EItkjx_Q9xgpnOtUhT-BvCLJZN6j1AiLZnxivsSgELVMtYOg>
    <xmx:E4Iaa4KtEm40Y8kSW9mUVmnVochiA4mYwAoADUJrQybVB0R_wTmrFw>
    <xmx:E4Iaa4ArkXYwxW-WiSO6N0pFurJyBviP9kq2GLzkl_04MT2GjsyBog>
    <xmx:E4Iaa2CMvFmxjpPjVVeYLvQ-mlUYB1Rxz3E_kyIERWea-9azGTbZOw>
    <xmx:FIIaa3kQ9tkb2YKRimE5p7MfPXIwHF5bXaCfMref6hMD7Qa18oy95D29>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 05:42:26 -0500 (EST)
Date: Thu, 10 Dec 2026 11:42:25 +0100
From: Janne Grunau <j@jannau.net>
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Kees Cook <kees@kernel.org>, Miguel Ojeda <ojeda@kernel.org>,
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
Message-ID: <20261210104225.GE998229@robin.jannau.net>
References: <20261209-bindgen__counted_by_ptr_fix-v1-1-28c9b78d6773@jannau.net>
 <CAKwvOdkdfKomtSU-m_fbtAx=Cx2CsUJ1OTXoeyxffAKB0k9jyA@mail.gmail.com>
 <20261209205805.GA795583@ax162>
 <CANiq72kotKAMxXH7bMZpDvxerZXDw=jYFJ0=QF4sDVA7ViE2xw@mail.gmail.com>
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
In-Reply-To: <CANiq72kotKAMxXH7bMZpDvxerZXDw=jYFJ0=QF4sDVA7ViE2xw@mail.gmail.com>

On Thu, Dec 10, 2026 at 11:19:41AM +0100, Miguel Ojeda wrote:
> On Wed, Dec 9, 2026 at 9:58 PM Nathan Chancellor <nathan@kernel.org> wrote:
> >
> > Yeah, it seems like bindgen would need to implement the equivalent of
> > '-fexperimental-late-parse-attributes' to make this work?
> 
> I see Janne tried to pass it to `bindgen` and it seems to work, so that is nice.

Yes, see my other reply. It explain why nobody has reported it before.
The LLVM=1 build adds the flag to KBUILD_CFLAGS and it is passed on to
bindgen. The build error only triggers for gcc + rust builds which
misses the flag.

Janne
