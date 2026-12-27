Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798332522;
	b=z5AKrdFPvhIFvGWM2//ahsZFBacJhqmQf6O/ABAcxnUfxKYwSLT2mz3sXy/Crnx7zV0v
	 DX5H1+ooH6T1nNhlxTYIBZhwFfnJglpp53bXOBbwsTy8MT/mlOHHMGHVVKG37sVuQJqOY
	 +Fqe7EhjGT3bQXTmgCVrPnbnYY19Y7evF7UjnhYVbhoAtJCQSh715ws73Cogivf8dxAlt
	 FauoxAQ4Q/f0gsnii/K79kbMYhaFBF4pKG2fbeRj9rLhjAyzR2hDZkp0cjC3iy4eAAnuc
	 pqF3nHKn/4eqCVG09zNb64F8qKEEId+JE8tYgOYCsHX1SlrmDD2ue94h7eCaMNLm69g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798332522;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xoBXOk7oHhK3/AZp8gU5FCHELjfEgOp+BqbH26gsvGU=;
	b=hbcHhNaxWQHdLdVJxqOBt4M2J69xazX+fh9VLx0W9FpVrAmlgj4FGOxamDCPeOBtHK/W
	 261duuZVXVFbYS81xJQfRfX2A/mg3/GjR4xLfMTbob6NdgSUpclkEUOW7zlZDY4KYr9Pi
	 IXyUHXxlwU6QWkpvHAzbovl9l2GsdM+t+rjpd2aNM3L0GJMQcUaP4WzJdZtQGhuE2TTSm
	 aJos/9GDiximoOSaNVIQFwUT+qdfs7DUYKue+nj7hvLf6KUidRTyn7I4X6ngPDBtQGf5Y
	 tdo8kzT+VaU7ba0mDYyUkSeqSVkZ558kR9ai71Cv3MLah5w6XqXB1h0qNr3YKm/A9WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dm2bHCoG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15568606A31F;
	Sun, 27 Dec 2026 00:48:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dm2bHCoG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DEF81F000DA;
	Sun, 27 Dec 2026 00:48:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798332521;
	bh=xoBXOk7oHhK3/AZp8gU5FCHELjfEgOp+BqbH26gsvGU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Dm2bHCoG1O0C9KMJ+IQephUrje2q45HNwfag92z/n7IhN8+trsY4T2PdBVOjwWqBP
	 Mrd+6PmGRla2VMLkTbFm3Wa6bY+r+OoECAkXBjXtUPGQg8e+63fSQNkx9klBpmOte0
	 mayFZuRTAE3dssQe9iY1n6HFfB4xtty10DMDJGBHjEN7RasCzApDYZlInPfKmoj9dL
	 KJgMDsRKkwk+WelGtVqbvTx/hyYrpURRwjGQV/caecZtC+MWNcswW08XwbolKHKg7l
	 yjwk6IMHNBXHJkLgKKpJoqG+m5+u5kwWT2nB1xNQHHAmXIqRZ+cdAN3m+LUAhKFefy
	 EmHykIZwq11mQ==
From: Sasha Levin <sashal@kernel.org>
To: Jens Axboe <axboe@kernel.dk>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: Re: [PATCH 6.18.y 00/17] io_uring fixes for 6.18-stable
Date: Sat, 26 Dec 2026 19:48:28 -0500
Message-ID: <2026-12-26-1-daily-reply-0003@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226031519.3145372-1-axboe@kernel.dk>
References: <20261226031519.3145372-1-axboe@kernel.dk>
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

On Sat, Dec 26, 2026 at 03:15:02AM +0000, Jens Axboe wrote:
> Here are 17 io_uring patches for 6.18-stable.

Queued the series for 6.18, thanks.

-- 
Thanks,
Sasha
