Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721588;
	b=AcMOgX7UIoKZFB94+IsmmJIY30AzT1dpa8Vgzzeze4a+nI/98Q7i5/SEuTbiQYRPXA9U
	 f0oAw/YgyF4bafbECQDF10n0Fe6XPcYP7YU18YUV4nQJGZF4lwHUk9HiaQd4F3okMs4iL
	 O1uAPLRS6NaIMqgMThdw4gMFQ2NV3qc/ypoW9FyGOx4+B6xp2Hxl9vhx4xcNg7orAqFpG
	 EqaXiuWgL9JR29jz59H1plmF6golLP4w898dOL5nDzje63rXXEJ0sVSMvkDvQA83MpIQu
	 8MrzvPoxROIj1viqGC1xw0tmlwIsu5qNbB7DiwsU93D6f3ToQCFuNRcDWi7ciVt0J/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721588;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=XBbsOn9RwehK5KtdEx8vJuZwt8DQw/gozDTApNkggO0=;
	b=GxhrYXlZzIJM/PPI9Sa9NPAYMkSUfBsMKZbHkGQL3z2nACCndVctJob1N2wMYeksIczQ
	 ihUJ0axl/O8/9mdlidhNSZgTRsWTE3WrHh64HDQykxrVnN7nacQ5I8zLU3olFVo0iWQQV
	 iuR+K2zGqIr72qrn9KiZiJ419/4TDQ3hPQLL4fwpDQu3WtEtWlBlxAi5jVFmx1OotynM3
	 qBWTNjvofTeoLh19vahojEXQQw+DXFIfqNoF1zkOnfmFRTaJJY+DiCgyj47aJRC9FXECl
	 JPhF5xUveselDKT2Nq04dQHhRIQgIbjngVrOicpTTEIaWV0hI35ypo6h4sVTucgLO/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kroah.com;
	spf=pass smtp.mailfrom=kroah.com;
	dkim=pass header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=W1cEYNwa;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OxAW+SKq;
	arc=none smtp.remote-ip=103.168.172.140
Received: from flow-a5-smtp.messagingengine.com (flow-a5-smtp.messagingengine.com [103.168.172.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0421C606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0421C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kroah.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kroah.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=W1cEYNwa;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OxAW+SKq
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailflow.phl.internal (Postfix) with ESMTP id 26D8A138032E
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 07:53:07 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-07.internal (MEProxy); Thu, 31 Dec 2026 07:53:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1798721587; x=1798728787; bh=XBbsOn9Rwe
	hK5KtdEx8vJuZwt8DQw/gozDTApNkggO0=; b=W1cEYNwaQp6OqP9dpaYPpmpfGO
	ZIQ3bsnJ7BUmfCvihDkbRE5UUvI5Kp9Ogsunzgm/hAmPaJxNZVEN9qaHEhWWT6Hl
	8TsqzIi0Pu9Di/7Vq34BZkpWRHR99V9ZYGiKUcdqTK9o26QY627Pt+koOL6UEhVE
	NdXzygshLte+DgdodhUGo4cDbAb1KNTvLengs6oD7KKhiivfcWSm26/qOzYaaesi
	sR4eqLOG9UnGr1Pi/cREWI2q1ngGZWk14ZQ/jRmBfpC8hUS8opx4rLZEckkkA/SB
	+SIBNf/owdSJfPiyyVOyLJ1KZYzNwDMgNrRK59ugXW52usHSCjicMS/qQdiQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798721587; x=1798728787; bh=XBbsOn9RwehK5KtdEx8vJuZwt8DQw/gozDT
	ApNkggO0=; b=OxAW+SKq+x1/k4nvajkUufus2sI7BoeCGgZ6TSI99/kksUld+g9
	q4Xsc6ip5XbUhxqyKY9foFhQ/P/00rpBPWZ011orb6cHHCH/rCILNR6NkOtj7bGC
	SoOUNf6x3hKOn39cBG88q1257A9Iqu6HU+aQNlW2/EME8o9Zq0LAcJwLf1H+mL6G
	w4XbkPBAgrOObd/Dj0BuXpjfAJiuvOyM+AKy1oj1S0DZLD4kmMKlhuFo3ox3wY4O
	Nn7bfmj4tV8BMZYFIEUtD2n3iBnjlZbQfgJGAOnEsyVbBeS8fX1MfEK1yVv37IUX
	k1VB6S4fgJ9HFIqvOtWP/zUX9eOlgfcnLFg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798721587; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:OYP68oLQ95m1DBpaWZIbl0soL741lKSc59GohoHDe+7zmvQ
	364XLzzlJ+MWttuPJxhInFOyTN9DDguuh+Q95UNkFnRF1y1qxssDY6ARV02qE+Jb
	wLBaXDbtybXddC+29G8OAwmwW/lnNGTxcRAw5GOXiyiLnF1Onqzv7sm/51om/YYV
	1QoLgCwZSkNM8Bx71owoRAfrx/hKj0st7ch7wc34oGHUgEkMKP45IBqgKq9+b7df
	wjUsO8dRwbsHuke4LZviHWMYBqXMmnjZ2yanQj38Q2Jbwhs8yLPYZGsjv9qlliG8
	Eg8/kP+l56yM/mgbhGNt3CbTvhF7RXASY2YVyiQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:aYutsHBfhIzmRovmc8DtPfmASsfptAd1pzgkwApDiZQ=:7F08INQmGJmZA1TlO0gjk9Tcb6Y+VzNjIVdU01Kfpx0=;
X-ME-Sender: <xms:MlA2a4WKjuTV-M1pek2fdpIsXC5-_LWlVr5s2aKqCTkjh8OmmjC-5w>
    <xme:MlA2a8f3ooqRcA7t3aOdw5hIiakj8CK9jhZAYASmryokR8GNbwTLfpwPR2lXqS4EA
    eDXBBVgzOkLqPVm3Wi9ekr26uvnvxPEOTZx_jpiGK0y8cksCkyg>
X-ME-Received: <xmr:MlA2a5tQTMZFCu-pdHbDkeoTFvagSUHZqmrzfOrneTpPVlZGMDtAmbOzt6giDQGQeQr3POMoyEuo5Hqy9hMTckFceGcujW4>
X-ME-Proxy-Cause: dmFkZTGYvtq0FhCotvUxWdz9/YxK0Xk7F3U4TwLiX6qcFlihYvLU5s8kIDoEkDys9JVX12
    z+Gk8EfS8OpuQHM61GMYDucrhfAuef3zOFM8wSDJA3Fm5qrrgF4N77dNsnkrixJ+4Qjixb
    d6NMRvNBjk9xvjefn96Ll0Zhgw5r0DP2NC5rlkkdtIid0vl+9ZK5UEaBE8j8hPXtJs+uXR
    f9gUqy5Icn1XPEy0hPdis8EHBMnxU57Wb1xtx69cegZNqqS86oaX8gnEcdAVo27YHz5LGQ
    a6H/vN36bm3ufNHQPZNPgSZwAr4VRlvpzHJaTwuepsuWWdONaVLRQi4YlxHwSNGnBrg9rP
    2ipXWsDxAuSPWuIOHVUFnnJNW/r09i/2c0eFPJ6khP0JQgmhgFYjLs32sVe1SrMgsiRMYT
    nSBWKyeXXWBThXeMNn80q8Pmb2/jxbMq7XgE5qGtJIEDWevUppARufi62jiZvmocf4PWrb
    vNv3udA8ro9LfvpipLkzYFhw2sfkkSyqHGKp2pmZqpBI1eDYPtYCrGFSXpQshLIuGx1t30
    ZgaJX9jBv/pnA95orvQLeIvakWHxgDJAZzLWhM4NTs9ygLodx/HIsCeamitWn2JWVc/FK9
    5hagq+3jdvrBRCzZzCwqKQL2KXHACKu3E/KRJDT6rqaNymuCYHy/fJ+UsFAw
X-ME-Proxy: <xmx:MlA2azhLfp9FkFyk4sqqaWqsRNP5vgUuaRJ0GSwkx7bda6sUnLHmxw>
    <xmx:MlA2a_srgn4AIdosR_NU5UViGJ_DzMLcr9-NOitcB-qVpCcZud1zuw>
    <xmx:MlA2a96BLll5p9GFis2IdaKotQivvAOAOEi6___3sCtd3odBgS0lOA>
    <xmx:MlA2ayt7cxzfmw8f_yb7WSfkdBLrMxvaabV4r26OjY8RQWu9nQVD9A>
    <xmx:M1A2a6pjcauhJhB1v50yyVjU3WwIAchrDK3laTCostmxELEWqa0uemTR>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 31 Dec 2026 07:53:05 -0500 (EST)
Date: Thu, 31 Dec 2026 13:52:53 +0100
From: Greg KH <greg@kroah.com>
To: zhaochunyang <zhaochunyang1@xiaomi.com>
Cc: baohua@kernel.org, stable@vger.kernel.org, akpm@linux-foundation.org,
	david@kernel.org, lorenzo.stoakes@oracle.com,
	Liam.Howlett@oracle.com, vbabka@suse.cz, rppt@kernel.org,
	surenb@google.com, mhocko@suse.com, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6.18.y] mm: recheck swap zeromap after swapcache claim
Message-ID: <2026123140-sheep-armed-cbee@gregkh>
References: <20261231104022.165067-1-zhaochunyang1@xiaomi.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261231104022.165067-1-zhaochunyang1@xiaomi.com>

On Thu, Dec 31, 2026 at 06:40:22PM +0800, zhaochunyang wrote:
> #/******?????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????? This e-mail and its attachments contain confidential information from XIAOMI, which is intended only for the person or entity whose address is listed above. Any use of the information contained herein in any way (including, but not limited to, total or partial disclosure, reproduction, or dissemination) by persons other than the intended recipient(s) is prohibited. If you receive this e-mail in error, please notify the sender by phone or email immediately and delete it!******/#
> 

Now deleted.
