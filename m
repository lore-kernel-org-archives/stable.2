Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797542130;
	b=MJ125YtJYZbUND1b6TJ/kJRHZ7e+1v4a/pNXRLIDIheLjD5f/mJ7kEcAxX59BC0eBzUY
	 7jIBUmDnCJ6FNTriK9jNG3pVG1j1H2mFTiOd0CbnoXg8gHL9TKEz2rsA1lbm8xkWVtD6k
	 FjG9hDut8cP65EfX5wY8qGxsdW1rUTy6Qa3R1TCipoFYT1waE/kTJHqZnNsyQmkDIos+D
	 rJ4pAKoWoF1SxqRQLiIGgvapCC0JrIgv7fI9ZKZQXf4bmp16EqGKATEqCgV+ZqITbu+Ry
	 0eLMh8FqboC9JphnW336+aoH21nFZ38AHMz6ZYNSrGRZTPQObnat2cVo5sAzieCq8rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6emvOWPLxQvDSpaMVg8+D4bMxwdP48gjIhd/XBXc6II=;
	b=Bo9oN3JYgnARKP83ru1PONww9whgFO/LxZSEiA7GpeiqTBEb4yO2LMTKhzmaP0rMsojq
	 YWq6L/ZzDsBFtepFb/KUU4E5SK9BiyiOV9ukrIwO/GESHb3LB9Q98dln66wgVXJxtJBNf
	 SJve45lxSKIuh1M7T2i/xrdujALMi80A3La00YsywjuPml242kfsP2N/1FGenDYHpUHf6
	 0zUEdYiTbtyuWUSMUFT1IBhx3G9Pito7x5epEqeW++aGlxjQDFVUvbYLQJO4s5eVgP5CJ
	 V+609NTa6DyulYj5z04pDmKZLdMPF2v4eZQlmwzsqBKdaF9Tmk6m0a/tpX5DaiOIaEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IZQWxdwY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8A7B606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 21:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8A7B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IZQWxdwY
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4d543b6b6so8857787b3.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:15:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797542129; cv=none;
        d=google.com; s=arc-20260327;
        b=Hy/zMK0RNFpefTSA7AtWtsufD91qC574bzleuVsN9ipDl1F7TQ6sCMr3NsOOAC2PYC
         nBQeuQWDpvyNEYRmDruGl7XbF+YKdkE1joykQmoqo7/cwxJLJcKZYVm3hdUbFe/eF1U8
         qXqP6QHsrwXYaWGFKeo4RgfxEaFOEj1EFF+d/7lnjJpcQDkFRFmOi3Oh9LDFOC2aTRgR
         bF6ypdRVDc3BstbsxIeXV5e27wtbGKU9OB2hIO87z+Pls8/6Rxh0XRhLY4K5vyx9vcec
         u5rap1jyBejgU9VcBEMdAhLSXhhE20YsMGkPvu+/DcCFfzmFCVYF0xEFV6yu7Xps3gt9
         SLZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6emvOWPLxQvDSpaMVg8+D4bMxwdP48gjIhd/XBXc6II=;
        fh=KBJEipl4oXL3svoN70l7pjxreqHT09QbZFJPUOWIXSs=;
        b=XUUTvFCGasvnqiQLIDO8zQC6aU2C9uVDMbDCVVQf0jC1BlDsCselw/22ZO0U3vRv5C
         aDG74CWqfoRhlQppT8c5u6sRuk6owRKv3O9k+Q4AGGbSGARaq1d4HptDxvvxzR6y+2eG
         dTSuhev4XQaDswQbBaWetKdlKZWdM0ShC6CuRg7uuXcEaZJmSRudjodEB7QUw/+Bblq/
         4oOoS5r3S7YuIaZkm473w8nSia4bw+cmT8ySkNuEBPv9hZRsfNRY7m4NZlL1wiQlsGIR
         Hu4HJ3CFJHGvW3keE6jrSM9ahmpBge7hZpuEU1fE6/aai8p4oTDJwJDo0Ay7OCh7LWii
         Rlhw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797542129; x=1798146929; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6emvOWPLxQvDSpaMVg8+D4bMxwdP48gjIhd/XBXc6II=;
        b=IZQWxdwY/dbK4dbonFN4Bjm2MkpGvWcAtLF2XWycUBIzTT/egJYhaH9Shu4fCeiaKT
         x2QRbXnWI+9jsaa1Ko2i+X3fbdkNRZ8cqYAjnw4S40NAAkF6kIK4/mcGeAIDvV7OpAlY
         k4QLmfI0R4gq2VgEyifsesM5FgxT/IdMiY9YK6FIJMd7NvUflxrnuUEfTnwiHeFwv+WZ
         TTmPAR7vrF+sOvJSAbJWRSn0ocYLNa3goRxcmdIKO88XLnsblZ+0DQnE7qg/rpg2WJwj
         iw/UstdVL0Ojg60GDUH6qFZK597O3qBNTy05w9Vc+Q7B/sqPPKogxeZkXgtlb/oi6ipz
         5H3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542129; x=1798146929;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6emvOWPLxQvDSpaMVg8+D4bMxwdP48gjIhd/XBXc6II=;
        b=Vh9f36DcfxFjyA1xkVpyYnFc1dJfr+wXB+jesnWZFJcQTpXwpUAIGoA1GgvaqA5kNv
         xFITHx7OBgVcX1/gmTBOREMNV8GYmvkSf28zFOHWU+XtzRRVK0MswP/JnMKXTgC5mioO
         CYJsq3BrsG/ghkF8IFp5Zm7gqJg/Z29aC1EBdGfA8Gbzy+XekrMwjixoMwyIosnW+S1d
         DjAgBzZyAvlmn4dkw7mjcSbx599wb3omD9Hl1kiPE4i8lmZefTNIbe7fliReGMJVpTwZ
         qoevsE7o8Nfd5/ZfmNE1yYg+9N67IxshJSPZXFz+Kpq0HLkIcrrufyYo8KvODe52BI/1
         cTsQ==
X-Forwarded-Encrypted: i=1; AL+hErHOl74erhDDkSVrbZgf9wBAsxVIFLG4ezVlegs4ig9QggfwUPDPuWS6TUnEx8jPfkuDuU5/qkc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6Se2NvBJ4u5hMgnRagKcaa73gK8t6dhIEhtYr73x2dhMBvPXL
	P4m4ppPw7wJUjvwT1ffLtlD/XccYmqeSKrlK+Zy+rt0ChoGUbAGvkEtdeloGNsfz+akbLKc3lP2
	z9o+wytkB638VCvPT+AeX3uMkaKwCneY=
X-Gm-Gg: AZFdTZfMAubs0Wnl/JkoWulXpfH90SPSkJH7lWIqAZ2040nrtvKm9QKuM37y/bTbEZ6
	wGNVlsKY8xvQoI8wAa9Ve25w4RUDl4Eshrc/9YzFcnzxqFUSd6jKuqf0em0L1dVJxURhBqc19Wl
	Ca4Jrz3/knrHxGdrcP0aB2j7CFTPs9u90+Byzx9CFzglXFgzEqN5xNkuXkmjoIoBPC3FjDTLu5B
	+Bvmsd7+cUcOP2oU4B2lFOZAG2L0nbBweOYCn9ttEKwtmPB9N4jZQS4aPujC2hVmpKdHi2VOMnH
	IaFoB/GPsV9VlyPLRw6hNiyH6WIHPeyQY1hjqeFUDzb3afmiwxwnU4QTRD3bPJ3HhKzCCZOSJNT
	O5HuEp+adZksyh64VBKlQawEC9AG8s9onBel0X1j7PtHwDtqu56HNiAC8DQYjs/OwlOJINH4kKd
	ulRk9oaWk9sz9So7Qq+lr77//ahtUyjdNGZC9tWEnd81E/f3+7mj72DRbL7mO4rQlPtAm4rL/IS
	aBvx37v
X-Received: by 2002:a05:690c:a208:20b0:8b4:cd96:e2cf with SMTP id
 00721157ae682-8b7d89ee0a7mr8912857b3.42.1797542128491; Thu, 17 Dec 2026
 13:15:28 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217191112.52-1-ndokutovich@gmail.com>
In-Reply-To: <20261217191112.52-1-ndokutovich@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 17 Dec 2026 16:15:16 -0500
X-Gm-Features: Aa3M54oOdLJ01jMauNKv1H6fbCe-IGmI7tcgwVoPBHF0khZk6OHbU5SjqngO2ew
Message-ID: <CAEjxPJ68z72Bh5D9pHDrh+uuprSYjg2_hbiJYFTa7rCsrNYWbA@mail.gmail.com>
Subject: Re: [PATCH] selinuxfs: Fix 32-bit truncation of mmap policy offset
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: Paul Moore <paul@paul-moore.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	selinux@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 2:11=E2=80=AFPM Nikolai Dokutovich
<ndokutovich@gmail.com> wrote:
>
> sel_mmap_policy_fault() computes the policy file offset as:
>
>     offset =3D vmf->pgoff << PAGE_SHIFT;
>
> On 32-bit kernels this shift is evaluated in 32-bit unsigned long before
> the comparison with roundup(plm->len, PAGE_SIZE).  A mapping at a file
> offset at or above 4 GiB therefore wraps to a low offset, passes the
> bounds check and maps an unrelated (low) page of the policy image instead
> of returning SIGBUS.
>
> Use a u64 offset and cast vmf->pgoff before shifting.
>
> Fixes: 845ca30fe969 ("selinux: implement mmap on /selinux/policy")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>

Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
