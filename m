Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796838911;
	b=CCApH7VsnQ+2IJPoSuyuQoJeTX+821MWOimT4cF/8W5CDdAOacFl+z2DxOs3h/e6bV8B
	 ye1ItCfl5ggLWAeVoIO+QN88zJutxV58yfKg5/enkzCPz6ZMGJHzXgUUo4aR53KAfzTvh
	 kJ7ppsHbUoKL0rqBConCr8TxFRBzofqrpHfe9SLSZEGIXc0qkHa7uU6Ew1sn8tSqUG4FF
	 aZqkGAXlEGpCs/Nsm8fa3xp3tZ7JaGANkhpk7WC6PYtfxocxaxNRrqzrqArjJAeHhCCnu
	 GjIjfuPBZKWZZPWkqR+VjNMjkW3cn7WZpc3fI0+5/bSYYipafNxUEJYkMbOFzc+inRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ax3iugVF45oOePAVo9FqgnWvx03SUlDQRRARZoeS43o=;
	b=X/3e46Ii1gdJrY8pUsm8QiG5/GrT1Gocu13YEtY3Wn0oevmEaw8UaMvzK458PerD+dwJ
	 D8PbUdUSIzu+ogXTPCNLF7xC4C+EL77n6vZd5vMQPIQeu1n9d7NFu4Cy3eoe3X0HAmjse
	 +ImPHB6cXx70x2Lgi3GKri9ZS+GFvZLlGU9ww7Ws9sN2kQthfV8HOpEOD5ONqcyYyitlD
	 dM/E8GAskEljjKAUbYQJVhbTYBCkhrdUkC+CPsdJj+FuzCkn2LhwKf7YRsw23vjT7lhy+
	 acPX8PHgGcwFKkabu7xkTzKP4i5X4bg+nwtpduRfka0JcHlsOGxzctwFr3qiUIc4XLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gZ+Ku2yr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D330606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 17:55:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D330606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gZ+Ku2yr
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so742075f8f.2
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 09:55:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796838910; cv=none;
        d=google.com; s=arc-20260327;
        b=NPFju4P0QjxuIEqxLFR4yaqE71Z5Tp3WRKPvpkNTexe62tTYH+ex3f0yD99gfiICtL
         g/WLQb65eVeKeaSqQ3nAeeTre4xjgW2cpsd2W97KpXVU1bUfBVF/AgnxbtmtSfadc96S
         xuDdvYzY5rAfiTkC7gH9WyCC+s/53XLTSmUKX30lksn27s0j5IOVL8zp1SQvxOzpB4zq
         aoXyuSPIAjaNVvF+Cons5d2yfS+l0DICsK3Yr6qWhbZFiiCE5W934LQkzzT8nKu53Bk8
         LYa9mh6ENQy7cm3rW4FyUStDtJzZwRp+TzgcskLInLtk4mvD6B7+td41kwScI3j7rvuL
         KeSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ax3iugVF45oOePAVo9FqgnWvx03SUlDQRRARZoeS43o=;
        fh=AMiC1ZFp91Eczt/A6kueJEVPzVPMnSapnJU4KxWxSS0=;
        b=he6TwkbNX93AdF/MJBSZCrxvaFdEOZMoeyEfai4eAFR620ylOtNGF1cxvjHK42BSi2
         jFfJiFOl0obbVurYL2Gkf69jpVLXS8LmtbZmYl3qoxQLXPCze3Y6ylHus0+/bZ2rfxSr
         67EYEW9wXw/s/LtpMdI10BzatdI1rFQkB3Acv/HQKq321B/QwWEQPGDXP6Hs68QckMbf
         1+UOUNZfPyqsEPzMJDAGr2pb4Vp6PUcZQm/i11hi48L0qKsimU/joVi1hvpa6We9bgAf
         XAcR96TnB5CnfaM2MzsdtrmU3f/VJBTt5gi+jzMQhxnl220DCzxw01Q52Xzs7v8KQWTQ
         b0UQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796838910; x=1797443710; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ax3iugVF45oOePAVo9FqgnWvx03SUlDQRRARZoeS43o=;
        b=gZ+Ku2yrvazLuO41DIcXFyQ2aQeA1DaMhyEedZrdfHBMFb59a9ybjCLkzCWzGtj2KU
         tp+QT0pJsHbTOJ0I12gjXMJ1RDuwkrBvzqJ6aGj4TWu0v76b5ezr8LasxtgDsQE3TtNQ
         X9HdcfgTf6zZPUknkiES6Spu4e/n/rcqbywzUwsRxAY4LpVihCXEWMfGF+TvI7p5L+P/
         J1y86XPeAoTSXw0HL1oCwqE3Z0RkUD3l0stmDZdED9+QUkKm1vpiRVrK6GLTrXDycEOh
         kOuB1RUApm1InDlBggWUyqW67TpMg4vEUKMGb64wpk5ZZlbTzpghXlbfZjMx+V2QTvxI
         2wUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838910; x=1797443710;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ax3iugVF45oOePAVo9FqgnWvx03SUlDQRRARZoeS43o=;
        b=JyaQA66rS2WEJVERx8Ot1+mrDHOr3yBrk1OdPYnz4MmwDTrQbqrsc6K0gPRpiqUI+O
         A/AL4rwL3yU73yObB5eACCIEHFbyDiaATRg5A/pIIdV+oYMsoRrnsRxSGD4YufRtE2rF
         5R7I/G7+Abn4OSMJM1DMS80xrOESy6zXmhdJw9303NQEHvGBCZb7xdePPpIO7R5ZvWNU
         ivUsTBGaBdesmNbfRj6/5tavyLwzmij4p2W4aHpNO5O0qaXPrQGwML47FxhW/6I4T8R0
         c/wdgLU4vkO2939LmWToNaloQFaHPN3L4QL6TwUR4NUPMC/WP4NY+cFYNi/mQYVUJZtX
         wkqw==
X-Forwarded-Encrypted: i=1; AL+hErEWfLRSs96z4I6+gZvPMoH0MFBevvmIHp7GPP2UnfMxLSOFyvWK0ywyWXyMlidK4ewmJ8bW6hQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLQ5ezb8s+T43AYUUGiwbFhAtqksj9rjs8Lan1Xn0m9DZR2FrM
	PRWZdALQqJMZNtDF5T50ip8lnZOqt0WLNGoeh6lEFSuEpEAwEVkgTMo5YTbDnmJafBp4qSX0+cN
	JOdYclIC4aqUprTUzpNMJ6Egwtfyp4Zav5fa1YnMa
X-Gm-Gg: AZFdTZf+5Ykbs+n/hVFpcx3w7ZmDrll7RspGJsXcl1smQcd1RPA+a/lt+iwFFAx65bY
	jollQUurfM7u8pTZ24zH8hNnVwGZHhosAgoBFF4itpYqH6g40ShksyigvdHHY0ULSe+ktRwKHAA
	xFAC3bKGA1EHZ/6ym6jXO0e5Tsh4F+cMqmnirhmKeKsytyudJWjPpf3uYCAa8qVq1MPRjM6TJbP
	9iFEX4UpiCRCcOv4Y6GAaLixPL9mnKIDHLUOhkSWJpf3me2TmEhNdPoJYJsL46QNU95oEReyBYr
	P/4A0hpfGtS3AyMllvUjmKnP2As9/48EnfeKyPBhZZz63drDTfmHdMrwf0HlGY9q8ZwPHSnad6/
	QspFxV27dkN8W/hr9o3nvvhtN7dPyUZhYtsJUo4DuaSQ271bk+mkAIv6nf7b4V82B2UBy1VvmYa
	4SuRT/FyagUlQMSU6p+m4PPk18f+T259Cxu+nNJihKxB0B83J+lMhXojJ93Ljtd65IP1xpHOYMv
	DhCoggSZWdFRzdre8uIpSy4Ux2q+U05SUn7sLHvrbXNb/WSaOEwHZt7sI8ZPw==
X-Received: by 2002:a5d:5958:0:b0:48c:4f6f:62e3 with SMTP id
 ffacd0b85a97d-4e04879880fmr4679264f8f.18.1796838909501; Wed, 09 Dec 2026
 09:55:09 -0800 (PST)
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
In-Reply-To: <20261209-bindgen__counted_by_ptr_fix-v1-1-28c9b78d6773@jannau.net>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Wed, 9 Dec 2026 09:54:58 -0800
X-Gm-Features: Aa3M54o7liwidqvVlmLzTuyzQ9kqHXxlQFTdE3GvoBYtyVvGWXBJNXbXh7zKPl4
Message-ID: <CAKwvOdkdfKomtSU-m_fbtAx=Cx2CsUJ1OTXoeyxffAKB0k9jyA@mail.gmail.com>
Subject: Re: [PATCH] compiler_types: Disable __counted_by_ptr for bindgen
To: Janne Grunau <j@jannau.net>, Kees Cook <kees@kernel.org>, Miguel Ojeda <ojeda@kernel.org>
Cc: "Gustavo A. R. Silva" <gustavoars@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Nathan Chancellor <nathan@kernel.org>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, linux-kernel@vger.kernel.org, 
	linux-hardening@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	llvm@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 6:37=E2=80=AFAM Janne Grunau <j@jannau.net> wrote:
>
> rust-bindgen fails with "use of undeclared identifier" if the counter
> field is declared after the field annotated with "__counted_by_ptr". This
> became apparent after commit a1b818879100 ("iio: add __counted_by_ptr
> attribute to channels in struct iio_dev") added
> __counted_by_ptr(num_channels). The num_channels declaration follows
> channels and results in following error:
> ```
> include/linux/iio/iio.h:663:56: error: use of undeclared identifier 'num_=
channels'
> Unable to generate bindings: clang diagnosed error: include/linux/iio/iio=
.h:663:56:
>     error: use of undeclared identifier 'num_channels'
> ```
>
> This is not the only occurrence of __counted_by_ptr annotations followed
> by the counter field declaration in include/linux/. Work around this by
> expanding __counted_by_ptr only when __BINDGEN__ is not defined. Bindgen
> does not seem to make use the attribute.
>
> Reported as bindgen issue in [1].
>
> Link: https://github.com/rust-lang/rust-bindgen/issues/3570 [1]
> Fixes: 150a04d817d8 ("compiler_types.h: Attributes: Add __counted_by_ptr =
macro")
> Cc: stable@vger.kernel.org
> Signed-off-by: Janne Grunau <j@jannau.net>
> ---
> This seems to be the least obtrusive workaround for the bindgen issue.
> If __counted_by_ptr had a #ifndef guard it would be possible to override
> it without source code modifications with `-D'__counted_by_ptr(x)=3D'` in
> bindgen's CFLAGS.
>
> This currently not a problem since the problematic pattern is not used
> in any of the headers bindings are generated for. There are downstream
> drivers which use bindings from linux/iio/iio.h and there have been iio
> related changes submitted to rust-for-linux recently.
> ---
>  include/linux/compiler_types.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/include/linux/compiler_types.h b/include/linux/compiler_type=
s.h
> index c5921f139007..99c1c24e03b2 100644
> --- a/include/linux/compiler_types.h
> +++ b/include/linux/compiler_types.h
> @@ -388,7 +388,7 @@ struct ftrace_likely_data {
>   *   gcc: https://gcc.gnu.org/pipermail/gcc-patches/2025-April/681727.ht=
ml
>   * clang: https://clang.llvm.org/docs/AttributeReference.html#counted-by=
-counted-by-or-null-sized-by-sized-by-or-null
>   */
> -#ifdef CONFIG_CC_HAS_COUNTED_BY_PTR
> +#if defined(CONFIG_CC_HAS_COUNTED_BY_PTR) && !defined(__BINDGEN__)

Why aren't these guarded by a __has_attribute guard?  (Guessing the
kconfig check guards buggy initial implementations?)

>  #define __counted_by_ptr(member)       __attribute__((__counted_by__(mem=
ber)))
>  #else
>  #define __counted_by_ptr(member)
>
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20261209-bindgen__counted_by_ptr_fix-12d0a13be21d
>
> Best regards,
> --
> Janne Grunau <j@jannau.net>
>


--=20
Thanks,
~Nick Desaulniers
