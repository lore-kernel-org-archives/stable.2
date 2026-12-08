Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796756861;
	b=4c5dvy+aaFHfghH/Ob+fwoP3WHaKp1QdBds1PZWQ03uvActxOy8bk0G2B7TYnukw6Z1K
	 iMuwYoNXzo48pQpqg1Uu1wmzZKHiQAhZOuyBSY0DOATcwPDYjYpvWy8GPexUxh5JAuhPr
	 dKip3rC/9UjKZnWESu4oBNU3qzHUcD4fJvaDxe1OVTaNM5cbN4kXMxL1uqgqaN8s6tBTK
	 dChr4XN2kZQxIxBhGNfd8w2KgJAW7JxN2/zvr5/P/EbSLtSPmuBdq0ZKJIrhSJ1Ek/TLB
	 nu8PSyYTTZM1ia2Sj6v0ggvNCLfegx7zNiXau3coCb4NP/gR+K2C4txm6z9+LCNI3IA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=nVzWNNn2E9CwskQUGu16QuoQipSVoo/OB+zJYhVWNDU=;
	b=p7XwUkn+jW9sjCsIOYjmYNkFoDj8KDkWHLNWO6RMde+4JzSrdfuCzOViC8EMbxvnGCs4
	 zzLBU7+wBL8ritjg30D/bs7waiAI/YH9+K0A8DzSRklrFoPML/oyaQT/0XIY3R+nCuD0I
	 D56yBHmXGK2HurgzuL/dMXpFSugbvA6FeJg2rN8f9EoPWSmn2njmTEml+gf8uksM/tL27
	 RQUNUA5uw6zjEa0ol3B9DYdRNFcepUQwkMum2mLJXU/gd9LyQ20VQNk7BaNoWMi/rXItX
	 spPZ704oTaLc39R24adt4UmJ2IIX9bJBwlt7/zlyBTHi6cPc8unlPjmJVc721kIssxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hHCDRSAH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 103A2606A686
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 19:07:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 103A2606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hHCDRSAH
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so1288785e9.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 11:07:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796756859; cv=none;
        d=google.com; s=arc-20260327;
        b=jipkYfUnLLNY4/+4IhyNJ7aZkIwPv7bY4kxbNJAS9dL84qS4FPeahTUyllydmIOMQr
         6IwfDLgTmWK+CUNI/nWj2zL8bC2yRklXsAarAtsC1QFvj0ewl23P9ztIofl6oDhNDfkO
         jZYcqt4XC+hHDD2HNvq93OirMXDQzoaqg8T+/VXHVr5wp0NgvFz0Udtn+xQMStjEKjGy
         c5ZLib1iwTgMPdPhzKO5r8yugXVQoi7Uh1+L0rf7cmjDHX3vJnlZ3yFKP+uzSqu4Crkn
         OAT9UZ3gAXMzkrSI83pOvLoSFzI4FYGgOBJOvA7FzBJYXzpMb9T1z972ThWvIuLPBYAb
         GFtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nVzWNNn2E9CwskQUGu16QuoQipSVoo/OB+zJYhVWNDU=;
        fh=kwnmPrjfpruq1ZLpz+kEP18nbYhoviSvGZzUytnEGE8=;
        b=Zybp1pBpecaI0OTQh9AfxNlOSExrMFdBlwuI/cfNC4qF5V3KplRnPEmjVXqoqzJn/a
         JRM5rh1zGZwLHTdSsnN2UMGy+j9xWrCHlbexkne3kjy7zLCYWJe86Fm3YRMFZuvKPcuU
         rKPVhjxkX34/xJwQu/mybdDZMnfCuv9+Ky+bxxVHSoZZXttcong6rNmuER7HRELb/2wY
         twJR7ZDXoQ1XgxcPp76hO8NYs+1pGH/ijohOcLVZBZXkrcAbs1no1LD9fzrNu8fj/qu7
         KVxSH/KEheVUiW7R7ofiGNA5mi5h4LLvuJspuPwsR4zt76X/M2FJTe8I7UrfaQp68oG2
         23nw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796756859; x=1797361659; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nVzWNNn2E9CwskQUGu16QuoQipSVoo/OB+zJYhVWNDU=;
        b=hHCDRSAHTqdu+ZjnYhxxXfLuFOq3TlSbK5C8zfyaPoh/6/QLUJLgJv2xFQXXiDRToU
         uR7bQ4RJPOCOzjx5gRA+Er7aW/VgTDg/j7gcZiaILEJn1hGVEkn3ZODdb+Mq4nvLeGsX
         xagB22aH6owi6RuCbIUDLPMxdwgdlCASrJRoo0w8+bfRwsVt71CSdNxLWYE6arqE2Unm
         b02ooG8XutGp0b4scJs83SiZG9TWN2NTP8fq0vftR0GH8go8scQMvzqTn8YFffjsapEh
         5sFW8YyqiuIz4t8Qmpddu5fhQ/Xp5zGenzP8aRqxru1JaDsEyvvRMHqycf6NMXy593Z7
         xhiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756859; x=1797361659;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nVzWNNn2E9CwskQUGu16QuoQipSVoo/OB+zJYhVWNDU=;
        b=j6nWcBZRi8J5eRhnT+x1rVWjEQorUwE5GS4uZ8nU7FoXfoQ9lT332vbC4SbkhMJTHo
         1sQuFwOHyuXrBIAUaW8DqB/Zh3pF1UnJhXLBBRwtQ0lWDRXCCuhjq11vb0EURUw+8qQ9
         ETsQkdOF+2iU4ayIbuzCpqZyZRONmKamFKV3qtmKM5jBW1BmoinF7M/uFO1sBv+wzjCM
         yumyMzsu3wCkDKYeNBE7m4GuG8fpUKYKEL5K2XUXLesI7JvnFeYkIsFAfTJNLVM7+rSt
         bJfYJGqEQUpxUAwXNziP+0cFvVswHph3xAhaklUwJrIHkv53tT7r0smPB9OsN+MBCVKy
         lYNQ==
X-Gm-Message-State: APuU4Z9MxQD8M5KyrCYrqsarpeM3BIpVL4nOOzBDQVt0hx64WyMLc0HK
	JrkdKC9Rdl3mEV1nQ3X+4VSz0SJZ+nPxEOuMtxif9F45mqwV9KvUSUxS5wk9BZv4RAzQ8pbj/Wl
	Hb7QnKLHDPhvnJ2bg7hwyi71bmRPBeTHooMO40+bGkakUyrPeHONY1jP/w9A=
X-Gm-Gg: AZFdTZc/j50TuUrnvvqtoUApAkJEAHhlxHxz/HnHhdx2fvuOETQSZFbMenyCTwD/jtl
	Zyrc4CEHDHEVsW5EFZm1Ko6WiTz/wED2gpi+GmwGuTczHwDCHmRWutokplSBI8dgbJEt/OWDJib
	HEsKojBueAeDyC3+Id+Og7TQ3LLrLod6zNL+InZyo5Dpym/Zu1pI/ovw1agcMIrwRZ16RW6Ps8z
	mPrJYUpP84M0V/l+RSd5jiVq5vJcjNJDUNDWnO7liZ1A2MRiyvrl8P/OotyWRbH919B0vK1ZarR
	VViLytf/Mao/8lVGzUQ5apxgnL1RIdTKw+EbX+9J3wyCVqeJAFczRc6fsID/Nc+8KSCf4OCtWLp
	K+pUrinzJyBIUelcwvQjwPFJ/Rr8EqoOWEiSjwiY4by5/eJ8le6TidMQF/jIs3CiGJesd9Kj+4G
	sbjKPr1IjMz4UPo46MrK2/k+M8Jy3p0NqgjfZ1jS2wrLUImBxjKzP49cbdgoUvcqww50/JZOrMx
	srLaOGseG+E2B68xEAkHZWClvvSz4dccNrzlhCT5H0LGqeeG8oINVfRfA==
X-Received: by 2002:a05:600c:c167:b0:4bb:5d38:259f with SMTP id
 5b1f17b1804b1-4bc0ed277bbmr5363665e9.12.1796756858916; Tue, 08 Dec 2026
 11:07:38 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <2026120846-skimpily-stapling-6169@gregkh> <20261208185755.4151162-1-dianders@chromium.org>
In-Reply-To: <20261208185755.4151162-1-dianders@chromium.org>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Tue, 8 Dec 2026 11:07:27 -0800
X-Gm-Features: Aa3M54q7KZKtpKv7oWGhu-iHSexRo7VHYcCL_43aPCuY-y-0Lu2RwS_Wa2A5HbQ
Message-ID: <CAKwvOd=sr_5ueHbwesaR4LnTmsZweZLcYu42EFXFKRFFL5SnQg@mail.gmail.com>
Subject: Re: [PATCH 6.18.y] kbuild: AutoFDO: Disable Profi (-fno-sample-profile-use-profi)
To: Douglas Anderson <dianders@chromium.org>
Cc: stable@vger.kernel.org, Rong Xu <xur@google.com>, 
	Snehasish Kumar <snehasishk@google.com>, Han Wang <nesthanwang@google.com>, 
	Yabin Cui <yabinc@google.com>, Nathan Chancellor <nathan@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 10:58=E2=80=AFAM Douglas Anderson <dianders@chromium=
.org> wrote:
>
> Starting in Clang 21 (LLVM commit 2fc4a4a9d3a8 ("[Driver][SamplePGO]
> Enable -fsample-profile-use-profi (#146795)") [1]), the Clang driver
> automatically passes -mllvm -sample-profile-use-profi whenever
> -fprofile-sample-use is specified, enabling LLVM's flow-based profile
> inference algorithm (Profi) by default.
>
> However, as Rong Xu noted [2], the kernel's AutoFDO implementation uses
> flow-sensitive discriminators (FS-AFDO), and Profi has known issues with
> FS-AFDO that degrade runtime performance compared to LLVM's original
> profile propagation algorithm. In addition, Profi's min-cost max-flow
> solver (applyFlowInference) can hit pathological compile times (30+
> minutes or hangs) on certain kernel control-flow graphs when profiles
> drift slightly or when combined with GCOV [3].
>
> Pass -fno-sample-profile-use-profi to disable Profi and restore the
> original profile propagation behavior that kernel AutoFDO was tested
> with. Guard the flag with clang-min-version 210000 since it was
> introduced in Clang 21 alongside the default change, whereas
> CONFIG_AUTOFDO_CLANG supports Clang 17+. Note that cc-option cannot be
> used to probe for the flag because cc-option invokes Clang with -Werror
> but without -fprofile-sample-use, causing Clang to fail the probe with
> -Werror,-Wunused-command-line-argument.
>
> Although SampleProfileUseProfi currently defaults to false in the LLVM
> backend and is only enabled by the Clang driver, explicitly pass
> -Cllvm-args=3D-sample-profile-use-profi=3Dfalse in RUSTFLAGS_AUTOFDO_CLAN=
G
> and --mllvm=3D-sample-profile-use-profi=3Dfalse in KBUILD_LDFLAGS as well=
 so
> that C, Rust, and ThinLTO flags remain consistent even if rustc or LLVM
> defaults change in the future. Unlike the Clang driver flag
> -fno-sample-profile-use-profi (added in Clang 21), the underlying LLVM
> -sample-profile-use-profi option was introduced in LLVM 14, which
> predates the LLVM 17+ requirement of CONFIG_AUTOFDO_CLANG, so no version
> checks are needed for the Rust or linker flags.
>
> Cc: stable@vger.kernel.org
> Fixes: 315ad8780a12 ("kbuild: Add AutoFDO support for Clang build")
> Suggested-by: Rong Xu <xur@google.com>
> Reviewed-by: Rong Xu <xur@google.com>
> Reviewed-by: Snehasish Kumar <snehasishk@google.com>
> Link: https://github.com/llvm/llvm-project/commit/2fc4a4a9d3a87a9e11c48ef=
25522aa17c2a71003 [1]
> Link: https://lore.kernel.org/r/CAF1bQ=3DS52KWHopqxksctbBirFEr5Mz1dKKMAoW=
h-dqLHii3Nig@mail.gmail.com [2]
> Link: https://github.com/ClangBuiltLinux/linux/issues/2188 [3]
> Signed-off-by: Douglas Anderson <dianders@chromium.org>
> Reviewed-by: Nick Desaulniers <ndesaulniers@google.com>
> Reported-by: Han Wang <nesthanwang@google.com>
> Reported-by: Yabin Cui <yabinc@google.com>
> Link: https://patch.msgid.link/20261106113800.v2.1.I0b27923381ef34cc99cdf=
8b65fea2e1bafce6370@changeid
> Signed-off-by: Nathan Chancellor <nathan@kernel.org>
> (cherry picked from commit 3df238d7a9f5ac7d78115958fd7a36139f61ca34)
> [dianders: Drop the RUSTFLAGS_AUTOFDO_CLANG change; not in 6.18]
> Signed-off-by: Douglas Anderson <dianders@chromium.org>

Thanks for sending backports Doug.
Reviewed-by: Nick Desaulniers <ndesaulniers@google.com>

> ---
>  scripts/Makefile.autofdo | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/scripts/Makefile.autofdo b/scripts/Makefile.autofdo
> index 0b14a05726ad..19864df44443 100644
> --- a/scripts/Makefile.autofdo
> +++ b/scripts/Makefile.autofdo
> @@ -11,11 +11,13 @@ endif
>  ifdef CLANG_AUTOFDO_PROFILE
>    CFLAGS_AUTOFDO_CLANG +=3D -fprofile-sample-use=3D$(CLANG_AUTOFDO_PROFI=
LE) -ffunction-sections
>    CFLAGS_AUTOFDO_CLANG +=3D -fsplit-machine-functions
> +  CFLAGS_AUTOFDO_CLANG +=3D $(if $(call clang-min-version,210000),-fno-s=
ample-profile-use-profi)
>  endif
>
>  ifdef CONFIG_LTO_CLANG_THIN
>    ifdef CLANG_AUTOFDO_PROFILE
>      KBUILD_LDFLAGS +=3D --lto-sample-profile=3D$(CLANG_AUTOFDO_PROFILE)
> +    KBUILD_LDFLAGS +=3D --mllvm=3D-sample-profile-use-profi=3Dfalse
>    endif
>    KBUILD_LDFLAGS +=3D --mllvm=3D-enable-fs-discriminator=3Dtrue --mllvm=
=3D-improved-fs-discriminator=3Dtrue -plugin-opt=3Dthinlto
>    KBUILD_LDFLAGS +=3D $(call ld-option,-plugin-opt=3D-function-splitting=
=3Dall,-plugin-opt=3D-split-machine-functions)
> --
> 2.56.1.987.g2ec0ab4260-goog
>


--=20
Thanks,
~Nick Desaulniers
