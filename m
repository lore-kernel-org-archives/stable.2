Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423261;
	b=afMsl9c8L2lxB8hPkAQ11w+ivuHgNnVzLeKalPnJJb5/xoXAplQ911lmoGORczeJAAtP
	 npHvy5vwQpLhU6H8Q7YuighDbJcuKdy3/w8MxRYDJrQbhgrPC/sUxCUIoNEu4BTClcukQ
	 Mqcq6EbRa4a6Eynocnm+cE7F4DenKKF3WYL+YJJy7n/c2+abCXfBumtjiNmni3W8zz8Mj
	 yXSdtL6Rlz6Yvalu+oAJOuxNhQbuwZ+TaD3vy8EPSa6A6MEaWvbPzkq1P40IUvWh1t4OY
	 m0GQed04+FlR0JDG7Foxaol7xxEfFgnM5ZxlIphXnBeOglJcdRQQDZ6wIQLY2WbZf1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423261;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=x2WWOX1+XfO1BrQJeifr3QcMzLsGdDX9Q7wuAXYLx9I=;
	b=sReryLSZCj2vMWQMQLiD+UM4Wy9vXtQm2l2xJGENyxe/DyFA9Ik8yf3Snee0YCSTFAsT
	 rYbTgqFpmOTSkI+PP/GSDiYN8TjazfR2piAWG/u8ivXSsGeLEmrgVmyybrsqmsCxGxpMf
	 Kwm6PAAO1dtu1+fYWdF5nYbsTelDDrV3u50sO6Y/Esb9H1HTB18u3qDHA1hr4YtQvkqqO
	 V2LlTOu7pzed+viadAOdb3Tl/PFv+zNviwHK0w3KNyXG/doJ01fWH8WCPymJaTfo1pTHQ
	 IADOg/OQa4sZcFjOtpTTishX+LjStHEOEGnGDVf3lwnJ37qiWO3tntEYkbiYdfc3w/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aPSUnwLK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D95606A331
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aPSUnwLK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB8251F01570
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:14:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423260;
	bh=x2WWOX1+XfO1BrQJeifr3QcMzLsGdDX9Q7wuAXYLx9I=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=aPSUnwLKtjsgiderWSEr8wZzsiROFaq1RbCoVbuEJN7BAKiYEngNVyioZo3pLd9Zg
	 uDT9qohr8jp61l7LqeXHQ1YPah9xDs4hmbucy4FIVIZvTmKUB0x+QNlxsbLZR4VM55
	 V3dRjo0725bXfnhIHU449VNzUx7QQgbmUXBFuFB7iRqme5LCwi+YBmK/cxsa3N4Yom
	 YAVl/1dTNWPk9z5Ow/T2JTtcopzrSquYWgfq7YVcC5C8Jc0BzJdlchb/pF9sVFLTpH
	 bz5D6kzhseCIKQEEZTuCrCBDu3azcqcGOv4RipQ/K9yH9Cy122dxkVX0iXKOab3gcJ
	 UVFUPZM5k720A==
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-486f013db83so691396fac.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 04:14:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEYHKVR+opbp/cuImI202sQWy3f0i0+317L4UC4o79N6bDJuxds2eM4vL1PYEYDQgx34Pewo6o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwdALIabDQu2atVKFdP25gdKYhOoGqFmaGs1CJ0bGsTiRLXroE
	wGyT0VYNSADH7oVSg9qgLb5rHVJZqM6UeA0W23GQBDq7ofShmgFy9X0NKwb5B8BNdidO/yuXBgk
	VMc1EaZ66agEk6k4DxYEUHz7WKxGZoBw=
X-Received: by 2002:a05:6870:1b10:b0:455:d4ba:1dc6 with SMTP id
 586e51a60fabf-508bd78bf07mr2455923fac.5.1797423260222; Wed, 16 Dec 2026
 04:14:20 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <QDISC-GOIX.v1.r0.20261207120449-1@mojatatu.com>
In-Reply-To: <QDISC-GOIX.v1.r0.20261207120449-1@mojatatu.com>
From: Eric Dumazet <edumazet@kernel.org>
Date: Wed, 16 Dec 2026 13:14:07 +0100
X-Gmail-Original-Message-ID: <CAL4WiiprY9OzFDBwH3ZW4ZJ41rL3Cah9=GEYokmaHF=nsJW2mQ@mail.gmail.com>
X-Gm-Features: Aa3M54qdrCVFV83QQLDe_UAT3cHMT4FdpDVcb9dCKy9e_iZYIfBEMyxRNPnwha0
Message-ID: <CAL4WiiprY9OzFDBwH3ZW4ZJ41rL3Cah9=GEYokmaHF=nsJW2mQ@mail.gmail.com>
Subject: Re: [PATCH net] net/sched: cls_api: drop the filter reference on a
 failed delete notification
To: Jamal Hadi Salim <jhs@mojatatu.com>
Cc: netdev@vger.kernel.org, Jiri Pirko <jiri@resnulli.us>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Vlad Buslov <vladbu@nvidia.com>, 
	sashiko-bot@kernel.org, victor@mojatatu.com, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mer. 9 d=C3=A9c. 2026 =C3=A0 09:16, Jamal Hadi Salim <jhs@mojatatu.com> =
a =C3=A9crit :
>
> This is a followup of commit 7d5509fa0d3d ("net: sched: extend proto
> ops with 'put' callback") as reported by Sashiko.
>
> The issue:
> tfilter_del_notify() builds the delete notification before calling
> ->delete(). When the notification cannot be built for a reason other
> than -EMSGSIZE, the function returns without deleting the filter, so the
> reference taken by ops->get() is never dropped. The filter and the
> actions bound to it can no longer be freed, even by a later delete.
>

Reviewed-by: Eric Dumazet <edumazet@kernel.org>
