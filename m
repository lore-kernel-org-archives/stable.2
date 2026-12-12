Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797105748;
	b=dBiabHgm5VGHyaKy6VWrIlJuPDRnzuTLRZJYaMpEWTFgNMtyaUa36WKAeQdredI7nQtL
	 JG6sXKKg9ITzehlmQ+WQSuOIag27rc7EmdgICB7G3zBPLEk4qb79PBajeNNkXXdlIydVr
	 1p6RMzCmKthuk/V5gBe3yn3gg5EZ/Rk9NcOiwWC8X7GRMyPLkRUtf9oFNnP2im9PccK9k
	 eqk3MeosgIR3GavdwFL2E2l+EcWgh0hjAQN9NYDdweOHnoWKx+N8ty1bErkRYSbIrBkF8
	 2YNBpahkt9rXBMkayDrEwnT0AEwuKxNVKkxvrXr2r75q45KL9W+j7XfHFdWhjoWNfSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797105748;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bB98PRBrDTPP4LoM98hdKyHa9dtoJWe5UCXWOA5TEK0=;
	b=HDbvm58Y8/zzPYOUuIXej6bb4GvqWSctjpcDkjD4URCy8dnv4bVXyqIy6fKo8xes88Ty
	 sQhV4McRugjUU1BLnoKAurHB4JLOAK1G5SrjtRYPYKcZccRNPaQ+Faj+PpssZplgS1/xy
	 vW/lUEw23Tj+MPvJiYSOrr96xAL5Q/Wzbrx+sjLRIMVj6IuEH9WLPG0Oo9WlML3x565+x
	 ZnOaMDfN+DEcodBCLpzmtfIy32IqSKlsO3ic/x8DMTCKz0C0zqOTB7PVFp6EzBEitkJnD
	 j34b31DrgRKCHphwRtIu4NT+eRJj08goRLCsZjsHnsrvldUFE8/myxgkcUxNCww6HRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKFpBnEm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50866606A68F;
	Sat, 12 Dec 2026 20:02:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKFpBnEm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AB251F01567;
	Sat, 12 Dec 2026 20:02:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797105748;
	bh=bB98PRBrDTPP4LoM98hdKyHa9dtoJWe5UCXWOA5TEK0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PKFpBnEm3j9durk2R8V9G4PfcsrfI096polxIGxgTNBP/3CNP9+TaCxA0ARKkx8/z
	 fwMMHw0Br4r5+f8lFv4CPRZE5YmWXcppqLYewE/7PZK6FGGt9IQQ8/FpDVf6xQ7cwY
	 4ragN3++KnjmaMo5B9xOvoWrOAyBX4EMwPFSQQ7sv69AaVqKcREZtN6UwtikIDaYNM
	 Ws9+LRpJYYieGp7vLuGVJ/Gy7+LszBbsI8oTqFndQyfr0rABYmV3gsmPLu80bC0Ub2
	 t2eOw4EU/vbPKcoYZT6nv05pYgb0LTjZ4GInTXNX+H+c4Ed2NsjPNfuXUvBMffa4qD
	 8C7HV1hjzpELA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	netdev@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.12.y] neighbour: Enforce min/max to NDTPA_INTERVAL_PROBE_TIME_MS.
Date: Sat, 12 Dec 2026 15:02:00 -0500
Message-ID: <2026-12-12-1-daily-reply-0016@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212-neigh-612-v1-1-c49e601093b6@certik.com>
References: <20261212-neigh-612-v1-1-c49e601093b6@certik.com>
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

> [PATCH 6.12.y] neighbour: Enforce min/max to NDTPA_INTERVAL_PROBE_TIME_MS.
>
> commit 6d79b223ec44ada58ad37db42f539b60985a7722 upstream.

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
