Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798125971;
	b=TUUw+WYHZtV7Dgf+O60m5zxTqL7/lDXY188PEGmp07vd7wP0E4dBgcIql3H5qN9KHbtN
	 Aa4vvFkYgRB92Gf+jdW05PUK4Km3JM5DKlbZZHOFd8xwg4Qp/D7HU8XCG96UzPwYPodOb
	 nC4aBmZvtzpo2OuCLwJbfxhrstMSiwcry+bo7+VA2MwwyjZ6d2SezCscdxYOjMYDysbUL
	 bwL+/i8zKBwUQKRNcv9Tp7eWwIGyoAEj2GbGx4ce0b6OkMHOSxY95RFOJZU2HueKSmzhS
	 3ItttRHe91849KbL7tPhqk5+yex2f0b7PMVos40iPpM8g4xymVXcju/Ta/ESYcbQ7iA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125971;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Importance:User-Agent:X-Mailer;
	bh=qakzeBlev6WWeB5RZNhyeRAzUGhV9dSV2FM574dzgU0=;
	b=emo8gqo8P6m2+CaGXswOoXvdpX9hPSf3ecr3KDu/9USKxRs3vx5fa6evK0RgU7TVmNQe
	 14kIlLEo/KzC/B8zfYnilWIqva9r6NxpB8X3heU7stfFV2h4+sxvTFAvs+pcPWgsd26wQ
	 0Z9RnUrlurJunyBOA9L5RKQZmFd5e24Fd1TbiLNtJEYtxYYI0qwV1R51sxgQMHKwyc7K1
	 u/jUVhP9Djqh+wfBPS9wdbCNCy9MArwsfWh9NAMNlD+77KmguIrZKGT8T9VGo4EcGrLgU
	 P7HTS2AiuidR6EblkNImGICA5auCSgtbmev+jsRELmbp5247nyzT4wm1/nxASnblIlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucianonery.dev;
	spf=pass smtp.mailfrom=lucianonery.dev;
	dkim=pass header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=MKlbvKky;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.13
Received: from sender-op-o13.zoho.eu (sender-op-o13.zoho.eu [136.143.169.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC79606A31A;
	Thu, 24 Dec 2026 15:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DC79606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=MKlbvKky
ARC-Seal: i=1; a=rsa-sha256; t=1798125957; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=F8ButXZ70gC6DsFjCX9Bc1VpZ49kubkq7U4v6jIq7r3rmxYxk2q/DJgEciNZ3NxfUxfZ+hH0vTnATVMV24ChXj2atqhLCFioD0GGr7e5d39vpPkqz72QdOJPscuI76tavq70ktHSnb17BlHlNiDaiaeqTlXPNPhdeQTzkE0hFJs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1798125957; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=qakzeBlev6WWeB5RZNhyeRAzUGhV9dSV2FM574dzgU0=; 
	b=lb2iQDxvlfSM5qvFOEzQwekGCcRWBtQ3YSwWl6jmT7yPNYRHhkWiAD9sOApVt7vb/SvW/awT2FDMbRBDm33IuyK0uQvpRo9xZaSjaLQj9gv+LsCunF74zcpGzaY0fY0TM51iJtb1rv9whSl6hYSffHLnrtNukHas/lim/2mRY9c=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=lucianonery.dev;
	spf=pass  smtp.mailfrom=luciano@lucianonery.dev;
	dmarc=pass header.from=<luciano@lucianonery.dev>
DKIM-Signature: a=rsa-sha256; b=MKlbvKkyvC2dF8riBti5xjyWnHMg0Q2PxZUIfgnsdvhVLmaild6kK2iGqv/sZqFoFNS3KEi/LivntAhpT/qeC/brDgMQka8Y/1dDCx0vUKy/telS00krYEN03Cd2lz5LqxtlkZ4CYfcEGLdJoVJGh3iI89T8ExvF/Bh+6fqT+c8=; c=relaxed/relaxed; s=zmail; d=lucianonery.dev; v=1; bh=qakzeBlev6WWeB5RZNhyeRAzUGhV9dSV2FM574dzgU0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: from mail.zoho.eu by mx.zoho.eu
	with SMTP id 1798125956952154.4338466277071; Thu, 24 Dec 2026 16:25:56 +0100 (CET)
Date: Thu, 24 Dec 2026 16:25:56 +0100
From: Luciano Nery <luciano@lucianonery.dev>
To: "Justin Iurman" <justin.iurman@gmail.com>
Cc: "davem" <davem@davemloft.net>, "edumazet" <edumazet@kernel.org>,
	"kuba" <kuba@kernel.org>, "pabeni" <pabeni@redhat.com>,
	"andrea.mayer" <andrea.mayer@uniroma2.it>,
	"willemb" <willemb@google.com>, "horms" <horms@kernel.org>,
	"netdev" <netdev@vger.kernel.org>,
	"linux-kernel" <linux-kernel@vger.kernel.org>,
	"stable" <stable@vger.kernel.org>
Message-ID: <1a2a8a8af4b.64f3cc4b198297.8030445854381119005@lucianonery.dev>
In-Reply-To: <ad13570e-f560-4312-ab80-135707daa7b9@gmail.com>
References: <20261224103316.1996102-1-luciano@lucianonery.dev> <20261224103316.1996102-2-luciano@lucianonery.dev> <ad13570e-f560-4312-ab80-135707daa7b9@gmail.com>
Subject: Re: [PATCH net 1/2] ipv6: ioam6: fix entries missing from namespace
 and schema dumps
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
Importance: Medium
User-Agent: Zoho Mail
X-Mailer: Zoho Mail

> You beat me to it, had this one in my queue for a few weeks. Thanks!

lol, thanks for the review.

Luciano


