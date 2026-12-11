Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015416;
	b=lBBWvYdj/bmGaULpLkke5wJ/HF7N5quKzLy41EbTQhlql0T7GSKs75sAStR7FzBy2YlA
	 YR2T7si3h0KjzFVRL0YZg/mKw2IlOXuCf2eDO1rFSOR+GIoccODHDqKva87qEIwEK5oB3
	 1irgQE1lefAXG7fHW521RedYc7XKmZjYrpNmfk3DNY0FuBzAsdqZhX1uhN6dX3FXszqiw
	 g7couBhH8TTukeWLhx2IPhMNVlKBSB3I1TPSQK9Ec0rUqwRkKozwVrpCtqr2kCpCpkawy
	 0xEIRxGA8jWZscP0BELYeQxFNYLDXFJmkIV5GCRVxplq0mrlMjrcXePgEYuf56BZLpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015416;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mrCyQRSpBPWdRMDZN/Sbtxx3Jf/DyfJp2O4Jh7ROWvE=;
	b=Dj7PCkhH81GupRSGKK6mHvjrPEvYTaS+LsRYCeWbamgmKCr0KCfdEQlYTU8L+7h8nGPf
	 FpjCNYDN3FKVbCvajb/YR9eablnoPTUARG+lB4CH4VXyolnjfYwflIIE0JTITWpsv1a7A
	 zEgsuKV3N3ZbuRnKBFrqfqJJhQcSCAX+O2re+TFpYAxzOcOezvpmJ1AvexdTQUDEwsVwQ
	 Vtzxwi6lH7kIssgF8ZuzmgwbFvVhzvMvp+BUieym8iuB91H086Fta0u3hm/ScdkMoLPP6
	 hz7fplX18bJxb4S9UmXmhnnFF3PP20htZyDdfnOD453gTcq+B/dctTB2r3MJGFA8myQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aDveXQbU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D12606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 18:56:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aDveXQbU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB5011F01568;
	Fri, 11 Dec 2026 18:56:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015415;
	bh=mrCyQRSpBPWdRMDZN/Sbtxx3Jf/DyfJp2O4Jh7ROWvE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aDveXQbUJSfPIq5/H+EQIlNaWgRQilNCsfjeNKi+Jn8MmjVwS6T615SVyOZs19G7T
	 2rw5UIZgC9XcHIdVa1uUxoJxLlgz5l7aUyml40nPgy9qgV7LJAYvt9RbiKpCV4aVFC
	 3aa9QWqInAoz+zpoGdb5N8p3ZDWdyn9Mi+fKka05Q5hZjeQI/srbUQajFzHOprPnPn
	 Q8vTcyWrmRQlzTLjd81pxONA2bgc62hQLYaTEjNVY7+kgsfBeYO7Urj1JG47eA/H+b
	 w5QLlvDXVBPp7Kyn2GwT0mPZ1vUY3Qa/HjRslQ+8Ygsrd+2HF5rg8QtEE1X4vsVPeB
	 esUGJ9RUUbekQ==
From: Sasha Levin <sashal@kernel.org>
To: gregkh@linuxfoundation.org,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>
Subject: Re: [PATCH 6.6 v2 1/2] xor: arm/arm64: Move NEON xor_gen() dispatch into the glue code
Date: Fri, 11 Dec 2026 13:56:26 -0500
Message-ID: <2026-12-11-1-daily-reply-0012@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210230415.662203-2-nathan@kernel.org>
References: <20261210230415.662203-2-nathan@kernel.org>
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

> [PATCH 6.6 v2 1/2] xor: arm/arm64: Move NEON xor_gen() dispatch into the glue code

Queued both patches for 6.6, thanks.

-- 
Thanks,
Sasha
