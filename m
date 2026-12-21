Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811813;
	b=U0yRi1+gJ5CeiXfSwrxD1jgpuAHvJ4VO6IKe4yQB5RLPstu2lmBEGgvo2is00vVLLLfe
	 Db1MbEwb9Jp+gtZoo4F/xqAsMJ+VRHQJZ2Jtm0EYFLZrR4ZGVyroRJo0/o/Qvi3O0c3P6
	 Z2ka/1NE9H76ymPDN51eGYLlGBn3VJrXy8VWEsHrGjxGYbGb1Jf3zTlVveNXCzC3WU1xg
	 Z6W9Y0Cj+fyKNM0V3OMuM6TWi2AuE3UsWzE31WtKO8grNsQVSMQmIBbo11BBBQ/Xiboe4
	 YLy7MDCB+9st+Ewqo91mEPWebObWT2uG++TIEW4DtzU4iWymZRmPVCYtEKGSdHlwRcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811813;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=PHr/1hFOSz0RBtE22adcSAfebXdLZYZBiiR4eGd1hDs=;
	b=OCE8wABuHSNsYAbzay84If7JwBMDQop+AC1nx01JhE/hzi9G44FBSG71Y94wDnZe/8iP
	 y1NM6tJ0So7WokA8EDyKP00ABJ0P0rblPKTnIQCKebX2kbbBJk40cIjstKLh/B+hDYBIU
	 RRACcCxez9Lr7VzYA6mWZSbvoTJlVTmCYOBvgxGu6XQQRQNzrFeuyh+BGHOm+Txz1l7Wg
	 Q3H2MC2dwiKArzPBmixfsgD55U1K5b5g+peHLhBj5g+ExTXQI6OER98ZA1znuPb+ByZmL
	 jG0QIEhl9NFFUPr/tB5+mBqQ0Y+YGQ69HdNEEyqTq1d4jo1Gk/NUfehFahFS9iOhvig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=jWJXJ4xf;
	arc=none smtp.remote-ip=185.70.43.167
Received: from mail-43167.protonmail.ch (mail-43167.protonmail.ch [185.70.43.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0749606A32F
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 00:10:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0749606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=jWJXJ4xf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797811808; x=1798071008;
	bh=PHr/1hFOSz0RBtE22adcSAfebXdLZYZBiiR4eGd1hDs=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=jWJXJ4xf7wvngwrNktp6X2UdkVZTG6Hk9gWDqw3M+b191NB1BvVVRLc2MCRmiGynQ
	 e4dTRatTkMc3siyXMZuZJxp4QLJ1s4q3fmsgr4tMZJxBIvjsjCTMuIpasPRg3n1FKB
	 lno9XkmJnvWgLPmpCzdPnq0HtlB6CSdmwVBNP7ObQPBZxR6/KMMypVNV13gw2U2jRO
	 QjV2gxLuFqcNgOxZAHRM1LNG9bM40OcO0cxHwILjT4ttji3lsZuheuiK0E5e/4ZrU0
	 EZXzjstFM1qJcjl7HCqc6iGA+xk9J99ebBWb7Sz4RfshDoSlPfZNB0wAu6tXNf1MBC
	 RcRTqz7W2Kj0w==
Date: Mon, 21 Dec 2026 00:10:05 +0000
To: liubaolin <liubaolin12138@163.com>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, ntfs@lists.linux.dev, stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH] ntfs: zero the clusters fallocate() adds before the runlist shows them
Message-ID: <179781179813.3380454.6471133251084987057.b4-reply@b4>
In-Reply-To: <51f19aa9-bd06-43fa-85c7-4c7a66471f00@163.com>
References: <20261215-ntfs-fallocate-zero-v1-1-6f331bc982b8@proton.me> <51f19aa9-bd06-43fa-85c7-4c7a66471f00@163.com>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: de0d81c95962aa416142798c60f562cf39bdd52e
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Baolin,

Thanks for checking. Yes, it needs patch 13 of the delalloc series,
as the notes under the --- line say, so it cannot go in first.

I will fold it into the next revision of that series as its last patch,
so the two cannot be applied out of order. Until then please treat this
one as part of the series.

Thanks,
Ernest

