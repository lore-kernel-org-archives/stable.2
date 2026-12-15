Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306965;
	b=V4csNxQ0L4AVC5ZArkHlcRov331Wv9zg6Iz0VZ/BNs6exGW/TFAZZTFAh2RLSNkj/+3j
	 x34bC8JZOfRTLaXkCioxslFg6pHYIUIm4dnREfU4W9OITrEhS5o4BVDwIDRJPx90qRGqq
	 GMjr/SRarpyhgIONxV0AMQq+dJDF7hoj6+4rKGXiUCvdoeChUjvOUV4AuspW/DAOtye75
	 jWHw6uNQpDW9nkhYNeLGYNoG3VHTiE3VrPCADIPBuOzwwo2xywyyWG/R/L5xq60Sl4LwF
	 o/RMiUD12Bf5mBzuuBQ2Vp6kBoZ3vKDZYnoEJIygYmGFWZvPzG3J4k/mMrfdwjZCvDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306965;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2/ultNzC5NsXt012yuLYoqC7j/eJrEVMdZyKQNRCgSI=;
	b=reJQ3V9V6CZVOCKn4Ksm/BVnGF0UKzuM7JVN1rfqQonUn3il02xJo9WXiWJGVI8c/5bP
	 iKnxUkqidr5rT8HB3Bl7yIbVu1ilboV3Pg0ib/lY6SxTOWuTv0+fcDHUS9rZ1msKLpPAu
	 7o8rRmLKTue1svb0qLvYV8CdDGHiKSCiLfIYkJsowvvx8jGgMMrLTYtyseZEZI1pVOto9
	 ubeTabNzlD2I97cNqLnoLjlgPk9PsY+KuaeuQOBN3qV6sqFXVbV9VK0uOwSPSJ+TIpJZV
	 PQwgk84CcL4hN/Wre1bGu9B8ZY3Z7kbrTtC4uQv9JnYnvjvUKvadZ2bE5UJTlXwGj2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTdEu5ms;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CAE2606A31F;
	Tue, 15 Dec 2026 03:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTdEu5ms
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C23FB1F01564;
	Tue, 15 Dec 2026 03:56:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797306964;
	bh=2/ultNzC5NsXt012yuLYoqC7j/eJrEVMdZyKQNRCgSI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RTdEu5msYDlSJ5v4fiSVdqeeQGqpNZrQnjXBZ8BkMB7MksPd9JHPU4VH+4GV0QV3Q
	 OAoRrnnV/wThxjJmjzZo/qTWZCjc1CxC7FufN3JAWpt7sb5a7QNVU5Trm18x1prEjc
	 f3fQASlnqqFJknRQzFY5mjXNx2B0K5NiL9cyEX+1L+SNpdknSaHhp+H8f6Ea6TH7xM
	 ZCQcm+C8hQ/+2HvnJyGlyDQWe3AxpOFs+JPynGtARMetKUrHeHO0kCq/F4gx/7JPQu
	 5wFK1qpuFmQcf/x28kXbouNlcY1S89mQU7kHG5xBrVxAnX+Ts2PrDfasEJIWCqmPYS
	 zeTtW9uq6Mqxg==
From: Kees Cook <kees@kernel.org>
To: Nathan Chancellor <nathan@kernel.org>
Cc: Kees Cook <kees@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH] lkdtm/usercopy: Avoid unsequenced accesses to cache_size in lkdtm_usercopy_init()
Date: Mon, 14 Dec 2026 19:56:01 -0800
Message-ID: <179730695788.3544603.6969888252381879428.b4-ty@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261114-lkdtm-usercopy-wunsequenced-v1-1-d9f288701932@kernel.org>
References: <20261114-lkdtm-usercopy-wunsequenced-v1-1-d9f288701932@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Sat, 14 Nov 2026 21:37:31 -0700, Nathan Chancellor wrote:
> After a recent improvement in clang to warn on unsequenced accesses to
> volatile variables [1], an instance appears in lkdtm_usercopy_init(),
> which can break the build with CONFIG_WERROR=y / W=e:
> 
> drivers/misc/lkdtm/usercopy.c:431:9: error: unsequenced accesses to volatile qualified 'cache_size' [-Werror,-Wunsequenced]
>   429 |                 kmem_cache_create_usercopy("lkdtm-usercopy", cache_size,
>       |                                                              ~~~~~~~~~~
>   430 |                                            0, 0,
>   431 |                                            cache_size / 4,
>       |                                            ^
> 
> [...]

Applied to for-linus/hardening, thanks!

[1/1] lkdtm/usercopy: Avoid unsequenced accesses to cache_size in lkdtm_usercopy_init()
      https://git.kernel.org/kees/c/aea729df56c2

Take care,

-- 
Kees Cook

