Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797616204;
	b=its25Zg/WqkuLQNYvkJozEsTgq6Mk+H+VYUbxTl5GJ3tTF0IW2Oc1rJoJuszpt3yQ+bv
	 fS/UB8j6tDDO727unwDWf1iFV++KGUnrwZGsQaag76d+LDDDxkw6BXd/Neau7DoDt9fZ7
	 rZU5nW8mHUoPqrnJc/SLHsawKHYMcVn5Ax+K33AviHxpNekB80QxGNAv27i0TgzEdJOuQ
	 C9WrtMLJvQZq6y7cXt2ToEGoIaRjEnkEwQ4Tu+mIPwDMa/PsLY/2n3uJkmNtdYcsWU47S
	 vUWuydmy1Rmv8eZya8cFn2ctvc8F5Xi/H6v8NEHiJkmCmRD2zqfN+K721gRL9G+KH/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sR4JRAkoDdpjGPjipyZfS3gUFzgGbYgHaFy1MY2QsoM=;
	b=sGt1uMPAusrr3fjepbg/AlaGo4O9wwFilIJkIXxSsd4Zc4Dk9U921zz5xuOfv/1pBTaR
	 GoI96iOkxiCf2H+87orqASmv2aBxw0HO2FHasqsuovJMmzybGDYk2sgYIBrGrgfRG5IgT
	 w7piwJzZoSOMycr4wBLHavDfcKb9RxUt7ioElIvMim8PTUi5Dj05l14HxQnzxLurxTjVS
	 ks5SYT8Xec+HB16h7bsBx7DeLjiT0A5SagT9O4hbFyBzczQPU478a45ajCJ/ukx8+XW6o
	 cOMT+B7uZZC+Dwig24wU52w9E//kSNb3SIXH2N7An0X14dtCQw/0PsXWY0qtdI2ylUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BU38GBEf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA039606A32E
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 17:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA039606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BU38GBEf
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ed3146c1c5so677117f8f.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:50:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797616202; cv=none;
        d=google.com; s=arc-20260327;
        b=S9D5bClExtmSUyjf8aRTUJtXAO+E9+vij5pU1+Z7cckKepZI+Pc3xlkFn4bio7xb3T
         CLP9Ii943NdnGB11dyLClcVjenX4Gq2DKnqxXQY1FtMZQkWplhfU/G4tlTCWdI/KdyfX
         uG7AP3KBjEs/RSJ9npU7mQ80dMPI+49bhNb3Ovk/EH4Og0L5Cf71RzwoBbP6z72d78ue
         E9G4o2eFBAjPH3Sfmfbl2gaPNsLyjhfLYk3XMUb8+LZSgHuEEaLF2eYZ6Y+C+B4m8Hgf
         agCEuwCci9lTsJnaWf6zCE2O3QXB0djfLTGVnPAXyRb1gX/kxceegCxicKvAjMP1g89j
         /tFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sR4JRAkoDdpjGPjipyZfS3gUFzgGbYgHaFy1MY2QsoM=;
        fh=B/gu7iKlvmzljc2tsywmNqxuUaUY13vinJjErAPbPTk=;
        b=Yfpd1LBnAm/TaGzZ/o9mfz+5hFBOB0w4zDeadyvP5DRZtGVq3KZ/S1T7lqp4R4hMgW
         PntgAzlLM5E2/MztnM/5H0uSsSi6DQ9mqETsoO22xU5xts9HtYdzQ1XLEqqO4KL4zmTW
         wYzHARpbT1VR0rElrIjXvBcMolTv6o6CC0CeoJdmdmIeDIzMkTsnB6PJQqVWobcPU3Fx
         m5fMz40/XgGNPffGQ02Cx5sllbFB/AFIsBr7BdozQAkd135RODcA/kChewTZf3n6q6R2
         1J0xTlfixv6hQiHn0MRPTy740B2qluRyBe+IAFzaKUG4e0oizQUICklS+WUO5zYOL+oH
         QXPw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797616202; x=1798221002; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sR4JRAkoDdpjGPjipyZfS3gUFzgGbYgHaFy1MY2QsoM=;
        b=BU38GBEf45lzgxWTKwPEuM3byskDVeM8Ytp1R9qV7feszCiOVYMr9Hrr1WL53LVgXA
         Dj7QeZFFWQo/b7c3CM4TFMHVxyufeZO+C06254S2bd2JQCbjBovuA+nSfJxUYYIGXWkP
         gM7DpRXQEsFvONP2bK2exxN4ANXGkHI2OuQMDXhcRpmQWiK8FEmC4G1C1t9Ggh5T55B/
         BY9XarJp/REq3sytS/MAYDZqPAg1dehXJY9dRkJFexMnuL78N/LRDa4UZciwW2yj/53x
         3LpzIsTsMAFYg+IJRks/Akn+d2ITthz1rw184b5Nx38zlzjkS0heksYslS1oJhe41C2D
         CgNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616202; x=1798221002;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sR4JRAkoDdpjGPjipyZfS3gUFzgGbYgHaFy1MY2QsoM=;
        b=rgUz3TDxLwVqxphx0FsDLH5FhIBCflEQvPhCQPJDHG3vvbam3fiStS73eFfFn551GB
         PAcWVBnd8PK2Y8gwsO2ibVGH1JV5KTF4dZ9i4F0ZSU3kYV352SxBZ1Le90qe7a8oPlEr
         fyR5DiCVzlngsznOesXruuti5MVMJQW4bkOxvwUROvfvvh2g/fTbPMLX3h3/K14KjeRr
         fIlEDebGS3NUpKGVYlULvP8b0bzBaasS3YnUCGV3R0qYwk+feJDkGUl4dWqnk4hRYKvi
         2G50JVCXEx+435DYRGyyqYe0fc4EgQtZFdC9UlCNR/9baqp8j3DKvNRWdHjZaFBCOjMm
         OnxQ==
X-Forwarded-Encrypted: i=1; AL+hErF1OTiAkQPiEhJ+gGPkLAv62N9IJUlc+6ij9gVmdZGTLkDTqKP9f8Bj332bM2FNvYBsYSh8VwE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEusl/rB+WHbpKxD2Sr4lL4+6guNfdlspFVSB8K9B0o37Pznals
	By7FX8BIe+5vN3p/Nny+unLwWudsOty4fG0VNvyWsvADS2TfYlsPdpGRN7cgrM304pH9wo0GgNK
	9GOCgKiTVpWYYCujG5RTU51F8BgtE+ejvPUI5RhSJ
X-Gm-Gg: AZFdTZdwccYE6PPpI7iDJkDFbe2wDuWeKjYN2qGjXhCArwzhPxMKF/BgKEkGSF0aMaD
	GMgGBWGId04k246IUdU2I4vRJ9HOaC+xPbMfu81RPQbvjc8Bbs9LjxCAKeTDCL2GPjS8e395yPC
	Ta6Uw+PKBezr/CptiC318YwABiAzvyXIiLIwUR9P19aIOEFGKPb/szUFECS2c+67XSXDHIIXRaH
	lwA3DNVl1g+Zrz31+xrUaMuiITxfLUORzR0sBRuH1nY2+4frO1yEwAWW4P5izgEmVInIVd7W3/B
	0y3Ww2jeF+9J8SWMEyzctiZA2yaH1bSKDFwvGWMgoat2XOoeTXJJLJ6TAJnSZ4Zmau3O3wj8BcT
	UCdtOWfBr+YoCM/nQRyZzH3Aj9am2ZR4HzjB4h4aZjGQyri6XxhgqJkQCNH/PYy+fQOBArT71gm
	mwTfzk37pePsJGlbe+JvWHaQfeHSshAiAyRWuDYL+Xl+ZXZHQx+efW5hKu5FXiX3R4VWARlY+qR
	zUMthdL3KYV71ogx3j9kjSHQ2IzHlSvvOu5eFqUmxIecDBhq+UoAx+lNNE=
X-Received: by 2002:a05:6000:40ce:b0:4ec:d2a5:a3dd with SMTP id
 ffacd0b85a97d-4ecd2a5a4dbmr8362814f8f.39.1797616201471; Fri, 18 Dec 2026
 09:50:01 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-kbuild-unsequenced-volatile-v1-1-996659b09cf7@kernel.org>
In-Reply-To: <20261217-kbuild-unsequenced-volatile-v1-1-996659b09cf7@kernel.org>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Fri, 18 Dec 2026 09:49:50 -0800
X-Gm-Features: Aa3M54oJD9_G_dRZ0nfJGhuYN84XWsaz47bs30LLddWCRo245rdApnxedKQrCLc
Message-ID: <CAKwvOd=gTMhwtkRB-adDSKCBq5Uzg5n+MHeeE7Jyo1dymZSSSA@mail.gmail.com>
Subject: Re: [PATCH] kbuild: Move clang's -Wunsequenced-volatile to W=2
To: Nathan Chancellor <nathan@kernel.org>
Cc: Nicolas Schier <nsc@kernel.org>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, linux-kbuild@vger.kernel.org, llvm@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 3:36=E2=80=AFPM Nathan Chancellor <nathan@kernel.or=
g> wrote:
>
> Clang recently added -Wunsequenced-volatile [1][2], a sub-warning of
> -Wunsequenced, to warn when accessing a volatile object multiple times
> unsequenced, which is undefined behavior per C11 5.1.2.3.p2 and 6.5.p2.
>
> The side effects in an initializer list are indeterminately sequenced
> relative to each other (C11 6.7.9p23), not unsequenced, resulting in a
> bogus warning in kernel/sched/topology.c.
>
>   In file included from kernel/sched/build_utility.c:86:
>   kernel/sched/topology.c:2008:29: error: unsequenced accesses to volatil=
e qualified 'jiffies' [-Werror,-Wunsequenced-volatile]
>    1998 |                 .last_balance           =3D jiffies,
>         |                                           ~~~~~~~
>    1999 |                 .balance_interval       =3D sd_weight,
>    2000 |
>    2001 |                 /* 50% success rate */
>    2002 |                 .newidle_call           =3D 512,
>    2003 |                 .newidle_success        =3D 256,
>    2004 |                 .newidle_ratio          =3D 512,
>    2005 |                 .newidle_stamp          =3D now,
>    2006 |
>    2007 |                 .max_newidle_lb_cost    =3D 0,
>    2008 |                 .last_decay_max_lb_cost =3D jiffies,
>         |                                           ^
>
> There is a proposed fix on the LLVM side [3] but there is no guarantee

Ah, good to know! Subscribed. The distinction between "indeterminately
sequenced" vs "unsequenced" is something perhaps super nuanced I
haven't yet groked. In plain English those are synonyms in my book.
I'll let the WG14 folks clarify.

> it is accepted or applied in a timely manner. This warning appears in
> every clang build because build_utility.c always includes topology.c and
> is built unconditionally, breaking the build with CONFIG_WERROR=3Dy / W=
=3De
> (such as with x86_64_defconfig).
>
> Most of the other instances of -Wunsequenced-volatile found in tree
> involve jiffies, which is marked volatile merely to avoid coalescing
> loads, not because it has other side effects. Those instances were
> generally in old code, so while they may be pointing out undefined
> behavior on paper, they do not appear to be problems in practice.

Yeah, kernel seems to violate it's own rules around the usage of
volatile, but the development model makes tree wide changes difficult,
so nothing ever gets cleaned up properly. (Maybe I'm wrong about the
"ever" part...)

>
> Move -Wunsequenced-volatile to W=3D2. While it does not happen all that
> often, many developers and maintainers uses W=3D1, so they'd continue to
> see this bogus warning. If this warning is fixed not to warn like above,
> this could be re-enabled to see how frequently these warnings happen in
> new development.
>
> Cc: stable@vger.kernel.org
> Link: https://github.com/llvm/llvm-project/commit/955715460eaf9188c241c74=
750637fc82dfcc423 [1]
> Link: https://github.com/llvm/llvm-project/commit/46512279b688d3db7fbda7e=
97420b9a398d1333 [2]
> Link: https://github.com/llvm/llvm-project/pull/248346 [3]
> Signed-off-by: Nathan Chancellor <nathan@kernel.org>

Acked-by: Nick Desaulniers <ndesaulniers@google.com>

> ---
> I plan to pick this up via kbuild-fixes.
> ---
>  scripts/Kconfig.toolchain | 3 +++
>  scripts/Makefile.warn     | 1 +
>  2 files changed, 4 insertions(+)
>
> diff --git a/scripts/Kconfig.toolchain b/scripts/Kconfig.toolchain
> index 1d68075f0469..dfd76b05b6bb 100644
> --- a/scripts/Kconfig.toolchain
> +++ b/scripts/Kconfig.toolchain
> @@ -236,6 +236,9 @@ config CC_OPT_WNO_STRINGOP_TRUNCATION
>  config CC_OPT_WNO_CONSTANT_LOGICAL_OPERAND
>         def_string "$(cc-option-str,-Wno-constant-logical-operand)"
>
> +config CC_OPT_WNO_UNSEQUENCED_VOLATILE
> +       def_string "$(cc-option-str,-Wno-unsequenced-volatile)"
> +
>  config CC_HAS_COUNTED_BY
>         bool
>         # clang needs to be at least 20.1.0 to avoid potential crashes
> diff --git a/scripts/Makefile.warn b/scripts/Makefile.warn
> index 03b677bdbb0a..9eb18983c7fb 100644
> --- a/scripts/Makefile.warn
> +++ b/scripts/Makefile.warn
> @@ -163,6 +163,7 @@ KBUILD_CFLAGS +=3D -Wno-shift-negative-value
>
>  ifdef CONFIG_CC_IS_CLANG
>  KBUILD_CFLAGS +=3D -Wno-enum-enum-conversion
> +KBUILD_CFLAGS +=3D $(CONFIG_CC_OPT_WNO_UNSEQUENCED_VOLATILE)
>  endif
>
>  ifdef CONFIG_CC_IS_GCC
>
> ---
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.=
git master
> change-id: 20261217-kbuild-unsequenced-volatile-bee8c5fa82bf
>
> Best regards,
> --
> Cheers,
> Nathan
>


--=20
Thanks,
~Nick Desaulniers
