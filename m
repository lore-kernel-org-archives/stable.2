Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998947;
	b=0kUmnQzv0FdZB0PC1XC1BD5VeoOF482DRHYOTKHMzqP/WZ7EnZMzPmiAsekQWOzYCJzY
	 eIngD9gjqVq0d54eFuzkyN5mFdl+2yMmcLHHfBeLTQy9N41Cj87k4le5qcsGsxMVaOzVX
	 KoE4tibKkxwIX/nCDQOYxyPrFq1Q2L2cETA3MqUEpy4RqevbM6svtxzlWW3OZyMAxwRSP
	 6UnG03jUOmC9FTTvW9IuigB7w6UToloMckRvtKAKTth+sxy5uQ2cDU9Ta5/vMkkQseZrM
	 ro9e7OjfTy1RABUHYzDOhQ51C4xc6acgb8Fl4kDUep7qS1dhYeLR+1pTgP8fzbecoiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998947;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iZGQNIHMAPx2MMez5g4SNJin/yGFt/U6Ak/b0BA9bG0=;
	b=G47PUcmNcQTHn2pkux0d7cB5Y8iF2uGGzlluGOusT9QbdLUotkhlqYqBmTqSa1TPin1T
	 h54xQTsvXYDpWTl/ADArBe/kmPXCRgSeL8v44gHpmH+iFSbeYAOpDHe1IntTML2y7TlsD
	 rxiSfq0rAnfjvlVwOUvqxcd/SoSl760IWiUBbcdPKuNY28DQVqvb5qCMitzNjiLopIgty
	 hlzjHqIEjhsLDUz8FmxCGwRc6dRWO3AiupU58OGjBANmOUsfqJnVWRQXrNYZIW4OUd3rZ
	 /U7RdK+f6Cp4L7Z1m35g5E6gJN5cB9/MiFdm8kmNsAIPfVYrRo6/JCkV1PqYAStw2Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UilL9LER;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FBE7606A325
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 14:22:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UilL9LER
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D0261F0093B
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 14:22:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998947;
	bh=iZGQNIHMAPx2MMez5g4SNJin/yGFt/U6Ak/b0BA9bG0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UilL9LERoJRaNtjA45KI9LEe+k6g02ofBbbtDOEbr4qqKJsxFE1HQkgGGZ4J8fOAf
	 3uAqNLF9RxH5+5ijAs7OSBLvupPUV9BGOMI8OpmwPS685EJjGeAwwbimoaVyzI1Q4D
	 lVWrVa1ySKBs3ejel4W6HVrnYMKdIHJpvKApM8xHoTrdySt1IGTPTy8Ww0KW5P+vas
	 WeIt/sjmMbzxbduIDrBVJ7q+GbLUm9aw5IZTTZ+A6J53jajNL8wZ5rIIZYRi+FMf+n
	 c4nsUULb+IXgGKXuTIfCZTXZjvLW3+IPhW3RduCw4LZQ0se8JsTJ2Dw9W49Lw/U1yv
	 zxuU1nYg3+fjA==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3a76cd7f5so743298e87.2
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 06:22:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEfRzzizQYZG8QG2ubSOPMbr0jGf94cB57HbrKYfleBDW9XlNH1cnUKEv+2T/HOWlzdqNvfikM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUtksVrq6rrhieQcP3BKMYdUHUfvsPowZGc8bbl7tNAJoUKp8P
	kO89UYHc4Mc3RsAxfFQQCBT8vV+QiHNI9tuR5JWXQeQ1w6FPLzBJeZFTgeP1cAPyHOHpLsGi/Uf
	kfKNG3xTBiUH9K8CAZS9ifA9sLs9wwn0=
X-Received: by 2002:a05:6512:3196:b0:5c1:5978:863e with SMTP id
 2adb3069b0e04-5c505560dfcmr755992e87.61.1796998946311; Fri, 11 Dec 2026
 06:22:26 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208143729.732005-1-lee@kernel.org> <20261208143729.732005-6-lee@kernel.org>
 <CAD++jLndicBW0MWF+=pun8xTW09bUX2re2C+E87BnO48gZOLeg@mail.gmail.com>
 <20261211084748.GD49569@kernel.org> <20261211084934.GE49569@kernel.org>
In-Reply-To: <20261211084934.GE49569@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 15:22:12 +0100
X-Gmail-Original-Message-ID: <CAD++jL=ijCqCY4wQSjdWU=iee8+FS+kLUfRZo6i5yP+XdMzQQw@mail.gmail.com>
X-Gm-Features: Aa3M54o5fR2vuX4j9wvyEpI9Vz8bDrsdzEwZfdbUxfN-U43ypK07EkkWe4-8JDw
Message-ID: <CAD++jL=ijCqCY4wQSjdWU=iee8+FS+kLUfRZo6i5yP+XdMzQQw@mail.gmail.com>
Subject: Re: [PATCH v2 5/9] gpiolib: Avoid undersized array bitmap in set fastpath
To: Lee Jones <lee@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Janusz Krzysztofik <jmkrzyszt@gmail.com>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 9:49=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
> [...]
>
> > > You get the picture.
> > >
> > > Something tells me this is easier to read and maintain.
> > >
> > > Could you fix it like this?
> >
> > Sure thing, brother!  Leave it with me.
>
> Now the question is; would whoever is going to apply this like a
> full-set respin, or just this one?

Bartosz does the application so it's up to him, but I think
it's hard to keep track of split patch series so I'd just resend it
all.

Yours,
Linus Walleij
