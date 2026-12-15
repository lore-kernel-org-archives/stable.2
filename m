Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797365288;
	b=WKXxq6woqDP+fsrX5xP4dA0h8ZxPcWJ1g7FESUH+GJWESN9AV6+Yhth5IU3vkkHc3Jv1
	 qzvku3V/C2zh0yxwBqgx84Kr+N333u1ZA9TYx8J9/GJObovpoNTEGTV1EuI+1Pgm/2cj+
	 r0YFbSsYAutEjZolG1u80kZAVAd4Dc+TfZrf941NKQY3fttsleugEYgFooDPA1lc7Y4pN
	 DHyqjOCQKzdzPU1mSE1Oia7xF9SvF5OXx63eocGb77V/1sTyspO94G3HmAnSJfEdU7VPy
	 q3+24FfDE3As07zg+OHSIfNS7P5n/O0toyZBAaG0LLqdBcJsqcIv29NY6M60/ZQosng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=LwS3/uKsX2mXieNCsttIcUfIpUSykgxiaAY7wAxqVkc=;
	b=3pVmkGQlTY6N5XA2IYsrmIzLq4I0ebzAeSZXYN+ph3xAAVOL0/E4jEPleDWc5OkWW/0S
	 60mEydJ5aegQZDD88EgpUMJs5U/AsDCitUh7RrFCrZoFQ7Y9sQQCmFug9u6pgZ+iH9hq5
	 MHSdznOFEBWtgkBwDKLxZYwbXMe62xiGYE5BUBvIlTMAz9o6ZeV15iz2+eOpmhBZUvDV9
	 YItFK851uzAieH2K1Ry4BGz7STGs6kWdL+RpmZ6Bx5V8cO3gZ9Vfv7kHkGyVwXs8Uwu/l
	 GscrgbVzlaSjKhDuQd7o3s47RL024gYJq/v2HuIUPW2Rr0FH2Rbw/xyulS+CBmjVTUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FiYz+w6w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B3BD606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:08:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B3BD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FiYz+w6w
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c53fc8944cso91259e87.2
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:08:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797365286; cv=none;
        d=google.com; s=arc-20260327;
        b=JlNqdFSGvfUTyN4GQY9zkX/5+hkpWfCICT7ZfkMiwe1zLI196qrRCWRRvQfbwh3al/
         GAUeqJnSUu0UjhdJ4VMClhuw9xmkm9oDqKx0iJL0W7GL2eWbKbDmEEM5ZWYM3my0qxKx
         DUEgL5AmEAw4PvjkX76+bQPuJ6j0fIeEqLqvx8U7detzlqHH8YWldpU7tyj1HCkCQULj
         lF28zsdoXX2vOwa7+7Aq5lT0YCJCK6A/7/KYwvgjHwqS+/0qrwsiUGQBH4K0f0Jg5GN8
         BbzZVLp+LTlyICzTNWg+6SPuW6iZI3YrGhgMj8Xze80DmSFXD8LLAKJ5TUsnP87WvfGX
         d7fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LwS3/uKsX2mXieNCsttIcUfIpUSykgxiaAY7wAxqVkc=;
        fh=7SL3bgbJ4va34KPSZu7k+RWSux++89Ii8L8jy86skAE=;
        b=Yg8ewVFW+cEnBewdHeRgiWetlEoevm6xrV5JewhnDEyKImYnbpql9qgBeGtYVL5+Zu
         XgvABCJw79tcj6LDZ8TWxFQdzNIQzvD2ntqGOHutE1oEfMy9nszvbcxjlX7ysoWuOdrp
         F07D8FUemOwyXde2BqgXnWiPqGrTIfUGkb2T9nSrhTVuKKkxZlfq3ynCJdgw/2UOhdED
         K8qlM7iBwhhiY85Vc7+lPQoalMUK8sUG/ZYte4BfrIOs6C/6eDRBDpsw0SVmArfmMYyc
         bp9ENaQvfjgMrqgOTEIOzjovTtG+qJr51qonJfccSkWeTE2rIep9r/eVsedLCD7YGGe8
         PFXQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365286; x=1797970086; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LwS3/uKsX2mXieNCsttIcUfIpUSykgxiaAY7wAxqVkc=;
        b=FiYz+w6wBH9BAvUlcg4CRTYHs2Xve1KmKfvGF1/GzxlqTQ4xonzPhwZbjbYCu7BRka
         LtxFRCd8K71tTM43Bb2jwzx/Z0uFxitP9VXBa2KKJz5PmzWD2fqITJ01voFdKkQw1tHS
         IiNhE4nnS/FbX0frjayDWjk0XNTNo7nmd6Y3ApNlHBmQvvcPya9GQj/rHpjd8iCTYAxB
         BEbJq6/kf6Jlct1GrpAJgG9PLZnYnVYpDVADXJp6Y0Vdx7Z6XgoEW6gE1byM+OC0bN9b
         FmTCkZNHq05jaEoHA9TYKPko0FlVPMYnO2A345Ss78p2q+KcF/jt1+V4hzJRFiKktlIg
         Fagw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365286; x=1797970086;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LwS3/uKsX2mXieNCsttIcUfIpUSykgxiaAY7wAxqVkc=;
        b=PBd80T8hH8jBik2jZDpU2/oezKgHuM68a275OcsGx/axilHwmZicbtpn9F2ZW1K96b
         I97rhP0AYOjmWHijRFEcR41yZ2dft3Y9Y4iXSJTwoIrapqc8Ysfwtw5fWrWWNnvoxpb/
         ZbNjstnf8z4GJ7ZhIJ8EhrBKgYaNxuvs7gvfGrzxe0n8WV94mC2+SHuSW0P9rKm6soz+
         8jBwW7zu6hJZVPWgFZCQqgLuto3QlH46T3FZvjGTpQN5E8UmsrwWwKvuLAi8m4oDJhjK
         0JYFUlOwiqMbf5AdrKQ9wpfv5NHgOO88JxKCHbW9MP7M26XmTW7MBdmgx+1ebQzRkl56
         enLQ==
X-Gm-Message-State: AB4q+uEGCXy0nkxadZwUf5+QG/x0v57lNHKBx68FgCDEwts9R3P0Fpbm
	61vpD0SsDVKqGUg0jz5GJ9Q5srRkS6hviJUKstrojysOP8z6FPpSdlKF24r6Ot4ua7PN3wSeXao
	BUp6d+SGyvTBWcpCpLL3YPLtN5OaSH1RGUTpP
X-Gm-Gg: AZFdTZf6feOSQeXOLQFjNOOPn31uIvzka6gdc1Tcf1RYw4O4sXy/Sn1i9BOFaKZry9P
	oYRjFrNrkmeJs2/xY3978AQpcbSDHQol5gWdQk4v/50inrhddyh3YAHUiWDDTkgWGKb4t8nUzBQ
	wo5zQwLXQ2gjdbI+eN8Wmf/SUHpOjQF42Bx9qN3v4rsWmj2uDB1eO8mgLmGbQKVIkeo8+vXtuDZ
	NoUSV2yWjEeo0JH/VIZ9dUqDgOG5Mkuz5FyilQvn3NfnT1csDdQly7P4DIGTKyYLwhTKddlk8Nl
	2sso7IJ9iikWtjsbhrstpnjzjl5U8CM+7g+29stTIjmlpNSVaUSnsvNTN1xumxmqOmCQusRIbHA
	ZcvKbgFMSf9+grgnY3ogNfjAqvuGNtqCGAEdD42JZfXGF1CHT2SctpfTtoCnC0CG/n0Yfp/xBLd
	tQZEi+mJYsSTxj8s4hhFsnLsoItaERds7jv9Nads3CPyMUgBtz60tPBxVFS5lKc6PGbpf1ft+5Z
	SHThEBvVo16AnMjEyjw17FtDmYK88KLykxpEcVcfLSUJXzJTa/2TxXwAM9B6heenIPMt14/
X-Received: by 2002:a05:6512:3416:b0:5c1:4e17:1ed6 with SMTP id
 2adb3069b0e04-5c54c03edbcmr69148e87.6.1797365286177; Tue, 15 Dec 2026
 12:08:06 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <2026121509-tank-unhitched-4615@gregkh> <20261215171148.812025-1-sashal@kernel.org>
In-Reply-To: <20261215171148.812025-1-sashal@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 15 Dec 2026 21:07:54 +0100
X-Gm-Features: Aa3M54rHCIDZFgfzPrrh22OY1ULL4kQcNpRHrK8PJ_Jf_osGO1qoJntzc4OR5l8
Message-ID: <CANiq72=_8PwHJLvRwzsD7A83YCdUa3hUu56Dy9XY5k2cRacV4w@mail.gmail.com>
Subject: Re: [PATCH 7.3.y] x86/rust: avoid duplication of RETPOLINE_RUSTFLAGS
 in recursive kbuild
To: Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>, 
	Miguel Ojeda <ojeda@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 6:12=E2=80=AFPM Sasha Levin <sashal@kernel.org> wro=
te:
>
> From: Thomas Wei=C3=9Fschuh <linux@weissschuh.net>
>
> [ Upstream commit b21a7b379e7c9cfc9b8683f35f146ef52d580611 ]
>
> Currently the initial modification of RETPOLINE_RUSTFLAGS is an append.
> There is no initial (re)set of the value.
>
> When kbuild is invoked recursively, for example through a top-level
> `make pacman-pkg` invocation, then the inner instance of kbuild will
> inherit the value from the outer one and append the same values again.
>
> Switching between recursive and non-recursive invocations of kbuild in
> the same build tree changes the Rust compilation command line and Rust
> code is rebuilt. While this is harmless, it is slow and unnecessary.
>
> [ Since commit 1eaa31fa4112 ("x86/rust: use `-Zindirect-branch-cs-prefix`
>   for RETPOLINE builds"), this is not harmless anymore: for Rust < 1.91.0=
,
>   the duplicated flag is `-Zllvm_module_flag`, which breaks recursive
>   builds with `CONFIG_RUST_INLINE_HELPERS=3Dy`.
>
>   For reference, the error looks like:
>
>     module flag identifiers must be unique (or of 'require' type)
>     !"indirect_branch_cs_prefix"
>     llvm-link: error: linked module is broken!
>     make[2]: *** [rust/Makefile:806: rust/kernel.o] Error 1
>
>       - Miguel ]
>
> Replace the initial append operation with a regular assignment. This
> avoids the duplicated values in a recursive kbuild invocation and
> therefore also the spurious rebuilds.
>
> RETPOLINE_CFLAGS is not affected as it is always reset to a fixed value
> further up in the Makefile.
>
> Fixes: d7868550d573 ("x86/rust: support MITIGATION_RETHUNK")
> Fixes: 1eaa31fa4112 ("x86/rust: use `-Zindirect-branch-cs-prefix` for RET=
POLINE builds")
> Signed-off-by: Thomas Wei=C3=9Fschuh <linux@weissschuh.net>
> Cc: stable@vger.kernel.org
> Link: https://patch.msgid.link/20261201-rust-x86-rethunk-rebuilds-v2-1-ea=
701ba5400f@weissschuh.net
> [ Reworded for typos. - Miguel ]
> Signed-off-by: Miguel Ojeda <ojeda@kernel.org>
> [ sashal: Adjusted context to preserve the existing cc-option probe for -=
mindirect-branch-cs-prefix. ]
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Acked-by: Miguel Ojeda <ojeda@kernel.org>

Cheers,
Miguel
