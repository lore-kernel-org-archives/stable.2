Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015417;
	b=J4dV2yBQNHKepYvne0Uih/X8J9PyJVcR/oTkmXaihK8v1Jw6Upao2qrQdW+V7JpDZ3xn
	 KcnZ89wqXluXNbUt5798PETFmFdWHvuKfQbzaqSCxAPK4wpDe8oyOy4Pl8ttR/DQFlNwQ
	 VjnZPYcJGNIqErgTg0xW72zmGyyKneiiVFgd/H8tkfLdodDfYkxFmD3Z7CEnPQFfIITBv
	 uCvWtgTvTWy+x2Jw5l7cuZSEtmpsZI5kxWNjIBBJiS9wOyxgYQDQrTLJ0HIsJ0dSvoNKl
	 mgpWGujzHr1nFWhukagZwZEVmbrsqiu7KwbATzlX93v20YCtpQx//akElofDXL3bkiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015417;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gG6pe4Hc0RC6TSzOVZymbUZoEGUjEYVC3aK4o5lsj64=;
	b=4eSz2ffe3ZEwHWYEYTIoikihDN1tB0sB4WEE7ZrTq3YIy4O7nYqlOTlbFYW9Y7YOW0MH
	 SgPGO75gXlIB2bm9zRSCKmzDEwGEQAOZUuZbdmIqo0CFXucZBNDO1t0sb08Mm0QNGJu8r
	 8FqCWdfxPfM+Br3aV9taTHisZ0qVnAlyEqpnFvENEO+j6KCjX82terWxN/NsKdePG4agN
	 GdmRBtYQWT3RUyYEKlzZvGVPuxHUTjscGjvcfejcdqUCUD5pH2hT2EnNEl0fhiTYLk0H4
	 BCx+Xao2bYoINyXCoUrl73iZjZAbmhIo40kQpPhx7KAxChpdcvOtJOUa7jkyh4fxoQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MhX2Vw/q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 488B3606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 18:56:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MhX2Vw/q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CF831F01563;
	Fri, 11 Dec 2026 18:56:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015416;
	bh=gG6pe4Hc0RC6TSzOVZymbUZoEGUjEYVC3aK4o5lsj64=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MhX2Vw/qs1salbRXsVLE1/UnSiXq2IZ+9N9CNTF+E3FdJanQSZWaPT9EfNNkMg0zm
	 aKWLE6X2M+uE7ItP1ZJkj4mlC9hyMQQSB1Rt5SVFBDC/8J6m3rrxpZaX/0AaUzNzwD
	 85rNiQNaf0PPvllJHr/PgNKOcWJ1LwojVOjeX1DxcMZdo0zjxKcy+YeFaIsbT0rTkK
	 /Qgx8CicJQfBWvLdEd8vTXDVsVfR+XCiz3MciObEuB08NGKtaVFtvt1tPFz4JpS2Ms
	 SOyDH5Vq2Nr3IhdZXNPErXxMhn9+EY7HI/MbNDKg2feqIT5pNltioEwopwHtwfMTb0
	 T1Q7rdgu1ahIw==
From: Sasha Levin <sashal@kernel.org>
To: gregkh@linuxfoundation.org,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>
Subject: Re: [PATCH 6.1 v2 1/2] xor: arm/arm64: Move NEON xor_gen() dispatch into the glue code
Date: Fri, 11 Dec 2026 13:56:27 -0500
Message-ID: <2026-12-11-1-daily-reply-0013@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210230514.737308-2-nathan@kernel.org>
References: <20261210230514.737308-2-nathan@kernel.org>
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

> [PATCH 6.1 v2 1/2] xor: arm/arm64: Move NEON xor_gen() dispatch into the glue code

Queued both patches for 6.1, thanks.

-- 
Thanks,
Sasha
