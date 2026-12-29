Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510874;
	b=H4jAPyqkyUKk98lYcQG9kc4fj0QixIYWHpuB0fIAhUhJcKYvo0qg+wTnx7/HyLKrI8Mk
	 7FVEbAcdzfPhj4Q6yPX5uRg8x4sGzJDHOTzdki7islh0601eBI/bF+u5R5w+Q9LL0eo2a
	 95IAFM0aJ8eqAvpo93zM3hJTR2cMJnEtgzqsBn3blu+NC7dyTYNhsbCZJ+yu5TppwwcXl
	 KL3gYiUorJpAJCAf0+Ks1o98NmVq1FSZFZYn/U1S02JkreADNfyEjaNSXpGhJWWW6YELY
	 yuQC/xUeenySo7F0A+3pQ74D1SBP4ai1ImahKiuROYt0sbGDKtKP2cQ4b2u2VYTFIOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510874;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=OUIbSmlNyS9IDVF1G6qQKO+wp1rxDNF4HRAF7nqggtI=;
	b=aY8Kr/mmbF+kEel2Uz/o+nmAPProDiDoziTgugvpIgoIekTnOF+L6pNmcGMz1O17w/Ao
	 xrIyPej7NuW6oVmflBQuXtypb+e9W9RfVbwT4AQgkwrDxz1n90XgNYh3PWQ393Hvj1aZz
	 DdMQFzAQHUiP2swqRuvp+ZKBiX0Ttx+VZibEzIZHlqkBlEa7f2401zkiZ0zr1jweJbfaK
	 ghXzF5w3dz7jVGoYvH0GL9z0dZDGSJwg/hfpJOPdnpxKFeR5hc08wHtBdLilzmVQHiqVD
	 lPI0X/eIqUOXC7tTjnYeL07etAq4+0T/wE/yhYqzO1qcH+T5sO9t/D/9xWfG0cLs/YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=Uc17B4lj;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=H8MkM8TM;
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46409606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 02:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46409606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=Uc17B4lj;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=H8MkM8TM
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id C408F1D001AE
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 21:21:13 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Mon, 28 Dec 2026 21:21:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798510872; x=
	1798597272; bh=OUIbSmlNyS9IDVF1G6qQKO+wp1rxDNF4HRAF7nqggtI=; b=U
	c17B4ljyd8NZZxDdKPgPu/sg0dVNjFLgXmy69i4m87WRfSLz7Aou9umFXQRbMI72
	XEXnSS/0eK8UFbZG2IJQnnqWQ6KReOtqU1fT2QuRRv6m7qoh1/S0TxNoZrA8xChr
	rUkN0gCSjbluP1c35RPcs1RL7UFQfPsjvfrSrNb8OogBe8TeIVWMyz40G5aCbAUw
	QIbxZ8upZtcVp3LVqm80b5D0VYO8MDMEgZj4+7RI+Pg5XUMnACeZ9nkyfpH7KLA5
	yicMlPlt7RJtePmnPgLU8vZ0w3Efq4DD9JL7B4+Sz9DrVq84l0giOpl/asfRfiWI
	T+FE+SCOYBupZ+xN9ysDA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798510872; x=1798597272; bh=O
	UIbSmlNyS9IDVF1G6qQKO+wp1rxDNF4HRAF7nqggtI=; b=H8MkM8TMFqOBTJE71
	mz04u6q3imMq2xGLBPCW4L7UbTsDTVfHbgkwO0lkd7I8vBITSwpKKlF1XyvVBxJm
	N+l3Ubq7ScgVLuSvjta9qoymY4maa7jB+V2GdZlBqhlHxt6Uf/8fP1sOtjCevVzZ
	ulrGhwC5aZ6nUNZ4G/kAsyIKfcs19BqZJRE8A7wJkxIwD1IRl/Wb/Qcrqoqu1oI2
	stxGf/WLsbUFs+4lLHop86X28ADOmmQVS7VtGZuGY+2xwOBk1FwF9YOxsyZy0cPM
	CrwrKSMgAFAjP2Tgi50UJBE/n8HzcIGxs8Kath+96EixjBO6e4YQiUtK5WszRQ4P
	VUcZQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798510872; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:hWiHgVdQZjTuchiR4qkXxdtYlhYHwnUhSXFEN/moD+Jw5ZG
	jjlPxbY7FgYesuJqEwpFxm/HOO/Pc9KkVD35vsen3ARXxIoLbNpPYdZmdEJ24dUt
	uoV8w+gm+jjRfIC0jm3uz5//HTaXKb4CtcgiedNKVaso1ujUAKEJsTT31w7HhrxS
	ZbtxCd8sVPYqctOPVWJcYQjC6yop/9ANTEMYPAxbXYOkk9ehTMLkw8SnCV43JcKI
	u0wcdQoGvIqWBFgbhCLWESiXBp8xomwgg6r2Sw1+UByFYdrtfQg/XkAWX1rU9kKa
	J7UtzjGL8qWaWLBUWaNsJUy4ACHFZYqpjDJSMXA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:m/Yd2NtQgheYeclARU5FiVlZYmFrEq3lbfI/VZs1vwQ=:OUIbSmlNyS9IDVF1G6qQKO+wp1rxDNF4HRAF7nqggtI=;
X-ME-Sender: <xms:GBkzaxLFvtitTBBYoSopHDE_U1HTpIf-6FUIGFn1zo1qgTMH-jZILA>
    <xme:GBkza3IyyWsQCFZbfL3D9hUMNxN7z_uL37MJPOllk8dtJ2x9HqnFkJlSrH5IEHLhT
    hX7KRaDcmyx4ZA6-Hd4v4P24A7H40FGinFzypiZP4X6OrjIwEnCoHo>
X-ME-Received: <xmr:GBkzawV1Uy15Kpvo4M8D5fnupN7exmqP-qRlhXECstiOyttzrABRitM8N7lMfVRU>
X-ME-Proxy-Cause: dmFkZTFYKVjb8gaKp6YxDpPfwhs0cGaSr+i+b8qMl9VoSPKcPHptl9wWD+Rs/9uX/Vtfnu
    nU/fLJgxGVN5koi1RDCvk4isJb7K79u3ebfj6JDQ0tqia7esJKEKm5BqLb7oHguKh9Gtyy
    41vPOgG1vPeU1c7jaR1DU2jPnGA7+WLYAMolC6bafI0ytA4uKAerNzts7lEM2jKJrBgRbj
    OpBaoEQHjKRWPptVpfX1IBtvFqobdsu5/myDHOd/453YB4WvruIY5nvLBfgapAFKMdTAof
    Wne3YFhJWBJQgjYdvgL+PeGNbFFhC3gVR3LDTxbJu67yMBhNvPUlS8tOvwlQyg4dXpZcqz
    BADaqw3AxQacGs81R/Ms4Jj1Mfaqf/lgnG6ehEthxTlgoGRlk6GaiVCnJMfCfuJpjb6ryD
    AAeM14aYt89un1tWj01IUUedJ9QMSZFcPuuO/DOG2EuPCUtCibeHyfN0WTwDslk+HBhlVI
    mBV+hXvPAwJyJv5YdTCoJjTFo18fPe9T4/actCh8SyLBISgkfs6+zjos+yGKS02oqqyKIl
    duWRRs5jauna+XWHH0EGRYKbm0aNHxOys6PZKer1W1KDJIB/k0fGMpJvOah50Q04NAZsZ9
    pQyzTEEsNeU5+9XWBjtBPqvHS9aORf1sbJirpghDC91wZm90kLzhRoyt67bA
X-ME-Proxy: <xmx:GBkzawlP_1444e4xXLC5rkGocTY8ZmmIdv9f0PYR8FJ9wolaic06Yw>
    <xmx:GBkza2kNxgDGp1C8hnWDanfk1UG09CfSX21-FkKJOg0x9tVlenjVRQ>
    <xmx:GBkzawbs3-FGsXXZiX0jHZYg67d1sd-gemCQrfy_lbVEGCVk4vWgNA>
    <xmx:GBkza4S3CquzlKfpNNI1NzvCZWRRV8aSbYaFJsfJHPvaGmeTJb9Ufg>
    <xmx:GBkza5_TkeIZ7Qd1xdmgGRqWMl8AWxrqIlmlX8MrJQWTk1qDtsu6Ats_>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 28 Dec 2026 21:21:11 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Yonghun Shin <choam2426@78researchlab.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH v3] ksmbd: charge RDMA writes for the data they transfer
Date: Mon, 28 Dec 2026 20:21:07 -0600
Message-ID: <20261229022107.789832-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261228105907.465-1-choam2426@78researchlab.com>
References: <20261228105907.465-1-choam2426@78researchlab.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

I tested ksmbd-for-next 5e79ab209b4b with and without the patch on a
KASAN kernel. The tests cover RDMA writes over soft-RoCE with enough and
with too small a CreditCharge, the credits after a refused write,
compounds, and signing. The compound and signing tests ran over TCP, on
a ksmbd that I changed to let RDMA writes on TCP reach the new check.
The problems I raised on v2 are fixed.

I believe Sashiko's Low finding [1] is wrong, and the check is in the
right place. When I moved it before smb2_set_rdma_key() on v6.12, the
next write from cifs.ko after a refused one broke the connection.

I cannot answer your question about Windows clients, and I did not test
with one. If they send CreditCharge 1 for larger RDMA writes, I agree
that the memory needs another bound.

[1] https://lore.kernel.org/linux-cifs/sashiko-outbox-290274@kernel.org/

This review was performed with LLM-assistance.

Reviewed-by: Ian Bridges <icb@fastmail.org>
Tested-by: Ian Bridges <icb@fastmail.org>
