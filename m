Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749296;
	b=r9owuAd9dhIbpgjhG7DO7d8NJd3jUEPTv8zSPzalXpX+5AT1/7m7oekvVuYPHmCjVKZY
	 xl0KH0tUCF0vfMmp7a5yabtROkRkeWNHY3v3V83JvkbNzJfKfrI574Lll8bPdzJA7+IBH
	 HMO33gQ5zgM6i4nbxo4CeOgNPf2qK5xVqklS1K13pLMh6azeyeMGDuzldhjykjA9BM7zg
	 vV1R4dJdQE9Xki7MoqKX5CdNI59/17rvl9JcVNK6QlrrSl73aAG0qyrhstAwnV3LEgSxs
	 lO6e98ixo9LeqoMjSHIvBbt0G1U3S3L3Nkbtb4gzzgVasPVHNf6S+csP4+Yc07xoo1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749296;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Z8DMCx0JJbzh3rTmTCVZPaqDjFGIvOvPRU9bqtBFtyw=;
	b=qoQzKpCkPOyuUQSSIwW8WX/BaHz5aPzt0u97sTx9N7YhjewBbkGWRQ5P/ETyju9csWaS
	 qBIUlCsHUqf7RkNUE6KVqwMSVgcgH444V2rkbwqF6wcE+yUxQ+MUEXrL023W1o6yLFL5C
	 J6+Kk/IzwJnh8se+pPwBT/3KCpDRDOgMjFEoi+3+wQRNMstNverXPwt2Ex+WzCQA0jOWr
	 OVEfAdD0yEVKcyRwsApvOKTj72TIxWMXHE9HTAyanvs0JLoDbafKKqLaT8INvl5XPHaX2
	 7kZq2obDZJ89qlSzV8fQ5T+lo19NGrPczawt1KTw3vHnuCSnyXMBCK8Auz2hWTUE7lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NiY1VDga;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44BFA606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NiY1VDga
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6022F1F00A12;
	Tue,  8 Dec 2026 17:01:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749296;
	bh=Z8DMCx0JJbzh3rTmTCVZPaqDjFGIvOvPRU9bqtBFtyw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NiY1VDgaPIXP5wgd4YB9qKSRNsMbt0BrPFJYMii6zezWPRufIHfYxXORHm+17DwL0
	 cR02JlsMDaDhu8A6zTPk+T1XkOLBtg1EjFmpykcwSapYcBMd+BxKjPCp7lZuknGF30
	 TN+pH0jj1BYJeePvPMRhGYQUNvIktKh+vC36OgTs3DOaUgIqA/bMx0VvXjmzj5NiNo
	 IDHcj+BfBiIQGpeuoN9CfjcFaEq+QRpoj05YDKf7W9uvpSx7gMgT+HM0x8xE7uAezA
	 XhhWeFrsqFnPX8jeNZaJo7wY36Y0uxwzYMBFNNyMNIrJmEKk5dZnOUBr8/TE0SimpM
	 emYXU1ongidzQ==
From: Sasha Levin <sashal@kernel.org>
To: gregkh@linuxfoundation.org,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Nathan Chancellor <nathan@kernel.org>
Subject: Re: [PATCH 6.18] serial: 8250: Make uart_match_port() a 8250 specific function
Date: Tue,  8 Dec 2026 12:01:08 -0500
Message-ID: <2026-12-08-1-daily-reply-0005@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208002035.2769083-2-nathan@kernel.org>
References: <20261208002035.2769083-2-nathan@kernel.org>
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

> commit a0ffa28e874683cea74518936634155e89c27762 upstream.

Queued for 6.18, thanks.

-- 
Thanks,
Sasha
