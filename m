Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278968;
	b=ggsoKwtIDbTu9DUoNRHTdePcEpuHlLEAlQVM7D9SVvRhTD3Yrg7nKKCZITCIv4lm1dFf
	 a8tVsm3rxhokwp1ppMej44wSCoab1urrgOEpX3liquR3W4xOvlOPAe9/V8TTM+nMKnR8q
	 +o/1xjy8QOASsRlPPU9Md99GekhP6gYqiadsl/ZBNySezWj3023xchPcimellmEC6DWVi
	 GbQUDBzT8JTBdvBlj2Rh1wVMyqSMboAcdOeWY/R54naOyn8teKPPynQ6MkPJMD64aMyuG
	 BvGWgp10AH8KVYv4qVdNhfe1LEyI3vU+J2w5CJB6tWOR8ImRKSJ4WvCt+PU564g/mfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278968;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kcP5AFE/+2X3NWPz4K5D9eKDBizkZWjkbU+YNhNU2sY=;
	b=KQ+E3uQVhqSMxSRznupkVWWb2knAMouc+7ljmQ5xmEhLFRzHTIV30xl1qRBeZert6pBD
	 NNoZaUt9DHUbWGbQGzmC+6tyjfIwFK8/Hmg+1YHlYmLGCCvYQLn2GypqGEzfMhgyjGNi8
	 Obb1fvV8ZAq5EKEgPHGB80EgF+S83CAbT0PHnfkOov1K93aqnprYgTsSluNts3+MuDpfE
	 Opn+qTdXo07sInG9wLfNqDqDpaCnKejBx7Eofdh36OZ9UcdycLDtHYx9hXjejBtQ7hHAC
	 AHqBOW8HTDJXwFIgR2GLAup+XVUwKa7PapXXOCY5hmnKrSdJQVC+lhTimXxk2a1GEvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MokE2dvc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10485606A31F;
	Mon, 14 Dec 2026 20:09:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MokE2dvc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C28ED1F00936;
	Mon, 14 Dec 2026 20:09:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278967;
	bh=kcP5AFE/+2X3NWPz4K5D9eKDBizkZWjkbU+YNhNU2sY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MokE2dvchTzKxB9TR7SxY5pFaq2db4xoMwnXi1E046l+CEQ9ElXzuAD826H6hkkXP
	 QilqQCZzPO27kI+v5b2aBVNKPss133JMZL7M0bJXYErmvA3CCo3BobPblK0Qr01iXO
	 wBb93OPdC4CpV7qZstRQx3Nv8wwlFuhnvLxoFn7Ec4ZUCk86dQe65m98qiQF1LN9Iy
	 Rnh0SOndJZBi0w1LQNXHGd4qBylXa4FyzxQMissJuVScMhiicAJ3NXLQ797oSPoXVS
	 QiAp3bov7QFAshNGM24NUz9eDjoL4eN7LyMjmmUz7FWalBnthyJTbCZB3SPqraAOJV
	 4UtpYnQNt6yxg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	cjubran@nvidia.com,
	tariqt@nvidia.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.1.y] net/mlx5e: Avoid WARN_ON when configuring MQPRIO with HTB offload enabled
Date: Mon, 14 Dec 2026 15:09:09 -0500
Message-ID: <2026-12-14-1-daily-reply-0008@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213-mlx5mqprio-61-v1-1-935496393079@certik.com>
References: <20261213-mlx5mqprio-61-v1-1-935496393079@certik.com>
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

> When attempting to enable MQPRIO while HTB offload is already
> configured, the driver currently returns `-EINVAL` and triggers a
> `WARN_ON`, leading to an unnecessary call trace.

Queued for 6.1, thanks.

-- 
Thanks,
Sasha
