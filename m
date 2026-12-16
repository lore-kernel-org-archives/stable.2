Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440732;
	b=DZE2CQeQFE8URptORySxedYEB390uPFnNAWvNwb489w2tuvJxn57Cy7VLBWuQ+Z3IMEH
	 BlbtL6Gajg1OZmpYejqdNo+gJRSE2xHPSBhnWJzlykgNP4FXolRO6A+VcAXIZ5TKHWP2v
	 ImCqVoKroWRhG9/fq+Go1LZyWD1urpe1ISXWnyzhcaNF/Yh20IBH2nGBuygYkh4QmQxsj
	 vcJinOr+urYl8s0u9k/14IBcZcLjxWzyISePgjy0X8ytO67HAaYcW6GqAmHD27q/Axdwt
	 35hxjrpmJcY2EVS41RV+Lcckyti7j3UiFFfcGYjsEEvR+TMepQXojOL4/75R9UerpYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440732;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=qHbIpCx/+QlFrZ/L4Qxnxbsg9IMxVHHh0px16/YD9b8=;
	b=xc3SI4ytH2CYGCsouDyb9bDYrR3WOnV6UGo+e+uXKrfyM2lgMcJWkpwMAJZ6cUt+JxuP
	 9cv4vSg7S5lJ14Ayl9uXlrf+LaopXh1RYwSD+nqR0zMJ+RjuGwXCbEoaucmGRZGPzr7w3
	 /avF0Zdtf9xu93d1QINBgdJDRHDy9A8ndnkvUltizj2W0CSa2qzBSQEW76YTy94g8q39C
	 0jWa5wKrsVcHy8A6yhvfa65elZI79Oa9TDniKGPheRfRoXQRFiRExvZNFeqRw2Ep04Ao8
	 /r7Wr4uKiKEkcPwUM8w22vrZvUyMH54ipplx02UHLyqNIxLDh17XCup7rnCIItvdVqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=flkTZqO3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D02EF606A324
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:05:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=flkTZqO3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CA681F01571
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:05:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440732;
	bh=qHbIpCx/+QlFrZ/L4Qxnxbsg9IMxVHHh0px16/YD9b8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=flkTZqO3LlBIkAWbchrQLskKzXerWT56b9EAHPesU0dt2HteMJaKaBlhNzhQg7xsL
	 dXsI6sSDRofrr1VSIkmMCVa+Vie6J1ijDTgPGtt14UjnTTxoLs+LE9eXCJYTeB7KOt
	 qxBxKR4mbjBMnKhT5SZ/sL3oe4H8dzGjx5obttSw3gyOhGkLF7xHJhzaCKqjymz7/I
	 nI/p/37SDNLmmQbRzrCC5YiUclf1znq2fkFDjmdH20/wsQFY2WuNPWl/UGrHdZUfgh
	 b6Qkeetu3lG69dPPqVWGZ4xmRLqEtj1lZB6EY5VYpmPnwwYQTi42LMoySvdj0us3zN
	 ww7yUXiHZ6x3g==
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c4d28f75d62so325262766b.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:05:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE2xBhkjk3PYYqwDvCy9h4OppWBKueQxTl1ER3sliYGJIkfrpoIRT838huE8utkbJmKliaZ2rQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfy6a4UlxIeCBc2tEMOxh94OQyDCK5yrpDzTg2ZeyaECAazaIx
	twFzSE+RcJvya+xSXW9UrBHdVeKoo2AVcLr+IYK6KtkRY8AFJnvpwrJe+E86/aAIWD1g3TGyIl6
	NyoslE8MnSv+fenL0U1aI2+FWGI+4G20=
X-Received: by 2002:a17:907:7290:b0:c55:6b54:d327 with SMTP id
 a640c23a62f3a-c5675187cc7mr237574566b.24.1797440731570; Wed, 16 Dec 2026
 09:05:31 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216154455.2928575-1-shakeel.butt@linux.dev>
 <CAO9r8zM2iA0x8yHbpW+3=6bO0=E0QQ_Ka2n+uDUU-w68db1hhw@mail.gmail.com> <ayLEDoS37zHr3qJ6@linux.dev>
In-Reply-To: <ayLEDoS37zHr3qJ6@linux.dev>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 16 Dec 2026 09:05:17 -0800
X-Gmail-Original-Message-ID: <CAO9r8zN22nUSBYKdtPmpp44CJ8Wx2KLDPCRNyet9SM4=wW=5bQ@mail.gmail.com>
X-Gm-Features: Aa3M54pOEGUYt-StE43ej6zdA4Gvrwm1RF2QxrkZwOWi2pcKSIl3JpjhTXyNv_E
Message-ID: <CAO9r8zN22nUSBYKdtPmpp44CJ8Wx2KLDPCRNyet9SM4=wW=5bQ@mail.gmail.com>
Subject: Re: [PATCH] mm: don't disable IRQs for swap cache removal in __remove_mapping()
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Vlastimil Babka <vbabka@kernel.org>, Kairui Song <kasong@tencent.com>, Nhat Pham <nphamcs@gmail.com>, 
	cgroups@vger.kernel.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Meta kernel team <kernel-team@meta.com>, 
	syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com, 
	Masaharu Noguchi <nogunix@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> > Aside: I also wonder if shmem_replace_folio() should be disabling IRQs
> > while locking the swap cluster.
>
> Yes, shmem_replace_folio don't need IRQ disabling and even
> __folio_migrate_mapping can be converted to not need IRQ disabling. Let's do
> this cleanup after 7.5-rc1.

Thanks for checking. I agree this should be done after 7.5-rc1.
