Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798168869;
	b=kOEBwlNnnkJgflB1rQIkCN9mRgbACn9sxr3rLrN5BjM/OpyZd4koaTffvDbyGdqn1Aj8
	 dht3Vh8d5Bc3i7y/buSv0m7ualIt+JpbRm2BxMiiiZpd/mxzV4kOmg/fXpiEZXe8HOSWD
	 zy5EUAIXG8eK+L9VQ+Ga08CYJOzS2N1Z4hA4Lr/laapEr/BR0hljOLpNrdwYPetSdIdBb
	 Nh9Q2ncLROWkLND+XfdGRICiBBvytLHOpGKzmg2qpyWSonu1/BZhiT3cGLokvXFGeFy9r
	 9EKX9GvOFRXcqAcgz/ieamv4ym4dXmcGZHWVbSTyStdhpYtvZiZuiK9ggHkzPhxFs1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798168869;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=WWWn5QF5yMEwp9iodTHfOQ527C/uIf5TdvUHlYHF9hQ=;
	b=ZTaYnwARILkWOyOFT7BAFoADN4Ldcyj/a7+J1GutauVt+PXVzNvgr+gytfM7RZj1ggzS
	 Y0nvde9AkBG9W4YkSBLhj83s10/kQ0ktyjuj4W/DhvvYOgurl9qcsEYxQymDUy2rFuH3a
	 JVq2l0bQ1kzC0NDaNw6RO5sm3V035o2ppZ/69deKsmId6odclaRFIMAUNYbH0MWnV44YD
	 u5kvlK7+VicJU1L3rLKF5SVSc+C8SzIftE8i+LaOMFGbj5B9/bJF8oMLq2f7noXrDHOvX
	 XPSmeT0A3uzKZPdT3duecErsnnPwieSJQwnxdtMPHR5rOoaag3bx0mRLjj0CG5Tzjyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=BRtwUgnu;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GQHHddJq;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17704606A31F
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 03:21:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17704606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=BRtwUgnu;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GQHHddJq
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 3E10814001A9
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 22:21:08 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-10.internal (MEProxy); Thu, 24 Dec 2026 22:21:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798168868; x=
	1798255268; bh=WWWn5QF5yMEwp9iodTHfOQ527C/uIf5TdvUHlYHF9hQ=; b=B
	RtwUgnuDMi6X8rNMFruJ9UMQyO6wm/kCFTS27zLGmwYtVy4LN7o78IXg418n95Jq
	d68GLcmiE7PXBZg9PyQil6bEIuDoJCfJXflXVVgAa1ei6JkRg7ySkCHpR3M0Euor
	GhU4Cs5d2fUCwD3oy4B/LBdiDffnzkwDAnTw6G6oxGl8lgvrK1+dQfi4zQuxTmw7
	JrZ1TAG9iMsmFR49lQ162GdrgWOnQ0pOfrWe0zEhvVg/MaM0UlCs8csp3B505eIk
	j2+yrMl08aSLTxUQvbhe3CuFsgWg5Bwkg0qzPXkqXAvtrOI0cPWyVx2thoETpclk
	diqIHuTSIcg5mVRG/k/Wg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798168868; x=1798255268; bh=W
	WWn5QF5yMEwp9iodTHfOQ527C/uIf5TdvUHlYHF9hQ=; b=GQHHddJqTp1w4Okex
	6FsUzjRMxJl/IHWAwqIk0u1z/M6b8xQStuGT9ak+iOEnLf5Qpv6j1m9NVm82SXek
	e2g/NiBRopYVNUyTxxM8TKLh4bMmwJVz/NY66RTzimCQx5eQmg3OC/fTKM83Gmcn
	Crx1qJBz2SH4K+bGPbEumbkDnzfjTS2qzFtDbvIjkRmkc1MhvVlz6x9rbKCqJ9c0
	JFJaCmXkt4J2AxO6uO4YUIP75WeRXLxCKfTewkd91je84H9RU35A7F19ayzwgYrG
	Bxu02FhUtkKGmeoOTGlclb5Z1Ef7WcNVUCs52PY7ECV8dqAHsfAXM+KZvsbbyn7+
	KzIHg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798168868; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:rlwZ0utmKLE6WW1K1xsXnbNWuHRg50X8RpAVT7udNtagqXz
	iycVDIBxHhgIYd4M/QVNHW+88rYPeyCuAUYVccUibaMPYc5zay3ImHhVf13mm7Bi
	laray6jJiAwQOYcwjYpfX56U+UPF4xX2GFIfuSXMO3sUOuKf1vRVMZYzmWsiFnWT
	0KPM7BKwWQBB4PIp3nRi0jWcMDXj6m8Xk8Ls2HuQQFuQJfVFFVKE8ZDPyMPWCy2z
	+a/IcFfohyB5CivEb+j/Rb7V25/5a1z/TT5udJU400UzMwHZKHSsUGBemOD6ifOW
	pW6eINKZly94q9PGxF9R4RzBWOeMYKfIVevT5SA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:6Fr/0Tj05ho+ufYfELhqDeT0dKNDfPgXybD5dUycP0M=:ZtRPjsIXW978U1euGTUhzXVBdXTkxyeCoaDxKU0GuZ4=;
X-ME-Sender: <xms:I-EtaxqoUn72sjCvrTE-K6WB0B5vz0lhjVz_wFFzafNc3nnXlkonkQ>
    <xme:I-Eta9oMGgW_lk3LVnNgT7iUyy9zKXNWOkTADIFnxgBivSPhfWeXaEePD6QaiDCra
    xkdFFkUrGEUBWnasasmAsZsg1RSHs47Kk0S304fjWjCbn3UKepEuQ>
X-ME-Received: <xmr:I-Eta03j2aB3uGAIvHWVKmpg7ulSxxHAcgAjJBw-Fy62a2WCVQHWSVSs8eBc8cMH>
X-ME-Proxy-Cause: dmFkZTGKtLEtgoJ8UlIRhl0K+42f1vtKn3xOVpDjbaCZ8eE9pVcbnyHAoU0B2PybCjlkYI
    KqJ46wSuGf4jjaaHmxbmNSyFEw5cnlvO/6x4BiRjVnsdvUrsLINC4CQqJtJb5L7rxqF6/F
    BK8OUW1FSta20lh0jfYv4Xk+LL3T3t/x/8nqgz7qczPbLZWLq1MCbNHtoxx93zJRKo/nWf
    pzcmEayoq/gnroIaidvkNUYPk5FhwCImCEF3+7vo4xSpwU0u2wxVgG3gqNJo2rUmAYMHQd
    +3WEbWHEwGP92ILk1DUYvGW8tdFcWKR1a9Jz/QldC7X7L1T0CzKfex82glx1MMyLLGEzkW
    N7f9Z5ocMeopNgPNwBtzIh8k2OE+GdFrla/tByh1gcrxs14LP6f1+bbMnpBwwXlouI+FX/
    72n2VmrM+nh6nEAGvvZr4ELGjbZjV5l8DyUJ16JPpApxc2x3mW8YkK/viORsuD2iLqBH6m
    G1nDtKxH9uljya1PloqmUW8tmRUCwtYGNCqn2VhGHS0PyWLVN2KmpVyIGpq1E8/iVEkwJP
    9HwCl8soDXfNDrRsxDF4Ffmsrt865eM3btAhpPOO2rM9ioLJsduPv2Zkr+w4ox2sopvMu+
    7vW7cI/91yoHDeynOQtDv6pG4q41YpR7eC+4muz6q9V7E1fBVD4/5KT0eWIA
X-ME-Proxy: <xmx:I-Eta7HzsHAOwnWlYTdkJwymR9e7PLN8P099Ty_Gb1KqAPrcFP2ACg>
    <xmx:I-Eta_EYOJ7I06rn99baAPRZV8CEz-jrKXaMZFWglmjOkWfB8k0EIw>
    <xmx:I-Eta-4EK_NJPIJyEQz3xd6Q85rfsm8TS-HQLanzNEFAilq9FRQAaA>
    <xmx:I-Eta0zCRKYyLFpj0EGYmPeA59Kls22y2YvXiFLJRdSR3LnHbZg2bQ>
    <xmx:JOEtax3tYhjLn5BfGinSlcoGsr4GIPd1rDFSRwhs-aJMcOc97CRkNJeD>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 24 Dec 2026 22:21:06 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Yonghun Shin <choam2426@78researchlab.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH v2] ksmbd: apply the remaining byte-range lock checks per open
Date: Thu, 24 Dec 2026 21:20:55 -0600
Message-ID: <20261225032055.1820744-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CAKYAXd__wc15nDhF2Z9bYrTxe8HvioYkWQa0F1OUXYrB4Gu5KQ@mail.gmail.com>
References: <20261224011903.712-1-choam2426@78researchlab.com> <CAKYAXd__wc15nDhF2Z9bYrTxe8HvioYkWQa0F1OUXYrB4Gu5KQ@mail.gmail.com>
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

On Fri, 25 Dec 2026 10:26:06 +0900, Namjae Jeon wrote:
> What about alternate data streams? check_lock_range() would pick up
> locks on the default stream. This already happens on non-POSIX trees,
> but this patch extends the problem to POSIX-enabled trees.

I can confirm this. Client A holds an exclusive lock on bytes 0-99 of
the default stream of "f". Client B copies bytes 0-99 of the named
stream "f:s" to another file with FSCTL_SRV_COPYCHUNK. On a tree with
the POSIX extensions, this works without the patch. With the patch, it
fails with STATUS_FILE_LOCK_CONFLICT. Copying to a named stream fails
too.

I also have a question about truncate.

The patch changes ftruncate() on Linux clients that mount without
the "posix" option. I tested three cases on a cifs.ko mount. All three
worked before the patch and now fail with -EACCES:

 - Shrinking a file over a range that another client has locked.
 - Growing a file across a range that another client has locked beyond
   EOF.
 - Shrinking a file over a range where the caller itself holds a shared
   lock.

MS-SMB2 does not ask for a lock check when the file size is set. ksmbd
already did it for clients without the POSIX extensions. Is it intended
that these cases now fail on Linux clients too?

Thanks,
Ian
