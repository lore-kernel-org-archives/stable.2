Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402282;
	b=wA6cysvrLaQdh76cIGblMUzECVk4zSPZlzkSy9lNZnhCDjoQAzTguRduubJaxgJ7O/jS
	 DUC2WFi3a78QkaK+m1gIH2JLMRr1d4BjeeXbyRzeXXbXmeLTyJs0UREZlmbkfXEVHpO7x
	 PmABDaReEyGpW8l4gFBJgFt3/ie4kyLCN17qi/NutFgfk0dEbYWq4qO4wl6wkPik/atda
	 fpu0d4c5wz1wuyNVX/0B5xjEd3oX6I/ap0Yj7WTmDaUwpwhrSzJR3oCLdaeY+KbgyW+i1
	 dSrMTs/71SegGa6l4j/ENxRI6wtX2nQF1qgJsm+0WzVmcE/Xh7GMnR/tyR2c8sNUkJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:Received:Date:
	 From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=vnMMaN/XBjUVXkY2qd8rfSin1ojW5nHtXTx91WsS3pY=;
	b=Qevj3pNxI5jVGE7sc5jvEF2X/3dI2Zs+WemL8ptcxw+lsdoJT2lKqoF2KK2Y43jcbm9F
	 1jotEbJwju+bdZnnvZmR5w37lk8cZcBz+R4xmidJRdc4sPXBG83t17WcDqC2QC2Pwyvih
	 39ZEnAiAqQnLmd0rwM9soBACbsXZ1kM7Yb8PfEAJWV9qIZjAKxdWUCN14hxo9RB58nswg
	 +2D0cqiz9Giafcpf8ouamgL37BQAb3SNAeFsQp/gddzyMa3/qP5n3h+prXpKEYTX8V8S0
	 +kK9P1sWL+Eq3gAictBxQx/PIb8BkOnctk0/7hPSXOIf3HSIxsSnoChtimDgYYDXu/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=debian.org;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5lvs4FT;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3A7A606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 16:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3A7A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5lvs4FT
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so17203665e9.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 08:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796402280; x=1797007080; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vnMMaN/XBjUVXkY2qd8rfSin1ojW5nHtXTx91WsS3pY=;
        b=V5lvs4FTKvvujwEtXAvEa7XQ2lwvkRCFN46FiPqxZZteiGNWTMOseUj1xR1dbEhnzK
         LbW4QPfrRA4SaA8Z4xgT3zd7Izg9acdYl1REDZdw9cn4a2BNgS8/sGy67YEbhId70NxE
         q/WgCcT3rWAszj3IkrpQ4h0Hw7aA1i6kUEhYlvBlR3sys81hq9K9m/oizouEV8aeLeU7
         3hP9kXL5tKsqV4ZVIuYE7Rg8+2vhduW23P8EATHxO7SGmqch9EbXAx4xsj+0oU1Id2fS
         hg8Rc4tcT3Q62tA8MMFlJ7CuywYA7vqqGaSVOUfsPKqLsoIjFY8FFY45XUxd0oqsBOB7
         FU0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796402280; x=1797007080;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vnMMaN/XBjUVXkY2qd8rfSin1ojW5nHtXTx91WsS3pY=;
        b=d56PBKQpYeWKxsBQzIzTIN3qeiaNfbOriXaq0uxJz3y9mbNd1JIJPWq4n83sNNkws7
         L+fkKYOtC1d7ZiR9MnjqyBTIfyLueKomEEScK4xvZVZxObzF5hboANIa9x/ipDS3jpdq
         uUPS6nuINERVTCG/Gv34bmSThlM5pttSga/GKIFA+66FTh/W0BBvShr5Y5jgbvq/UiVN
         CwtkQa0hrJ94KTHpUyDF6O0CK0hu8F49FR4G/0wVXUZ09lwisJVLNCHvyPb405F2AOGB
         F4zCmXG4T/heSU8oexFigCwBVC/xoCPbX8sMVlJCvr2QC6tARMFonYkDiuFbWnAK2pXE
         wm9A==
X-Gm-Message-State: APuU4Z+mrSU9Wt5ETZviDV+WustYljPdCx5gXBrFesAYmOM+eP8Af+gO
	5VV9PxL45Ce18/p+pwpDzVlmlTV8wEPtswFG6HvrzCvMynAqzX2vuDje
X-Gm-Gg: AZFdTZd5ZfVZgBI8zAxk0ytQLh6RJs4hY+1jaerKt099C2h8egRDFWYsvbgMB9A/x6e
	IvxFLrBIm8+MrXnaXVL5bfRgnLjaN7rnMRoB2uqoIQG+U1uBqGezIExQIkxWLRJn6doGNk2fAOD
	KYN7H+iHiCCPVRkhPCOpKgdkgjUWCSPUksf3UFn9jC+CJdb27K4vIUmhB0l19btRzb+4tb58uJN
	ih1pVeKvh95ydy7QeV/xSXNg0iB3Ea+POSmjbXDiJyZd4bqHP6AJfAtzyJE4xYg3sxY/6eD4c7A
	MylqugQenwEjars7UxuxJVOZ72pHqUV0uiqKKHKQgyFcWP+bHjiLyo0jDpa1MQo5LbIwmd8wALU
	DsXiwkDC0YAdZDuNLyFTYJBnu7IQcUO54ycKvW6zLB141S9y5z3lTWVbGJzkTGFS/8Y+lmFAL8D
	6k8ZYPGtxIEPgZGcK2qjyqU8S3jJJyyxBUxvuvZOynuHRMP023jGYYvKO20hhihBlvgvuPpM4x+
	8ERzI7P9dCM5n3+UfAuiI+VqbjrFkneoemzuX/GYqj61wWLzaY/9CJnwDUr+Qi2lTcA1RRGpqI0
	8NwYNPRP3R5j/RdTsvVeBE4VMa2GEhpoFlR3rgmW4NWeRBWPS2b5sB5JExenxCU=
X-Received: by 2002:a05:600c:3f10:b0:4a2:526b:d40f with SMTP id 5b1f17b1804b1-4bbeb60246fmr56196345e9.0.1796402279980;
        Fri, 04 Dec 2026 08:37:59 -0800 (PST)
Received: from eldamar.lan (c-82-192-247-196.customer.ggaweb.ch. [82.192.247.196])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff53b41sm190394225e9.0.2026.12.04.08.37.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:37:59 -0800 (PST)
Sender: Salvatore Bonaccorso <salvatore.bonaccorso@gmail.com>
Received: by eldamar.lan (Postfix, from userid 1000)
	id 6D4C5DC05EC; Fri, 04 Dec 2026 17:37:58 +0100 (CET)
Date: Fri, 4 Dec 2026 17:37:58 +0100
From: Salvatore Bonaccorso <carnil@debian.org>
To: stable <stable@vger.kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Francis Laniel <laniel_francis@npnm.eu>
Cc: Karol Herbst <kherbst@redhat.com>, Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@redhat.com>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
	linux-kernel@vger.kernel.org, 1155040@bugs.debian.org
Subject: Please apply bf57105b00e3 ("drm/nouveau/devinit/gf100-: fix double
 vbios init checks") down to 6.12.y
Message-ID: <axLsZp9QlnabnNm2@eldamar.lan>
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

Hi Greg, Sasha,

Francis posted this already some days ago in
https://lore.kernel.org/stable/20261125111925.8651-2-laniel_francis@npnm.eu/
. In Debian we got for 6.12.y a couple of regression reports, said to
be fixed with the bf57105b00e3 ("drm/nouveau/devinit/gf100-: fix
double vbios init checks")  commit.

The problem is that 2139cb633d48 ("drm/nouveau/devinit/gf100-: try to
avoid double-running vbios scripts") got backported to v6.12.118,
v6.18.64, v7.3.5, but bf57105b00e3 ("drm/nouveau/devinit/gf100-: fix
double vbios init checks") is missing.

Can you please queue it as well down to the 6.12.y series please?

Regards,
Salvatore
