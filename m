Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447526;
	b=XxER/eAGy4WVCpMVE/ZPmMXnHRx6dglobI8tYQKihUgK+oktXd59Gopr0oni0wMLNL0q
	 5zeEem78EZaPElWvR+/MUBrjXABDG02N0Elezks6VhoTEFdSHJ0AIMyQXEq1akKNZl8Ya
	 ZvzCGSXKYM4VzyJ7hu2ZAVg5RIMVyCDrM9aECg+uP5OCbIjH0+rdk0SfyOwuQ1IennpTV
	 mkEN6Zz79GVj3S7gaEh0s5CROzoY5cyoURXuMvTz2CeLKZezIAcPiqVWtjWy/jRI6UCgL
	 F0UTDaJ7kLW3qPFlaFxCQ4liYfyyp2c5jULlCvOb4QVZE2bSVGfJ95AaBssaajQcX4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=GkrfzR/t+ZaurKpbLzoXKPm0qlw88Gdly63NpPyRNwk=;
	b=dt3jb75Q0GWotJwPajUu/jlCwWTXfF9OrIjfBz8Wm8hiOFqK8Pjfdl/u4e/9qQpQiLNE
	 diTkBwyeXagUrjd8taAijEWhvjot2nXbE/BYLXQNyJXgLKTwgaa3M+/bKOlKGvqQCD/Mk
	 NXNA78XytjGkmfsfrpvwYZEMgrt+t2ytuUcPSRa3HIaEIrRaydtBvYrCwIKP05F7I1ofX
	 gc+fs6eP63C52F2xgS7MD9u2gAcjNJDccsGNj8wFypeMNvz+wGpO7y1czaLtwVASKq+Us
	 Tu6DIQsI5JVQyeNac4mrnmhUWJa98NLWxLClsiJnsXg9HsXvqgnAC0K/Gt3gcuG3UAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VYApdYSk;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94925606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 18:58:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94925606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VYApdYSk
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f048bc09d7so16785ad.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:58:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797447526; x=1798052326; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GkrfzR/t+ZaurKpbLzoXKPm0qlw88Gdly63NpPyRNwk=;
        b=VYApdYSkne7hKrKj+ysqictwYHGMaNV8sJr44rdeU7UHNARiexpIDB2xzkfaZHJ2lB
         uK8bz/wbrFuGI/CZMJKhXfs0oac1gUPKpjAYddUsGuN0Wxvxy3Fp6VW63baIvdIQIDMw
         Q3Ts05E4+I8RqyJ3bFobWBVEqHKRdaInVPhJ7foAVFppulbAa4YIiYOzCTZxhwbimsXd
         xKRUn9ZzdI6N2vUrUlIJpb1HSEjBTdjBwu5cn/9hTpWyG9s2DZ8qAFn/ISzICwDrfSg8
         jvTOYrjKFdQ9uN5FkmxGWbnN+26UUP3AoongNxHaKa+KBcH30UCmRnYoMV1AL/R/vLrI
         x+EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447526; x=1798052326;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GkrfzR/t+ZaurKpbLzoXKPm0qlw88Gdly63NpPyRNwk=;
        b=wsdlIt4+F9HssS1QeiemRUn+U7bHXqPeDK2GCJQz2vYbOBce7vss79BVWYlUN1ewwl
         qiSOOKiap1B1+8BHnl3fVKhpWVqXGy8a47S9SQm7T5uRcnQaIj2Q2v9/18B+RGX81cfM
         lFQq9MtXkk8U/qpNyIBG7dgfF4UIoLX4D5FQTskV2Bbsbo6dVfg0cXcUz/KE6ryP/R+t
         JSTpC3Qg0fs+PP7oD5Hj/1XtNG2AfJ8QGHUF/frIfezDue/1lwiovBKMTzPG1oSYoCJs
         icKvS04ofUsvthZRpAF4xEuKYXPXFjVxQ7MsH7Xhi/kytf78yLa8WV8A7q6i/viED68O
         scUQ==
X-Forwarded-Encrypted: i=1; AL+hErEROVfSDOiNnR04CMMGjNATb7bBIu/3nh6eg1Ccf4ALCk72FbdZWWydGTkIltx9hDjaOLLaFjw=@vger.kernel.org
X-Gm-Message-State: AB4q+uExNMpvEHY9per0JN/XVDKWgQscuMPPkvJtavNXDFaSBCPXJcfv
	PCYYYCZjgO8kPKhUa9WWa0zSMiIXaT6+sHGsO+NRRUPtm2NZjhdvAQ5Qt+c+5bQSeA==
X-Gm-Gg: AZFdTZfeHcdeRhZoADJZ3Q0Eo0QqdZotgM9h4jshHK6FUNm/f/cGgqhwFa08pXuPxDA
	xsNM1sfRAS0ttRixecZx/fHqFR8iNRYzVYjat31D/YzS18JGUxWVvc4Dp0lelYSMXcfcoM1IW+T
	GnbAv41p9JBLIsY8jSZuUEC0LbNZnri3GmKduaycP54HcqTOvHI8C2JP7fL1XwRG9vRJOBFv+nt
	6MmX50gsqILQDPpROEZo7/4JULyXffSICBcTEqaxkHv8JzteDKceXy7WiJBj+9m61p/urnW+m1r
	ZJPa2aKp+5stkTun7nt23a4Vr0nhK876Hl9TzXCEBTPSie6BEgnXG58iX6EDVWaODy4r7hb8n1E
	ii4UngSo248Vh3W/yZ/ehyex6f3Kd6JSeVldFIMnbVBdSIFFNVTc0mwxlxxjqvm42hshqWsDugB
	Ni3joAB+I1kvnVcGc2BJy5UYwnVsEAS0ifLTJdanu87MwOUdCepAz60V6webu2PXV0HQ0yhgDe+
	bDncP7Y/XT0NJ7Y/vfFcJQIQap9RtrDiSIzIXvI8gQY5hdhkVNW7nAaDZsSQKL1Bzax0cMDlM4N
	TFjwQwME8eQ12+YwyaPSe24z88//m6dYZ1c6R4ao0lJXtdyPVY8EkEfEFJxaMAZPK3ZGKdvNyTc
	5ng7aa6XbL/Dst7pO+B0C1holjSTBhf5mc+R+mzbfhgP5D2kwJtLWTGQxJ8zzRMlcVVpy21S6Tm
	Nn7GkW+930OXubHCpq4cBfMLLF4z5ymU2rD+xDWSzG75qkb9QG8sVqcyk9OUeP6e9V6iRE2Qk3v
	7MlTVStVELFSiFfV5NvKJiL+JGcCId/KR3sCRxt
X-Received: by 2002:a17:903:1c6:b0:2e6:1013:ad57 with SMTP id d9443c01a7336-2f53decb183mr432145ad.12.1797447525321;
        Wed, 16 Dec 2026 10:58:45 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28d98sm53542165ad.19.2026.12.16.10.58.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:58:44 -0800 (PST)
Date: Wed, 16 Dec 2026 18:58:40 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Miguel Ojeda <ojeda@kernel.org>
Cc: gregkh@linuxfoundation.org, aliceryhl@google.com,
	patches@lists.linux.dev, sashiko-bot@kernel.org, stable@kernel.org,
	stable@vger.kernel.org,
	Arve =?iso-8859-1?B?SGr4bm5lduVn?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>
Subject: Re: [PATCH 6.18 400/986] rust_binder: validate handle in
 get_node_info_from_ref()
Message-ID: <ayLfYC2JQ09sbMTJ@google.com>
References: <20261216145338.759917526@linuxfoundation.org>
 <20261216165149.20082-1-ojeda@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261216165149.20082-1-ojeda@kernel.org>

On Wed, Dec 16, 2026 at 05:51:49PM +0100, Miguel Ojeda wrote:
> On Wed, 16 Dec 2026 15:44:19 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:
> >
> > +            if node_ref.get_count().0 == 0 {
> > +                binder_debug!(UserError, "tried to use weak ref as strong ref");
> > +                return Err(EINVAL);
> > +            }
> 
> 
> This causes:
> 
>     error: cannot find macro `binder_debug` in this scope
>         --> drivers/android/binder/process.rs:1176:17
>          |
>     1176 |                 binder_debug!(UserError, "tried to use weak ref as strong ref");
>          |                 ^^^^^^^^^^^^
> 
> The macro was added in:
> 
>   2847d9ab088b ("rust_binder: Add dynamic debug logging mask")
> 
> which is not in 6.18.y, and which in turn needs:
> 
>     0e62e4f3e56c ("rust: add `impl_flags!` macro for defining common bitflag operations")
> 
> In 6.18.y the driver uses `pr_*!`, so I would just do e.g.
> 
>       -                binder_debug!(UserError, "tried to use weak ref as strong ref");
>       +                pr_warn!("tried to use weak ref as strong ref\n");
> 
> With that, it builds for me.
> 
> Cc: Arve Hjønnevåg <arve@android.com>
> Cc: Todd Kjos <tkjos@android.com>
> Cc: Christian Brauner <brauner@kernel.org>
> Cc: Carlos Llamas <cmllamas@google.com>
> Cc: Alice Ryhl <aliceryhl@google.com>

Thanks Miguel, the amend looks good to me. The binder_debug macro is
gated on a debug mask but UserError is on by default, so an
unconditional pr_warn() is appropriate.

Cheers,
--
Carlos Llamas
