Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114695;
	b=K4TOVlcYDMkNLcLBIp084O/EfNyVWPe0DWQkc4qodz3re79LKpcY8M+oVvplbfQDETRb
	 0qgIjZk8s2dgcePg7wYuSluCJE4eGeNMz0qciKz4Fn3eVwyap+0gBOG6wxCdggUF2ehll
	 7YU4JtZxQmHGYXI9aoh6PmoHQuyOpbuVQb7xX1MOyXgkVThWRqubmsmSilyD3v4eyJnX1
	 dLhYxQgTut0erBvcakJnItVmT3xif4fIEmndonGwXrcUU4GAd5is6rpqYBeY6jHalSFjQ
	 jN3dgbt1McdfVQezGDorZJoD5zjBw54stIs0Y+LUvsYmjfRZ4Pj/DGKlOBMQCtSsYUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114695;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=z/x/zGBcsQjPWo1HBFw3IJqb2ghDzEwDleZDPMuCydA=;
	b=lCQDjg7WCjbZz5EFEM6de1nSZZJIo2mCI0fm43Ya2EX0VnpU4/4J0yjNfcK5Q9rMJit1
	 DXFMpg4J6zU+CvHyMEXS3/rU2WLtjy/OINm0B4aHszgHcwHEzxezVENf2itHgiLh1Rnb7
	 IFnFBAU1KGQzTFkr7Z3UJjAoTSTpkHQqB0d5sZQhmi1hdpeCpbwMDCOJQpbD6oBu1y6gz
	 0VX49rDy5oTSZ3m1Y0AkyxsVQKvSo4m76VmG9qX94PIJz95mDetA6BL8whnyKpe36mRbf
	 g9pmPBOA8Sd+7uYfNvK4c+MMy30j+WlUV0WyxRTgcckLzddB6t8/JrQaTqNdIiw85ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xq94Iz7g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A13B1606A325
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 08:44:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xq94Iz7g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 402261F0089F
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 08:44:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796114695;
	bh=z/x/zGBcsQjPWo1HBFw3IJqb2ghDzEwDleZDPMuCydA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Xq94Iz7gEMoUKUT0Jh/XjqT9gEbGWkarfPSCog/YenarX+9PhDmpdS00Z6Uizaz8M
	 WJZSQs6H8Wf2A/o20Qhd1bWdkln1wNP+uG89JEgQwoBmqFerZJAB1DQQJoE/xRhKok
	 08nDXmGl5mtqOiW/TUezkHBtqJJxuSkcdA4WztKnCMLvCfO0bCunw9TTQPj81v9hqe
	 lZJCkKIZAhaFT/QCgPavnHR7oonhHdRbgKZQB0gR5oYNeUa2qy15woHq7HhFaLog8c
	 yU5JTiPVWCiFiHzyoq8QzIt4hMpLz1JXbpJ78URe8Z8i/kwpsYMVpzec413OjBgpmm
	 ZF+Eq5WH88wrA==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c17ef1e18cso7476871e87.0
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 00:44:55 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG2cpxtmhI1tI8j2q3Ow6inCZmg3Hjnm+JWgiLZU5a4m7RmDcrj7TzsPoki7J0d87huxC1PHP8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DZMqgojLfhLc8rPeQZ/pAEeErWM7p4WJ46/XrQNaKSXy1sb+r
	5o+EvP9aC5IvknVdLL+kPbSYP8mMhLFdSKZWonP67l1xbYWsh+Nm1bq+gfsTrTs82IVBuvenV/0
	Liyrkop1A/hNj57uNl9KLZxsHcrNFStU=
X-Received: by 2002:a05:6512:1090:b0:5c0:d102:8363 with SMTP id
 2adb3069b0e04-5c1bc842c7amr9439733e87.38.1796114694001; Tue, 01 Dec 2026
 00:44:54 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123-upboard-pinctrl-add-intc1057-intc105e-support-v1-0-f2322a91686d@gmail.com>
 <20261123-upboard-pinctrl-add-intc1057-intc105e-support-v1-4-f2322a91686d@gmail.com>
 <awSbkAjWErc0ac_n@ashevche-desk.local> <CANYHO6qir4Zb9TBG+JP36=tCpQdf+uUiOwv5XurP7XGRz5GnSg@mail.gmail.com>
In-Reply-To: <CANYHO6qir4Zb9TBG+JP36=tCpQdf+uUiOwv5XurP7XGRz5GnSg@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 09:44:41 +0100
X-Gmail-Original-Message-ID: <CAD++jLk3Y0ht4tjVOcfd+T9PMciR3DWgbshmhy7urz+EjYFP2A@mail.gmail.com>
X-Gm-Features: Aa3M54oI7bu09aQzGDtNnk6YPy0FhdREG6bWUujb6pUNm6O7aQe5kULHTmx2T0Q
Message-ID: <CAD++jLk3Y0ht4tjVOcfd+T9PMciR3DWgbshmhy7urz+EjYFP2A@mail.gmail.com>
Subject: Re: [PATCH 4/5] pinctrl: upboard: fix I2C pinmux-select set CPLD GPIO
 OUT not function mode
To: GaryWang <is0124@gmail.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Mika Westerberg <mika.westerberg@linux.intel.com>, Andy Shevchenko <andy@kernel.org>, 
	Thomas Richard <thomas.richard@bootlin.com>, Daniele Cleri <danielecleri@aaeon.eu>, 
	JunYingLai <junyinglai@aaeon.com.tw>, Louis Chen <louischen@aaeon.com.tw>, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	BillyChou <BillyChou@aaeon.com.tw>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 9:39=E2=80=AFPM GaryWang <is0124@gmail.com> wrote:
> On Tue, Nov 24, 2026 at 4:01=E2=80=AFAM Andy Shevchenko
> <andriy.shevchenko@linux.intel.com> wrote:
> > On Mon, Nov 23, 2026 at 11:16:17PM +0800, Gary Wang wrote:

> > > Fixes: dca2f73cf19f ("pinctrl: Add pin controller driver for AAEON UP=
 boards")
> >
> > You need to read the AI slops, test them and add your formal SoB.
> Tested, but I'll check AI slops than add SoB.

It doesn't, because AGENTS.md in the kernel tree tells your agent
*explicitly* not to add a SoB, you're supposes to do that *manually*.

This is one of the ways we check that people actually read the code
they conjure.

Yours,
Linus Walleij
