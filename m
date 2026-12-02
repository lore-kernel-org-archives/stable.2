Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219332;
	b=jQMiNKEbHZD34C7m+aX85hH3fZIJ1DnwhrgNE6c7AYACvBYIsnWxNczCzhWRbjdIyGiE
	 ChKpX7Qi64THAutKVEimjbbtwAHaq22IhjTV+FBQ2agaxPn/ll3wNKoiHHEgDBFc5cjfC
	 K91tsLT4lP7NdzUc3qE5nSJBghAu52lxUaDtIZ8TaOkfC2xk5UhPphEkumYGQYowjU3ZV
	 Ty0jcKxdp2QBHxc6/GSMm3e7fChnOLMaXholYSI+Ck9zBj2X0Dkpfczjjxn74pOaPEQ9e
	 dd+HbkTHHy/uclTGpotssMJwJPcJrba1VvOOAZnjONIWomqMhuCc8ny0Pp/98hW3bJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219332;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VCPYMe9m19g+iDpHcs499s9fyc+vBEmEhYEWrw/bb0o=;
	b=fwptPlu68KPVvjmfhu7tlC22lb1WyBStJWCoBqrTUmgC+5s/1j5FP2L1FkDS/xUL6CIA
	 z32qipWNX27d8K1PSI10IUtUuf3LDB4q7fXW1SzRl7NpzTyB98//KliI/MWwkeYg1y9fc
	 gVSNLHoFOVXuyVXdMikBinfC6m2mx3eXKFIOr5CSUqPgw6YerCehcJCTW0LM/8buKIOTV
	 U/XAiT7xKHpKQZx88KaKu0Goh/1PLXS55BiAInNOZoLdEULFmsMSjEnSk1IEskkXSohY5
	 6kPPguIjMCUvlyrw7I6xVUi9Jhi50SVT5Mpa6Wnz/FxmsCjFHga+wSjrIgu8HgsrJcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DAYxU40P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C849D606A31A;
	Wed,  2 Dec 2026 13:48:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DAYxU40P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B88D1F0089C;
	Wed,  2 Dec 2026 13:48:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219332;
	bh=VCPYMe9m19g+iDpHcs499s9fyc+vBEmEhYEWrw/bb0o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DAYxU40Pl/Pdr827i/FjQNe+qE0erwluJc4UsmsD+r+bWZpXX2yuNRvtToQXWOGke
	 hfPP+/9bM4gvVBrly7PbpRv/voyFQVIgpbB+TBFyDHdG+P86ns0uTFsAFuDALFXsE2
	 LDYWg5StZsL4SV2GKTvg5fPsxzaIr49HmoRDfWeP4/ZNVwfS2zTE+zQBPJ8jGyWtw+
	 uAqmgb+O/1PyFThM9flIYK6Jf8EqS4EmHHQkfn0d4m8Sw+huToLSqvbMQJPNCRZd5D
	 2EE8IrNZCB+/vguIkV7ra1+y7gOKS8rHTnhBFdQ0iWlik+2ezI2Mv2VfyINwMdQZ5y
	 yFo22D2zJF9Pw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Zhao Li <enderaoelyther@gmail.com>,
	Johannes Berg <johannes.berg@intel.com>,
	linux-wireless@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.6.y] wifi: mac80211: validate extension-frame layout before RX
Date: Wed,  2 Dec 2026 08:48:16 -0500
Message-ID: <2026-12-01-1-daily-reply-0003@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129-mac80211-s1g-66-v1-1-f197441f251b@certik.com>
References: <20261129-mac80211-s1g-66-v1-1-f197441f251b@certik.com>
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

> [ adapted to 6.6.y: use the branch S1G beacon layouts for lengths ]

Queued for 6.6, thanks.

-- 
Thanks,
Sasha
