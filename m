Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015415;
	b=W+afJtv68mr9/wQVtu5rs3K0vLkUd0FU4rKL5ddySuBJ4TuUAJIloBRulFvXzrlrPy6N
	 qYPPL+pHaA6sA5WNJPLlBnK82MHjbgHE4rgSpWAaYqD2yW8XnZcevKo0IL9Uvdql9mCR0
	 yYw0X5o94MpJcD9Va2ArfVO6g1u/qJbD/AKMUIgNcrCBq/jW36uw63a+vFZIHERTiu5bW
	 SzxUk7EossK6EYW7wtgddySY3Sb4c616scLNvFQS9eIkZtzAMoraJGDKWKbMwtCu8c5gw
	 87JboO5PdJb0ufmsdzCH0zEQuqRomV+AHiY1cUKgtjHM5P22UwV2uhB5gaq0pUd7qqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015415;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SqJE3dJEypl8ExSg3o9pDyYBuxhXCyVuBSubkZZR04Q=;
	b=cmKXqwdzq0XS0BX9JH2LcuqdpO/Dxha1RXwSuxeEdcsVgLNYuasucGX2F1q41gj1pjEY
	 p+qETpzkAheweiu+de7eyHm3A4U3NErpuawPgqlsaHPiBmywC4ikXsIXyeNK2VkHZ+5Wt
	 09FUWmFI44kYFATJD84UsKiSCVBTsr34RDWCGp/OAn7N9zffn7sM59nAz7bZ6tjDi3HJ/
	 rbzEGYImUDCcZ/sQCUu6z6sEOyG6hqUZd+l0K+VafZANz0neMxxD/2XJuw21XqvxtI9oW
	 ZFm5Sqi41kxVZmGc63WpI/0HxKwP9TFBGCLLgya9ALLyxHY1PXRG/Dp9xlXhb5/21vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E85yaqO+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 192D9606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 18:56:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E85yaqO+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7F261F01562;
	Fri, 11 Dec 2026 18:56:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015414;
	bh=SqJE3dJEypl8ExSg3o9pDyYBuxhXCyVuBSubkZZR04Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E85yaqO+zDun3f6rf3tN+oUdKw9v58MWb05hQRSzXbrjv/q2HyTtXi0BH3t9A0pei
	 Rx0mWCbGwInV2j9NUXWpEIgCfA5AB/FcQptk1yzGiJwJlG0jJ0hc9DhlmzJt4d+Zt2
	 1o5OgU9om8J5Ypvc15r1UqODrU2HPzePc565g0jIebGxrtOpy4zfQ0pHcm4t02Tbat
	 hFdzB27YlXm0G+j3PPP5PQ+q3cHN6H2PlG83mZJ7Y6DhtIFvg1sfgpZaOmnJT6MUWM
	 zQvE4Zz+7QE4U2n/JSutNddni1+4bbH6wrYiC3LxL4H8su6JF9sdB3VaNDzjAZARUG
	 jKaftLgkt3ERg==
From: Sasha Levin <sashal@kernel.org>
To: gregkh@linuxfoundation.org,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>
Subject: Re: [PATCH 6.12 v2 1/2] xor: arm/arm64: Move NEON xor_gen() dispatch into the glue code
Date: Fri, 11 Dec 2026 13:56:25 -0500
Message-ID: <2026-12-11-1-daily-reply-0011@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210230235.509738-2-nathan@kernel.org>
References: <20261210230235.509738-2-nathan@kernel.org>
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

> [PATCH 6.12 v2 1/2] xor: arm/arm64: Move NEON xor_gen() dispatch into the glue code

Queued both patches for 6.12, thanks.

-- 
Thanks,
Sasha
