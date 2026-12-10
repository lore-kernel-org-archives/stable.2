Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936876;
	b=GiaZTMYJVdZHW8PXjQyvvl/lwARWYqK/UfspIdjvtWxqioU122tJEPeH36oN4zszSO+2
	 OQgnxZVA+calI3/L7m1TVJhlyaAKt3ynrN2vZAUQCKf6Ug5noB0QL05Ttcj1OBvqohJbI
	 QxCNViSP3ge1auv/+LV4rG3U1tsqomvrsg/QZzPl/61t5kGCCLKGIiikr+y9lBHNVOLaM
	 6oManiujQYDbzlNGi89TTqBa7JhPoQ7C+xzwTijEEzrAHTrz0Oy5ODRR5sFaOyakNu4ID
	 XZJdr7xpr/BrP4d+BNe9zRSnuWM2zls3I0TbQyE88AH23Dlisji6OOiKeITPTo+7YZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936876;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Sa6EGDxuCm1lepeaD4niM4P4JlUwp52iZUxohc26AWw=;
	b=c5vfFquhm6HVlPRYyMyKhxdEGZl+np1kkMnTNiLGabayWTDSrpW8vSEyyz/KnhyDNXZy
	 AbZ3ykqmzxWHxrCp9jtV+F0bjFe29mvtLKv6uIkwVSVrMHh7YnWdZoTcu13qpIFtpDMGx
	 oYsY49hVIvCKBDYME2eKzOzdeNj5WAwNlbT8ueG6DxkgQdmDXQIuYAjKH5l8cTxasKY+E
	 EtTddse+njf3EWfeksFYECkkUsRHJuvWmrGOddX9gyqOwsmJnFW25DZ5XBP9o5hG5iy7/
	 Ntaaf96JFVPqrbpiTQkXqnk1Jsj8zHfW7XT2tXK0uJEneeBmHwaXatM98ZdcYv2Htsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTxPFhMQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E47F3606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 21:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTxPFhMQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA5521F00A14
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 21:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936875;
	bh=Sa6EGDxuCm1lepeaD4niM4P4JlUwp52iZUxohc26AWw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=iTxPFhMQ3/qVpb4D6pmlRzpUzz88m+FlriJATM8TJ9sM0IT2Q/Do19FdCo3u78Ps3
	 EASjS7wGUMIYwo6IJJlwhfhkG0RW/K0yahwdxv6zoT32ankCOVHWN9UKwUSBClmleI
	 ebMJbDQGgHgjecbjdFSTRa+FO0Q5FlZ1HkcwEgki8sBot8xl8zop392idRbTUePYjg
	 LvfAczcNGBfYgUKgSCNOP9D/EmswNcObItTFt3Ij8kFdjkeLtgGJcULWGCK8jAi3Ky
	 wGgxnLkotpGPW6/GA4rQUwnxyE57mUdwe/p+/JLU+lACcLi29CgnAOX7EmegEEzvNt
	 sFIPK7X7F67Rw==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3a7a72f4fso117309e87.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 13:07:55 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFLjPKR9P1LjUifzhmrljKLHYU3jQV5y8pYPxe//yM0YuqGWD6hpQ0/mWx5UH0TV87rl7c6Dgo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVBCnkqY/jXfd02ALFfI+h0/owDpVZjIBx9zNclpFyGrYxzbj/
	U/5SCvGJSOV4NZWy9wbw2o9dTbPFRpwjE2T0Ps+rXEKDndDGfbIj9v/LrxgKBCYc2UYBD0kJ9Ki
	8huUBxY58i6fdk/u+JuAB5Qk1QQ2MQxY=
X-Received: by 2002:a05:6512:3da5:b0:5c3:80c9:2b91 with SMTP id
 2adb3069b0e04-5c505535db5mr106382e87.54.1796936874413; Thu, 10 Dec 2026
 13:07:54 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207223258926oB4WQHOpqHfx3OoF5FHCW@zte.com.cn> <20261207223305818OU11h_NnBuRSj4B99kmkh@zte.com.cn>
In-Reply-To: <20261207223305818OU11h_NnBuRSj4B99kmkh@zte.com.cn>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 22:07:42 +0100
X-Gmail-Original-Message-ID: <CAD++jLmgrBXUgoHrc2XHd=YF=tWFV+Y-rVfY6AW74mLecbbgqA@mail.gmail.com>
X-Gm-Features: Aa3M54roYtal1yBClUpuIH3iB98PDamRnUJVO4WuhSVfgy0UEZmjDoKbafaVvE4
Message-ID: <CAD++jLmgrBXUgoHrc2XHd=YF=tWFV+Y-rVfY6AW74mLecbbgqA@mail.gmail.com>
Subject: Re: [PATCH 3/4] mtd: afs: don't count hidden SIB entries as partitions
To: shao.mingyin@zte.com.cn
Cc: miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com, 
	linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, pengpeng@iscas.ac.cn, fthain@linux-m68k.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 3:33=E2=80=AFPM <shao.mingyin@zte.com.cn> wrote:

> From: Shao Mingyin <shao.mingyin@zte.com.cn>
>
> afs_parse_v1_partition() returns 0 without filling the partition for
> footers it hides on purpose: the System Information Block (type 2) and
> images whose information block or data pointer lies outside the erase
> block.  The caller still advances the partition index for every block
> that carries a v1 footer, so such an entry stays in the returned array
> with a NULL name.
>
> allocate_partition() then calls kstrdup() with that NULL name, gets NULL
> back and aborts the whole registration with -ENOMEM, leaving the device
> without any partition.  Only advance the index when the parser filled in
> a name, and handle a v2 image without regions the same way.
>
> Fixes: ff827b4e8d36 ("mtd: afs: factor footer parsing into the v1 part pa=
rsing")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>

Ooops my fault.
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
