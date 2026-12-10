Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796898004;
	b=kx+wJuV28JIh84WT8NMHrHP41H55M9PJyukghXS6xy7ynP8BRZHLoQA1w6N4qCD6xHbf
	 8T0TRiOh8kMrn5oXhjgmSoiDLL9JUGepqL+2ewX+bbB90QLHXZ8btRl7OFRbeM8wpBpN/
	 DOuhBnDeun2vVzhdMuRK+HcrN+tt7ypaLITqtuRw0VzC17WyvqyKfXD72uURvy+VSXQkd
	 Hcb/t2G4B2e49CAX8wNunuKxnAtOH0Hv8zDUHW0rBLrCaS44QcJKo441xOzwvokomE/uj
	 TConGB0eNTSvavGtgTiItz9IlWRCutI5TC+g4J4VGEw4fqR+FVcRJLGBesN+E6BVoyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YRG11DwKlX/nUqgJ56xiSBJC54SIADJOLcNcLxfT/w0=;
	b=Rdx5o364/LpyXQUVUI6NEJNFPW5Sb9HsSAo/MRQtfpogBdbtm6n7Bho7yCtclAjiOvY0
	 FHhJ5Nm+yEnvsU0X2uet53VlOhXAxgGJ/R+mdHwiX9Ck9CTtbPZxPCeSMPgupu05ze4h8
	 J0Le0GZMHr9Lvv6ljkGaGV3qPNmKbpVlYbOLd+8fyZbsNTsaAY9K/JZNQ2bjpzk77furM
	 oqaDz2VY2EfOGn9jTdwnW/oVO/reNvydBgPSIrMNsjiNEDeYkfSwci/s62J1lj1HzM1PV
	 BmDOci8gWRrXxFtPz3007SIGccGX6AabAECCV5YAYLj8S9qFiMly3m1Bv6cy9I/QWgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a3B5um4B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2A59606A6AA
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2A59606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a3B5um4B
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b033c5a4bbso1901101fa.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 02:19:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796897993; cv=none;
        d=google.com; s=arc-20260327;
        b=d9iApoqPO9BjOn55d+WNVVdA+xKJBlqhDgywUZF2fcZZVrlYPyIxdzQwUORv3Um0pU
         LIKakHBTSS761Kyt4VcQrqvAUZT55HAcKSl9bc9Ef5JbDiVDzIPk4977f6urf/7rGwgJ
         9ie4hEn6GdDmpZF2jeJemlN8YleDnfAIVNxhiijnZ5g+mAQUJKHWqIyi7Cz6BGeqpHfz
         dGTftE8nnadIHAgKuPpbipgnki3dx6N3UeKxlXaCMS539ORA6YXKV5BjG3NjoXYpsbSo
         3IcQAeHqMm5gua/FYhBL/mZkaeftvEY7+D3F/TsNlFB8FCtsTFL36lGwnrSgxxKTj2cs
         vlGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YRG11DwKlX/nUqgJ56xiSBJC54SIADJOLcNcLxfT/w0=;
        fh=ZEg3hzxZxMcxRhV3D0DMdo6ceuSqXCAOYBEeuGKN/ek=;
        b=rVxIuIx5+dEUIM0FFOM4cKSQRpJErqs2PF+dyw18KU0uvlu5tzasTbSYd5g4c0Pq7f
         DVJDYp2PLE6xNTjj2Xb3Q5pHUySDbiq3cGyXPGLHhX9umf0GdSP4gWabrk459DMbTOvc
         eOlIWSg+5DWCaFZT0PTLVpIdOJV62/cegR42Zm+up5iPpNVT90jmIlrnopSnTkfUJkMD
         H0NfF34k/wiUhXngRj2gvYYbcUsbh5nrP6G6f0+r59DH6Und0Gt80uo0VEnFusGsxZJj
         sc6wOvvHZ8Yg2rP4Mxc34mjXHJvxSsXm/qhqphJIZo4Pt95+wXmUBykzWcx2dLxTyEM7
         aH+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796897993; x=1797502793; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YRG11DwKlX/nUqgJ56xiSBJC54SIADJOLcNcLxfT/w0=;
        b=a3B5um4BqcS5P9nsGaicjkbMezNpRRPT+sxFmfD4Weombm1x9AcBQ2LBB0k93NR6ms
         eRUghbDyJPJkRn4H7k0lw0sOnCEcK1UdrM6e7Wkrn2/H2BQ+o0cNOWGP0QDDulqSl0Pl
         EDgAP847Pwpr67Pge3VlnwA0vOteb2fEzDAnEVh4f0xFpGciaXPEZ+smLJaPxb8YXrNS
         ufE4bQGAmwltW5HpBUiWKTTlmPix4616kqY//yPJiOeVQqlHgxD/fU8gorucYz2w3BHT
         QQ7/jxvDkn4lZoOQVG0XY6pHjgy6XDWKRXewzmm5kfP8lI3hM05ZOFk3acjfhbhlQsjG
         h5DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897993; x=1797502793;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YRG11DwKlX/nUqgJ56xiSBJC54SIADJOLcNcLxfT/w0=;
        b=VWDGmUoPwWArdfA754CPpjIBAUPkcSpca9egzjzob/+WkNWw4ObeEiOqBdqjB0+yrO
         Z1xw3IPUG93Hwp5WPH4v3/4sbOlfN0OOsU/m+jADgnSmBJvqnG74l9L5xKPX6QuzqSjk
         4GSahODD1oVxqOIvq7hxC5szRQx27M4UT0msfeUUmqoEhiMz/V/5VP7ZPUg92DuWl+L8
         7t7eOIJV24loBQuwAMdFgNSAPYHvN3wGlBLM57QE05igz3vQ/JW32f9PFIJKtQyNOijf
         7SjI92PEoKEh9+Z55otSiVzCJGXp/Rf6gcaD1wSSxkLlN4KmYfwd7BK4B4FwySW3+7FW
         ICkw==
X-Forwarded-Encrypted: i=1; AL+hErHda5IURp6VYnvxd6zhqlAipTc5s49lr7lisDDXPewkSKDbVwc6nOKODSccVTK/1GIqCbTXq4U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIZxEMRWA2ldAhDpV4JpPBOZKwr0G99ts8QUypMmk6hrSlv6Gl
	LHKH7trWeu+/j1WXoLfDdcqFIjeHA1IXg+Zu9tC2pGp9GYgLJS89+PUnztZjCkPPVKqjPTGeD0H
	mOaXnmQ51YSpxMujKqBl9PqGWDUO+m2M=
X-Gm-Gg: AZFdTZd+Yv51dzlEXXVQZdHchT08TDiCKwV9cBrJ7yNVsvntaV0tVEzSWdw+uhPP4BM
	qB1oA6x2PrkCijppld8fKd7fXFC0VoCqxy1/ifGtCtwaXr5EJ/CE97Ey28diO3ZQ19rbL7AyXRW
	ruASosvSIPrf4+FcIWThWG2WG7gM5wv8Ylt6nk1QTZdk6yO785qhkLd0qFqeX9S8DTCB+ZLPmFr
	8t3Mx4u9Xzbu9XdAgCBjdX60fNANN8KcwjmNT4LwE5gk2CKe2Mbx8oW225/Uqif/ByVSRECS5f2
	I+60qRbbitdcDaISmPWFMAMiwxsDCmjVb+3j++1g7pgjdure566o+opWPQFWniZ+E3Fjd277Ld5
	f/KKPpwJAyyTanrHaCctH8bI7/jzCxk74tMbkQlVADrtGzg83+gmzjz1qsK8qmyJLSVv+7YgkS5
	6kqulJyHy++jjXQbo5JeCrVB2K3vdkpdf+VowtCPvrAfP5l6iijaL18PrX/RU2cskF2pQYYk3ka
	mv45fN3LTahlA8q4x1+ToKwqUThPzguINwBzwT79gwJWdKPJzPLsj4fU4Xj7ksKbP4qQKcV0XB5
	e0HO+qzPin0n4BkITZI=
X-Received: by 2002:a05:6512:1095:b0:5c3:9e05:140 with SMTP id
 2adb3069b0e04-5c3b8577f7dmr1246676e87.3.1796897992690; Thu, 10 Dec 2026
 02:19:52 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-bindgen__counted_by_ptr_fix-v1-1-28c9b78d6773@jannau.net>
 <CAKwvOdkdfKomtSU-m_fbtAx=Cx2CsUJ1OTXoeyxffAKB0k9jyA@mail.gmail.com> <20261209205805.GA795583@ax162>
In-Reply-To: <20261209205805.GA795583@ax162>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 11:19:41 +0100
X-Gm-Features: Aa3M54ofvRIwf7oVpB0H632lMSYyDEZHYqAT752kf6_hiWbaO03tBVtElcNx-h8
Message-ID: <CANiq72kotKAMxXH7bMZpDvxerZXDw=jYFJ0=QF4sDVA7ViE2xw@mail.gmail.com>
Subject: Re: [PATCH] compiler_types: Disable __counted_by_ptr for bindgen
To: Nathan Chancellor <nathan@kernel.org>
Cc: Nick Desaulniers <ndesaulniers@google.com>, Janne Grunau <j@jannau.net>, Kees Cook <kees@kernel.org>, 
	Miguel Ojeda <ojeda@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, linux-kernel@vger.kernel.org, 
	linux-hardening@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	llvm@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 9:58=E2=80=AFPM Nathan Chancellor <nathan@kernel.org=
> wrote:
>
> Yeah, it seems like bindgen would need to implement the equivalent of
> '-fexperimental-late-parse-attributes' to make this work?

I see Janne tried to pass it to `bindgen` and it seems to work, so that is =
nice.

I added the entry with a couple references to our `bindgen` list:

  https://github.com/Rust-for-Linux/linux/issues/353

Cheers,
Miguel
