Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413800;
	b=OrQ+T4qF3BDJlWe5yEbYlXT+sgcx9c44G7bKQmeZ+QMfDHJ6dLoAjCjQ96Ne89odeA1M
	 p/QdLkSysAYDqdq+TtCavF+HsbJX3X98flRfZcYRyD/7AhGwiZXAWTPpU1Bnea4Wp13Nc
	 GttMRCnRmefpvhLdLsgQiAYAEcss0p8xw3MwdcTgLKTxDesLMd1qMnsoHepI09HujZEHQ
	 iD9P7TReX5hP2v3EdT9CgBPAI3ByRgSA1uOWobs3qM+BA1O6pCNvz5ti8nO5NDQMRR/oR
	 rmJrsayZbD468YJ+Us8yGfi8u8m4Qtn/tM1TAYJCUg8UuxLNPdjEIbFQce5xjMhgG2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413800;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zFPeGBgAiexV/3/wWqhlJrbTdImoimHwKQ80Id7/2RQ=;
	b=kwCxAFP4QiuLClofySNsAAFOHVv7DbHG949JKAEL52dasff9F19pOqgvMA8+OLPwJmWl
	 B+v1kA6Zu+KiU2Xp9LtQ3pceG36VmaM5iSoHGHBgS3HbXHLhyOhYGk4GuRJ3u9o1c8ztM
	 BKkzxWmv8IrhfB8LujpsOnsguq2xp4TBBjqNxnpKMtqZ5gkEH6XK5Nic2Q+pubtxDzTQk
	 mKY+TV5n3GeCVnjOTk6lpwbdOVSdS7RXE1KdNtYqKYbBTsa1eOJgsSy2GVutOIs1nGfwQ
	 IyglRmtYG+x0+rbfjKUmenbv3xCGHipoiGZzyie9hK252dRwl4Erat0Yw3cyht5IgBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B8vPh0Nh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27418606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 19:50:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B8vPh0Nh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 310551F0093B;
	Fri,  4 Dec 2026 19:49:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413800;
	bh=zFPeGBgAiexV/3/wWqhlJrbTdImoimHwKQ80Id7/2RQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B8vPh0NhmPXD/kN+byVx9IxFdu7eilRVqmG66zJ3ZBMpeHOOiCqchG3pd2QnS7PS0
	 d799ZzF5JtXVTB2gNoyeBvJucGNYouHu3GJK0y7PUNGCPbL0otJuDgI0eMuLVUmDb3
	 O8a/3xvVbjptj1itPEZlMT+I7rWtU570sMBA7KWGwpZPD4EBIsrOA/CJgdFMk1Q+FD
	 UlMZZs6qL+NEFC7u5zWDxYLgzYtlkSw5icki4c0s8YGQUJ86CvxTBh58mamOuNUnN8
	 qMYOU1Snv1PMSVzLTmYD3BEQ6hT2pRQtbtjaS9Mki5ua1SkLZ8DxHVWD3vCk8t6o/V
	 ZSIgGwDhGAF8Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	amd-gfx@lists.freedesktop.org,
	Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
Subject: Re: [PATCH 7.3,6.18,6.12,6.6,6.1] drm/amdgpu: clear the entire mapping when partially unmapping
Date: Fri,  4 Dec 2026 14:49:42 -0500
Message-ID: <2026-12-04-1-daily-reply-0002@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203210330.1038116-1-cascardo@igalia.com>
References: <20261203210330.1038116-1-cascardo@igalia.com>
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

> commit 8b899b15cb3f210f476e044760f0208f3182f9a5 upstream.
>
> When we partially clear a BO mapping, we only add the partially unmapped
> region to the freed list.

Queued for 7.3, 6.18, 6.12, 6.6 and 6.1, thanks.

-- 
Thanks,
Sasha
