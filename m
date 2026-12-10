Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796894266;
	b=1xmXhyk2G0zR+XwqLDefch9qGB95aOP6ZnMhNGCNzeh6Q2m6UDMrQnVdgweVH+Zse0Ev
	 pjoRLj675wzFU0YTu3dPvqodeS0bGoRtix/rl0H/agBNqPLf/f2LLjc4iebhCm6oQjz1P
	 qEvKi+7FoEBwp3Tin5cSYyMQRKa1erGNh6GTKm1n8m/zhGyKrdIk0k0Oz+oSypmtX0Mn4
	 Iy9E3Xj+AEvUlNGBIt9fK1+dxp8XduNQBSvhCsXuuCxajcCeaBPyz2ZDgb+ARooRk5pP8
	 mZCW6ima3vBbcJpUyknhQDDylr3vbmG7lkNSfKXcsNjBzZ83psZKp3T9sm8GoAl0D+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Px9QudVZst1gdPjJboEbuwX2/cAvjuq6HZt3XP4xvr0=;
	b=iuQiv2RtQ9l/bYjMYQLlcB2QAWDXc4W0DIDJNyE2Pd59D+kKXeC0NBxtIl2r9JgkqAu6
	 wb4ZopFrdVF9VQrZ7R0L/p3J/wTsbL/vp+N7Sz5aRjN5BjEx73BacX8dqA+jt23HlgeHH
	 d6k04vOLolU2KVay4GYfosOkNjqexmYXQa5uSyyGDVPBrWuOjRe6oOXN6Ndq1a0r+Yzj/
	 uuzjJ0aSF2e+I85i8HDBRJ29E11E9+kWuDAJ0KyyKpqjTxgDB/V0pi9oa8rxzFIfulFXS
	 zrs6+npEIAeNCK4jGZ6rx115HUj/rKPFi1Sj9gBs5eK8Im4nkB2edaTgNlWUW6zVIIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ukl+sVA5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE803606A330
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE803606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ukl+sVA5
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-679a254a724so629709d50.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 01:17:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796894265; cv=none;
        d=google.com; s=arc-20260327;
        b=kpZJZyPgpvkJfF8vJEal9o+okPvOxJ002Cbew5+cxFOdIO8+P7qbVQTPTmuqdPz1Vk
         kZEnFGPVP82wvR+E69mOK6wbVTEQFiR4TFqvRe/cX5to1eBZHVStW7WMHRe907r87Tuv
         tgKM2HDP38BM3ojShMHBzEYmchS6u47HIusrLqxF8FFkt35LkSCT6wNrLm37HxGnmJxf
         7EZOstOYG7UyrZOcGUHgfvmrlpUiYmMRY2J5DSR/Kgrvb5R8yBrv6z6m3weEFK9XB9y8
         GzE8KpQWuyaweBt4y6dB7Fb1kIw+0ry8hE1+bQnRWWq+G185QQChAUDgTamlr76fpG+j
         RDNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Px9QudVZst1gdPjJboEbuwX2/cAvjuq6HZt3XP4xvr0=;
        fh=LZCgla4039ntZLvN5JwBnpAb7PfB2Z7C9qxBcc09Lvo=;
        b=nDUn2nd8xkmicohLiAAIOOrM7c5i0v2iErRgW1ddi6eWVURSJXpnzCjFejJMRsR3xQ
         SrUbGU+47pikVYt+BQ8zbhbfuqxACQ89OxA7mrSpkz6Lqg7vQ0LX4ofuQ6vbmFo+FcsF
         UxfLazNVJhoDiidYUhTy9+BBvhhnDTdmsKav8IUDWDC+F/d2RDnSJe6I+xnIebO+Xc6k
         y5gpwaFhwzTo/ewOHQWTT9hGH/pXA5Iiz6pEoGDzvoThgCuJq1tS4Y6Dwi2pX0PIWpfW
         8nhHc64juFRQB0oHmqj5PyutgQ6FzTHCUmAHa7PX5AxFREnlv4pY8bSs/Q1ONJTgG5cV
         g1ww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894265; x=1797499065; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Px9QudVZst1gdPjJboEbuwX2/cAvjuq6HZt3XP4xvr0=;
        b=ukl+sVA5IwM06tmYVWfp88QkpgSUrwbH5FbguyDYjGd3kSD+rRcLl9t/FlLMG9JOxB
         WvFAT/sAKW0p7anZ+cmAC9BRNEPau4C44aHmhAZJn1711SeFJ8bf/ZjM0i8pXI83CB5X
         rvnhsAdCzD6tjwDimWOarweZBTaJhkO4CcSHqtao3zKlmr815P0VCtiscW+JYNlWGcUm
         D/+GnW0cAXTAwrlnKJ1ftKT4sDVUcPjHmKIOkgAF0oWb3nwka+2fBrflCf33/XDFNmlA
         ZRdubDVqSnwrJS+IzSniCNROXlXbEeTgNvxxwggB3i+olsTc8KfxKCgzjyLG/87YF9hk
         mIhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894265; x=1797499065;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Px9QudVZst1gdPjJboEbuwX2/cAvjuq6HZt3XP4xvr0=;
        b=gEZs423M4DiA1vKd/+2UuLrM0ExiMwigpN89B7AqqzFrCRQ85hNrq0fOwsDKhyG0Di
         M3qeMNdWlUaoeijesl7aS4sSYKrtPvg+Gf4/zdbUn4ywjnZfzuUQdH+Zv3YBpsSQn0wy
         B3E3i4sVTsJd4gd6oPFa/U6TCebNMJWGfRaL7sWXrT7ApqH0eF17Is1RQUL+RPqpWLRk
         24zo8eVEqlkRBnerZgJrI+cbu9RCch9GPSTmMoC5khnQE5F+lLO+ulsSUVhkedvAjziF
         FrGj0aW0QCrAkFC605wutXLoz2Khi2EQ8ZtIEoryXZDddYZKc7VK7I6C04z+gNoOC395
         zoAQ==
X-Forwarded-Encrypted: i=1; AL+hErHkTmrQ9BRHeAZ/rOgGcl+cNADndHCMixGOY0EeYu9FMUjIYiM+XDFnOh1WVcb9vJdoyHsdcww=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xFaneOMxmx1m010EEV4qVLROLIRDVh/UMaOMLhuBOFaMlGpox
	W/2Tysp8CAGMCkFi1LAAgAoOpIvGqGH+ZF0ej6tSuA92QIOAV9khiHYteHnJXYUJY852l8g0VTo
	X2GOrvD+KtPw8KszqRokVaGuIjQAO304=
X-Gm-Gg: AZFdTZcUL+lD8laQJtAqu1+yxSrIHKoRcmSGRoIWuyXq2/z5tQrBTYnp9NNM0tO+TUz
	FIdRKZdg4Si5f219kqBQSU8bDGjUaWaRclwk1r05WpTF93KGXaaJbZbCutj8U4RW9qczBHaAs6E
	wPDUucK3xPCEf1IsPiy8YGCn3oouu+4SyZ9bq578S+NOVodhBir3eJ+RE25erTpKRtyb6sy0CbP
	cOvqG6geu9CxV7bQ+A+lmgBXxG/AHXWYpn/xCzuqyz2VSuM3YCPHByczlnhK592K5pwTJo72ipB
	a4VundBj6t3KTVsu30t8Cy1Ugx4soI9v683x2gVWKRWDD8CYBo1MjaotFcjxmvwo1WmiytE2TUN
	+QlsfgTdow/v7FL9CLAvvo6GkhL+Pj6vjCvWv
X-Received: by 2002:a05:690e:4188:b0:67e:98f7:212 with SMTP id
 956f58d0204a3-6802db33410mr2317430d50.64.1796894264837; Thu, 10 Dec 2026
 01:17:44 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210025131.3401706-1-l1za0.sec@gmail.com> <kkiubixoelbfcwdtx3eufrjqax55xdg4xtfqjsi6ntcuesu6du@pc7ilg4cusd7>
In-Reply-To: <kkiubixoelbfcwdtx3eufrjqax55xdg4xtfqjsi6ntcuesu6du@pc7ilg4cusd7>
From: Li Zao <l1za0.sec@gmail.com>
Date: Thu, 10 Dec 2026 17:17:32 +0800
X-Gm-Features: Aa3M54odccZiMc8nB1yjWUmT-Gf-s7MSH8Z0zrw-Cfm4xmDw16Ks47MQxvBWnKE
Message-ID: <CAAwbnpc9HbX9uh8AVpnBg44ARwavfEqeGpwfxMmF1pKsz2p=pQ@mail.gmail.com>
Subject: Re: [PATCH] gpio: cdev: fix memory leak in lineinfo_changed_notify
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Kent Gibson <warthog618@gmail.com>, Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 4:30=E2=80=AFPM Bartosz Golaszewski <brgl@kernel.or=
g> wrote:
> As per my b4 response: I already applied it. When resending: either bump
> the patch version and include the changelog or use the [PATCH RESEND]
> tag.
>
> Thanks,
> Bartosz

Thanks for the clarification. I'll keep that in mind for future resends.

Best regards,
Haocheng
