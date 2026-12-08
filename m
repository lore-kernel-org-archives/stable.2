Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796750011;
	b=Pg8R69Lp1Jv2503RNxd2bRWuoYzsLaDBJLl5JWR9xyXDtcx6C9CrQirabwv2k5IkWWJl
	 bN/ex+R156+MQsm/g10pSpc13y13wcGBG5m5utr+HNem3Yx4Wdp6m2fdMoOqtisO/s2L0
	 dZ26trhJDgtHdflR8//tx2wV/l5CTODVpbBVKf+YkP5Nq3k9M2bDm2OupkG9WkMQI70rB
	 cxS/wDYwWZHV9rBHB6JXLoDzZFPDZ9rLLIPASZatJbq4GUDcIQWrwBCmlaIEuT473rYFo
	 gMjk/Rq++7myIW5Xgep1HLa4U+sDtzEMk/8/WeroUvxOV6XqCWp5ysbEoPC19tduPcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UMYKYYxmnG3PDVrgTVRowziHxp6X7oEE/kMNqWmRLZk=;
	b=2iBSAfp/YbocL5NPVTTd0LHbaMFEAkCZ5A1E1l6ugB2pL0HQ41OhLSmW+38vBvD9vhtc
	 Ct+i8GEEm2hucXV5FX6Ysat5u742Ci/nERyyb4NlWOyq49RkLObAklB9TGcpMhkro9rf2
	 whUAGJNaZ4sKWC2ovobx0eqyWLR8OTgF6evqRIqPudoM1Mj1Vkot/84gDf1ijp2ZZAOtw
	 GUwuK1fAJagHdF7ul+9TWtXaKYnDm8jwkvMSM5ewNOmiAb/T4Dnm99xZoCE/ORO3qlLAA
	 26zGaDH7VMwiRp+7yqJPdPKInzGFplQqgdjOcNDjaoW4eceye1irKwFnvnNmXychDeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WQHRbs5p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADCF6606A32F
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:13:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADCF6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WQHRbs5p
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso8691834eec.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 09:13:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796750010; cv=none;
        d=google.com; s=arc-20260327;
        b=XSydkSwN21gsc5i+2kDUGR7XjZHKjuFpJb6enAeS6GgogCTWXz5cyCtuoxNsrXtqUb
         I3d2TM+7/2V6XKAQCTRAfQTtRkZHV8fCGVRBKB+HFOiUl1VbrXV+RCKdi5CyorZ70bsS
         O0K6pjsH6B24x2j/0VyDosPI2K1MmRXrUQHiGeBP0jUWJh6Fjq4iJuIXDR1FJmx9bzdi
         sjWWK0W6dJAgEd0jpEDPsT8y1wOB/QYRkJUXSKEwlCI5cU2Vm1Skotew7M2gWXXNVrcr
         LcmR+yMRWoUVSOVh1k4YhoqyIRAkk5ti7ETzyJeOyHmEZo8tgSIKoDOddalGby/3thS6
         udmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UMYKYYxmnG3PDVrgTVRowziHxp6X7oEE/kMNqWmRLZk=;
        fh=Vz/2nYjLQnIwHVTlSjKmI67fCCyvwEFR1ltfkxFGKD4=;
        b=boQQTw6bOGjNPOY8vz4CobaHlJF2wJZEiWF7ogtMh/TcUwPb9h1MDjK5UonqGp80NA
         Ry67d7goE6DFpgmsfwyElV6xFz7BJeOx392KXspJ7DDNUhtB9ffOpvi/3AYfwln1g6qm
         OnpB30AwEgOiZ3DdrNz5AfBp2OivKoyipgiuU80dkc+Ro2TSeIE3zZegvlloydqwJiwT
         2xzYghjRuJNMaeJ6nAN0HkREHdyGvgtXqKs9vbFbwX0lgZb9y1Jnl/mtdaZ7z+vAJXus
         KTvUdTTOpdzDr4B8ZCzye+hyQ4511yBkcljT7tsg/7Xkv87nJVuBXVC/OqhtksE0VuBi
         R0GQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796750010; x=1797354810; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UMYKYYxmnG3PDVrgTVRowziHxp6X7oEE/kMNqWmRLZk=;
        b=WQHRbs5p4674OhQHTECQ9yHypJrQ9PjSykLm4jnuSo/yxdQbJs9hFuQm9vRMRoSRDE
         VhRyB0Ly3EN9JCB99itv6di+7c7a4DG75jYOjA/+kfJj4Thw/4+7BLjIztx6754p/V12
         UYIM5QwFZOQMuKRMOCJshgjIqJpKsVc0MTWN1GktCd3q9pHPY4uY6hckimLoAiBFz7yI
         doGkDuUiEau02NKGbvwODhol0jvhvOyLXu29M0JMd0SbQmXaW+aDxEk1xwlROMH5MuIs
         RWDyrq+9sOFb16IrIflbrDfiHzYJxUwskdtb/E73RC0IybOp1U8dC8CLlwN9HqAvV5HZ
         mRZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796750010; x=1797354810;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UMYKYYxmnG3PDVrgTVRowziHxp6X7oEE/kMNqWmRLZk=;
        b=1erckvCrvcAUBORAmaSDZJxlL2xED2eekX9qGGPZU5AXI8r5ECzxq0iUoaPGOgzr8z
         dHMv/zHcCrTfP45Bvce6Pmd3X7ujski1WBM9JArI5C9+4KIqoHiJxiv4PeL1490EWoRN
         C3yntdYnc87VK3TwA7mwGpSVKn00yZ5R2nKp4lfD524eKqW4T9FJODzL8Jw06dKdnSGB
         NBnhikJl7U8+MKvP0ViuKgxO01gPp3lFv5lwQ+xpyzzBRVGbRjbHT/f2DMZZLN5HM+ak
         F5p90xnBz6gFU5vMPt7hO2kpWXkS/gsVgHPS3Z4sxFw8N//HWJbC3PSorakoKryMDtjK
         Xzsg==
X-Forwarded-Encrypted: i=1; AL+hErF4KJjX6D6oeygAfuD6mF2A/Cahlbe0nmXsO/pusf8ICWAYnAfHT046QtsHBcfmwsS2oFWZG9c=@vger.kernel.org
X-Gm-Message-State: APuU4Z97n3WTRajKi3dXPgTB0Q5HSWs6jWRO1udAyjaBrpbIETdHHOcp
	heCP5YHMw0prAQnP34y6V0u/7ehG75BrRHyV9i48aMWIY96zc4hasaBHZxz8jeTtEnjclDGoWpC
	y1yQwfEVag4r+y2EcX6+ZJ+2NP33YNEOqJuA2SGU6
X-Gm-Gg: AZFdTZe0Y0XTFcxA3hbNQZ/hIRW79f68M52u5hRkmeySOCO+O/5+anhO92mvnunCA8h
	WBIeIi5LhZTvLIhxbCniGdqR5RwjWfVMj8ySWgoZnqaoCaLqrfUVooEcfzk2SWXop2xatOzLXBE
	LEZoF89By47laQGSZ6PfJVQ7OFARS+L577Ye5KfpkaDRUY9sQQIpYCJTOCft58aQRXdI5iDVILF
	7sgLYQWcMCSoo4ZnU+BKHUAz59dKNm/vcSAK64d+wGDAEQKyF+sjt61DNyo1E17mxqLZcahwWQo
	Wg8TqrS74PlRB7TPFeWcTx4IaqxANvJrR07qHkaSVLbsODUK2FZWICcWaZi6vrCQhqKvQSS0J0k
	lqr7OvNgIuYLJ7oZ/RSH64XYjn6pzcbw5LfeZuOAnpjXvZrzu4Bql6V4urI3qVByZUddRGgXFEn
	LrLZXIhoAlX72RfXMlAPgKHXftQZ7Q9u8TvY17NkU0PRwJvQ0qtVndJ+wZ2Qd08fnBNX8yB1WzU
	7+SMgcl/DLaAZF9dJ3I/ahHGoUETTeHPzRWit7LMtDGAqYz1NV+Hi+Ztg==
X-Received: by 2002:a05:7022:ea4b:b0:1b5:f642:c9a8 with SMTP id
 a92af1059eb24-1b5f642cbd0mr2294081c88.24.1796750008730; Tue, 08 Dec 2026
 09:13:28 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202193116.982004-1-weihsu@google.com>
In-Reply-To: <20261202193116.982004-1-weihsu@google.com>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Tue, 8 Dec 2026 09:13:14 -0800
X-Gm-Features: Aa3M54rlOL6peGnAMq_12DK-34Qh3WHWg5FyyZGuzfUbuWeiuSJ_dlnVK5df-Mg
Message-ID: <CAKwvOdnmPU-gsyD88N0TQE7gSVNFtAgitSSkghRLKn5opY=vhg@mail.gmail.com>
Subject: Re: [PATCH v2] ARM: stacktrace: Fix Clang frame pointer upper bound
 and alignment check
To: Wei-chung Hsu <weihsu@google.com>
Cc: Russell King <linux@armlinux.org.uk>, Nathan Chancellor <nathan@kernel.org>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Ard Biesheuvel <ardb@kernel.org>, Prasanna Kumar T S M <ptsm@linux.microsoft.com>, 
	linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 11:31=E2=80=AFAM Wei-chung Hsu <weihsu@google.com> w=
rote:
>
> When built with Clang (CONFIG_CC_IS_CLANG) and frame pointers
> (CONFIG_FRAME_POINTER), unwind_frame() reads two 32-bit words starting
> at fp: *(unsigned long *)(fp) and *(unsigned long *)(fp + 4), i.e. 8
> bytes [fp, fp + 7].
>
> However, frame_pointer_check() copied the GCC upper-bound check
> (fp > high - 4), which assumes accesses stay below fp (fp - 12 .. fp - 4)=
.
> It also does not verify 4-byte alignment of fp.
>
> With CONFIG_VMAP_STACK=3Dy, if an interrupt or lockdep trace_hardirqs_on(=
)
> unwinds through hand-written assembly that uses r11 (fp) as a scratch
> pointer (such as __aes_arm_encrypt / __aes_arm_decrypt), an unaligned or
> top-of-stack fp value in (high - 8, high - 4] (e.g. 0xf554bffb or
> 0xf6733ff9, 5-7 bytes below high) passes frame_pointer_check(), and the
> subsequent read of *(unsigned long *)(fp + 4) faults into the unmapped
> VMAP_STACK guard page:
>
>   Unable to handle kernel paging request at virtual address f554c000
>   Internal error: Oops: 207 [#1] SMP ARM
>   PC is at walk_stackframe+0x11c/0x17c
>    walk_stackframe from return_address+0x6c/0xa8
>    return_address from trace_hardirqs_on+0x158/0x1e8
>    trace_hardirqs_on from __aes_arm_encrypt+0x4b8/0x500
>
> Reject unaligned frame pointers via !IS_ALIGNED(fp, 4) before the
> call_with_stack() pc check (call_with_stack() always keeps fp 4-byte
> aligned on both Clang and GCC), and tighten the Clang upper bound to
> fp > high - 8 so both *(fp) and *(fp + 4) stay strictly within
> [low, high).
>
> Fixes: b4d5ec9b39f8 ("ARM: 8992/1: Fix unwind_frame for clang-built kerne=
ls")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wei-chung Hsu <weihsu@google.com>

Reviewed-by: Nick Desaulniers <ndesaulniers@google.com>

> ---
> Changes in v2:
> - Move the !IS_ALIGNED(fp, 4) check before the call_with_stack() pc check
>   with its own comment (per Nick Desaulniers). Dropped Prasanna's v1
>   Reviewed-by due to the control-flow reorder.
> - Add Cc: stable@vger.kernel.org (per Nick Desaulniers).
> - Verified call_with_stack() in arch/arm/lib/call_with_stack.S maintains
>   4-byte fp alignment on both Clang and GCC.
> - Will submit to Russell King's ARM patch tracker after list review.
>
> Link to v1: https://lore.kernel.org/all/20261130232454.176395-1-weihsu@go=
ogle.com/
>
>  arch/arm/kernel/stacktrace.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/arch/arm/kernel/stacktrace.c b/arch/arm/kernel/stacktrace.c
> index 620aa82e3..dae8ac614 100644
> --- a/arch/arm/kernel/stacktrace.c
> +++ b/arch/arm/kernel/stacktrace.c
> @@ -50,6 +50,10 @@ static int frame_pointer_check(struct stackframe *fram=
e)
>         unsigned long fp =3D frame->fp;
>         unsigned long pc =3D frame->pc;
>
> +       /* check current frame pointer is 4-byte aligned */
> +       if (!IS_ALIGNED(fp, 4))
> +               return -EINVAL;
> +
>         /*
>          * call_with_stack() is the only place we allow SP to jump from o=
ne
>          * stack to another, with FP and SP pointing to different stacks,
> @@ -65,7 +69,7 @@ static int frame_pointer_check(struct stackframe *frame=
)
>
>         /* check current frame pointer is within bounds */
>  #ifdef CONFIG_CC_IS_CLANG
> -       if (fp < low + 4 || fp > high - 4)
> +       if (fp < low + 4 || fp > high - 8)
>                 return -EINVAL;
>  #else
>         if (fp < low + 12 || fp > high - 4)
> --
> 2.56.1.915.g69d5ec7298-goog
>


--=20
Thanks,
~Nick Desaulniers
