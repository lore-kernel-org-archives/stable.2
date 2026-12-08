Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749298;
	b=DzdnHCXg25obdrQb6W3Wzp60Wzm2oi16Q7GjspjCfR0R7hki2mYOzCYt/5Djg6+jzDP/
	 /Z8qMTwdOHdTvh8V3y77iJ5lBDQlZvqkYC2/9HyEzO4JRKLA6YBGMgijQd/jyv5Y913KD
	 J2cQecYf6A82iVRS9d13MbM7jE7K5mTOH77Hne0RPOBa+B84XF9lou7A7hSveEeptdHnB
	 atUDRodUwuNzSe8oO28KzTO4X6gCc9wLNj4puqGyS0zmn7mtkzg0YcE5hZUR7OS5DhwyK
	 gpSfho9zNYu6L0SwhiH3ts69BL3qC/bbgU8FCa3wvS/Z3Ozsls4jesttrNUbt25kR1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749298;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=t8bEBKr589CgovAL7Slu5ZcJ0DJy/OEgfF4eL2xFsk4=;
	b=T0DpdYXngdRNWqgSZvISpWeU9Zj/N1nFZ5BG4byfRIo+aRGNAx0IzwTWPEu87N/zuYd4
	 m7iuErfGwURl344OpNZ36iAlwdu8n+9KUs4IZ7ztSCll9DjasFpEO7qrTcNx8aoTFLSi8
	 Glzkdsx6Zau6zLjeOAYKaZbuQV1h8A2q2hU9Fcui17aY4XwHxT9VL8B+XsNm2fIaV3CxF
	 CrBGRoMc8UwYk9yWFRQ7p8JTJHvCXFbaiwWkWGouYk/i4TNHQDYpEHPTjkYVUnorI3Ihj
	 OJjKe7r2XVhRChjhjuVE349Q+BN9EYh306h3qbCEnLZsE+EwU1xPkU4+TNIs5oczCHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EYXf5+GY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 689B8606A68A;
	Tue,  8 Dec 2026 17:01:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EYXf5+GY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 826E01F00A04;
	Tue,  8 Dec 2026 17:01:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749298;
	bh=t8bEBKr589CgovAL7Slu5ZcJ0DJy/OEgfF4eL2xFsk4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EYXf5+GYIf8eTt0eBahogi5ryJI1PcxwIqvVayCOhrT9MC+RxkPkSeUdo1gEHc/KU
	 DicC5jfzdmaBgqRFFKDqXBrZUihSKSXkVst/iIb2uMJDPVbBkm2IvQkOH+CapdPQ+q
	 Ef6Hv0RRNF42FxpbVUS8PsZUXFpAR2ULVi/oSjjLwKhDLNitzNyDyrSykR2uTv6aFf
	 a8Hm8SpkuGXOcrQosNE7YhTuDRb+I7LfnGDKLXdVWWKZMk8SBhDi3zdJeNlbG3YJuL
	 xbxgylbgvBOgPV3/MnXTqoOTuCd5kHm4ncfx0iqlmavwkRhCc+WAfgQaelr/EFHNWn
	 xvaV5hCiBEh/Q==
From: Sasha Levin <sashal@kernel.org>
To: gregkh@linuxfoundation.org
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	kuba@kernel.org,
	linux-hams@vger.kernel.org,
	Bernard Pidoux <bernard.f6bvp@gmail.com>
Subject: Re: [stable request] ROSE memory-safety fixes for 7.0.y and earlier (merged out-of-tree in linux-netdev/mod-orphan)
Date: Tue,  8 Dec 2026 12:01:10 -0500
Message-ID: <2026-12-08-1-daily-reply-0007@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAFAa3YDtvGOSw4Mo2nMpEv_+75r6pC3o=wgcHqs2exCN28ZbQw@mail.gmail.com>
References: <CAFAa3YDtvGOSw4Mo2nMpEv_+75r6pC3o=wgcHqs2exCN28ZbQw@mail.gmail.com>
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

> Here is v4, for 6.12.y and 6.18.y.

Queued all three for 6.18 and 6.12, thanks.

-- 
Thanks,
Sasha
