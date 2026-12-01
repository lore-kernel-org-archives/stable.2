Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796159705;
	b=qxZWMSGF+8NSyTdWUZAf3pJNTXTEWR2yf7uswrmM59MWC9VYYS1XktarWosPATp2ewT2
	 MAAWfe8flx9JQLSTGCt10+jGpfqhUXKE0Op3w5gVQtWyNj/s9MmvotWpBLACe//HDih/O
	 GRBFrAo+wggMZPWXJSK2PUxM23UsUP9vNUNdO57NO+JqgTkWxTYPK4pK/cSmGHxNdINKO
	 8aQwdlsdYObJfJcTGB+4mMfRBS0J5eyrVCMoS23u6rSp0g+/y5cDb+juDPIsDSaQZLDLB
	 5iCf36nw52Uu635QO/n2IM2WeIvsLFDtNiZu9VKDzJenzNjysxjsyGNJBgvsOMLBmNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159705;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bN94sr3lIYCQ4lOYDcJqKAGdcpM0bkaKB5qgoRbSL0U=;
	b=wefHER1tsd4FnhIG18ipKds9qa72ttv+C4XLwauMoahw2sSYCPwqOzdizHsDgzENNfEp
	 QkA+/T8p2sAa1cBE50jmP0E0Az3L4eaiYw3d4q4SVSkpBuqXrO0OvzNtD5iVrsP3uOpd0
	 9dCJpV00dPvTDh95fc4MkM9YSplgxrVdPWJxE/h/XK1dy8BBUTw0VP5R/qnFPTCzAXBv7
	 wWpFciD2Y193AN+o1hShgGDc4aGxxt19RMSeDJZ27ze3QzwuuvzxLThQEB55ZeXZ9sBVD
	 JzZ3ohw66Ev2fGFDVhHkDqpW8FI3WCEyONsM61BucVPuRBPR/1kNm+DEMMH9+cztTzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hxwyp5oY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15FBC606A327
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 21:15:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hxwyp5oY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C01171F0089A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 21:15:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796159704;
	bh=bN94sr3lIYCQ4lOYDcJqKAGdcpM0bkaKB5qgoRbSL0U=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Hxwyp5oYqy8WP+paJi98RkYHrzxBGCTQIGgQHlJgs6+HY5BzUUTyTmfkcU9Xp0cTb
	 m0p6nGs1gLU9VGFrDW+wGRaA94zmtAxDVAnD9/VmvuSHG6ePgG89WDvocr3jfWms8J
	 +nebFsmsu/wIirapvozx6urqYSlF6RYjNVIJm7wsHBDk9nH6RnLLcjEKCTh0wfhVKQ
	 An3cHG/Gph/d/FHEZIpqXt8uSailhdN9PmzMHwvD5rgLdZMKR8zXY7TxIUNbIK+fok
	 SOmtV447w1GZJQw1mtswq931HEWFw+sE+CMTssKMuJRgoqwu8mORhiC4Cvmh8iQjvT
	 8rpGSyLtdT9pg==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso11258009e87.3
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 13:15:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEn/s8g7C/otwbx88peMlIt1mDruQ93zTejDuejxqi5u2/OR5MZQqST0jmnaI8wYheZR1guP0s=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BhDyzzH40gS+kKbuDHnlyG0sxbB7xA0TTWYndfWNMqudBAXwI
	5hZShtQ8eCAXBpnMmui47oAQfksAv/emWHBUg8MwuFAbbfMoZGy6hKUYgUvWA2CPbAHpWaHVwo1
	6kh1qEgUetPofTU/gmyjNfpdQRRCRCZU=
X-Received: by 2002:a05:6512:3d1f:b0:5c3:17b2:e3a2 with SMTP id
 2adb3069b0e04-5c3411b3286mr4329795e87.29.1796159703575; Tue, 01 Dec 2026
 13:15:03 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201024151.872725-1-rongh7426@gmail.com>
In-Reply-To: <20261201024151.872725-1-rongh7426@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 22:14:51 +0100
X-Gmail-Original-Message-ID: <CAD++jLnVDDdvEYbV_Uh3RJ33VZzZrik35viTA42+in93b3NAxw@mail.gmail.com>
X-Gm-Features: Aa3M54rb9pxkZv92R_IYnBcW3Qe1susMhLAR08sqCrVXW66wF9UmRhzal6SPkh4
Message-ID: <CAD++jLnVDDdvEYbV_Uh3RJ33VZzZrik35viTA42+in93b3NAxw@mail.gmail.com>
Subject: Re: [PATCH] gpio: virtuser: fix one-byte overflow in lookup entry key show
To: Lin Tzu Yang <rongh7426@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lin Tzu,

On Tue, Dec 1, 2026 at 3:42=E2=80=AFAM Lin Tzu Yang <rongh7426@gmail.com> w=
rote:

> The key attribute of a lookup entry is a configfs simple attribute, so
> its store callback accepts up to 4095 bytes and keeps them in
> entry->key. The show callback then prints it with
>
>         sprintf(page, "%s\n", entry->key ?: "");
>
> With a 4095-byte key this writes 4095 characters, the newline and the
> terminating NUL, 4097 bytes in total, into the 4096-byte page buffer.
> KASAN reports it as a slab-out-of-bounds write in vsnprintf() when the
> attribute is read back.
>
> Use sysfs_emit(), which is bounded by PAGE_SIZE. A key of that length
> is truncated in the output instead of overflowing the buffer.
>
> Tested in an arm64 QEMU/KVM guest with KASAN: before this change,
> writing a 4095-byte key and reading it back triggers the KASAN report;
> with it, the read returns 4095 bytes and there is no report. Normal
> keys and the other entry attributes read back unchanged.
>
> Fixes: 91581c4b3f29 ("gpio: virtuser: new virtual testing driver for the =
GPIO API")
> Cc: stable@vger.kernel.org

Oh come on, a small bug in testing code does not need to
go into stable!

> Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
