Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297912;
	b=lKtZVOF+w3I+M4aUxIH3e2FXYUi1/1kkeBGHc5OTMp+n6TbbZR2NnT0TjCnmmt5w/ELC
	 VNIeanBGIG/OsU+a2QgnIpKfwDRmw7kIalfSnwcHrcJQxqnWlAZhagrSaFIpoGXxP1WNC
	 Ej5VU3h0IHIjM82nahPK3v8nEmgyWPCtV7K6SgzXuCEI08KB/6OVviuapVBJDWC7AVOth
	 8Tx7ruksk8o/L4BWvrYfraV/oK3jOWw6yRUzWE1FxxKsLY67LULe8CcuGX6fcxTK0958o
	 UMNkO4v1bxTuivO3/fe08TGILurqDTNpq+xNd2DJRPFMpNaqO7swlGHYtfmxG6noNTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5YJQZCLx3vVkRSPCDalFaTDVVS1NejbHNWpyQo90T7E=;
	b=d219xGDRJQiRf9zsF8E38GvMW4QS7I99/Khi52cjK1w5AW4Sf2a3QUa5TkcnB/2GNqFf
	 RplbnjZSgvgEuiu6egsZYyIFyOzTiBc2sxwSBdHiYkXW9FHi4nyBgK1jPVftUMMIqBVJf
	 a+LWFzg6TP2dWcv2hGbrWBCv6LiqZi20j7TX19vaYH+hmyyEHOXpAvlUdlOIzmjna+a3E
	 I5Ks0QDJHJCtee/EJPInaPIRuDPfF8Q73Yl5Mv4G9SounUl4Zzn78oOF32HzzNGEmnU7i
	 jCl4zJkxFMgmSCfcEk+cEylbC+g7HSh3oNc/E2iheTcfiam8Zm3YNSiPJtbLZhc1T+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jV2yF1kW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE8F8606A332
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 01:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE8F8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jV2yF1kW
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so1266165e9.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 17:25:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797297910; cv=none;
        d=google.com; s=arc-20260327;
        b=hTxP3aunW/Ge6QVQ9MrCjGFwG3H2TJ//L+1LDxOSUy+zgjuY/fJvN/naGuOHRoA+2a
         E5ptrL+/QYUgnJxtuL3Y/fFEGkBIIdWStfKYOsmxLCm0gxSivpMWphLR09VY9ipt0fVJ
         a082xLicenlydi4b0y9DpljTyOmt4Gykv7GM6jfboWWdiwt/4fa5kT+otndanpR5ypoC
         2lfNyorVHTSMkElYH3GgD1f5iJ9NxTK6Dx3r3QSCMEiFrrO///TB1fUJc+DHwqu5MHJS
         iSkD85qehU7d/gtwFR0FSYiGENgzYOo/Ph2cEx6oXAQDIMyLioaTr3Vp+QxrkVPlfzkw
         TaWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5YJQZCLx3vVkRSPCDalFaTDVVS1NejbHNWpyQo90T7E=;
        fh=h8QKeSnd73Qu5NvpslHY24RifOOAjiw29dxM+1JhnbY=;
        b=aQD8iYi3uanYtDnrXeTPVgrtlBGMJHZAh89nzb1ySOdId9r9cOZEbkCnKDCZBXDvOF
         oUsq7ipbXAbJC++769AdHBvlai6gTVaucFZYC+YR7+Qb+7G2sDEy0Wdz5LUE+cbMoIpi
         GzCym7U5rlzGj1ZixyZygoM8kRgSfegdoLzJXkZBl+8x3FUd+djiEMxd9hlByByBNWAH
         ubLhZ3wodQJkt03nPnxnhTOe3oLV7M0CaePBDBa+rAFMR3Wug8vEgMKTbM/lHfq5hC8V
         roK6y/0Ixj8xTtnJ187ay8VShCBfMdgb5LOWvAT0e59saYCIz3ZNEh4KVpB8cO7OqVj2
         eLzw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797297910; x=1797902710; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5YJQZCLx3vVkRSPCDalFaTDVVS1NejbHNWpyQo90T7E=;
        b=jV2yF1kWcALE1C+726Xj030S4VAhmfwUsU0DwQONdAdk9K7WNkyD7blvxpeQXOC/bT
         dFElQL3RdVol3XPOamrqkrW6pQv73ytlOW59ryteP5uI1aip6GnQ15fmX5Ls92P+iK6L
         23JXFyct4JVimPqWZnq6yyPiLl4NFeWtRAI21CzaKAweOhvtaif3kAhJFfdQHGczI33o
         IhOuJfXKkqhR/tREYQNxrZV1kWId5t40qeXZL2LSrjpH5if4y8x27plYZuvDY5Z56qaX
         su+s6IhbweKVHwKqCPGdQ9m2GWLylj3ZP/COQOAJFHt1D5DUlmb7zi8jzSlXQxD3rvNR
         HG2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797297910; x=1797902710;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5YJQZCLx3vVkRSPCDalFaTDVVS1NejbHNWpyQo90T7E=;
        b=hoqBrfQlG4N2P53PyyTHuoldqX6m3t+NR8xQpZ1IvS82nlPcBwonSlfNNIiBKJrVy8
         4VioO5QO/mhcABe6AdmCguE7FDkT6dwyyuXpK+C5qMcFKonEd81mUqDpvuVjNATweXlX
         K2vk6X10f55LHwfaq1Lr+RZwknFYUTzjPVn+jAIb8TnPipNmkHPNuO1qUNZjRIFQh0KO
         +W7pvVEYXOB/h+J9wpd+JK4jlfF7CcrH45bTEAd3aXGymzeCzh5vgM/+P3VZFIzSr5Y7
         8oWgAGPCVzEdyKNAaxdIlcibZkoijj3rXK9eLLaBKOC8lWsYLwX1LkJ/N7M2DxES35ZE
         xJDg==
X-Forwarded-Encrypted: i=1; AL+hErES/eOb0sArFTjk22/tUiBw/neUG+eSfKheepVGRgFqLFuRtzBwgWanzNIdpETMoMomjMlmsUU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/0bcwqYpX1T3IqWpes05LrKERSFzAz0bw76Iswh0CVaLZ0CF0v
	8qWWyuGC1UOa8sTGV91TXc5kwyLPVsNMVqjO7+ef1LJXayRx4FJiJuqy5Xz9ctEYXcMCRskEzj6
	ExT2TBYwbN6i3za1R4FaROlLAPQHeFr4=
X-Gm-Gg: AZFdTZffSMPeSFL5sr+j/Nzz0gmL4daUZ8Bo8z9X8nRlVfj0fI+fflAPdWihhoCZkOB
	wa4xOJ5CUNsuT1XYUKwJihchB23ej7Q5APUe/eBHbt2ZLUogAQFE59AcE8c7hVGWfem/ed00q2C
	6TimbXMC2dSeJjfOxSkaiAZ2hhtNQ0pSb6lbO+QWaq3kRz/RxOt+uY3g+V8xYzwpkdYINoy4I8N
	OUY7cuL364HQUPHHdMicemHnULmQFSTBoQdVeB+FmegqjzddGqPG7KErvKiglQooY5D+UvuoLlj
	+a/xD57KnPrDNADwt9ymZT/CpoUysqkNAwo8+zBgnkfwApDzsfKlNj51V5fCvRPcKCqj9mrj2NK
	xOOuIn/6dl0PBl14Cl6oF/AAWjrbGkxdHZmDkY6utAhUEeet2mr9k11t2orMouVVmArDzfXI=
X-Received: by 2002:a05:600c:3e14:b0:4bc:67b9:d1f3 with SMTP id
 5b1f17b1804b1-4bd8c196b72mr6447675e9.6.1797297910085; Mon, 14 Dec 2026
 17:25:10 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-binder-batch3-2-functional-v1-20261212-v1-0-e9727a54c222@gmail.com>
 <20261212-binder-batch3-2-functional-v1-20261212-v1-2-e9727a54c222@gmail.com> <2026121400-askew-dreamt-3e19@gregkh>
In-Reply-To: <2026121400-askew-dreamt-3e19@gregkh>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Tue, 15 Dec 2026 09:24:57 +0800
X-Gm-Features: Aa3M54oat5mVrbWGU9fjdTDGSUuIg5wleG-Uk3_fWYLE6_vScqm_ut07-F26PYw
Message-ID: <CAGdLfDeiZL51wxVLg2j_pAH0mA6JokooVrOdSfOKt4j4N0u6Zg@mail.gmail.com>
Subject: Re: [PATCH 2/4] rust_binder: return EINVAL for failed ioctl argument copies
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: =?UTF-8?B?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, 
	Carlos Llamas <cmllamas@google.com>, Alice Ryhl <aliceryhl@google.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Paul Moore <paul@paul-moore.com>, Wedson Almeida Filho <wedsonaf@gmail.com>, 
	Matt Gilbride <mattgilbride@google.com>, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> No blank line after Fixes: please.

I managed to make the same typo three times. I'll remove the extra
blank line in patches 2 through 4.

Thanks,
Shengqiang Zeng
