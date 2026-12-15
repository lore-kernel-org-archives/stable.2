Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797365274;
	b=ok+kpVWuITRizJKs3Wrkb9FJH7S4oPs5p8dP22kMe0+NVPpU7NrKwKj7GH4qscE6V5vv
	 BsB2QYhBPN1AhzKbvwsitqz1NjJAgHfJW0wyvMzN3Tz/7IsTxIw+t/nBX0j/mGgip3m9B
	 3Gvu6DcR/LGx1YcLnkEmVFQPNe69OkdXssTHUN1DRLtLKjw/McfbRl94n5DceRQPme7S4
	 9BWJuuElDYcQ+WEdLXfzrV8n6tlC63hBdUnqYadxQchRbqO+BYSqnzQkp6mwDMZ0w1iQF
	 PvsjzgzeOe9EmIsnE0C5e85kecnf9+tuQd2pdkFBP91GKX+kQlXbQwrTUXQKb+dYdZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=cYKJGJLDzLv5tS4vEaBewDDJutQww+/zRnOLnADuBq0=;
	b=MxejyKWiouPn6tatVdRyII5NzHL3SJQBmMt1tOFzqGq16aWEGQLlXBILIBQUOHKccOOX
	 W0K3zWXhVnOTtQe14VJz1AUv+CVughPM4yRRDhZ2zqlh936DTZojf5ojWxfFPfmv3csdv
	 9UoUt1x897gMugai/aAL7NKAJPGhOCcNGIXssGW+N0dc22F+ddeEmlkw7JLKPIO4UD3lL
	 UFYFhkPrioze03I7q0E8aLDEGjdVg+DoW2CdBx/3BTMjsX+BhhweWCsW5mPqhSU0qnvg9
	 GBc5jUK36PeFgI9HOtbgVeiKe3r7Cgp/D2ZTvmCbXStMQz6AhK2OHlyqaxsWS99xwew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KW2cS2cW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B204606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B204606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KW2cS2cW
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b02bf2d335so1364411fa.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:07:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797365273; cv=none;
        d=google.com; s=arc-20260327;
        b=Qli1u7ewVJjfyEUE1EKuA5z0jqLOOjqasYRMycvG4L8J/8rjqI6IS8W0bD5Huzsqks
         qVwGY6hwGGfvqPDd9p3rLIrOMZDMM/rQKqA+75k+wSPJpVVlG3Hf8ddPvuhyKBiv9TSN
         q/wV4ojPbxp+eN3ie4YJHA5oVFSZ/Qx3ZraQucMAmccQnwvZ+S0EalpElYS/ErYUw2RR
         j21mUAS87YrIrm9542+PbnqFQsdgtznZEfnl4b1mB6h2z3LI6y9qBa6fidx5Qkbqzcml
         ZtmBiuhX9tJWBnWo8sdkRjLsiwoqO1tWZrYUw5dtvscYmdTrEJOCNylXJdYI9Mq63wlz
         XnVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cYKJGJLDzLv5tS4vEaBewDDJutQww+/zRnOLnADuBq0=;
        fh=7SL3bgbJ4va34KPSZu7k+RWSux++89Ii8L8jy86skAE=;
        b=beyB2PFIQF/OdUtrTzHXFTIpCM91IevZQfxK3zkGfx0Oal3ASUvYCo/IO72Zm6UAiY
         u/IQ1PRZ26+g0LJJaKPNBy3QZK5Vg6AhHQ6+nA6ZL391DFDEA/CZS4x8OgF548yF357j
         kFJiSPgB55NBfl4IW66VIDXhn5lSahp2N6qnTH1BT31C8IfhmJ34IfDbHPTiM/tXoHW2
         2At+YZ+COXWYTsn8HQD8TKb8WLe689WGlleG4B8aucxHGYwgllHg8tSwCCeMk1XKhj4m
         LlDvCcZGoZWrdcT0gZfhEs1kZjkOuIj+5qQBARwY7gp8J1JMzTgdWKCCInYIjtc9c/Oe
         CHWQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365273; x=1797970073; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cYKJGJLDzLv5tS4vEaBewDDJutQww+/zRnOLnADuBq0=;
        b=KW2cS2cW12vRfAReWAKi/rU0cwyWDCSqSe0c7DxNQZ4RHaPwznH5LUFwV0SWn4+43j
         Re1obVLpGWC0Icv+uwVHjbf10NltKGyzyb2QtB1Wzs4zOYXOkkIcC8Qdo8nmeU/0aAmC
         VfuwEsrSe6xRQEtaIx2dkw3C+l8THiqK27EdSWnKLV9zSS9R9diNcXn9PkBMYeRsBBc3
         t4RwZFod5QiW/fkftZCmwq7FV9FI+lHz1jBBSUcuXMSO24HpqYvgLAbqicvNPtHb7w6w
         EBApqqUKNOUps3d3hlMBlW1D5ujtbx0iqUpRucq+uwBLRSQ+mWLMLdq3htK71XFt1wob
         b5GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365273; x=1797970073;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cYKJGJLDzLv5tS4vEaBewDDJutQww+/zRnOLnADuBq0=;
        b=o60Qzfs4RiYtgitCfukBlR305Fn/nHQMJfGU/IaNeCdfH6zmXx/NLJJm45yU9nqM3V
         xefbdQYizk3csNUMB6J6iwCxudy5+IuVqHI1aZssS2pjl6AQvWkBwqT7pi72SGXfvp6n
         vgED6kOYTQRtbNgzXy/btoMcXZZGEAqBYqoVVkzBZIMOWiTIF8xRX1NBiRepPmmDXOIz
         bwtRuz542EFPfPpbl0oHzT/3ez8gYQPy6dp2QfA8HXJah6jmfjJDVDMIq6ZgbJQiSXcO
         +cvgm8djfPu59O2Ac5lPdw41R/QNkAChpJ4dyXmuvuhZkMtpqSpJTCLHnvxai0XteTIN
         tqsA==
X-Gm-Message-State: AB4q+uGFqtz5eW6fc2lzXrg+Gfh0rIiag4xkR4pMXTq133b61Cz871eu
	0GxwyQC6AqQbKoqAfxUeZLfekHhGNOsUOfhRJXK6iOxeMrlyXbPPUK/DYHLxkBESFvY/y7CFgat
	TBDVfCNmmPe0SEGsY/yhN3V7Vn8MMCpdhFaIO
X-Gm-Gg: AZFdTZeP1QGMVOj/E2Ph+aO0tdZkwOw8qiD5mMXRquOkTQspLWBiIscHzoMRmzy141e
	x8GOdMdF+4YXEAdm4XpmxZj49vngJzpFSNmIgtIuPVyjxvhKJC/Sls7CgOoYvulC0HoydEiEDxi
	nnate2czFRG6aofas4PnkkRQGn7wvXHx3cCd9wAVZ6zCMU7ht7UcqgLvyxjlwESoIZKAkPI+Tje
	BIeAEjAvU1LU5fQ95dN3AOz9OFmXeoDkZAA1cuRew5RxgfTAd891Q0o+1lKrk4GNWbvUah51GMK
	GQIULvSWMbnV2hJhRxEabHfzzEQgDJe85GPXVG1M5LeKvCCnsGlrbtN8RoFUCDv+CC0IJ6TCWkC
	ru0UUy4F0i8hWCwDp5Ij3h2/0akUl+2H7UQEO443VP3cPRBVOMFOfB0q9SZJiCkqCsg/cPFwJ13
	cqzjCov4UgQ3n6QCrMiGOaDxhMwr0ZkE/acOSX4cOZX9jRXsiIBFxMFTNaNcxnbCBTnsLalLZuU
	8m/3oXqSoDRgwzR5ZJ+2MRA0I5FmDrh05rpJ1rhvHqoz4lUYmBSFvyRccu+aYO3C5JoJmim
X-Received: by 2002:a05:6512:159d:b0:5c3:3a8b:9e9 with SMTP id
 2adb3069b0e04-5c54bfe37ecmr90016e87.4.1797365272433; Tue, 15 Dec 2026
 12:07:52 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <2026121510-reviving-employer-31dd@gregkh> <20261215172034.889588-1-sashal@kernel.org>
In-Reply-To: <20261215172034.889588-1-sashal@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 15 Dec 2026 21:07:41 +0100
X-Gm-Features: Aa3M54oErd7Y7SPihqREBCwc8h4SImuFgNMkAG72O0eA1_gL3mIXAcRafcfeaHA
Message-ID: <CANiq72=+jZt-ZpSQ7H15MpAULJx+DHCb7Q3HTCwLQavWRcoX2g@mail.gmail.com>
Subject: Re: [PATCH 6.18.y] x86/rust: avoid duplication of RETPOLINE_RUSTFLAGS
 in recursive kbuild
To: Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>, 
	Miguel Ojeda <ojeda@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 6:21=E2=80=AFPM Sasha Levin <sashal@kernel.org> wro=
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
> [ sashal: adjusted context because RETPOLINE_CFLAGS uses cc-option instea=
d of CONFIG_CC_OPT_INDIRECT_BRANCH_CS_PREFIX ]
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Acked-by: Miguel Ojeda <ojeda@kernel.org>

Cheers,
Miguel
