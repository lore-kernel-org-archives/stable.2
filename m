Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962397;
	b=PRoo3PlS67yB5aRgAuQWYVdzPAoGC5RGqJgkxaW4o6UcgePmVHhHi68EQdoeNOFHkQFw
	 plHssqCQ5Sh8y1NloGcOldyQ0xTlT4XFqwpYplzkEILICsF28qQ8ypIxYFK1wLhAAtC2S
	 b5lyLvZxhzbLIWa2eLsAx5likdx2yEdaPQrOl6NGqREhHTyUrt42/vqw9uA/+sEd7XTfY
	 yBHN59ZppfsN5Vrn8497QVu4tsld5IAo6EELzzfI7UJgJMvJWRMO8p2Y3KlZkQrftl7ig
	 NtutdvfWZ2UefXnqHaoxwUB6wi8HdqkVvyy7uepUb6RaM/tqofJxFt7lnoYoDPwKKUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962397;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8G6Fn5SxiO+MLJy6SLHZq+coiFCvkVnFA7HYHsoQhZU=;
	b=AhpY8HIVAopTad/8QV7/3yHXL5tGDUBjU8uEIOqgaFlcElpDac/L5lUBVYXL5FfA4DZm
	 SaBDJtxBrTgg36HfOwOMGsAR6B2/GQCsByASaokyk2yhnLQOFer/x1rtGA0bcmc8gU5mR
	 mvpBDjFjdZ8/kBfdCG9ChANrj18P2hr/mf5h/GG8k09eQlGkRRDr5YdfVpZYHzO30/ZEi
	 QMpL0dVjVqxLalDbKe6HesjzOZmg+zLsiMOcsAbxpolhTPDaLfEKHSN2PG4cEAh5EaAxY
	 7IdYQFyVg4pdg5snRRP4tVAKIiLinAN8wZn8pesj4FzDZ6NHQQ+BN3pa/2I3h6rey1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oHheJTd+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56DC5606A334
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 17:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oHheJTd+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9C421F000D9;
	Tue, 22 Dec 2026 17:59:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962397;
	bh=8G6Fn5SxiO+MLJy6SLHZq+coiFCvkVnFA7HYHsoQhZU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oHheJTd+LQEwhpXAeip68kAuh3eFjpKAkZor9MKfkJGij8lDoyeMjyKUFjMBEHmLV
	 rTQ3sPB+n+kmg3RHTfhps7WIEqEIhaLRHY67nLjqVYQkRQfb92crjtZeoe+He8md92
	 H5f5hIiahqt8ec4q6VBsurWB0s8ttbX2eSbIQCejaZA6V+JCX6eR9b+2pIBvpg0qub
	 yO2rq0U38eUVgTic/JLsvmcU2Dtoo+/EOFHIf0aerNoX83omxtSDCrSBmQ2FB4La3T
	 ppwcdrtoL5RvP+EIe366iuQXOQh0Dkc7DJ3RKr4i7BCUez4PQiCzYo7NzW9KkwK2Ey
	 DWW/i0AHdD93w==
From: Sasha Levin <sashal@kernel.org>
To: Mark Bundschuh <mkbund@amazon.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>
Subject: Re: [PATCH 6.12.y 0/3] smb: client: fix out-of-bounds reads in CIFSSMBRead()
Date: Tue, 22 Dec 2026 12:59:41 -0500
Message-ID: <2026-12-22-1-daily-reply-0004@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221154943.773279-1-mkbund@amazon.com>
References: <20261221154943.773279-1-mkbund@amazon.com>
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

On Mon, Dec 21, 2026 at 03:51:55PM +0000, Mark Bundschuh wrote:
> The fixes of the upstream series https://lore.kernel.org/all/20260902104207.1820332-1-diego@bynar.io/,
> in its order.

Queued the series for 6.12, thanks.

-- 
Thanks,
Sasha
