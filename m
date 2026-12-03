Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305692;
	b=YFxSKAceHk39DAV52uDOviRKc89/wjL1SqEzInIl35zdxNOzqO3Yerf+7r/Y2uvZRJ8L
	 SXXawuiLmQQ5BIE2ZCAOYMKvvyetyy+Tytqs3SuaFqjqhGuq52bvHmnK0/uymuvWRWR3U
	 9QbwfLmzwax65lc8OFHXDdHVlodVMgRoL1MzTd5eWOngh1TaxnYrcqzFATpl5staStDhB
	 fKPdTmw3Aky/Q5zF2Y3sAf+erB65lUjMRuE2pRYBSYJSS6teLZDksx3yGqDpuMgTLzxcB
	 TcAbvUL7ZLPPMQGaKhGSJ/4b3unopApajv3HVY5EHImpvexUiS/TK72Ped92hHntwSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305692;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=a6UchTaNnPE305mwi/6tjTV7YbTJDtJP7XSvxH8sDs4=;
	b=iY/V9AYz/El6BT5pHgUBrSVpHyfGTZuD8Me1e+HwFVCBPNuJAoVDiGBQtRuUS3pK0iqU
	 cVrRNsxQNRIJ42lS1fk9OgMfqw1DjYI0kIGiNL/AACkCEv3qD3fUljlLMetBllcrwsaoN
	 NcdIy/rBY8rDzLGdg/PmZwELcZFadFOkKbMC+hUXQUYsscTpT/3y/GzpvzC5eke5CnZT7
	 IWeay0s1oJEjUmZc6tm6GSJhlxvp071i+yfRY1J5onHYS5E/3g/5FubGxENsNH1ZM8Axo
	 NUZwpM+yYv3hU839d34LjonMJt8PMj72mymNW/TdRPISV/fMpfh2Z1AgyozUex5/mRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdIN1oKB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4869606A689
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 13:48:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdIN1oKB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 887541F0089C;
	Thu,  3 Dec 2026 13:48:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305692;
	bh=a6UchTaNnPE305mwi/6tjTV7YbTJDtJP7XSvxH8sDs4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jdIN1oKBrnPI/+Y6cnkDOnWwwxvqg3lEWx+CYLImrVgi5cK0GI7sPVfRRQRUFeX15
	 yxtxWZLH1O6mUglqxjlYvhk+z/NWpWpCcExOXaidUq0R7xU41ac6vzBBbHNiVT2/I/
	 BAM1+X+luC7YBLDY4C1uHo/S2wSv4avVpWxHfRYJ9/N4N1lFWm8zkkcPgP3Pn4r8lO
	 gVc1N+wYmW/angMQEp8kfOBlOFKdqqKSgg2Bn6mlI2cOibDox6mBhAgApGFrKGjj6b
	 MUbuMc51xpGJ/gecabN1kagey095MktDDbJOVbP8m0fijMi5VgrzcvQipEPxuMnvjO
	 hMgWzwVkxKpUA==
From: Sasha Levin <sashal@kernel.org>
To: gregkh@linuxfoundation.org,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	jfern@kernel.org,
	Nathan Chancellor <nathan@kernel.org>
Subject: Re: [PATCH 6.12.y and older] rcu/nocb: Avoid unsequenced accesses to jiffies in show_rcu_nocb_state()
Date: Thu,  3 Dec 2026 08:47:43 -0500
Message-ID: <2026-12-03-1-daily-reply-0015@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202180024.2963395-1-nathan@kernel.org>
References: <20261202180024.2963395-1-nathan@kernel.org>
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

> Add a local variable to hold the value of jiffies before the function
> call so that there are no unsequenced side effects, clearing up the
> warning.

Queued for 6.12, 6.6 and 6.1, thanks.

-- 
Thanks,
Sasha
