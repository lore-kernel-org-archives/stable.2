Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378846;
	b=INTB65VoFfRw/D6dQnq98x39SH/1AWp1ZYBlHeMhRXbTmcxL//38XUmhGhz6FFT4zUfj
	 fKqNhG1DVyWHNgij/kufYBLs1vfontWJH/Yvghg+dBC3A+iuFk1AQOzEatpsdq7gOA+oi
	 9HVJud/0ova9K3JpR65UXl0iv/sb3QvC0Oa9DQ4rI6KreKZZv1p7B2UtOSD8UF3yCqtOL
	 k06V+Q9RKZbahDQyB2MeySCtMJFGtRyRDaLCGH7ynrxb9GosLlBxGJompRhyXd5tt8cLn
	 vxrTJgOIpu0lVkfUWUG7KqH5muhHNef2BmNuFPc6752lISZN1dunagFQcz+n1Q5FDDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378846;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:References:
	 Mime-Version:Content-Type:Content-Transfer-Encoding;
	bh=EbdpDHN8+HCqhfV7XY8lo2BO1/ZFQ0EEnghawbJEhUA=;
	b=M2sx9qDKvDfQwJ8299IAHiT7LdqudZ4xqz8vJprFjkw0MLdkAQoIppZCq2RHrq0wHFoQ
	 uLlblHDyYhm3Je2fBm60y8ZEYdARJ0Nn2ZUdU7bSkS0oPUfapOy/ncKJ7594ydZWC751Q
	 fkAIL/dLLxBiGUyUJMfF/jEnHz2RoL95gWZjgMEPoHfukxS5S20xs9Z2qJ98v/6eYa134
	 RedsAACok4cbcLpvh/EWm6T6+SS2QNymIWYAILpMty9tcFLdFeSXsfV+xtyCXZBMZ6Yag
	 Z0yQ2acgpqrwhFVZR8/gmzABVCCWxIv8gaCkccyqzAoTROKZWgLNJYIWnb1rvdtgSfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=Pm59FVXI;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=KEtuUGNU;
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB9FB606A336
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 10:07:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB9FB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=Pm59FVXI;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=KEtuUGNU
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 11011EC01B3
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 05:07:24 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Fri, 04 Dec 2026 05:07:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796378843;
	 x=1796465243; bh=EbdpDHN8+HCqhfV7XY8lo2BO1/ZFQ0EEnghawbJEhUA=; b=
	Pm59FVXIGvf+70IGhOmIYQgZAoXbGZ/6SX0bt111JiJbZe1EQV1jYSjyLTKh9hsY
	a5O+hpxd/rW3lnRu0JAXLhaxr5KlDVj7XS4nSnsEJJ399aV3SJ6mumIRXTW7SLX3
	foLq2GFSuyf1LwV0F8UZ38BtUS3RlL93uJJGnVwp87spuPppEUMitnkONQ9NePiM
	D95GHeYHaR5MVS/cxlMMZPZr3/boFZlD9SoPitwCIscDcJcif73KG84/2DRXGkJY
	EI24h4MkdxbRuaTAH7M70qEfeB/ZuZWCNSzHB811jYYn8VJtrOKnSqxFa2q3ouAv
	a/e3ufVqjLruNZGkctuB9A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796378843; x=
	1796465243; bh=EbdpDHN8+HCqhfV7XY8lo2BO1/ZFQ0EEnghawbJEhUA=; b=K
	EtuUGNU9G7H5DKFG8ZY1KLa5bgTMNrMpqzO7iQh1GCvfU4770cjP3ri7sgS7OCPK
	GwAIj58o+Lt0E50+cBbyy/z+sp3aZSWt57V+54la/85cWYhqh2aNrVvoMBsBcng5
	yWpfHEKgE5juMHIEqPUs9nhZK29gwPCuReMaEflNMnYQmazdrh8b7NrYWPrmJ8O9
	lUxXfeujiydeKnTJPVoF1TTDmlvEkoh7aYAzsQvlAuzvejcmHRUAjf6uN+6D4rKA
	zKQWc9bOyeTBmm2BBl26mgcQm4/Swuy+9NAuEwA7vRJHIm4vNHaU0lnWjnQEdpwX
	TTqgOycdeEFWiJVZszdnw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796378843; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:o+eyjlNqFL8H625EtkcbSbdSQovLA2h/T8mbDwHdTD6e1kI
	iq1bFfP8QbDw5Cr+nNFphkrWjz8RVUFcmyja9aLxtL4gu/A3H/0XokX+R+dP2xDt
	GnrYpxN5cob6tPOs3sWNefEm0Wwj3YGtOYDrnobWf3KYBbB1w77MOdibty9xb3rc
	/Azferdz3pOZ7Qdbpc4asrEamZoctq9nDrHSXpZ01zSm7pTBH3JXP8pOQai8FSh1
	LPtS8GzbRm+N5nkqRnKg5Znz+oSdlEXdxIFRDPu7LuzpFSx1NN8+u9NMhCExpnBC
	Ap9GxgrPPcPkcOr16g3bSwfvWkIQAmo4qFXOZ7w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:kr8IpMfcsns/vELeg/eb3tLIxPS48YDXQhhQQKcHpVU=:drGiB6oOhrQXgoGHn/Qk5AOnV04+5HOiZyO7SB5UXaU=;
X-ME-Sender: <xms:25ASa5HJV5BictjSyQvLeX47RXXB7-kan_fptf7pbsg29Ev_OG5ZCg>
    <xme:25ASa17otjopl3HWPoOwxCMLPJFKnBllr60BpDfI4CP2XL5zrE0GkwVpLK56hZXtU
    nPAFp1Ym-Ktx2YJSzBLTPOWjjkhOqM9SvZgJN5yJQ79Q-mphfr62NFD>
X-ME-Received: <xmr:25ASa6xu-CnymoPPZbVAg_aLLlVHhYcCVqKxgpbzJqBDKhRfrRV2-s3fMi34BzKfsXKS8UZUCmjvHNtQekHq1cVp>
X-ME-Proxy-Cause: dmFkZTFJ/nF8bLoTTakUqKI36KKyeaLMS8RGQB2prItl4qfbSmaSt8d8M4ysFOG6xBVH/M
    YEk6tjCJSVHmQ/Z35bVRxLgKGyr+Y9qcA0iF7Jlk1AeT0RKt2TxiGQU7QAmeNTu5WNzNc0
    IK6qAxX4R4TwyAsExvx8HK7a/ktwfkDwFrEkaDAtW/f6WHyCjIzQLDKp4ONLuifUryHrZz
    gGkL79sYp8vxt+Ad0LankFHm17Od66RFLMLURj0x1Dn14Vvvg75frXAj1Tj7kJsuy39NwG
    ZLvpo6SXfMuP5+/zw453pD0hh/zHb3TxPFgwxACoRjvwTS1IyGAvZnKWg1iK8AADGE+UrZ
    3n4O/SbYp2cZC5o8MIn0MOS2jXGxjaGt4oxsN3MkdIvjKFsiN1oI09Lje9LEXMy0rQebjS
    MB+VadUndFBsOCizTlNnIg1HvJDcWmimRkbgkjAqWtRDLte1b7sY0e8PtAQyH4gK9KO9PP
    ngHsahYa0YYlFkGBJUg84GDxsE3FVozzwUm/9oNCbP/m9mZ4mZhB4TXlJY4fObwEJdr/Jx
    AhTr4p6ChbqGK0tHo7P+34fji20t5FnSO6PPHLE5onarA7ZDAkR25H7JpbYPqM5+xQ6i/v
    tYz4YyJcS/HSo+vFi/H99J3hWTtGHl+n0TQ0lcVV3FTq8baGKiMcPUpcDS3Q
X-ME-Proxy: <xmx:25ASa70GefSFhrnj4dmnpM-_wRq_L2VMdzMkak1RnLLwLLS0R_KtmA>
    <xmx:25ASa140IwRgu8IrxQW-MVP0PKy59ULNT1hJkptC3jBUnQKZme7HxQ>
    <xmx:25ASaxb-Nw5p0OH9vnZIo-P0uUWwtk3y9051LQD3O54WEWy8jG36Fw>
    <xmx:25ASazQPYyLsCOv5aE7VI7p5-2hYnykdmpU-MVmvlTyd0iOv6AzigA>
    <xmx:25ASa0ZjPtU9ET39ZnH3njXzKAfYI9Rpf3lIEa5QM8TdHYG65742bEeU>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 05:07:20 -0500 (EST)
Date: Fri, 04 Dec 2026 19:07:16 +0900 (JST)
Message-Id: <20261204.190716.1830004374014931047.tomo@flapping.org>
To: yusq77@gmail.com
Cc: a.hindborg@kernel.org, lyude@redhat.com, ojeda@kernel.org,
 aliceryhl@google.com, fujita.tomonori@gmail.com, boqun@kernel.org,
 dakr@kernel.org, rust-for-linux@vger.kernel.org, tglx@kernel.org,
 jstultz@google.com, sboyd@kernel.org, frederic@kernel.org,
 anna-maria@linutronix.de, georgeandrout13@gmail.com, stable@vger.kernel.org
Subject: Re: [PATCH v4 1/2] rust: time: keep Instant invariant when
 adding/subtracting Delta
From: FUJITA Tomonori <tomo@flapping.org>
In-Reply-To: <20261204092843.253726-1-yusq77@gmail.com>
References: <20261204083408.229840-1-yusq77@gmail.com>
	<20261204092843.253726-1-yusq77@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

On Fri,  4 Dec 2026 17:28:43 +0800
Franklin-Qi <yusq77@gmail.com> wrote:

> @@ -256,6 +256,51 @@ pub fn elapsed(&self) -> Delta {
>      pub(crate) fn as_nanos(&self) -> i64 {
>          self.inner
>      }
> +
> +    /// Create an [`Instant`] from the result of an arithmetic operation.
> +    ///
> +    /// With overflow checks disabled, `sat` is the saturating result and `wrap` is the wrapping
> +    /// result of the same operation. A mismatch means the `i64` range was exceeded; a negative
> +    /// `sat` means the result fell below 0. Both cases print a warning once and clamp into
> +    /// `0..=KTIME_MAX` (`KTIME_MAX` equals `i64::MAX`).
> +    ///
> +    /// # Panics
> +    ///
> +    /// Panics if `CONFIG_RUST_OVERFLOW_CHECKS` is enabled and `sat` is negative.
> +    #[inline]
> +    fn from_arithmetic(sat: bindings::ktime_t, wrap: bindings::ktime_t) -> Self {
> +        #[cfg(CONFIG_RUST_OVERFLOW_CHECKS)]
> +        {
> +            let _ = wrap;
> +            // INVARIANT: With overflow checks enabled, we verify here that the value is >= 0.
> +            // An overflow above `KTIME_MAX` already panicked in the caller.
> +            assert!(sat >= 0);
> +
> +            Self {
> +                inner: sat,
> +                _c: PhantomData,
> +            }
> +        }
> +
> +        #[cfg(not(CONFIG_RUST_OVERFLOW_CHECKS))]
> +        {
> +            // INVARIANT: Without overflow checks, clamp into `0..=KTIME_MAX` and warn once when
> +            // the raw operation would have left that range.
> +            let inner = if sat != wrap || sat < 0 {
> +                crate::pr_warn_once!(
> +                    "Instant arithmetic produced an out-of-range value, clamping\n"
> +                );
> +                if sat < 0 { 0 } else { sat }
> +            } else {
> +                sat
> +            };
> +
> +            Self {
> +                inner,
> +                _c: PhantomData,
> +            }
> +        }
> +    }
>  }

I think sashiko's comment on v3 [1] still applies. checked_add() and
checked_sub() would make this simpler. Something like:

    #[inline]
    fn from_checked(res: Option<bindings::ktime_t>) -> Self {
        // The `Instant` operand is in `0..=KTIME_MAX`, so `None` means
        // that the result went above `KTIME_MAX`.
        let inner = match res {
            Some(res) if res >= 0 => res,
            _ if cfg!(CONFIG_RUST_OVERFLOW_CHECKS) => {
                panic!("Instant arithmetic produced an out-of-range value")
            }
            _ => {
                crate::pr_warn_once!("Instant arithmetic produced an out-of-range value, clamping\n");
                if res.is_none() {
                    bindings::ktime_t::MAX
                } else {
                    0
                }
            }
        };

        // INVARIANT: `inner` is in the range from 0 to `KTIME_MAX`.
        Self {
            inner,
            _c: PhantomData,
        }
    }

    fn add(self, rhs: Delta) -> Self::Output {
        Self::from_checked(self.inner.checked_add(rhs.value))
    }

    fn sub(self, rhs: Delta) -> Self::Output {
        Self::from_checked(self.inner.checked_sub(rhs.value))
    }

With overflow checks, both cases still panic.

[1] https://sashiko.dev/#/patchset/20261203092101.63850-1-yusq77%40gmail.com
