Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796756838;
	b=HtgdxEv/C6QUB98iEnBgxDsCysy5SuZji0OvOs+OIqynPWuNFxAMtO+tfNArgVZ98MsH
	 c2onYGC82XHvHZJbk0twmTo11WL2HOESZjHvTJakoJzFmjEvGveb9dizAmmxfhQ9NK0T6
	 mXFMCKRbFGmPN3rj7QOXmDzYZT206xNRTLaH3LXsCDwZcrAdGRMsR1WQK6aVtOM/t6bZV
	 65yBVY5Qk3kaCCiIq1KITYYABoGNaO6iLVBcirk8odhccnxFQT2NKyAo8MgL/4Kwq0h/Z
	 PV8vxo3cp8d2zvCSXIglEyl5rTOUJEbsdlg91o9jSnvx7CTxbFfZJMXPdpsb4IJNYrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=iUflILcj8lRgygMZqN9YLRdsZqcmGax2S2Qj7DtjDJI=;
	b=AIksJ6XvgamFOiSC9RWBlfFpyyaQI/l/wIhAWb9G9uDnR21xHdOBpkJQShWdFTJmL23J
	 tfe80pDIG/oeekrjTn5R5tXMHvGci2DXB2vs1RhzkEz0JiS+XhWQNCl7iuXSezzlcULS4
	 mgOkSDMzLpS/XT/XVquZVyI2aPS6JoXGJrz7jNL91izNf24Q1y/ElcKUjYMmjNQr/474x
	 dP6BW0dbe9UdlxDQSsEfzRpvzhjTEZ+0abDmKtRFmwFP5GNggCo5s08qruup/9dP3tHe2
	 aCxqBSFjt6+1DOgLr13r9yVNIhKenG2/dm1oaz+WvAP0mEiTq9HCo1mdABRS0t3YC0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DmJmr+0j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41411606B4E7
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 19:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41411606B4E7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DmJmr+0j
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48dee593f18so152544f8f.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 11:07:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796756837; cv=none;
        d=google.com; s=arc-20260327;
        b=GlTKYRDuukuNO2mPHsKNWg+hnWjSU/B94OEIy3SgqNKW1rkFK3l70riX6ysCNeJZZX
         kIlM32Zzi1JyeevWx3uSZ5l3HIyqQoc6rVhaf65sJBV+/OokiMT1OMS+ydTGnG1TNm07
         B7l7YlfwPNagJHh6F68OiZLX8RkfG6jasvR5CwEShvunhEK8qO7wL2Icg2BVCxjMW7qJ
         xQ1Uvk5pRRp8JPsPVt26+FjXGjBfAUaQPr1n2IXYnGx40wntVoJzYyN2YmgY+wMsOB+m
         nYmCYTJtTkpG3arziIG15KUteIPJcR1v04dwAJRqGjKwYLaBLgQ2VpPpHJMjEU3AqTdI
         YKEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iUflILcj8lRgygMZqN9YLRdsZqcmGax2S2Qj7DtjDJI=;
        fh=kwnmPrjfpruq1ZLpz+kEP18nbYhoviSvGZzUytnEGE8=;
        b=QJuCJoRqZWruRxaszdbVcbwfmXRjwPvvacRSJDi3DISiX4gc/KnQZLr6BrlTu2wZt5
         9NAKMDH1XeNPKvZY1CDDKZG3nOM2Cpcb+/A1LfgRX5LRyiDp5p0Yo7dkLOlL6XzhaxaR
         sZpAGxiOwScDEcRFNKncLjeO5UJN0QEZLFrrXgm5UZ/vEZqyM6YWeLVD82n8aBG9CvCW
         qwMf7LswX9UhvL5ZZNyLnsCR50jG1e5S0LfbntqhGCAHqIxoNUxdCZnaktcYO99+w7tr
         93fufUNzyRglcPV+X4u3TTkmbEshQH8wEOHgVq8c0oOkINbzmovSnJeDsANCeItdTwfq
         RWOg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796756837; x=1797361637; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iUflILcj8lRgygMZqN9YLRdsZqcmGax2S2Qj7DtjDJI=;
        b=DmJmr+0j4eqk8CNVo9VZ+jzGKtjfR+KZfiEPeHvAa72enFCwOX5HU3Oz0N8bLxHO3a
         YJQbzfiHww14cYBZCxFGXL4aVW670cc0ewZDqAFtGm3RpDHBEF7kI2n51tkViJl3ppez
         zyve46cryeIM2RixxUWga+hTNLQWKqllRJ3dMV03NzUjR37TQft/YKqU7xlyxVaI+WVf
         mvbHETBmggkrozl1Zy7tTfHvzz6SkZsmsbE7y9L74KiiThEXdkm8xx5KDCm2m8cT9u4B
         15vLnY/mACqL2kWeRroHzxMWjZT3+jZo6gbe31xyMFaFwYgtmJ2qiWv3eJlUA78ZpFvv
         Z5dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756837; x=1797361637;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iUflILcj8lRgygMZqN9YLRdsZqcmGax2S2Qj7DtjDJI=;
        b=AmNNXjQxKq8nEJMlzssVLwpfQVJs/aM4PxFMv7X9br66LqXxEy0BaPVPfWzhUxZWBn
         MnL+gdXUgTSEBOrV8G9t2igFVzlkjMTKPWcOB636oD7VDpGHB1nK+s2RhCqsRxjcesB3
         pd+A+U+KtHv+1gna5+d/wahTKMDl04jOl+Yfx6GRg2wIWd3OiAr2VhbDjcrSq+TLIwQg
         FziwWBmwDoWWPx66FXvXNEIyysUwueevSeMxM/Krg3Zw+AtX3mZ1xOHaNkNhhktEofVu
         Dg7uxGMP4WENTNwoGUMeXGf9Y+kE0Rg36rpzOVoeUv3aJ46sYBPOgPb8vnY64m8pzj4C
         MSxQ==
X-Gm-Message-State: AB4q+uGEuo5YkStKzA+Q2llGMIu24esVpBXcDLTWA3Lm8QO47Mw+/th2
	EkDVBmQ/lKvaYQu2yu/w3GbwAWNB60oxPLRPHPh6Rj1cpHspT/vZOtA/kBgRsjxypIFUzzH2OFh
	OTU5hLcOMypSWjB4Ve5qfq4j2NCF79vj0gRg00A6cDwP2+OMDRVPGFBDM
X-Gm-Gg: AZFdTZcNRwz4U8UZggWcTSxPHtrS0vXk7J8LEIaE0BsQLHENNn9XYBXBvLetH1bvBrL
	qcISqu6jMJDay7vNo9vkz6t1TlxJhG8a5XURJujlXt0JAAqTiIJ8ms2mYo+1jVH20YG4JPPtaXn
	Kbkrt42SFbxFmOURs7X8AsUeDXjBlm5iyqCu5Ez93jTba1HUbIMBI+ia3lfMwpOG32Assfn3Bfl
	810XO4Yd2i3cnvRj3N2GYOBmtBL72Y92Y2B4LUL44or/yr7kSIxC01H9+I6C4Bh1g58vMb8pJDq
	X1QGAGOoHMuDfu7R/WSBCsBAg8Z0Sznm1SwfEVvU4uUsF/VTVlrWQAzUoIT+coWFRIvUzHBwd5b
	wq6eegjzovNykMZ7Bzf+Ng2Ugv1IaGml5KLL7rWIwP190djXUnYb5hx/PkV5rc26N/o121bFxaA
	SxFNKMsaSyuvJX4WHfBz50XjFsaBjrMLJwnBjelb9K8IXTST7ganuP0mqRWpm544B2b+JkputKp
	IlcTxk81eVQhQ+UQW3rloLgD89LRDnYexRkMkiZ7gvPvgtd/iou9S7jEQ==
X-Received: by 2002:a05:6000:298d:10b0:4d0:6857:b96a with SMTP id
 ffacd0b85a97d-4e047fecc57mr461042f8f.16.1796756836175; Tue, 08 Dec 2026
 11:07:16 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <2026120845-doable-leotard-1e4c@gregkh> <20261208184707.4096647-1-dianders@chromium.org>
In-Reply-To: <20261208184707.4096647-1-dianders@chromium.org>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Tue, 8 Dec 2026 11:07:04 -0800
X-Gm-Features: Aa3M54rqU7wXEzIIbYaDVx5d-EUXxrtcnT9sRgeSo58VdWuIemrkIOpLaIZ_4a0
Message-ID: <CAKwvOdmS+Abt6SUhx=NDh4J98siMKn0oJbRu443C7k+s=TtM8A@mail.gmail.com>
Subject: Re: [PATCH 7.3.y] kbuild: AutoFDO: Disable Profi (-fno-sample-profile-use-profi)
To: Douglas Anderson <dianders@chromium.org>
Cc: stable@vger.kernel.org, Rong Xu <xur@google.com>, 
	Snehasish Kumar <snehasishk@google.com>, Han Wang <nesthanwang@google.com>, 
	Yabin Cui <yabinc@google.com>, Nathan Chancellor <nathan@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 10:47=E2=80=AFAM Douglas Anderson <dianders@chromium=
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
> Signed-off-by: Douglas Anderson <dianders@chromium.org>

Thanks for sending backports Doug.
Reviewed-by: Nick Desaulniers <ndesaulniers@google.com>

> ---
>  scripts/Makefile.autofdo | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/scripts/Makefile.autofdo b/scripts/Makefile.autofdo
> index 32c18df237f1..f5312711883f 100644
> --- a/scripts/Makefile.autofdo
> +++ b/scripts/Makefile.autofdo
> @@ -13,13 +13,16 @@ endif
>  ifdef CLANG_AUTOFDO_PROFILE
>    CFLAGS_AUTOFDO_CLANG +=3D -fprofile-sample-use=3D$(CLANG_AUTOFDO_PROFI=
LE) -ffunction-sections
>    CFLAGS_AUTOFDO_CLANG +=3D -fsplit-machine-functions
> +  CFLAGS_AUTOFDO_CLANG +=3D $(if $(call clang-min-version,210000),-fno-s=
ample-profile-use-profi)
>    RUSTFLAGS_AUTOFDO_CLANG +=3D $(if $(call rustc-min-version,110000),-Cp=
rofile-sample-use,-Zprofile-sample-use)=3D$(CLANG_AUTOFDO_PROFILE) -Zfuncti=
on-sections=3Dy
>    RUSTFLAGS_AUTOFDO_CLANG +=3D -Cllvm-args=3D-split-machine-functions
> +  RUSTFLAGS_AUTOFDO_CLANG +=3D -Cllvm-args=3D-sample-profile-use-profi=
=3Dfalse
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
