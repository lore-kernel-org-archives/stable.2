Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796575850;
	b=kFeDxm50xspSDZ9JxHIKVehuZxS5DtaIrG5OJOTHdAhcJj6tMxJBuLvksZwLndESpT5z
	 WnjewxEzpie3xQazgIP404krAz4/4cBJ9ZdhnNM2RUGkKvAwNFrVJmXNQO1C+Kv81fVZX
	 RjoSSBXlP/6KAEEChr4GTTCX0A65kPLE1UsFdaW8tu4KqQ5L4pQFmhvyajF0OXFR/wJEh
	 YHc4isg53LgGxq3KahPgHqcMNOiIocItuR20of2D7M27hnkuJ/kZNVTmd3lxLEWw+CHZW
	 jHZ9wAal5thyApMdnAzo56QMEkK8EC88G1tmnnKigMJeF8/AYzljyBdRbHsAwTuxZqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/5VlsL96yXH3LrplyHcBqGaggegKazTfhWD46R1/k5c=;
	b=pkRrVldl/8OuP2QgLLMKXs/j8uEo/FV3mvF8ku3no1J9B217+gReKJyD2l4CPxP/6idW
	 35j1anxMX1yw0Mh/eB6dZxV/sPTSnP4Z+mdGUKEnrQo2Gz0TmB92RQmEgAAuHddBrkQ8y
	 JAltR3hwjONyN145M2yUnGzUihfYn6/FTFRExWpEAdNEzjvbeQDqoAuOW319CdXTlh0Wj
	 JJCEAvQY2VDH2pzKEHbA0OL285C6vczIaEIbWz4gc1myECtkaaCe8D7VSHRWS9SXJBV4e
	 d9ckjJCXJvyW6yp7LldB+IFqjYZuR2y2VuQjNzMG1mkabDyDzwBNjCzFN4aqSgnRIKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfSVqd6t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B961606A321
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 16:50:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B961606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfSVqd6t
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55435ba668so117182466b.0
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 08:50:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796575848; cv=none;
        d=google.com; s=arc-20260327;
        b=SflvaGRX8A1SvKDwRfdq1Wj6Frypc+qZv1xKpTSSKAaaJY4Ii3qszh4TpyDy4DZQs8
         boQTXYlOWOa/OLZnpzqSezr1Boi2fY5z9+oj5SW+J0NP8Xvpizi5J63wzuXnUJ9ziaEN
         vR9RyyfdWacwsAuRwENbSAg56dXBAg7S6L2I9EzncRvLw4nwRz1xD7EVh5Svdk/fqQ68
         j5OpyyMIAnD55UcFMFaW/I8DOG+odj06eZOwqrohbRXDXSaErdRkeiF9rrLKTztD+PQH
         wljUEqAzX5iwR5l+lZVbkevJQBdt3O+jjV7NGL4aIzo2SchR0O/2LkOaCCL35qJdCWAH
         42bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/5VlsL96yXH3LrplyHcBqGaggegKazTfhWD46R1/k5c=;
        fh=12HHfrzwntQds7ax0OVHCiSev6yLDINMd+9hzcLURTA=;
        b=baqjK406jaDI1+8pldhxwUIsRaFhNAh4SZScsqxHBSj/pasRnLOtaS4F9zd75CXtni
         nd/F44yjvB4/CVHT/eFLWuZcQ0NsJlqhVgef2JcZvxidhG0I5U9W/AyYxI7K6ApDttO3
         cVSHOUBKTr16kNOqyfBJ1urgQQF27P0heJRGn8wZ0GT24Vfp3A6Kd0mJP6HH8/Ajqscm
         gIzkKOVHDWTvuYzfofm7JiY1WHRCFez4yjjRm3mlrRNJ7AprYiU5cPIQIgyFE4dT3R1Y
         8juBhaLtIu2zko/z3wlpr6eSqLxa4A+3ugvD8q+Zhe6MDQ4SGc3Mt/pMOduhA4lSUrJF
         DGlw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575848; x=1797180648; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/5VlsL96yXH3LrplyHcBqGaggegKazTfhWD46R1/k5c=;
        b=CfSVqd6tucRLfaVWkAjASc7FhvO8ZBzdoh3VqJPNFapqBbE6Gm7LjRGw/j1TI5XcTh
         z+YVZlULKHxZqyjhU5zlYzJ1UkULMkW2uTVurEdrGPvWh9uzP1IIYbz+r6FrRiwlIBlI
         fNUxuZI9p/JMdE5oQ4CjIRT68YzL4kViaRkjbSkrr9AywI+Cc5KC8abZAIPhq9SMN+hT
         jn5xAPSChymWgkLfpQOE/wVYP7rQQnyPvjwpZOfiuKtQERGzR/utxsAOGZb0GmpViyp0
         ylAgJlH3LOIs18pK0iTiEBlZAg6llgzeL8zNHhKm2qmNbfKDx0DynsWANLKDRJYEb7V+
         YzwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575848; x=1797180648;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/5VlsL96yXH3LrplyHcBqGaggegKazTfhWD46R1/k5c=;
        b=eVG0opRLzSUQ2RYXwBcxZVSKdV9AeVATDcaWDMDbInQpsHhNdUcQqdtjBiuj9ltVAA
         BG1A7zc8m7ufjfhqvQD1pBHg5O149Fq9RDGLWtvWwn9Ael56j3H6iPIcbdEorAkURu62
         +Kw0Bqpe+YjabHWRR3uk8mIs+sfsC9tkEx4+T7Gxm+rnx1XAHcujAg33F7eXa3B4mphT
         uj4ks2ZpLztsFntsYI7Kcfb7IH6sIXpDE9j8VlH9i5FjDlnZpoJla96+iQh/c3/8Kkxx
         SmYVdl6H2/xqmovbdjv9JI9tjUYSoRJ5fMw1yNUClyaFrrl2+vc2TQ31NFGHWmQxljsT
         E5Cg==
X-Forwarded-Encrypted: i=1; AL+hErFZE+njkLG14oaqUoI0E+X3xiDdazBaamE6qg5nyuOfSw7yhIpl5Yg3cgzncTBWp5iSRoyU9aQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9DbUppY5jCAdoy2HJtX7H7SdT4YImmaS8dAd1d/Z28mHuYurDk
	d3DrXPX21o7jXLZrLoGztjOfzRijc4sIwNYRJKsId5fQOmvE9gfdrlpP5F1pc0dFT77zcPo88qQ
	bmQeyYg6S71Gmpqu8Qu45biNchr8mR+4=
X-Gm-Gg: AZFdTZfWN1GuQMBAze59kUfxo+sTG9LJM5sfI8Af7G0rsvdx0A5eG8GPceEpC7La1hC
	F7Ia1JyBqThCJmm1JXjHYVZeiI5yvQtZIxd8f3VYLpfHhHrbne6M+905aORJBNjpxIErvYRyQeg
	eRJsmncAQ/91hAhzeBA5S5xi+r2dOcjW4NW4AFPhI6a6bcl+wTYVMO5NfzZh+MizZsbZz2fxU4O
	xhCFlxkE1YdttdaPg2H7yZ2AHuz/Xvj4azOiVB+MSGHPw39uQRU9AL/N+t3/ZaSHnhCl4GZQhOY
	TVEAq1nCS8SnMtlc46qaMZaK5zuih5jOtEAzw7fArL7WAbX1ZQ2I+A2rsM3lEYieTw/1sS29eMA
	wgNKn6z/OTVYkGS1YIykveECfJgjB/mKxppXw2zugCRKZMP6KSGd4aZTUQ9Q=
X-Received: by 2002:a17:907:1b1d:b0:c50:f08a:eed5 with SMTP id
 a640c23a62f3a-c5262545197mr515368466b.34.1796575848171; Sun, 06 Dec 2026
 08:50:48 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206045505.4051381-1-r772577952@gmail.com>
 <20261206052026.GA2051@sol> <20261206053049.GB2051@sol>
In-Reply-To: <20261206053049.GB2051@sol>
From: Jiaming Zhang <r772577952@gmail.com>
Date: Mon, 7 Dec 2026 00:50:11 +0800
X-Gm-Features: Aa3M54rLifniMjI2CZGzZiDk9RXDR4EFInFTEq9rW9RfrHzOJ6Dshm1Eo09v730
Message-ID: <CANypQFZMXra6GnUGkyTDpLuw+QBESLKz=Avfq21M1jLSLiwo-A@mail.gmail.com>
Subject: Re: [PATCH] x86/fpu: Disable shadow stack when xstate support is missing
To: Eric Biggers <ebiggers@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	"Chang S. Bae" <chang.seok.bae@intel.com>, Andrei Vagin <avagin@google.com>, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Eric Biggers <ebiggers@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=886=E6=97=
=A5=E5=91=A8=E6=97=A5 13:30=E5=86=99=E9=81=93=EF=BC=9A
>
> On Sat, Dec 05, 2026 at 09:20:26PM -0800, Eric Biggers wrote:
> > On Sun, Dec 06, 2026 at 12:55:05PM +0800, Jiaming Zhang wrote:
> > > On x86-64, user shadow stacks keep their settings and stack pointer i=
n
> > > supervisor registers saved across context switches via XSAVES under t=
he
> > > XFEATURE_CET_USER xstate component.  Callers reading that state, such=
 as
> > > ssp_get() on core dump or ptrace(), expect XFEATURE_CET_USER to be
> > > enabled whenever a task has shadow stacks on, and call get_xsave_addr=
():
> > >
> > >     if (WARN_ON_ONCE(!xfeature_enabled(xfeature_nr)))
> > >             return NULL;
> > >
> > > During boot, however, identify_boot_cpu() runs before
> > > fpu__init_system().  Since commit 0dc2a76092d9 ("x86/cpufeatures: Ena=
ble
> > > CET CR4 bit for shadow stack"), setup_cet() sets X86_FEATURE_USER_SHS=
TK
> > > from X86_FEATURE_SHSTK before fpu__init_system_xstate() reads the CPU=
's
> > > XSAVE state mask from CPUID leaf 0xD.
> > >
> > > When fpu__init_system_xstate() checks that mask, it disables AVX and
> > > AVX-512 if their xstate bits are missing, but leaves X86_FEATURE_SHST=
K
> > > set when XSAVES or XFEATURE_MASK_CET_USER is absent.  Also, cpuid_dep=
s[]
> > > lacks a dependency from X86_FEATURE_USER_SHSTK to X86_FEATURE_SHSTK, =
so
> > > clearing SHSTK or XSAVE later leaves X86_FEATURE_USER_SHSTK enabled.
> > >
> > > On a CPU or VM guest advertising SHSTK without XFEATURE_MASK_CET_USER
> > > or XSAVES, any unprivileged 64-bit task can turn on shadow stacks via
> > > arch_prctl().  Context switches then neither save nor restore the
> > > shadow-stack MSRs, leaking them to other tasks, while core dumps, thr=
ead
> > > clones, or ptrace() hit the warning in get_xsave_addr().
> > >
> > > Record X86_FEATURE_USER_SHSTK as depending on X86_FEATURE_SHSTK in
> > > cpuid_deps[], and clear X86_FEATURE_SHSTK in fpu__init_system_xstate(=
)
> > > when XSAVES or XFEATURE_MASK_CET_USER is missing, matching the AVX an=
d
> > > AVX-512 checks.  Placing this check before the xsave_cpuid_features[]
> > > loop also masks out XFEATURE_CET_KERNEL if present.
> > >
> > > Fixes: 0dc2a76092d9 ("x86/cpufeatures: Enable CET CR4 bit for shadow =
stack")
> > > Closes: https://lore.kernel.org/lkml/CANypQFbh+s+dORvfGnJ=3DWp-2VDQPC=
J7_wFWiVkVacdJA_U=3D6Ww@mail.gmail.com/
> > > Cc: stable@vger.kernel.org
> > > Assisted-by: Antigravity:Gemini
> > > Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
> >
> > I already had an almost identical diff in a stack of patches that I
> > hadn't had a chance to send out yet.  I've gone ahead and done so:
> > https://lore.kernel.org/all/20261206051225.298193-1-ebiggers@kernel.org=
/
> > I updated the commit message of the first one to include your
> > Reported-by and the scenario you mentioned, though I had written the
> > diff earlier before seeing your report since it was needed anyway.
> >
> > Fixes and Cc stable may be debatable, as this would be a hypervisor bug=
.
>
> Note: I didn't check for the X86_FEATURE_XSAVES dependency not being met
> in mine, since it's already listed as a dependency in cpuid_deps[].
> Yes, cpuid_deps[] is non-enforcing, but that's the x86 kernel policy.
>
> - Eric

Got it, thanks for your series!
