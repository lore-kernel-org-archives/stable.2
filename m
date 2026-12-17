Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533940;
	b=tZkNXTK5G5aakqKqv7hmjhgEHWjLPrv9bk1FwLLDiOq95ra/flONnlE3WSQMlIB9AXo4
	 86FoyQ0VnonftcAwLU6wrut0oTN/vRDTD0bc+9cyWP1w3unijOr9Euf5aP7XHAJZbJCVK
	 SR0Kz1cyMeSXDPj4WYo3RzBLaOZg2vrCvMAMwtNxymucD+XzUtytotUXap/SNVXKJA7Sb
	 sBi7tupJFFHGaDGjaXi6MlSWchdVfubjXDHD1D6bgf93xS6I93j4+7Zb9ICr/0tK4P0am
	 psvxGtaa2jKPARs6PqqfCkT2KZHTTO8mRb6kQRXbKjUwA3pLH0Gq6GIFLrgJHZuGb9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=SpFBV2twe/B9dpauOgXPEC4ouYoklXCo5X3Fg5rDO6A=;
	b=C2P90mKhYTWIxVmg7SHt3c8BiOYjMwNEstBBfNDikInbnV+icOIaDmusvBUIbTjxD7VP
	 fhJEz7/2jmY0g0nOAiGGrcNYoXkjCoPzWOIVtioisY2hJSkd0eLB041S06MyEggYItEak
	 c+vDkpAjtzqq+TDV66J5R2axkjN6HQLqAjlWAZmCBxN0NM6OPvzdjBIlE7l6NrlZunuBO
	 H/CNl/vniTqH/B5o2t2kM7d+7e4AAHMXejUl3FIIPLEPDbVWM+N4XAp2Ma8JhSd69nsxU
	 sTULlOhrgz0izsilFQ88MDVRkAbQEUt3n1HxTMeVTw+GaG5OAM62WJE2u2pEQAP0PZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eohYoPgd;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0FA3606A681
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0FA3606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eohYoPgd
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f146d5607aso16565ad.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 10:58:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797533939; x=1798138739; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SpFBV2twe/B9dpauOgXPEC4ouYoklXCo5X3Fg5rDO6A=;
        b=eohYoPgdkK5NNAMXWwhoCTdLvu3eLXCHZTDmhvYt9oMEZIoaoWmyjN6VOcaSiF5f4e
         zXtCLtF9nLaNXy9V8PkIGanO3sIgboIqqc39f9wKSQtwYhAbCbAhGxXFOVpyiBjSG5aD
         viAIxV+xwDnLUXulJPq75BlpJ9hv64upsjkTeZ/tlPQZNdCIJi9X/L3PQtn+MSuAx/ha
         Iz+hFDDRRpoyMQrGMhIm8bHTWlYyAGvEx8T+sAUungST5TKL5Em6F3IqcY76q9rTxS+0
         XvjXG5R5vCHU/cACkW0wjzwS5ZZC2w/FntiXi/VouKgfyHzPx+wvTcQ04XYnRUxMnlSh
         AkOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533939; x=1798138739;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SpFBV2twe/B9dpauOgXPEC4ouYoklXCo5X3Fg5rDO6A=;
        b=AHIhw+DkB4qjsa74XuvSUhgnAQkY96aBLt1HhWu4jK3ERblpabWCCuG272nQoxwTOu
         zyL0H7QMbSojlACd6GxyCkVdQA6Rs5yr1KKIxjEa1lwOrxkKEWZcwt1MTKabWaYND5+S
         qT77naB+AT+711iI1RdqjnGObE67KFGQ8p4JSdnvcn2osFdCGIuYhyz0PBBXTqDh+Jse
         r89axz3DJeV0TAYkcnIIKPVqCuBVIbk5X9gSrkcdA45cV/2qDjDdv4zgD98MklUj1Z8/
         +97zufKzAIRMMHFGmmook+v+zzqezWyx5C5wATNpyyLpkR3sZx0roRoYh/G7ccl4w8jX
         fCMg==
X-Forwarded-Encrypted: i=1; AL+hErGajXnptq3UNDstk90PjJsbUDvb23NUXP897VG5lZ4Y+BbMw3GX2YyjN6TfYpwLsW/O5ebwg6o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEM9dfwiOmPdmEhXVFeoEzbhrolQJP50YPajTomzF6fmG5iWtN
	An+FwJiBE69VTjlOpdPFjNxQKATthHHmD4SKItdHWcgPnXvXmD/IPJanjgThO6fF0A==
X-Gm-Gg: AZFdTZfU/asXJ2PTJs9la0bGWns/t1olc1Vw+oh02yhDx0HahDWxAqQ7E0bD9CKXdZp
	X1Bwg6ccnB9qH+F9p470+Cc6yQhti6MpDOZg/JQyhoS6fAUg0NdoFakHjn42+obeeN6xrm+kqxY
	sU/5JHf7y3H45tULBiZlT/oOQ4WnhFweY6bDDfMxsjvZybPGR5jV4XtrA4Vjoz/rQV1s98t7knI
	b16rQqBMM3u42j/RjNReUjjgaZC2Pvnu8mLELlYT43ho1UbK/nAgPVF6wOF4DTnF3nTdIdGgq/5
	n/VsTlS2kTiX07xSBuyXuZwOa3wkSLIneyqCDVfBaTRENbtMN8+Ka4nTNMDO6bPXDA1PSLPcfhE
	IEZoaUxZPsVqivkO8COpZgQTI6aoWiUWiY4WyL5iaZzKoF0cWBv9MNS6SERi+aQe09YuNbXQS4f
	xXzVBKDKcuQVoLrPkLyyjhCdUymKNWvrLX2u4+W7SIYtXBDoJTULs2MbGQjcXRD7PA8ld0p0S/H
	pIwuUjZfiDguT6FhNyJqH396UZIm28dc1cuZEBHPRA9/30LmxXxYjeKimW6ac+szzcceEzm0rUR
	N1i7cIj3L52Xn+ux0a0uhdhi8ydFtju0tZbNvh5PQeYoUeQpB46QvEymbIzT/VPcdIgT97K4+cW
	jg4BIatEEmW59Dya881AyC4ExF1xln53Y///CfS5z2SrLIqxFpyQ9VeckB/v+yfabAcCCENverk
	F0DiyZbNl/IEuAOUoYHU96roICLsBXzXKZS3AJ6UNvEGSHLQEw0ccQwQy/kSXt14Mi3SSnMINL1
	ypRVqxiBmwnQnq/qlR0Sq5tsEwEtgzwe/PlX/w8
X-Received: by 2002:a17:902:db0a:b0:2e6:1735:f645 with SMTP id d9443c01a7336-2f568b792cbmr81785ad.4.1797533938473;
        Thu, 17 Dec 2026 10:58:58 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78dfsm17991028a91.5.2026.12.17.10.58.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:57 -0800 (PST)
Date: Thu, 17 Dec 2026 18:58:54 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Shengqiang Zeng <poilandgginchi@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Arve =?iso-8859-1?B?SGr4bm5lduVn?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>, Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	Paul Moore <paul@paul-moore.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Matt Gilbride <mattgilbride@google.com>,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 1/4] rust_binderfs: use the UAPI BINDERFS_SUPER_MAGIC
Message-ID: <ayQw7rksMt1TIcNl@google.com>
References: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
 <20261217-binder-batch3-2-functional-v1-20261212-v2-1-3508f53cb975@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-binder-batch3-2-functional-v1-20261212-v2-1-3508f53cb975@gmail.com>

On Thu, Dec 17, 2026 at 10:20:13AM +0800, Shengqiang Zeng wrote:
> Rust Binder registers its filesystem as "binder", but sets s_magic to
> RUST_BINDERFS_SUPER_MAGIC (0x6c6f6f71). The UAPI magic for binderfs is
> BINDERFS_SUPER_MAGIC (0x6c6f6f70), which the C implementation used.
> Consequently, statfs() and fstatfs() return an unexpected f_type for a
> Rust binderfs mount, so userspace checking BINDERFS_SUPER_MAGIC cannot
> recognize it.
> 
> Use BINDERFS_SUPER_MAGIC for s_magic and remove the private definition.
> The source already includes linux/magic.h.
> 
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
> ---

I don't recall the reason for a separate RUST_BINDERFS_SUPER_MAGIC.
However, you are right that it might be problematic w.r.t. the uapi
header definition and I agree with your fix too.

I was trying to figure out if we would run into any issues by
backporting this to stable branches where both the C and Rust versions
of binderfs exist. However, upstream makes these two mutualy exclusive
anyway so no problems that I can see.

LGTM,

Acked-by: Carlos Llamas <cmllamas@google.com>
