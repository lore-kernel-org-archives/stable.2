Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937116;
	b=cDtE7Aepkr4ciIikjI9F7S0MXEsoE/lCpsarUIWa10ELkXDFdBLO7O4brOt3nwyMN7rU
	 G+GHHsnn1uVhFGZY+081stoTHSuCFlr0x7jlIPjo8BmAejNc5NuPHPjfNV5pN3sSUDjrX
	 RQnOo6jX3Tovh62R7Zt3nKH38hcTpz2fXynFSlrSnwy9fE1w5u8p564MyQoBpu45lCXJ8
	 lSaJPPN1/7N9JoIYjushWld3+3dcUkfqjqkjueQbluQjxRcyaYkUzYJ5yqGUfd/kho5vt
	 X1cDT2BZnnwxiJNJ2PcDlWG4eHTwgDYmKF/vvP/j2RXZscdybCDYxgZ/PZQFMAFmjxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937116;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lFnScWIkmFyZ3hjVu41izKo2Sy9DfRbZiVpYLLL6FSA=;
	b=Uy+RPUn5wniPIEXv0eJKpivgTqYtNSS0gp+rnjqk1ErI58cOMZLE1pLg55dW7WBrrOmx
	 YPeL0vE5XrpLWOuevhSLJ0gEou9M+aFAsZnrSOWHHIfYvEa8bqgDUHc0uJKEimUH9XpB1
	 O0GMc/mQC9Uo/+4qnmjHXPKgtuq9mnj/ezaK571XdY/NNQxn0A76poIJfvyhRYqw2+L7A
	 sLVVF9eyTiLUrCLcYzEmVOssnUaAUFrETGaEgV8UD2p7Fk4hlvzKPk953h78PmNG21z39
	 WDAVsn8SuVOJVAMzTQxc4TKvrtkW+bHYHzX059/19+I/41v8ZOZ2/EWfMDO0xRydy/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SzkrYhVx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F361606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 21:11:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SzkrYhVx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67BF21F00A11
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 21:11:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937116;
	bh=lFnScWIkmFyZ3hjVu41izKo2Sy9DfRbZiVpYLLL6FSA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=SzkrYhVxpssaqGX7vmPip6UI7RFdkWbJV5Hh6hKMowNlJcM7K0/sCpQHUdtMP53Nf
	 487MJs2o13tHqbPVZWe+OtcgWKUOYCjcT1oQQCJ7Q1hpjYBjT3VeqEl50wqwCEcgc7
	 F3RGPYMteVgrvgTAPqSC4NLy+ZzwB+OZ4upbKv0+JqjQlhS4vgsQ+uq4jS0rt/dD+R
	 jWUDznR07W/D/cn4CmLHZCK/tt03bIHCq/aiidJuyqPubW7wstbQiHGsx8H7tfbv+V
	 SI1iKndM1dnAGfdeRq7NFEml00A8z2vtjoAPoz/boBXLH5pYb1uVM4PDAqr+7axU1s
	 GZumhA7b99TbQ==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3a7a72f4fso119708e87.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 13:11:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFWv6KMuZvoXkgfNkoxZePTGKofcR6zhHIjcr0ZNDASPzr/VZmxsYqz4IW+dqXfDh5Qz07fEbI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLoO336JD8CC1/ULG6AkBsSmTZTgrRDC0c8+IN4whxmAwc5TLh
	Y2OTLDQHjaM6lvulbu8zU7A01z9IP2YwQLHB4hPy3tBVJ/guE92wHipcKBVhKJjkyZ0w5OJ2gr2
	ZcR6+xbHAFZbk//itba+wpguCNefx4Es=
X-Received: by 2002:a05:6512:4017:b0:5c3:b25f:2c36 with SMTP id
 2adb3069b0e04-5c50556281dmr91408e87.66.1796937115221; Thu, 10 Dec 2026
 13:11:55 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207223258926oB4WQHOpqHfx3OoF5FHCW@zte.com.cn> <20261207223308118bRGC9GnlHONX7K5EDzR--@zte.com.cn>
In-Reply-To: <20261207223308118bRGC9GnlHONX7K5EDzR--@zte.com.cn>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 22:11:42 +0100
X-Gmail-Original-Message-ID: <CAD++jLne=t6Off3pj5SoWNsdsoYcMZihHvhNFdduYY59Ci3Y8w@mail.gmail.com>
X-Gm-Features: Aa3M54q3VSuQZaiup1NHuVfsqj8dOnxSnALGIWwgfuZI6JDg5Z4bqGr3x5LayDg
Message-ID: <CAD++jLne=t6Off3pj5SoWNsdsoYcMZihHvhNFdduYY59Ci3Y8w@mail.gmail.com>
Subject: Re: [PATCH 4/4] mtd: parsers: redboot: avoid NULL dereference for an
 empty FIS table
To: shao.mingyin@zte.com.cn
Cc: miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com, 
	linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, pengpeng@iscas.ac.cn, fthain@linux-m68k.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 3:33=E2=80=AFPM <shao.mingyin@zte.com.cn> wrote:

> From: Shao Mingyin <shao.mingyin@zte.com.cn>
>
> When CONFIG_MTD_REDBOOT_PARTS_UNALLOCATED is enabled,
> parse_redboot_partitions() dereferences the head of the parsed image list
> to add the leading unallocated partition.  The list is empty when the FIS
> directory entry is present but the first slot of the table is the
> 0xff,0xff end-of-table marker, so fl is NULL and the dereference faults
> during boot.
>
> Report no partitions for an empty table instead of dereferencing the
> list.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>

Thanks for fixing this Shao!
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
