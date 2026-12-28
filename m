Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475904;
	b=5SGW7T9v5Yeb1ybHh3fQ+8Iny2OlWr8fHonUjW2sQRJ/d7E2UfDItapSY2CryjLVFwk+
	 deRRFdNY/cwlrkV04TGdT1HgtqlHBUkPB6EIn2yOOd3iizStEFIfCZEKR3hGBMyzaSY1s
	 7stuwknSr3ldxkfB0Xo03B6bXs8efmJNLPLRt5BquXjEQ3T/Hl155wZNQkyGhftHhod7G
	 ovmxn53U9bAKkN30Rm+EiyLtl6QFEvon26f2nxgb8FQyH0Zn3qjPH15QoyoEshwOVizPJ
	 r+0MxtN9gNR1O5B6zDE+0u72Ta86UzYQO5/CS02ZOp/iU6SNO2lRkC8G35d99c5PpwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475904;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=DfX74f/TVI0ofB5mKyDJ6ANRqacE9RbO+KGleI2R+RU=;
	b=L6pT8SgVgpIpVjQHT0cenTVgCaD7jZuaBT59djyxHKbcjwb/Uci0w6Q8coXeILAc2Wmj
	 29RlbyUzThUphZInpqxd/nYJDUcA766CAfzQeMi15pY+4ddm4awuEOlfo/tDe9q0Zc+Ux
	 uHCA+ImIBq6eCJ+qtobtkvvviTCSBQmIICTKGbMM88u4K6eRq2wEip9wgKb0l5G0IidPS
	 oqchahdHWxG/fWn0SMRzDmYXTu3t56Rzxq/MiSCj9dQ8dHJaRVk8TiMXlnSpEy7yGmRWx
	 8TZ3rwYhjeAxrcLjiO3H/sUnFmqSYtmySR2qmZO7nXxLmRzKaVtvWX+MPNW+XM3i5iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=S4mFcg3s;
	arc=none smtp.remote-ip=185.70.43.20
Received: from mail-4320.protonmail.ch (mail-4320.protonmail.ch [185.70.43.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D46D7606A31F;
	Mon, 28 Dec 2026 16:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D46D7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=S4mFcg3s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798475901; x=1798735101;
	bh=DfX74f/TVI0ofB5mKyDJ6ANRqacE9RbO+KGleI2R+RU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=S4mFcg3sw2uAhdqxPMwUfntftkIQaYSrpb+dmTrAZLASKvMXFbdT/mci4I2yucgxo
	 rm0AeWrMuNL9Kj81F8hgzOViuG+J8ke2zdOWD4gK/qTpbVhmi32ksbKjBTd0R0wjUx
	 rZwIWgbpwYt8CIzcgv/UgYAOlY6UOV4PsxUu1zNxUFdIF8d31GcH7M9TrJmiK1ehIP
	 WWagaMoejMK3tUJ3eba8qv7aWHA85wodXkYA2KPxIAoj1Oj10JQLOfAjtqARVRcO8j
	 F6gXqh744b6nv6zr4DRN0c6QW8WRv8GoWmbkkMU/tW8JlHJkhXF0kWWgi3XV0qMOfN
	 v29xLeu1gFmNg==
Date: Mon, 28 Dec 2026 16:38:17 +0000
To: Dominik Frisch <dominik.a.frisch@icloud.com>
From: Yun Wang <arsenova@a7snv.com>
Cc: Jens Axboe <axboe@kernel.dk>, io-uring@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] io_uring: start a linked timeout before a blocking io-wq attempt
Message-ID: <ZUmvj3GPFWXtxXo-5mHNGwnYIF43IMK7kXGQrH1R8LU8ZnhY95zV1hx6cHTCMKSw0VSpQTt4dKnJnpt2OI5PVEFdQtv2_Ys3W1zWz3gRoGM=@a7snv.com>
In-Reply-To: <20261227180629.76244-1-dominik.a.frisch@icloud.com>
References: <20261227180629.76244-1-dominik.a.frisch@icloud.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 98207230d1e4688fed9fa6cf7153aac51bd844e0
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

On Monday, December 28th, 2026 at 2:06 AM, Dominik Frisch <dominik.a.frisch=
@icloud.com> wrote:

> For an opcode that is always forced to io-wq, the call is the blocking
> operation itself, so the timer starts when there is nothing left to time
> out.

It's not only those opcodes. If the first request of a link completes in
io-wq, the worker can issue the next request directly in blocking mode:

    NOP (IOSQE_ASYNC) -> READ from an empty pipe -> LINK_TIMEOUT

The READ hangs, and the timeout never fires. A RECV or SEND there hangs as
well. And an FSYNC instead of the NOP does the same without IOSQE_ASYNC,
as it always runs in io-wq.

With your patch the timeout fires, and the READ gets -EINTR. I tested it
in QEMU on top of io_uring-7.5. 7.3.11 has the bug as well.

There's a liburing test for this case:
https://github.com/axboe/liburing/pull/1718

Tested-by: Yun Wang <arsenova@a7snv.com>
