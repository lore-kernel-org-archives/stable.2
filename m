Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749304;
	b=0XXQXjfhSauNkSBbMhVjhgWQsCVmLCnuddWTTsd/O/HOFjF9UZYakbLRSwtmi5BAWTy1
	 EWacq53/YMnsYC5eStnMC6vLV7JDA5OUj6xo0XByCylwONdDhUdEoH86y7Qj+gDXmGiow
	 zFki4WupACa1S5PUhI9keO/Gr5xKK7oVpTtVkZP0ow7xIwp0Qw5sk7WxA/7z6kMfjIvku
	 3HOAdaTwXzLGYR7JuZXKSBQpFCHZu/jgxD1KssF8SsryVBIky0LqHNFh7mY6xHUruo6U2
	 /Yx4WOlwI83S/83QxwFILBkRsCpO2PM6zhOxCvD7dqyP764R2MFTZL9F6PXHaihHnoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749304;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XOPTZ/SNte/bLB8oWE4/CUihPFZJY0jBaOdq74Bbfg4=;
	b=eWzPQkAU+eW4+tys1TSHmBWXeqs5Tqo8fr/K7YKOydGP/5tDJPd6U11wakTB62toVyK5
	 k0ujrnkenOu+ETYPigSDP/26iu5RSv56X29LphXAiG3ETOvXgiLrFGUvjattZ4YI1t5KF
	 g8g8mzBYvoM1no2Z+2EzChZFpVclINKnBstMIBeXrEJzqhv1hfzJXFKqoN0wRx8DCtGf2
	 DQRLcGSsLxUlF1aDxA2RJt3wPqQ9GRcCvLJdNhyzizCOTChNPE8jsW6Jgmq8QpCxwr0QO
	 cKQJMDQBORRIB6H4KN2/71d/ALCIreNsiGW3LW6Ib4nak+HB9AcBsu7Z1Rv3N7Hs6sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTH9Xca0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69346606A333
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTH9Xca0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8D911F00A12;
	Tue,  8 Dec 2026 17:01:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749304;
	bh=XOPTZ/SNte/bLB8oWE4/CUihPFZJY0jBaOdq74Bbfg4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eTH9Xca0+n+IPatQHSTdiIOcvThV8Sv2nvSe55DOvRR12j5bACNJ/gWgsQXrWrCny
	 SM8RLcDBlqR6ObuaZcXr4yXNJ4b45NARyYeJZlr1Iqdeh/shaSBN4I3poAEWbkz+sD
	 rz48Vza3VRJdYzFT/awpWeX+zqGgCziZKZM8YSCs9BsFDihPQ9fofPuUwYrE2ENrmo
	 lW2q3oR/FVeoaNZNqMS9/F4US1okHqeExIB9uZdFlS9WwqN82+tXf66anbn5z1uvc6
	 uB0J9nSa71EwugTK7uUwW+pF1VD4QqVhzYEYswJdtLNp9nekKrxth7QdtsdU5VIFKj
	 eL9SBq8NN3Lgg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Shung-Hsi Yu <shung-hsi.yu@suse.com>
Subject: Re: [PATCH stable 6.6 v2] Revert "selftests/bpf: Update tests for new ct zone opts for nf_conntrack kfuncs"
Date: Tue,  8 Dec 2026 12:01:15 -0500
Message-ID: <2026-12-08-1-daily-reply-0012@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208044511.55533-1-shung-hsi.yu@suse.com>
References: <20261208044511.55533-1-shung-hsi.yu@suse.com>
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

> Reverts 6.6.y commit 0ba57948dc23a01d3f43bfb15ee49d4654817fdc to fix the
> failure.

Queued for 6.6, thanks.

-- 
Thanks,
Sasha
