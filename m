Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829851;
	b=sTk9eyyt6r6Eamvu+y2qZadJuD6NmlkZsKSBxwtqHVI7HlMKHzWndFq6zEMiT4595NKd
	 0wuCv1ARZ9uzlGUWfNfxf4riuUEMilAz13Q0+ZFnan3aur5WOt/kvXy9QEJF4RnysO9K9
	 p8afmvoYDlsiLo2IblVj2m3Qxcgt+edBXK2taSnSEWcOn7VTorvVi1AnViRLSUeNUsDaG
	 cMWH0Um1Uw+SbxPIFBuNGffKqsmjs4XZS8bDsJDOby594D6oSPOuBQsQ2fSLHdnIbeeIK
	 +V2fI0TVva+XsnFuTthB3fDS72iyW1gIhNaZmJY+yCrk7DWzrJ7LTnJw62z8TLYtbmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829851;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
	b=IHydQnfM1EV13O6Yxs+s4W9Y85uD78igTqLL67M/btEoQEpSFQilITBKFra0wNLCZ9V5
	 Xl3u39eIdefuHrntUju3Ljb0gVdIAYZVN2D7dA5VqAAKYPD9+XJRlBVQzh6Cdb8VZjrs8
	 gc2h0Lfgq9hmYh4FsJxpsg6uqU1Tp2sSi+3uhulWnYBROlcQmwb5hCKe2OE8TCGzbLTvI
	 y9jLHH5I+LyH96ZM1M7e2iolX6pADPY+9BmPI2Cv0StoPEDQeNZaN+PHFAgWiGBO8KLwN
	 2hOn09VcsHsOpUhVSeHmnJgO0AvQZslyIANxuDPSzNW0iQoGUikRIE1iuL/fORubtKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gpdK9s8w;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OqxJU31L;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A0C606A69C
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 15:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76A0C606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gpdK9s8w;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OqxJU31L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796829849;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
	b=gpdK9s8wu1xxfLve1Y+EdORvdWBWjBd72+T7SiMroHBZn8OVQFECPL+xMK2PE0NSvEtn/z
	vsTs1YV04S8tQuREg3yNUW2h18vKBaZkNinETOWGB1fL2eHUupbBvHdCtWrWY7lvW4+pTU
	ckNUF7+AHStgpd6twbwf39dye50u5FE=
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-681-fqSReJuYN6Klx-EIES7X8Q-1; Wed, 9 Dec 2026 15:24:06 +0000
X-MC-Unique: fqSReJuYN6Klx-EIES7X8Q-1
X-Mimecast-MFC-AGG-ID: fqSReJuYN6Klx-EIES7X8Q_1796829845
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c5269b18f50so93346166b.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 07:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796829845; x=1797434645; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
        b=OqxJU31LY4n02ohCxQz498f8Ijr4XWAsdj74+n3YDfBIjmQQKBNvu4ZHwtoeG7/4Bg
         QSOFFS2Q3oEd0A9XD3ktvWZZBKtaWzTTBS9D7jBpHtVSbpy1BZjyAMJ4HWiLJcwGlc2i
         NuO3/UKgQohtzj1mSAN4NBmsHsWChpuqL9snkkdxIkt2iUBhE58xaqPbL66Cqn/U7eNe
         znk9V1JfuAn71uD389W+g4ytyw6pU3TMQFeNhpcuqkUo4aTAztIrFlpWYzW3kIJAjPIw
         5qngQGbp0WQrWkyR38xpTAer+XBE5CudrurDqwiGOJQtYx0y5zKlDg5VQbJbDPqcFh4q
         TDqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829845; x=1797434645;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
        b=anaTIPptMRnOU6AY6oxEi/dfxYnYVRX7GH93XiFe4O3Sc7a4P41HgtgC89s0fQBCis
         o7c0r7RDdGhpOmy9HKFZMD3fZSpGOXkp6WKzh1vYGVjFfEsZeLvl7r46Urj1oTXvnu/6
         rrVQuTViQ267o8YCiEzHb3LKzhXybBFNLwXBFuh4yrV9X8tsQNRMmlDkeYcYXn/1TS9k
         EDsXlNySwXEw2vCLQqSkl3PdLWQMq+wq/6z+KUNw4jl1lXkKo0rdcGZRRecBOV9rMDFe
         Hp2Ek8fpWig+Ict8kMO0UJBsjJj74kEo+HNi7XAGO9w1tPRBmuF5SbQBRf2oZVXR+riw
         8fmQ==
X-Forwarded-Encrypted: i=1; AL+hErE8MZX/e+FHrCn6NhypvrMLdxXhrSdw40bHhYi5QLjMVeD+TcEyi0zTOANCPJWdVrDLohvH2fM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9488oOEulV507cFsKEg64oQyIEPwf/2qdVsD2gI5mb9h7WcjCa
	Leha2v+RtZ0CSrjMUf536rBrwbOkTgzkKXg9PXDHiI24TwdF2iZyECVBV0LY3Wnn9SJ2GbKbP6r
	AqYTjEjByH0jcusH5q7jEIKUH0+ISHng5QRlMDC2lBCslr4jlWp6V2ksnB78omqg7Mg==
X-Gm-Gg: AZFdTZdXflA3BlUzkMZOkW211VaLcMH/uXx36ePCbEWAmDwq8kHV4g6PIIBpKZ38lFl
	9yEz3V+ccy69rIGZYXHEC2ajEG69We4KWPGt/OiXGYVPw23YOtysxpQJxfwW7SQbr4q+Ke1Rojr
	qbHWe+GPeTkupkA6Hmf1ZptETylWeepP4uB+RZepRUzxQ9B0TyEvohlit4ABIDAU3kjeKsSj9mL
	Ts6Xvxw6Pyuf2BC4qnwum0YK61RS6s+AfyQmfRxsCx7K+C90KZ5fPPXd7dtAzDZ4N+d446jvqaA
	x1l6DilK+C5v9bZeFY9dPDPXTy7wrYL7S3Dmyv02J36vjZsVSOFL0TLb9aipT5+cboFiPv7URv5
	GPBR/lIRuXTdUn6LVcXB6I+WfG8zKho4jTXK20GlxHGpNo5fW2Lj6GiZlzfz8Pcm3W6lQDgqtzS
	c9lwbO0wqAgOVA2YUJCcpIn9VKGWCNQOMHYWrXt0pSzBILTvIM0q5pRsasFGARl7x3yjd3cKMlz
	OKJr0fBpcCeebaouz25ZeJtes4zFUbayf0nsNwaaTBYZdhZtTlV
X-Received: by 2002:a17:906:1695:b0:c55:5de2:9e47 with SMTP id a640c23a62f3a-c55964883a0mr177171666b.22.1796829845309;
        Wed, 09 Dec 2026 07:24:05 -0800 (PST)
X-Received: by 2002:a17:906:1695:b0:c55:5de2:9e47 with SMTP id a640c23a62f3a-c55964883a0mr177170066b.22.1796829844937;
        Wed, 09 Dec 2026 07:24:04 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c6eab0sm88135866b.64.2026.12.09.07.24.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:24:04 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Alex Ainscow <aainscow@uk.ibm.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	Jeff Layton <jlayton@kernel.org>,
	Milind Changire <mchangir@redhat.com>,
	Chris J Arges <carges@cloudflare.com>,
	Andrew DeMaria <ademaria@cloudflare.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yiming Zhu <zhuyiming@kuaishou.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/8] libceph: fix receiving a reply that is revoked or finished elsewhere
Date: Wed,  9 Dec 2026 15:24:02 +0000
Message-Id: <20261209152402.2751986-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209-b4-libceph-revoke-fixes-v2-0-6708829b13db@uk.ibm.com>
References: <20261209-b4-libceph-revoke-fixes-v2-0-6708829b13db@uk.ibm.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Acked-by: Alex Markuze <amarkuze@redhat.com>
