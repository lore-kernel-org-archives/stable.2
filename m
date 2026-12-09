Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851284;
	b=NrkSc3Xy1w8kVcW151sf9RSAOlIhKed+HKYjYFx4xWTnEgwT3FCy0e6UI9gusJL9AEib
	 UKQBgUSsg1pVZPHaZ/M1z+w5/suM2bcfe99z9wLzhlnSC8WihplF+nwBTGQPUOCXRRuIR
	 5kmzH8DpuJqBxf7+xoV931P70BGbM50KN/rXhuWual06fw+MoiyYF1Y8ojCOEwdWmqHaS
	 Pl7Nr9JUVS9EcFZtBCgIjLnM+/Llji6tAdA1hbLaIBl9xvA5HbIBjh+Lz9z0I1kUushpS
	 74fNOmqBykj/ddxJzh0jq7GNIJTFjOHJv8tSwTerWANjxwU4tDufmvkEt62vfwI/dUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851284;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BA7wLun01NvX1c9v2jHTVtz/w1J35thjOhPF+gsoBe0=;
	b=kfLLFoBTkIPPuPq1w0cabYk6/QJZNai+Ng0IfIq3Do2bfQyIjBhktPlURTgQoPvfBPZ5
	 Mqd5FpnfpQfSeTO5AeyUzz9u7kUW1tcJ9j5UUX5cJuwGdgGAVDh0vtqweDxiLey321wlZ
	 1IAst+L1FW3obBxxBaXNG4NGUm73bsEAkb1tSxiUVj6bG6FY8XCb2fgwikvTtIO879hFT
	 untzYPawLwQv6zhjRGwPzilkWvOKndMFq2lcEXU7owPvGUWLwzr8REPrS+d5/LrqAbSUy
	 xQqaxdqSBVyM8cP4ZsvItQiDuprEtAM7/d2ElbLv8dfpq4QpkJyVqxyu+zBe3f9UwJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BnPqREz1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE579606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 21:21:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BnPqREz1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1BA61F00A06;
	Wed,  9 Dec 2026 21:21:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851284;
	bh=BA7wLun01NvX1c9v2jHTVtz/w1J35thjOhPF+gsoBe0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BnPqREz19wC05C1HSWkArTRwPotb1FZIIbKU93qQ5i7Tmxyq5QJCoxg6OvXMhlryf
	 3/kzeO8xbnGSmaKIcwBMNV50L5VJusOISUh/LISFO/Fdu0x7agwyQgUYA2N7apQ2aA
	 v+OtGa04TrcLiJH0J+2zZYQe1tK6C2boQwjt2QlmgNpPMqmR3t7pJc5V2jLSKYldZu
	 vr/XGknIPvZdx/osvOcrJskgqFpC50nlJtCksDf5T3Tmpmn9jflgee6CXbpN//xeoF
	 pGzSi8nsUUXXDP4vkC8O+X3HVbACBOSqBG8Lypv/HdgYX09UGfOp9UO2nfZ0SDiIMN
	 BQxNeAKwzdr0Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	kuba@kernel.org,
	hramamurthy@google.com,
	joshwash@google.com,
	Pin-yen Lin <treapking@google.com>
Subject: Re: [PATCH 6.12.y 0/2] gve: backport fixes to 6.12.y
Date: Wed,  9 Dec 2026 16:21:06 -0500
Message-ID: <2026-12-09-1-daily-reply-0011@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208200752.1471802-1-treapking@google.com>
References: <20261208200752.1471802-1-treapking@google.com>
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

> This series backports two gve fixes from mainline that did not apply
> cleanly to 6.12.y, in mainline order:

Queued the series for 6.12, thanks.

-- 
Thanks,
Sasha
