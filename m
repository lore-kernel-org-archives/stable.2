Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797874589;
	b=lYnUrz2PwzgfPLoIFy+n8cxZdBu7w8p213S4u3llpEGLNgBk+f3bg/rRdXmlMG10MY2O
	 f1+L0inGL52/peBff85pfTMSWpmDp7vXsauHOFv91m6BP+ZhCeyTdBrgsFUlX0tUJqxM8
	 rKNGjRzHnBiZrQkNAU9g+0hiqMKxwpZvm9XyH4EvxT3It3Pd/mf7BGwRljkPU7z9KUMsb
	 vfzcF/EcqbpO+Sd379B67Uy4qjY4J3SWzg6eW+l6gNL/ciAQAgZwYYUTGVhtixuU3cLxV
	 1xtIzDLC8A6hey9kXMqWN3gQHzXq71iba2d8uD5jj/83HyE4AML5r8M+sFepFmpb5aQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=rF9e8xwWlx38MJfYlrtuhuuvkE+mN/gGHJNn2d/X6/o=;
	b=r7YeOpPjY9E8jt3kyO+Nxb0CeW2ZAtCgWa5SLojiy6TSCqxkM8D2nfA7U71YbE7GhwAg
	 g/iNaXD+KyOZhzyJft/ckWdyZ/p+t3et3LeLOFZjp+6VRIR5Zw9cBG7eEnyga+E1rxvqe
	 ex7OLT0bbPN1N7HbHd5nA7BJwjRYUqMnx0qAYV1jvSEmlPMuNlp1leQslku/i1emn64Q5
	 1BVx46EmUVld16n0olIMauMVr7ykZHfWu7n0S/G20kAQAi8iN1OnKaJaR29DHGEmyGAtr
	 JUYshcxqtymLimRmE8gZB/CHH6kqLr99NSNfnt6F7svrC/wVW7wppxQ1ma4cqJu9r6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vn4a5kML;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D29608061A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 17:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5D29608061A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vn4a5kML
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c56dbc6da9so190709e87.3
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:36:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797874587; cv=none;
        d=google.com; s=arc-20260327;
        b=Ju9ZMxF3yEQhYpvyJ/wQk1fUcEyCiPr7PJoZOWDeC44thvYOR8azN3XW54Hb2BqXjG
         cs2qPE0WN1KXKqhfToDwRE1ip1UqTTNTp2r1xGKGVjP0fRrJEVP4uGSfvPO+fL6TvAcI
         nHQCi3ZM3M9/7lkPlqFXTOT9C9vPxlxEXW8v5huaAKwmsLoavpH9bP5EzxQEVzrDfcBF
         CYJ4wrg1485JYxW6y5lrBteCaZsy5v8UFwJBLqLRykrjgtVBy7zcdPfoMdPjbUPtAeKc
         +Lpeb3Av9aemGylJBhvnXGjihHJ0QmL8D7rkTeX4pbOnGTxkDb3ydCXXOVJeVk1C1/Yt
         RCjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rF9e8xwWlx38MJfYlrtuhuuvkE+mN/gGHJNn2d/X6/o=;
        fh=LJwZOVvAHr2ZHG0KLdouUrIits+ykhmf6zvz55978EA=;
        b=ZvojNXFMGMR5QZ0xXfpgh2KB1riBPxfh/LY08ka7yASJBSwPOP46OfV9DMdXMT6KFJ
         S9Z/uDDRfkrs6g+DAdvbmaXlN4b09vgsrJfubXjGiWYZl1tbLRaus1TuMUELgWr2vebk
         JLUyrEO8l0lZ/JrMl2tyJiravFZbUp8qlNvazCHNcL/p2UurArrLOTLi5xe2D0XDNpY/
         5fpWTof3rkPw/Ek9gQW13nFhWuDJ0xzrpJ9s85ZrZbGGEerBtXDGup1i0vixizsLp7b7
         PwU+dVYdPVi5QZW3nn9YtJcVGvtuJZaxU1fHZAPMZ2OCni9gLdCdeJCJGelmP6SwBX5z
         p4Ng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797874587; x=1798479387; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rF9e8xwWlx38MJfYlrtuhuuvkE+mN/gGHJNn2d/X6/o=;
        b=vn4a5kMLBWmja1ezoo5Whu1QCyYMgv+0pLYGbSHbTWG8u34ho/0Z0HeYHI016tcs7f
         M+lrAZurYMfw0LPvlrt9GCKfk0hXs329CGpuTgnwYW8Pl4hBq+FA3DOXeUz6InNTPPgn
         eUnFGoG5MhNnjIoj4gdkK1Ehi5bjj5EQdSHizz9+vpTsjSgZZqnWy906s5PYgCkrJhwj
         L+EbHhxEDliGOnYXi4VJPB6kA1IlnEYSUflPj3bWZlDrBn5GEsZdS2Saiabjk2sshjST
         SnBzdWh5F8HwET5AzdGUY6kcikq2F7QxqDJdjB8NZYgcVG3TMjEQ0yLbD6oaWWjbKWu6
         9Ljg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874587; x=1798479387;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rF9e8xwWlx38MJfYlrtuhuuvkE+mN/gGHJNn2d/X6/o=;
        b=rEr5vfftjXrqOsw89YxfVhn2/PtTQOAn3HCqZqdJAJFo7+jswkgmNUq6I0yzmzRYly
         NQS7RwVYHdEvqUu9fEU92XeUMO5G9J9Sd2wsnkxp7YAylN8Cwm6KOcwo6KHP0+ZY83Q7
         mQlLC0x2I7w7W1RFeVyMOH4hWA8lVwmngogoAQv0QqS+AS0JZ1CTsvCFjD15jzIqBRPZ
         rQ37RFD6Neh8EExn9wEx2IO+gDAuxNMvDWfk3K1IDgZWIpePtfS4tY4l44jnV57F7EwN
         Gx5OuSvYzY4h/2nNpk973k4auNSqh9EoKfrxAuuueyB3xnqf5wN0E7V4KLdtbbSu5vWW
         pV1A==
X-Gm-Message-State: AB4q+uEHbptfimhJEh9wpE6m6/F4EcKgjCZ6bgWdcZdKp4ew7MEI1ly0
	rKvWFkAjxRIaA5xX47+Xt2MUMXtXGuozv4o8T3/40kUXKJg6zfXbeawSWTxMy101L6mm1lo0Ans
	6KxB3LWct2BLyHsGf4JMNg8T2pWP6iJ013A==
X-Gm-Gg: AZFdTZcuQw9uG+K1JxKsTySEODEUtnKQGaVXi2A32agj+Je2qG3JlYuFM+ObdwgJwtl
	pU1Q6dDBIkW9JZGG2tSCyj2IpjtkA26jNvzwoe81IP9iZida8VL5CKNgLjEyYb365rFxLdC+RyW
	aISxNKC92hE4fcK1Iv0sz/un/dFFGKrXp5I3lcQ8Y4lNMBNURRAelUi2ytLgbhLYU6DPvYa6Xtk
	SXlGtmsJ9S7Bmsy0Q/F+/LWsUhq2Rh+nz8z5ldgCwCddOZOVoQVhIwsGBnOCDtyqk+ku114SnUy
	oml2iR7JpEbwiKPBWQE+wqNzD9jeZz875zAZL/biNtrS6Ty9LIZW3oqKeQyXL4woTdb32Awpjwo
	jIwnhyWrhAbCEGL6pImhDyVS56ZxlF7H9kNjUwS/3h1Fk84NfuLu2NCcrqozmKbBQZqfSlfRvzI
	SofbRgxBhaTPf3FPcEXfb1Y/8gQ7PX2cL06pmliWFaoEUE8Y6SAMYAaG0t0geOBW0OreiY3pm5b
	B9Q0HUp5udZVu8HpGOD8STOtwh5lyW9gpKgPU9UDUH1U0Ntqt2G5z8LLjZ7rEDbPdTsDuaYlZWT
	pLNpYP4/oMiZCakc1A==
X-Received: by 2002:a05:6512:220e:b0:5c1:57ce:d4b4 with SMTP id
 2adb3069b0e04-5c5808df110mr1922231e87.2.1797874586558; Mon, 21 Dec 2026
 09:36:26 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221023050.1520955-1-sashal@kernel.org>
In-Reply-To: <20261221023050.1520955-1-sashal@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 21 Dec 2026 18:36:14 +0100
X-Gm-Features: Aa3M54pXy1xQD9DEXARASLKGfIVMH0ls-hmimiuHoScgl5yCvYVS6DnYbsDyBBA
Message-ID: <CANiq72mDQokyTRB4e5Ux4es=NYuCXzEtLeyournNN+K18KGW-g@mail.gmail.com>
Subject: Re: Patch "rust: introduce `.clippy.toml`" has been added to the
 6.6-stable tree
To: stable@vger.kernel.org
Cc: stable-commits@vger.kernel.org, ojeda@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 3:30=E2=80=AFAM Sasha Levin <sashal@kernel.org> wro=
te:
>
>     Stable-dep-of: 0af5ee5b900d ("kbuild: inhibit all Python bytecode wri=
ting")

Ditto, i.e. this should be fine as in 6.1.y even if the patches are unrelat=
ed.

Cheers,
Miguel
