Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219344;
	b=XFTUKZ0RVfh2ay4nuUVXXWTCjv/pFXDehzD4lWViYeKIwThFmhEhCmajWnfPDJpdVVYt
	 CSyvA89ip9xpsrPGn9MINWVt4ch7CNQ7mpnLxPrQMAQCO5f51XN/3pe+9QtMVjt9+gfKX
	 365jZmtP/Gx0xdTZgjjpee9qJbsQQd9e8OYRNDOYtrWL7VqaoMWRfNceNfJ2epAPG2edz
	 LE05bk86huLbSjN9Ief0f0ZseZWiIjwJ3XcrSBP3LnOuPf4qMcJOZiRj//PJnSVzGO99N
	 K5LtA+IQZER9UhaQ+jqFE0j9wjURaDhIsF7Wm2VgEEeR0fc6RTimTuaS6qrlg5AecHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219344;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=A/yG4RK6XDfqdnrtGyNd8O3h/7/nXx4Y4uuFtAkDSrM=;
	b=C7daTSB6yb7jSf8ULBXW8v1Zk/AAT9txOYb1VeqJ2aHJwKdf24kyZ3DlCD4sDbXkYAeI
	 AESSanLIV9CrjiRPtwFim+0KSnvHtSb9oz/nnHXJZq6u0hwxulsBv8pf7D4EyFl2EuwHB
	 gRYU+O8PjmVkJGlb0z8hpyYxTtgr4eDnSecIAdV6URB0oyl4VtFuK6tU6/3LZ6RyhpyHa
	 831hCas+Q0uz077d9InUZoXUD0qsk6ssglyDS6PV0os5krwRpcPVQz0m4a45Q/kbs0kmh
	 G9Jg6UYq4ZysEZxfed3q1iVzgR/BolhacElmM9nC5ei0/ZZaazmYV4IeHXPlF5rkjPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=od43RzqL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECDB3606A31A;
	Wed,  2 Dec 2026 13:49:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=od43RzqL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CEA41F00899;
	Wed,  2 Dec 2026 13:49:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219343;
	bh=A/yG4RK6XDfqdnrtGyNd8O3h/7/nXx4Y4uuFtAkDSrM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=od43RzqLg4Megsq+L+xAviG8tGzgCbaOxq60XyhX7Et0L7U+2w3x7LKvyYKBSqshf
	 IHdZYaLhptsNHPNssJcBTttcRGbBRwAr2Jr7MBVlNhCVlCyUoH6WHamxFL3Z/F6LXU
	 7+Vj+pAEskgPzn3ytPiMio6HhpH55AA/kebnktJ8zKMOQOOJUgCoGZ4Cc4U30YIX2a
	 qIi0ybHJZ28HShZ9t83NvXCrq1c20OAgGmMQqeRn0vVeAl1PW0gSjWuGPNmV/WJurh
	 SmA8Cv1ysh48kfTYAELof5FtsF+ln4Mc+2+djRIiMHzr7E3BHDPULcK5fvNKcvG4TI
	 viLxihwDov/yw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	andrealmeid@igalia.com,
	dave@stgolabs.net,
	dvhart@infradead.org,
	linux-kernel@vger.kernel.org,
	mason@kernel.org,
	mingo@redhat.com,
	paulmck@kernel.org,
	peterz@infradead.org,
	tglx@kernel.org,
	Artem Dinaburg <artem@trailofbits.com>
Subject: Re: [PATCH 6.18.y] futex: Fix private hash use-after-free on resize
Date: Wed,  2 Dec 2026 08:48:22 -0500
Message-ID: <2026-12-01-1-daily-reply-0009@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130061323.13637-1-artem@trailofbits.com>
References: <20261130061323.13637-1-artem@trailofbits.com>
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

> [ Backport to 6.18.y: 6.18 predates commit 1f7f4816b9b0 ("futex: Move
>   futex related mm_struct data into a struct"), so use mm->futex_phash
>   and mm->futex_batches instead of mmph->hash and mmph->batches. ]

Queued for 6.18, thanks.

-- 
Thanks,
Sasha
