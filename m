Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796121327;
	b=HF4uI3mw1PVmmkQ9PicEl0OVzi7ONF86PGjfZBNoFQfqgKu1p+CyGZhBEL2ZpoUVA07E
	 O9yaARHjNA6X4Z/xHHXt7y+4Jrd+ioxRZw4iLkMbGfWQk/221qfnLpCD85PEPd0ujncpe
	 CoZPjdahdbAuknSv43PRKBE/KzNn5KNc7tJVJJ8l/B1Xt9GYCOVPqiNQJu6otJBGxYRFF
	 mrM2FIRjXvxUCJBmgv1XfFD0/IfRNyLYM23ngpsvXwaCoTFGnE1y25YH41jfKhqAuFmYp
	 Hog+j9C50hxI09RA94+dQqDneIUwLrlfYGF1Tt0VLyVX6JboeKBJxxLJJWHSL0EG1WQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bpxrUHxhGqveAdH0uNZDIVtlc72IbqQ8V4pIgseg7rs=;
	b=DP74lpDOHHSTvPyvqBe7gQQfS0htW2ERhBnVBB/Qr4XdLXUHdYydtVzifoc9Ogi+yZFt
	 yNqOFJhk/YHUMcwVNukNsh7w6NHYwVftrkVJYmDSJzeoTjSfK1slKuaAiYHdtK2jTHcfV
	 ep2JVuurvXQsheasThpWzQi33Q6rfKuH6FpCIvB+03DwMWGYEsajvS9tnd3G+vbMIHsEu
	 6xnYmkzDi/VbEfDFbpMBu4e+VG5rQsAgqtISDL5eA4q01rIOg5o9VactoBnP0q21qFgQn
	 31pXwoEDpVHs767SGpkdToiCY4wkl13r5g3gXtf7EklmgOfrHWZywlkBLLrY1Jgo28Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CHzwYfvA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0223606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 10:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0223606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CHzwYfvA
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-949589c1495so1049338685a.3
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 02:35:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796121326; cv=none;
        d=google.com; s=arc-20260327;
        b=kQyAvnI816V59k1U3cq0Ql4Pl5l8xUqnTBHzGcI5o8BHXdOTWFdDvmmIqGcfb/F2jg
         TIVERWyWZ8R+C0Viilh+UFFoigjiqEOS2LuyrFgZmRXEt83SQnrZx/7SDFJHasyTE8JH
         /FIymqi8A2IwvPHYF82/aINYOB/RPYuY0fNWGbfwt/QC6l3k9U/dOOt3vXWogb0aMGTm
         /t6fcogSsbngpNW9qGw/WLFhFpBd2cl/mhtLcOL6GOasO5l+gs/g8t10Qa70kMlgoyp4
         dhJNKZJ1v1oLK1jjQv99gru5Nqbt7TjJToPRFfpfsVj9NK7olYuJYZY1+QjR8mVaEaLm
         prIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bpxrUHxhGqveAdH0uNZDIVtlc72IbqQ8V4pIgseg7rs=;
        fh=PyM2NgXeunFIfq+1kP323gJv3wynkHcBm5Uk7UJFhm4=;
        b=rY/PhIdulFlUYtAcP9br3nKBoK4aBONLD64IS9wIFC2k7wvAbCKb/EC1mSWZtOIcg5
         FERfm/L/MwnqX/CFly/sZ7lTuHlF+mU/mo4V+/kn7NvyeCi0vWht36BA5/IY0F8CUElu
         mRuPG9MYGpqGV8HalL2yYWopV1pKu3qK5G2KSTPUmXXaHfJlRsWXT3V2G+W353jlYKnU
         PTE/LAXx6RkYKX6b9imyXtXzt7VW+eaLIucp0DX20wFKFO/+wtS6HLpADF32OTjZIAJm
         0f5SDE2xV9L0C/INtVuhLYdFg6oBBwP9lumJi61anp/V3QjkE9wXF/lcC6yeQZfrVXaF
         +Arg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796121326; x=1796726126; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bpxrUHxhGqveAdH0uNZDIVtlc72IbqQ8V4pIgseg7rs=;
        b=CHzwYfvAA5jM926OybhTOMo+LEa7GawxnXAUmm73aTaDE5zCNZ2K4Ggg7f7i0v92Xi
         LLO8z6dwQNhGrHuX9apU2g7N8oY4Q5bk59jWKHc78eXIu4QPsu7IcPORdXUdq6EkYmIt
         +iBprBoI0G2m9lW66LqbRKrSO+jILqiTOtDZCNPhxs2Y+eyyESY/OIIMF7BkjMcooPRI
         eAgC3oc8AntCqEiGxxKy2GIRH0l3FTE9U5mUd98019jtvNfh4kFogXPffBjspLEHncTF
         2Mwpq+tTZYY8YZCCFafSvWquhcjSu4wAUC8hUm/2LNfn+agoqlEjdbxJCSk/q9Gb6b+U
         4FpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796121326; x=1796726126;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bpxrUHxhGqveAdH0uNZDIVtlc72IbqQ8V4pIgseg7rs=;
        b=C51YFhqYn8b5qyGX19iM+UJ75xPJGKEEl+4m+dMT5yhiIrC2qPTRFa1NlI9Ozjs74L
         OAQCd15ZnJBeYq2AtFWhNMTfdCRPXnF3hLY3giyEuACXbka+Otwqv9XVCKPU14tsMUS6
         lsI/k5KJxE4RrtksLk/5vJEEmS/F7qBxAaGCJCP8cPku9rdVyf45CY1bYXWqDAsiGRP2
         r031ODCRkJYjslzLC9UsKwMrvP4qUt8oxu1PQOzGxPfu6ZcOviIQ6uOQ7MlplNjlfYcf
         7SYGsmhjw6nMUYTtmAq1fSaUq+lYGZ7EmZGgYeewJwqrB2sjMZvHuRsaXlsams8386dO
         rF+A==
X-Forwarded-Encrypted: i=1; AL+hErF2mMFV7gEIFdHmJtLODYlmXYrFbexfx8kRmdB7DpfCZ00iUtr7TiSup0iTbD/LThKGoMB2uJY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mZpzOZuyKXxUx8BsKjka7RB1ZhxeqgbqFGzr31IJ1pYt/GtRS
	EKxBxCA6CFFAC+nPoQzNe2hc6S06+QRbPC2T93aXBEda3xCiu5Bh5E9fV0OOH2Soqa5yrLJAh5y
	ksAbKHrbaER8hA0A6z3ZLbBHY2bA5S+A=
X-Gm-Gg: AZFdTZdGxEs3Csih2kJQo1vOlKwP4RGphqw8kdwLjDjyaFfGDTtkiJoUz3bHEomxk0X
	QS9xvN2EH+Fq1i61U6Szp26/8EEDjhAPk9DMe558MVOBHFYPQZzWSx0qMXo4GfNx6Pi4gFyW+NF
	E4xkYN9qTd5A9lAgdIwfzVdna2veNbJLWpBbwb6Kf/7n6tkqaZ6UYbSlEDA4Zew0odsm43VvIzS
	GSP1f8hDMZFyunZFeC7FnbdgmOZC8eBwob309Puk+XGgrniHbeG9a+LmWWlauPjRTPLLg8gVIDR
	W/pX2QxQUb+/qSaXNtuPp1DTg17YY8Y/bSy3bqLOv5RCb/36aYHihxDh9gZfpGXGSM+1J1kqOzp
	fvkVHrf5tcZz8xw2XEgV8EhV3FmVAUgJzBT8e
X-Received: by 2002:a05:620a:72c9:20b0:94a:8e4:ef1b with SMTP id
 af79cd13be357-94a08e4f9c9mr2595441085a.78.1796121325652; Tue, 01 Dec 2026
 02:35:25 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-binder-vma-lookup-v1-1-5e8b1150975b@google.com>
In-Reply-To: <20261201-binder-vma-lookup-v1-1-5e8b1150975b@google.com>
From: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
Date: Tue, 1 Dec 2026 12:35:13 +0200
X-Gm-Features: Aa3M54rzdZwBKZEjm822Q8dMUiVQTZJ3IVQI5LH-SSM-gEwv_xzKhsRjOAc6L0U
Message-ID: <CA+YDrKBuf-NmNFxvkJ9DrONsibVaQokkmoAxfANkH6tYjGAofg@mail.gmail.com>
Subject: Re: [PATCH] rust_binder: check VMA bounds before calling zap_vma_range()
To: Alice Ryhl <aliceryhl@google.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Carlos Llamas <cmllamas@google.com>, 
	FUJITA Tomonori <tomo@flapping.org>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Alice,

I applied your patch on top of Fujita's warn_on_once series and build-teste=
d
it for x86_64 with CONFIG_RUST=3Dy and CONFIG_DEBUG_VM=3Dy. It builds clean=
ly.
I also ran the rust_kernel_bug KUnit tests, and both subtests passed
(test_warn_on and test_warn_on_once).

I will send v4 for zap_vma_range() once both your patch and Fujita's series
land in linux-next.

Tested-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>

Thanks,
Ivan

=D0=B2=D1=82, 1 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 12:19, Alic=
e Ryhl <aliceryhl@google.com>:
>
> If userspace partially unmaps the tail of a binder VMA, the shrinker
> still finds the shortened VMA at `vma_addr` and passes an out-of-bounds
> `user_page_addr` to zap_vma_range().
>
> Currently this out-of-bounds operation leads to zap_vma_range() printing
> a warning and doing nothing. However, this warning has a TODO to replace
> it with a WARN_ONCE(), which must not be reachable from userspace.
> Another patch series has been posted [1] to fix this TODO, thus, check
> that the page falls within the vma before calling zap_vma_range().
>
> Note that Binder doesn't really support remapping or punching holes in
> its VMA, so we accept that pages in the VMA aren't reachable for removal
> by the shrinker when this occurs. But we must still ensure that it
> cannot be used to trigger a WARN_ON() or other bad behavior.
>
> Reported-by: FUJITA Tomonori <tomo@flapping.org>
> Closes: https://lore.kernel.org/r/20261201.110643.1613182710699989646.tom=
o@flapping.org
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/rust-for-linux/20261130230914.739923-1-tomo=
@flapping.org/ [1]
> Signed-off-by: Alice Ryhl <aliceryhl@google.com>
> ---
>  drivers/android/binder/page_range.rs | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/android/binder/page_range.rs b/drivers/android/binde=
r/page_range.rs
> index b0c797523bc2..422ceff7e887 100644
> --- a/drivers/android/binder/page_range.rs
> +++ b/drivers/android/binder/page_range.rs
> @@ -750,7 +750,9 @@ fn drop(self: Pin<&mut Self>) {
>
>      if let Some(vma) =3D check_vma(&vma_read, range_ptr) {
>          let user_page_addr =3D vma_addr + (page_index << PAGE_SHIFT);
> -        vma.zap_vma_range(user_page_addr, PAGE_SIZE);
> +        if user_page_addr < vma.end() {
> +            vma.zap_vma_range(user_page_addr, PAGE_SIZE);
> +        }
>      }
>
>      drop(vma_read);
>
> ---
> base-commit: 89f33682b2c34b12b3a7a549ba94a808f0c7c98d
> change-id: 20261201-binder-vma-lookup-ce9d22eb3dd6
>
> Best regards,
> --
> Alice Ryhl <aliceryhl@google.com>
>
