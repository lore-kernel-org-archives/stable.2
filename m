Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598407;
	b=RH6axORxoyXJ3kO+PPDxha1XfcherfUdOvL0Rfyq7qpgqTzoElFMzsOl7+W6N+AHwqT8
	 PZgejGrOyfKrcpSWOD+pV7QNPObG47jECAwnGNwyJqwMeYYglLcHSweRuNUm+5WLbmK6r
	 vL6YKHfwAwydRbPGvN/G0//eInZbkAnsWq8TiB2RyipWgrEy9YcPEXojGuhy19qmHrbZ/
	 wD4l8pVjda7f9wWuttoNIuIbMqOH2Feu+3KUZI8U+7xMk+QLU/KLjmQm6ilE8MqPVKF4r
	 ++Xrc3xgCh2Jr3SbFj9WcYjbESj/qx8HUFybWI//3y8DneaUmXBK1skrA8aR2d5/9Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598407;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=V/jsuZ/2P49bvDedjEHj/w2RuVRENzcgw3yN4Dddy/4=;
	b=fFl75uDUo747YBTGwaVMvd0zgNgwV79fOi9Y/1UZ9k1Df06cXXbzLhqN0CVutLqMXsaw
	 dOiVtqQKMrfgl8uOlyiAIUkKNpko+o0mHLUxFtUtXxgJxeQNJuaavf5oX1X9fZXpJABDv
	 WrMUyKwrsF2+QS2UcBC7hF1mLRKoNJ/2JKxFTl5i4kJO683Lbwb9fWbe1cWVU9GHOQ/Sy
	 dGyThq0uYhx1/qO7K1ycdree0isveFGi56X52fVzFnA5r6UdLTlQrK8ywl8ZyDNiOMX3N
	 E7MC2JRWtYM5Df1lxusXnH8MHgP+g6osT/lDSR2NmTf8eBnOqXV2N6w7MWKiTN3rT1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j81B20Zx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A1E9606A6BA
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:53:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j81B20Zx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AB541F000D9;
	Fri, 18 Dec 2026 12:53:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598407;
	bh=V/jsuZ/2P49bvDedjEHj/w2RuVRENzcgw3yN4Dddy/4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j81B20ZxI2aOGxIadYalZcKa2l65QhcCbswCT+ZjTnMQ1AlflEDjiHS/1XryUoWE9
	 UB24eQ8zwtMfFGdPUXgXoO728k93kJgTkAop9Go+rK8n1gw4r03mBqsuAy7P7W4n2r
	 BsgnhtAf9YPIp3k/nWLfy9YpEjxVNNmSHsPH6ytaPxvNKYbAw4j24/xBlNcTeUUEbN
	 kB9zHrfrbjqqMWGFVfsQAWMAkPzOM7NmHGUnP1KZHaRP9jbJSkiJwH4Y7pUqxy4mEr
	 lteg7lSFV/pnD/L2uZ3eNg7IgibmsfWa0g19cVDw9EUooUiA4KKZS8wPk1W5ds0dOG
	 nh8cDE6jivK1Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Peng Wang <peng_wang@linux.alibaba.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	He Rongguang <herongguang@linux.alibaba.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Arold Ngoumkoue <raskteg.dev@gmail.com>
Subject: Re: [PATCH 6.6.y] tick/nohz: Reevaluate the tick for kicks flushed outside hardirq
Date: Fri, 18 Dec 2026 07:52:42 -0500
Message-ID: <2026-12-17-1-daily-reply-0024@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217003539.39979-1-raskteg.dev@gmail.com>
References: <20261217003539.39979-1-raskteg.dev@gmail.com>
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

> [PATCH 6.6.y] tick/nohz: Reevaluate the tick for kicks flushed outside hardirq

Queued for 6.6, thanks.

-- 
Thanks,
Sasha
