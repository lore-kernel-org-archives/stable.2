Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278972;
	b=UwJp21qZ1z6DKG1TzQtvJAXPTAqTdSXAWvdDGfml33v2m8inTYYzPBpodMvUBloscB8t
	 Y46rPqy9XJ8018a0qj3aXN88WeL1xbcEhIXGJNiiEy4gHaCPMGg7SSQ9XEKvgsmJcK5p3
	 3wCZzQteIDSmoONUlfuRLPJo1O4iWkhEOf4WJHkNexmAdGnPLwKv/iQUN4pDKeQaHkDxh
	 WKcY1Qiw6rJWW0kVjszHKCWwZcl31yjsljILbtIFK/ElkQCni1hF1+RGuNV1z9jdZbEjW
	 CW26GFbH4PKDFBvE+yZITKSNgmmyUZgemwiR3Di2S4lqsJ4MQUjpm3CjnaEEGxxg8HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278972;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=73E6bbUDrqDEnlT1b/dtNmBAmBLiVkO4n0CeC0aNBFs=;
	b=Hb6EDOtV5E8iZ16PsyV3rMCBDOD9IXGtlbZpj5ZehD8rko+4OT1wLB5KH9c3Ko0c4uf3
	 B661vqpiqQlc2bk3gvjn1BpNdQIJauZmrmUQ70edsR1m3CMdhJbOCBtNYMsqVolZf9f44
	 Xf/etnJECZu4u2PMJ1TEEMXhJXOXQbMTIx8TiBKVXenhvZYB81WWw6ocGiDA/Hiz3laFE
	 WwYWBIx6aprMpH/dnUuI2qVUqEK92/TtHvZcDH1Z8mB8OTTXuHXq8Ptlq24p60+YeuXAD
	 cuaAFuaA5OgiAB2omBwJfM5dt/UrAYz2g8lPn1lf4r99gEiyr7TX7d+fDG0LyC7sbZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JvNuTzMZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F810606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 20:09:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JvNuTzMZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 452881F00936;
	Mon, 14 Dec 2026 20:09:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278972;
	bh=73E6bbUDrqDEnlT1b/dtNmBAmBLiVkO4n0CeC0aNBFs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JvNuTzMZ9n2nK7uRSnLJ2iYhNhOf0mBIC2rqiRGKDJ4/XEqkWEF2SgmRHepvnC6Zx
	 ZfKtN81oK6+1TdJjfAvqUZ3fRnFug2g/yjXjDd6inM3GUJwMQzzJhytSQ5tuBiWDFC
	 HWR7j6zZP+K2wHYhYsW9OL9VvmVInkiR7pXW7O9Wp+ah/Fsmi18mCdM+TjczMpMHBM
	 YROIpIlg9OI0ZKHN1govKp20iGkkEfAo7R477H31S/C70qm87KUOUP5vACt7acOz1s
	 ust7oCAJQjRZnepDzzAp7DYzDTfD6w89q64c+5/9s+rdoEGjiJNYgIMcQKlZZ9+Z1+
	 X9nTJUREsZoTg==
From: Sasha Levin <sashal@kernel.org>
To: Gyokhan Kochmarla <gyokhan@amazon.de>
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	linux-mm@kvack.org,
	Mike Rapoport <rppt@kernel.org>
Subject: Re: [PATCH 6.18.y 0/2] mm/execmem: keep the ROX cache huge-page only
Date: Mon, 14 Dec 2026 15:09:13 -0500
Message-ID: <2026-12-14-1-daily-reply-0012@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayAQZp8EDf1S1dne@kernel.org>
References: <ayAQZp8EDf1S1dne@kernel.org>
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

> Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

With Mike's ack, queued for 6.18, thanks.

-- 
Thanks,
Sasha
