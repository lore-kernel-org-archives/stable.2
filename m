Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798407377;
	b=DyZk902wCJf9gAHfGI12w67uWwAXO2EjUP18D92z7aWSnajLT6Q2qKUgz4eScoBEJXEa
	 lO7t5fzf+fm1pZv6SwO3USio/zpyePK+t1hFaMgGblhjxNT6ymYqv7baGpJmN3eNihedJ
	 kKtsSMnWiDf+wt4LZd4UPD8hiZ5FzTMKsdtFlUop46WXUZ7KJ4IaUzY66HqeQZsIDBg5t
	 3iiJ/GFxhULQ96ZDVpyU+plLIsp+laSjyaWEKocRJVbk5GIBAjbTO42Z1vk6euEs8BqYs
	 RTfyc3CDtmDaaUzd0MBmQXhOfLGKoCn62WxYxJpXpFZNX9tuWVDvtZN0hiI2XhvALvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798407377;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=du+d4DF+ttKNKXJndz2lehA8ZNPHbDSDoxJ7b6LqENI=;
	b=0E3GftgzPn/XM58wyNwMhGJ93sGxeaCqHPv3yTBm/5u/8hCkY12vcG6Z4p3NwBlEYO5h
	 dyy0KuK7XIaXOg9DZSBrLe/M9qS4bNXw47LwU6rFgTvs9k0pKDnrb8e6gtjIci/kKd5ew
	 8SxUzg20vJhQjC/DnEwUOam+BMcqDfE31vKhLNgzHOBmyoefD3TfYq9vT9n4oRFZgvMuS
	 ruNHX5PsJW7cWRyvocGYdLNmiKmiZuyEbC3FI5k/Fp2O3Sm0aTeywxZ7VfGw7MIws2eij
	 wIDX5bi6kY/FMG8XNInHBSsj6q9yDNyImdDgc4occg6eQpEvaCOHCNdp3pVAK04fetg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.win;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2274606A333
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 21:36:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2274606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.win
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71dfc4d5104so2809463eaf.1
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 13:36:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798407375; x=1799012175;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=du+d4DF+ttKNKXJndz2lehA8ZNPHbDSDoxJ7b6LqENI=;
        b=S7snbv/vSBa8ZI3+vg6YsK12ZJhlmG1ksIKkEqMGe3ETwO4LI2Iuj3fAgS2dqeBkfP
         ALD3xVMxaX+Eadq6oZV/tx/wLsusJZNaLdzWWWescm09j3QZXa+xyPjynayijqU9FTs/
         vEBlpKapk1noKNgvxKN1DpMrUajVChiBbrXCcLqerVuR17zDT5BgKMs/rMZDerK4yYqo
         6qXCIO90/e3wnky72LE5cld9XZnKsV+qRkMqPUh6Bm0kWGQT08OEHj2zG2tlH84tgODv
         utXcYkoC1ISN42Qy0akBNmPpxoHEH7X3KSktdN0Ql/Ktz0Kg9d/fVrFCEtCHV4X88bTs
         7EbA==
X-Forwarded-Encrypted: i=1; AL+hErGWtvPhpa4iFz0t26sb7CHWZIe9u0yqY730iQ8K5nRGH4mCU4rlN6RTClyPjIHji6sMgCKz09s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsOsHokusUJB/3ntF4u/BQk6MuMVFXeKzVXmEl1L30J1e+k357
	HO6FJcgmHj6Uj+g/yldac6OQlRcn8ZvqyQ6SNAsS4OcGsolskzTDuR5iz2GqNsvSDhm5Hw==
X-Gm-Gg: AZFdTZcDhvcuwIH41+7UQJmNBk2qfIC3X8LQFkpG6lEw0lPkVAxXv577vZL4YThVtnR
	pNzxxyBesT7xHrLhCsA4+qTFovQ+uwXC8EmQraVJnyiHHPkvU4PyD1BjbWeQjxSmuSsniuQdTWv
	I0RMFlYnnkBQEThVmRGgofFArlpBNNvmicCLjrEFHtRc9LLLWenEfj1k0OKhANLWx2a7QCvaJkM
	eh1qQfeIi9rABwJ7Xz21S5TvpGx0b4u4PwpgSay2yOF0NNAsBWJwx+9pUgmv/LMYQ/ROgOnpxJZ
	7NWYHArB4yzfhSro3KjvUTGI/mhadPn8PII1kFkMdQimSBmAoIqn+klw3oxNJmVG5BQq6klBOHK
	x/rQdRH77SyPLaGddViPopz4eNLKWJ/adc15WqSkiGC17qfqMA1UVz9qcjaUsdhk3c5RbLkCe6M
	IvSHIEUPyMSizbKT/HIf6o6voFykQwnSQWSg2wdw8Qk622kyE0KTF2hfoAbqXVHJXPogKmBtQ4Y
	xF10dvS+p5UtdmHb0RW9vn52oPfbMtDkr7IeVxvZM8IZfpA4CCnUNGbCuNqS4GRVau6JlVWS4Hn
	NKldgFgYWeLxma4VSQXImpcZ90q1aDSLBhleOtIQ0PHISGySXlaUch6GOLL8Jg7RoCENa+WD1El
	DXe3dWk/UkxA7DbI1KqpkoVjUHC0=
X-Received: by 2002:a05:6820:216:b0:730:fc8:bee3 with SMTP id 006d021491bc7-73ac5aef9bfmr12442455eaf.41.1798407375606;
        Sun, 27 Dec 2026 13:36:15 -0800 (PST)
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com. [209.85.161.47])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-73788b39dd2sm16457040eaf.11.2026.12.27.13.36.15
        for <stable@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 13:36:15 -0800 (PST)
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-71dfc4d5104so2809460eaf.1
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 13:36:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFcDK15LwPHQB+tA8jYNa7yezWK+hipOVUHWuJr2sceaMtb3aDSggTEjTvN6PxZYCpCkSel4Kg=@vger.kernel.org
X-Received: by 2002:a05:6820:f014:b0:732:2911:9747 with SMTP id
 006d021491bc7-73ac78c34e0mr14422352eaf.64.1798407374824; Sun, 27 Dec 2026
 13:36:14 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226132834.3387637-1-rc4d5a@protonmail.com>
In-Reply-To: <20261226132834.3387637-1-rc4d5a@protonmail.com>
From: Ignat Korchagin <ignat@linux.win>
Date: Sun, 27 Dec 2026 21:36:02 +0000
X-Gmail-Original-Message-ID: <CAOs+rJWJJ5TZJsYjY7RGOW9mvLdio=MUWASmUTJf4r+AQ4kN=Q@mail.gmail.com>
X-Gm-Features: Aa3M54qZRpGJp04stqJVJl3jDU2G78O0LD6dIFh_EEC3i00jQf7bESj_rO-_ag4
Message-ID: <CAOs+rJWJJ5TZJsYjY7RGOW9mvLdio=MUWASmUTJf4r+AQ4kN=Q@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] pkcs7: Fix digest export for ML-DSA signatures
To: Ryan Prinz <rc4d5a@protonmail.com>
Cc: David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>, 
	Herbert Xu <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>, 
	keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 26, 2026 at 1:29=E2=80=AFPM Ryan Prinz <rc4d5a@protonmail.com> =
wrote:
>
> pkcs7_get_digest() hands callers the digest of a message's content.
> Its only in-tree caller, ima_collect_modsig(), checks module hashes
> against the binary blacklist with it.
>
> Since f3eccecd782d ("pkcs7: Allow the signing algo to do whatever
> digestion it wants itself"), ->m holds the data to be verified for
> signature algorithms that digest the data themselves, such as ML-DSA,
> rather than a content digest: the raw content when the message has no
> authenticatedAttrs, or the re-tagged signedAttrs blob when it does.
> pkcs7_get_digest() consequently returns -EINVAL in the former case
> ("No digest available") and the signedAttrs blob in the latter, which
> is not a digest of the content.
>
> With authenticatedAttrs, pkcs7_digest() has already verified the
> messageDigest attribute against the digest it computed over the
> content, so return the attribute value in that case: it is the content
> digest under the signer's digest algorithm.  Without authenticatedAttrs
> there is no content digest, and -EINVAL is still returned as before.
>
> For algorithms that don't take the data directly, the exported digest
> is unchanged.
>
> Fixes: f3eccecd782d ("pkcs7: Allow the signing algo to do whatever digest=
ion it wants itself")
> Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>

Besides nits below
Reviewed-by: Ignat Korchagin <ignat@linux.win>

> ---
> v4:
>  - Resending unchanged together with a reworked patch 2/2.
>
> v3:
>  - Resending unchanged together with a reworked patch 2/2.
>
> v2:
>  - Resending unchanged together with a reworked patch 2/2.
>
> Verified dynamically in QEMU against the current tree with a
> detached ML-DSA-65 message signed by OpenSSL 3.6.5 with signedAttrs:
> pkcs7_get_digest() returned the 107-byte re-tagged signedAttrs blob
> under the signer's sha256 instead of the content's sha256.  With this
> change applied, it returns the 32-byte sha256 content digest instead.
> The certificate in the message verifies.

Instead of this description it would be better to include the bash
script with exact commands directly in the commit message or even
better - add a kernel selftest.

>
> AI Disclosure: An AI assistant was used to assist with the analysis
> and testing. I have verified the issue, the fix, and the test results
> myself and take responsibility for this contribution, per
> Documentation/process/coding-assistants.rst.

Many developers use AI assistants now, so this disclosure is unnecessary

>
>  crypto/asymmetric_keys/pkcs7_verify.c | 16 ++++++++++++++--
>  1 file changed, 14 insertions(+), 2 deletions(-)
>
> diff --git i/crypto/asymmetric_keys/pkcs7_verify.c w/crypto/asymmetric_ke=
ys/pkcs7_verify.c
> index dc9b69478a52..1a44b70ed9d3 100644
> --- i/crypto/asymmetric_keys/pkcs7_verify.c
> +++ w/crypto/asymmetric_keys/pkcs7_verify.c
> @@ -156,8 +156,20 @@ int pkcs7_get_digest(struct pkcs7_message *pkcs7, co=
nst u8 **buf, u32 *len,
>                                  * intermediate digest. */
>         }
>
> -       *buf =3D sinfo->sig->m;
> -       *len =3D sinfo->sig->m_size;
> +       /*
> +        * For a signature algorithm that digests the data itself (e.g.
> +        * ML-DSA), ->m holds the signed data rather than a digest of the
> +        * content.  With authenticatedAttrs, the content digest has alre=
ady
> +        * been checked against the messageDigest attribute, so return th=
at
> +        * instead of the signed data.
> +        */
> +       if (sinfo->sig->algo_takes_data && sinfo->msgdigest) {
> +               *buf =3D sinfo->msgdigest;
> +               *len =3D sinfo->msgdigest_len;
> +       } else {
> +               *buf =3D sinfo->sig->m;
> +               *len =3D sinfo->sig->m_size;
> +       }
>
>         i =3D match_string(hash_algo_name, HASH_ALGO__LAST,
>                          sinfo->sig->hash_algo);
> --
> 2.51.2
>
