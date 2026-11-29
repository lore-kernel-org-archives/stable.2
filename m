Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978825;
	b=Gac8WoclsPtmMirtovPhvjokihTWFY4fJJmonXKYVFCjHTQbHKDopU0cExHzQpoKcfCb
	 xQojviFUfXMhxfzac8AQ/nKZwDtXC5zHnEwytINJ5m0U9ebChNzVN0B7LgG+k+QWIVVmk
	 3VhwMq0j/rYKKV+mClNlbHomVOLkWII1aABpGNishaT9m1lRUiIvRppAr7slafDfcJeGL
	 868yyzbZ0lxOCp/kLree7Pp1AtXX7uOX/kLmaNffJyy441kI334curLcyb1E2VEwZbot2
	 hbyQy9Xl8E2CrcgK9l+zlPKUFk7WQeQDoFaUT7cj57Rt3c17MoN6q9X5T3MI+6c6yxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978825;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1z++yPIOCkTK5xm6OhKaaIJgYxgzlg8aDjm3Qi3K8kQ=;
	b=wmNLUCzR0DOIxgJm7dHMZK4QnHUanBVBAbfyij7f7TwLedceattjnfL8jHmGZ5obmSVE
	 2131DBcGwU7G74ix5SIvHuXO538mOX4e95mvMyQMdeMY439N6cay5+VoRIKL96EnavZC+
	 WEGoggsx1kEa4wyW5/RZBhYVEpGVaKSyiEXvcFOfqqCcrIh5k3ALHswX7eFwQWsNk5szA
	 qfqw55C6jRkEK/sQBSPFd/HL74t/+PPnd6R9zcVa5phTrHPlW4MSqf1aITp495y8S9dnX
	 6j1QePNUY1dLjhgUbbyO3CtWBMYxwQYY6Ia7rZNMkPy+BnBBsH9e2kl7pZgKc7wL7Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MPpsl0K6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5B6B606A32C
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 19:00:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MPpsl0K6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE3331F0089B;
	Sun, 29 Nov 2026 19:00:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978825;
	bh=1z++yPIOCkTK5xm6OhKaaIJgYxgzlg8aDjm3Qi3K8kQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MPpsl0K654ntiZpwbBO9T/LDQOWNfLoRUY04Fd1NO3bmif4OgU9RMNZ5TiYrPWE1Y
	 amH35+7tqVFWBGK3+ygK8bGW139wRgDK7xi3IlLrqhtQN8S6dF2aCDuwl3LHK9wz0w
	 NnznPQwymU2whLNKNPJ61Q8JwwJknUbc/PkcqZfvm0RlWGAjvR7kA2ZMN+ECTxaaWY
	 U7UkkqxC9j+p7IpH7O2jyodhfYdw4mFqCepRY4J1R/ofury3xvcWnOaADBtXyTLhRK
	 DL2wR1K6fKW34lhuvgjDhvTReBnJYG94S0OxdP9Um4oOVuiJyO3gK0NAf5MfsG6xjz
	 4K3GguPf8tIZw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Daniel Wagner <wagi@kernel.org>,
	Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.6.y] nvme-tcp: fix usage of page_frag_cache
Date: Sun, 29 Nov 2026 13:59:44 -0500
Message-ID: <2026-11-28-1-daily-reply-0017@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128-nvme-pfc-66b-v1-1-1e9e62f279aa@certik.com>
References: <20261128-nvme-pfc-66b-v1-1-1e9e62f279aa@certik.com>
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

> [ adapted to 6.6.y: no lockdep key cleanup in the queue teardown ]

Queued for 6.6, thanks.

-- 
Thanks,
Sasha
