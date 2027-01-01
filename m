Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798845829;
	b=za6jVqmgjSI5UmdZhZGcnse9D8dvurZcMpGI7DDVJfS8ZHo9YGMaibf/FgTIgqpGIie/
	 xll3YwIB7LmRPy1UeLJoiu63yoQkMldGO5aA7PYMvPRwVs1uIdoZIEOsyL8Rap1pMAoVJ
	 Ua8Lefmx3LsQPPV9WK1XYGyHyiqfrRGr2so5AZt3qRhpvBShGY3m63jUX/c+mNC3qpLGs
	 HI+RpYWVKXLRlenIvbElUc+Tx7nsYknH6M7bV4mFOX8OCtJUvZvGdhbsc4X2OwED/LSdk
	 yfpk4Gnv20y0yvoivY8HehSQaSBMY0YOdKNB0HwETMXJVjL+4CbX1zxl/h/B4PPkFwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798845829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uKPitq16a3FkLPdNpWeVwvjPRfpCLysqChV9qda8pNg=;
	b=YHxV94wKhI8dVuOnAR1+v5EFaFBxFgzx1aDVJ9WlN1CGPoeaUV6T/csrOH3RzRBmt3Ix
	 WVD3F+nO95OZEmwoB/W6m3kIv9ObUlDApski/xle9GCTsJTXb7hN/RQtmFiih7YiIk6yX
	 AAWF3uzSX7bw8q8N5JfkwAXO4qADRcBT9otNHYuj11Kbau8ya52ny0Tpb0KkV/KTmABV9
	 f7fH++5Ij3UzjGwj8cB+szU2ipCVWA+kkp3LAaO9S+lLfhvweguc9Thy4PHDQ+Oc3aQs3
	 p2xbbHZnS3RdvauZsYFmM/YOMGdJqHdW2yd01MzFgP8PQcWrYJyE0UfSsCcXltKXgYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=anyfinetworks.com;
	spf=pass smtp.mailfrom=anyfinetworks.com;
	dkim=pass header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=mnI8UYEg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.171
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com [209.85.221.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2601D606A684
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 23:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2601D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=mnI8UYEg
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5f21cc38703so1463586e0c.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 15:23:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798845828; cv=none;
        d=google.com; s=arc-20260327;
        b=oeRGfVvMtTS9uBkg7HB06iFWYUpL77e5W4qAoQ45TttHuhihEgXIb43H8xfYdykX2C
         +gaiJ/7vpytTXG2CkCxAJfNJXd+a+VRNyp9B6L6STprkNNUG1KDw9K1yxv3I7XgpcniZ
         ghy2fihF3RL8+cGJbcbucK92C5wZMd8cJ3YoOU7bx13tevNfWtlAPgKC1ftNikgIfIGg
         jhzBAbS5BcpjjykPeSW+MnYNVu0/3zG6o75p/oKuKbLx5TvUgAcFpHLsie1Sx6oX2qD5
         jMDFvQOOWmi0he8BxP9peKaMQSUuRH51QAHO+VJUEKDiRI6oabj9HBxPTAvDij+1cANL
         4HkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uKPitq16a3FkLPdNpWeVwvjPRfpCLysqChV9qda8pNg=;
        fh=igQ2ZzCLqFMcyDXJK7VfYVNYaXhbV/7urWZ6ALHa4V4=;
        b=OfffAwSyLH+gfZngULwYczK6HMy/BqmaE9w5l5AKbnhH6QOLBb08AS61DMnoPP0Pns
         of9rP8WJb+WmouEnf6Mr7iRXHsmvP8g2uzE5up/ueaYJniws6n5T4xYZOuRnS+laB5Hw
         TYvDb8Pr7lfd2F2zxAuB/k3LwaTPGNhUegHYiGMYQ7UxbAg+xCuoc3iGJzhlbzREJxml
         OnDgOgJUgffAlXIcXCkK0I5QUfdIyOsDI8OiaJS53TopgX8L+VD+V8Ezhz6VbyO+jSks
         YZN5LxezJt5HXSCDkTmX930Kd2qkW/k+PVgJcGV9JDbB7YvW/Kqdkr0KJIHbYfd+zfg3
         oisw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=anyfinetworks.com; s=google; t=1798845828; x=1799450628; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uKPitq16a3FkLPdNpWeVwvjPRfpCLysqChV9qda8pNg=;
        b=mnI8UYEg0kfba5CxykGt+V5OYBT6A0zTGahkeTaKJPIqiHZIc1peZVmmoKYS4TTlYu
         OkZK5K67KzwlLrNulwwE0ju6Xq6NHOI6fyVM8ZzVt+uG84qtXYxE3opNxQ2zyWmTRfvM
         jMPYEmOy7roWXmYcYYkrkScSXGyV6wUVhVQtFITAUttSLf3e7CsBnywa9zvpy2PUWBll
         mXn3vyZOQxPPsjryOBptbZOeOUwQGlp+RnwwzFPwRiKnjPjYyNEVL6JK2NXwyU6rPmXE
         DCM1j2V/7MwJm8kXjqFOuMo06iR/AbFweE4kUES6GYgTK+zJa+7Jg95ExDlcEp7Qd+lV
         MFTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798845828; x=1799450628;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uKPitq16a3FkLPdNpWeVwvjPRfpCLysqChV9qda8pNg=;
        b=VUIUYtxE3xX+C0A9+DLe1FJaQ5T1cLTByHGEhfKBFO7rDUmgYa2MC9h0FGdItUdghq
         50yj77EWXynxH1NPnnM7+miLrcm37l0eG0pnbJLlzDU4lag/H7xkJKnSP3Ef+BKUlPLa
         dlZDvfj2oECVVPSV4z9vjfyVEB4L9IBWpz4mqDLNx9Fr7LdjCePmvSFOQonbleFgblLc
         dd4KtETIlt4XP+fQavn/l/NO0a6lsGWlhZKRnB7rMuP0Q9Rt8bN5rOLjEa5FsQaJvOwv
         7wPve1R5qzZaY11w912cwsm4P1RMd4dRQQTN4NQSq7by/yuhWfd0uLanhX3ZmgMl4wuX
         5u+w==
X-Forwarded-Encrypted: i=1; AL+hErF7I76Z7ciRUgL+3UdPH+SoEe0p+cSKNjMep2DJORxOoBFN3u4APIMIgFhSQKpfI0B1zGNrMqU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGNyNl8m+qKXhWJ1dQVnj9Xuo202Egm9CuJTCSsBkgH266qzrY
	GkuccK6JSPrDFEcD6452Kn92iIj5T6rQ9l6sxzNhxG2pVM/QqgKNFn2RlBD5xTYe74dS57yXNiP
	rh8fDiSb/V56c3CDX0+4Zn7eUeYVyXz32APfBVH6gHQ==
X-Gm-Gg: AZFdTZd3mstiziYKJ9XVTR7myAV69yZmYSlpmQiYwjyhyPne7fexBawh0rCVNSLUo9F
	OoJxbNkqtRPJJnY+IOhWwCS5CV3fXFb0JXlG8NsiC1QyeqcV6nC1HHZ6iDZRmsI3bisHXMbPns9
	fsGo9Kfc0ju2uz8/F49ON/yUeUF4smkd+RXDKrkPSP2OYs34Vadk1JGbw6oQ7VnVDIO4Q7lpJQM
	2fcg7Xe2bn9GtLIEQEf5ZcAHnp5WOfC78axJSKMWPE6sSnBbH4PRJEpVLf24riotFBGVfBJWlFM
	ci2s2QhrNn5n9XnMrQ5OJ8Mc/SqhkSB+muG1Z0L7Hebv7hG5xJtKhOtM77Yy2kZiGimRdlBEfWi
	hFupJc8P7fuZtFU3YWiT/reManZPTCdEh10T5D1rWQd882wzKt59WnK5FaQ==
X-Received: by 2002:a05:6102:2909:b0:7db:2009:e9c7 with SMTP id
 ada2fe7eead31-7ddbffe48a4mr8827593137.9.1798845827944; Fri, 01 Jan 2027
 15:23:47 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229223714.1655609-1-utkuerol71@gmail.com> <20261229223714.1655609-2-utkuerol71@gmail.com>
In-Reply-To: <20261229223714.1655609-2-utkuerol71@gmail.com>
From: Johan Almbladh <johan.almbladh@anyfinetworks.com>
Date: Sat, 2 Jan 2027 00:23:37 +0100
X-Gm-Features: Aa3M54pnMMp0jl4exeVlQyoF7nYUs8-s5FnC3AlqhYcZkL9cuqi7HSfbxlb-oyk
Message-ID: <CAM1=_QQTkysHVjj5mtc08uYRKc8CNMNHbmqikp+70ue5FMT_ww@mail.gmail.com>
Subject: Re: [PATCH bpf 1/2] bpf, mips: Fix 64-bit shifts by the same register
 on MIPS32
To: Utku Erol <utkuerol71@gmail.com>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, paulburton@kernel.org, tsbogend@alpha.franken.de, 
	martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, 
	jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, 
	bpf@vger.kernel.org, linux-mips@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 3:13=E2=80=AFAM Utku Erol <utkuerol71@gmail.com> wr=
ote:
>
> emit_shift_r64() writes the low word of dst before the last use of the
> shift count. When dst and src are the same register and the count is less
> than 32, the count is overwritten and the high word is shifted by a wrong
> amount. For example, r1 >>=3D r1 with r1 =3D 0xffffffff80000001 gives
> 0xffffffffc0000000 instead of 0x7fffffffc0000000.
>
> Copy the count to a temporary register in that case.

The example involving r1 is confusing. What exactly is count? I assume
you mean that (r1 & 63) < 32, rather than that r1 itself less than 32.
Please clarify this in the commit message.

>
> Found using my test setup and fixed with AI assistance (Claude).
> Tested by comparing the JIT with the interpreter under qemu-system-mipsel
> (malta, 24Kf) with BPF_JIT_ALWAYS_ON=3Dn: 55 test cases gave a different
> result than the interpreter before, and none after.

What are the 55 test cases mentioned here, and which test suite do
they belong to? What does "different result" mean in this context? Did
the tests fail before the fix and pass afterwards?

There have been several bugs involving register aliasing in different
JIT implementations. Please add a selftest covering this case, if one
doesn't already exist.

>
> Fixes: eb63cfcd2ee8 ("mips, bpf: Add eBPF JIT for 32-bit MIPS")
> Cc: stable@vger.kernel.org
> Signed-off-by: Utku Erol <utkuerol71@gmail.com>
> ---
>  arch/mips/net/bpf_jit_comp32.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/arch/mips/net/bpf_jit_comp32.c b/arch/mips/net/bpf_jit_comp3=
2.c
> index 01f1fec7d9b7..49b74c28b93a 100644
> --- a/arch/mips/net/bpf_jit_comp32.c
> +++ b/arch/mips/net/bpf_jit_comp32.c
> @@ -433,6 +433,12 @@ static void emit_shift_r64(struct jit_context *ctx,
>         u8 t1 =3D MIPS_R_T8;
>         u8 t2 =3D MIPS_R_T9;
>
> +       /* lo(dst) is written before the last use of src */
> +       if (src =3D=3D lo(dst)) {
> +               emit(ctx, move, MIPS_R_T6, src);
> +               src =3D MIPS_R_T6;
> +       }
> +

This can be fixed by reordering the emitted instructions instead. The
src register may alias either lo(dst) or hi(dst). Only the cases where
shift < 32 is affected. Emit the shift operation for the non-aliased
half first. This will save one one move instruction and reduce
temporary register usage.


>         emit(ctx, andi, t1, src, 32);              /* t1 =3D src & 32    =
      */
>         emit(ctx, beqz, t1, 16);                   /* PC +=3D 16 if t1 =
=3D=3D 0    */
>         emit(ctx, nor, t2, src, MIPS_R_ZERO);      /* t2 =3D ~src (delay =
slot) */
> --
> 2.34.1
>
>
