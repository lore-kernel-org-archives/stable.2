Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798332527;
	b=pltUsZtX5kYkbxrDC4ogrfuDrDFnJHfG9SzFfZlt2i0wPbxAUjbjKLa+BaZFR3pfF1S3
	 FmK5kQ6KvwMgp3O6ANSRJcEIu51Z9H6TTfo71YSkOqfZB0iBQKjhY4RmDhgGdXKFgU/p3
	 k6fgCAGcvRGGaHm+0dPD0KBVuHXojF40NDULK84bHWuRPHINTReqdQeWn4QWd6P6Ru+gD
	 XKLvyBoyyEtKGRu1QPBfHZ0mfdOihjb6jeW6uu5gUH8st2zbyO0OJMiW8dqlmsg53FTCq
	 MA1wnkfgMFkmkI43XgEFRq7/VhJ+v26RM4xN5mIQmyNO2cO2SBDkW7w3BYfeo/MOHTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798332527;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lTZd/Lmnv9B7SfSRGJCWv+KPlEVxWRZmjslnTcDi38I=;
	b=4skEHa9qvJApytdxFu38SyHngEe8xxmfx1bUs/HBBUSKjG0+Y/gO3utnMo10TFCiiPNK
	 2bxVlloKIRBVm6dZJBsJtifFt4WQihA43bw2bv69VLnNM3ZYf6GYHPCAWY8mEmnj4VrZA
	 Xq+E7dCZTr6NKRnPrFrW671WJ9uhKVIlngHdcnklGuakPQO7V7XDFtVeL116aQ70ledhj
	 pDhs16CgQaGOTCYRIlf950ClMs9D/Uz0BF/gNCWsiaFFQZCeMoc6dPDPgTyd1m5cRf/xg
	 1zdbIBrt6x9rLKkG902C1GVUQbLrzK4Npkwu0orug09AiJjO4u25rNA6NSGscKViU/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmkfGJQv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF5AB606A321;
	Sun, 27 Dec 2026 00:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmkfGJQv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99C9A1F000DA;
	Sun, 27 Dec 2026 00:48:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798332527;
	bh=lTZd/Lmnv9B7SfSRGJCWv+KPlEVxWRZmjslnTcDi38I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jmkfGJQvFbid5ht2tJbOB1nPIQBtN88xLlB0GD3apwUfNQB0U3FxTjliaHE2Mw3UX
	 U+B8Zsqn+jN9hPoOD5cyxrUBLF1PD3lwWcMEtJyg4DdQEpJ/rD99kagTWS63t249Wd
	 YvU1qgjln+g11CAgItVGtVdooZ4tzSWRh1J5U+Uo9d04wzOHtIiAKAJYqDhYTsgZKk
	 U6zrOgSiI8pB8EcyEeZtuXARn7jo0tD7KVWO5eSe52hhSD46LaF3TVQoK55Cvn8XUC
	 lxPRzXdRpFdBEmsTetZIm0lPFVab7qx++0gCkfq9j4WZwSyIlbPhDqovRCATeYjWlH
	 0FYCCbV2EfFbQ==
From: Sasha Levin <sashal@kernel.org>
To: Jens Axboe <axboe@kernel.dk>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: Re: [PATCH 6.6.y 0/4] io_uring fixes for 6.6-stable
Date: Sat, 26 Dec 2026 19:48:34 -0500
Message-ID: <2026-12-26-1-daily-reply-0009@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226031638.3146773-1-axboe@kernel.dk>
References: <20261226031638.3146773-1-axboe@kernel.dk>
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

On Sat, Dec 26, 2026 at 03:16:34AM +0000, Jens Axboe wrote:
> Here are 4 io_uring patches for 6.6-stable.

Queued the series for 6.6, thanks.

-- 
Thanks,
Sasha
