Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851278;
	b=aLYbVUd4eVtd7oAAIsPFiuDug0Ti73QJ7k8Wi5aE2cGtS/Uz1U1R0ie8YawOSP3oK86z
	 2rmm4WN/euOAWbDPoXjRxOSaufS6ju/CgKfu05QKSV1U7PEZRw3QzklEtWO539rsqMV9t
	 dpTNNCKFgehi/t1WoUgF46nETEI/ucXDO+6+Iz5F6NwTx5aCAS+b/PDJzj63NXtP8MzBQ
	 3/nk2juFkmBrDTT5wghtRL415xwPWYzZR5dSRL5jbYxML9PyF8qghr2QfUAiQFZcVSCFb
	 ojFLHePY9jc5PLYi9AbRn4GIGgD3z/Ichlmar1BosK8wV0rr95FwhMgplIvNEnPYrOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851278;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DkscE1NWA07gQifb88DGSXe65yIZvupnXLoIKlQWMXo=;
	b=zVx+1JXdVKFLwAjUjj1JRWJytTZmyid7vxVbdtA0pZ0jPTWGzpNjYoUVqp+ChuqRfA7+
	 Oo9jtPaKoBUgFqEEyX0wsPtG4nKhL74J/oSHk13Dzde8LfHpiK5zUODCrayk6h2OSsAsx
	 s//COhmyCvdu/0/gKIN9+4HVad07474vuLO5aFDeG5VjwdlQTndITq9CtaZQY4w7vpeuz
	 Ir6Y9MeJ570iic4nMCLpSp8iVcrHGnPFnwaOIKcnPAPjo5AJC9dkLHM5RMmBqJmeLswOi
	 0tWZ9wBBxnwlD9MpXyePPwf+2bCM7L/975ksg1z2skZw+hcE7h149KD+N41cyxjIYyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ISvFTp6R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56C6A606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 21:21:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ISvFTp6R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68FF21F00A10;
	Wed,  9 Dec 2026 21:21:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851278;
	bh=DkscE1NWA07gQifb88DGSXe65yIZvupnXLoIKlQWMXo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ISvFTp6Rz2jVEz4lchgdU5NlM0Vvo2SyNTEqnLUzIM0F0n07z177mOWhW79a6U4tM
	 HLIUKREGPzojzfyaMkECYom1GJj2nkoSyfqyJ11bWGxFrol+u6AZh2GN+miReKku/K
	 22L2B74F/ZXUnVKumN0otMtjTlm/xjT+qzzqnvPl9LgBUBg5BrXMZhOpLIeSaR6WqE
	 /83Aay/uFKarlUkwOK7gnKk9cKUCwqggLH2YyHI8ARwnTv8yfGcNs84VkB9YVFoMtX
	 Soz3W+cXaHz74HGf0S68wRDNiOya0GLV7cBtsRLL7I5HIzh7sGcGOiOvYxNzF+OtGF
	 AlUruAA0QOsiA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	kuba@kernel.org,
	hramamurthy@google.com,
	joshwash@google.com,
	Pin-yen Lin <treapking@google.com>
Subject: Re: [PATCH 6.1.y 0/3] gve: backport fixes to 6.1.y
Date: Wed,  9 Dec 2026 16:21:00 -0500
Message-ID: <2026-12-09-1-daily-reply-0005@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208200808.1472894-1-treapking@google.com>
References: <20261208200808.1472894-1-treapking@google.com>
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

> This series backports three gve fixes from mainline that did not apply
> cleanly to 6.1.y, in mainline order:

Queued the series for 6.1, thanks.

-- 
Thanks,
Sasha
