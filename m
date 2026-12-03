Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305691;
	b=PEWdLRDhk/DU2b2aQAXd09Yzd8iulsWGinHDms8eYQbbnVNH9OY0etyfnoW4pSiP6HqB
	 8GE2bj9Bh+jCi0kPsSotk4O2ohd1EwmOM8kuhpaS/aPGdY8J1W/cCa5kfZCpJhKe5zZRL
	 giD24iLsD23bqgd+/f7THLBX9ZNVuldbPWh5uIcd2ll9E41jcTAqX3rfZph36aljk6NHJ
	 aRBQi+LS10ucf44cSpc5PaK/+f9TOTWZ9AD3sDxWNbmhzcPeLweJs00l10bh7lx1tCGQ8
	 62Vs3b+BGOg/xanxAfZB9XMvhwd2sz5do0UHuJC7VnMteFhdtaXYbTLl9Rjpl9om1pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305691;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+Jv2ZfNRAP7wPZ33JuKneaMojnT7HO92nQucDQvMv8c=;
	b=aCu243nE+ULRCQohviopD0PytkGxp7Z9/H/JTN6cApKjphBV769rPia+CUHsqfqGD/fx
	 8TU+JGq0XP88UFW2bTOMcRCjk258bDHZruN/pMO5i8PrqeqFw7eVCWmHm0P5eEWoY9Rry
	 /6k7IP5d1rSqIWUFpzf5LSe4HpVTOT5IQYxNetNQ6/WODnGOr/VpJo3VyWQ+r8YHTiiDZ
	 isff11joJg4Gab3tdxz6XxYeqNcFsPZZSmdPKqe0bCqxC2sD9vVgiK666HZrDz5gqlS21
	 EQuBM9aIqToD13LW2Y8FInpt2IgrfdC7alvVVKttYjymsOZ9mIArcJy6tW10qouppjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QelT/AwS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F81606A339
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 13:48:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QelT/AwS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CE901F0089B;
	Thu,  3 Dec 2026 13:48:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305691;
	bh=+Jv2ZfNRAP7wPZ33JuKneaMojnT7HO92nQucDQvMv8c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QelT/AwSocmemJp2kKnKUWjLMokOhpuhq92H1/39AjK4pqm2QGPIWOoCgBjRQ6BI8
	 taCoemsWazLohmVd3T+5RrwvTcb4d3/sxoSgkouOROGWYmW/iIz7N7sM4d9FixigVm
	 F9Cvnj08cztuXvxvMLNV+bmVAMep798meyTssIkFX5Rt6HPWjOCJ4SaPoFOCKi5w7Z
	 bGtJvFTyPeuNp2HUlz8jwGSBW/cqPJ5UBwomLfcYxbbz4EdAb1y2O3cZ2BxAvR9H9Q
	 5qOa/OIfSz40Gi2Ar9Wt8iQVjF3iKcRU8L7/XUPVmHQXBGSRi5WlPx6d0TWkdmD4Kn
	 WF9aF9S3oom3A==
From: Sasha Levin <sashal@kernel.org>
To: gregkh@linuxfoundation.org,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	kuba@kernel.org,
	matttbe@kernel.org,
	Nathan Chancellor <nathan@kernel.org>
Subject: Re: [PATCH 6.6.y / 6.1.y] mptcp: Avoid unsequenced accesses to jiffies in mptcp_reset_tout_timer()
Date: Thu,  3 Dec 2026 08:47:42 -0500
Message-ID: <2026-12-03-1-daily-reply-0014@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202174449.2109291-2-nathan@kernel.org>
References: <20261202174449.2109291-2-nathan@kernel.org>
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

> Add an explicit sequence point by splitting the addition expression in
> half, eliminating the undefined behavior and clearing up the warning.

Queued for 6.6 and 6.1, thanks.

-- 
Thanks,
Sasha
