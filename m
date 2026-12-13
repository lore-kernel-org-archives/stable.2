Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182769;
	b=Lp5rTsIAP+qsg38syqbo6XdClWOferPKpqwrJ7gNv8J1ZweMANidMR280d+XUadpR+oF
	 kAQ8eXZZiUfZFAy1vYygz8AfZlKyItBk8bJETtGcfN3FKMUWwf/Ryyx8qZiBMWrGLGYrx
	 trIzHb9YJZa40v5281DefCgmGPyR4pSy3vlSE7aYASRs1vnOEPoYf9uM4TebXRnr+qgrL
	 diCqa7zp3ihdJ+8V0yq9I/ze983OEKWD/xEA+eYIih+EeRNssntdBZPMb6VBdJ83H82dH
	 KuELPCqJfyk/xQqaXBcH1SDCYsUs78JaWjeD1YsLTAih7YdVuaZVXpoYOIgNKoC15Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182769;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vLtqak9HWmr3HK6mMRqcR/1fwJltoxIHyxiRWin3MAg=;
	b=Vvqsqf/oEIV47UNQ8Ur99F8XBxnY2FWavA3ALzXOpenih1SZaj8AAWhDTaGxmRLrCD5o
	 6BdLwz6YzDK+EzOYzCvHbsXIdSurZ7tEeB1WtO4OvZkiuBquKIdGf+Ych1s/uu3vDk1C1
	 +6lEKDOxIJ16J7648yNTSEFI+xBc1YV1bmXrPUs9dcft9Trv062mPTBwDAGvlgZuoHjj8
	 FXgJ8tMRYdyUgCQA5RZbMM4Mwf5UTSnGwxGIvn5gKqaq2LAqMCB//2/ttzAc191tXT9Id
	 lP1d4EGmqIXMW762HXeodnWa4vJhpqmWq7LvAd7DJQzQFbaDdVdjjGTtqn60yCiDBIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mg9G0O+E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 147B2606A329
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 17:26:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mg9G0O+E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC48A1F01562;
	Sun, 13 Dec 2026 17:26:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182768;
	bh=vLtqak9HWmr3HK6mMRqcR/1fwJltoxIHyxiRWin3MAg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mg9G0O+E+pKFJhG37JKLEE4JO3RCyeGyigTvXY0LADPXrAHARNA8q/BctJERXfre8
	 klcNjzs8geLgcM6Wxe78YSrIdNTTFnyhz1Vr+JgP+pRSNs0g2d0fyN0E/DraYQDKDp
	 NKXBBfTqtpd5fD3ZwYcjJNd0kOH1p7BPRfb+Mh3qDuNVg7qw/C6A7oqLjN86xkkVQb
	 g/g3F5jiIvipMAf20MIUyhjqT05vM+nuIRkUvukSVR3FjFSoAh06VJ+VrUEIKsEQ/L
	 xMp2bQHPmakRmbd8N967KH3c9eTBaRGemT6Gkd5vJaqCBZXANAzT0rZmpHqq9iBL7Y
	 bxxptvU1CIiXg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	mcanal@igalia.com,
	mwen@igalia.com,
	itoral@igalia.com,
	dri-devel@lists.freedesktop.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.12.y 0/2] V3D scheduler timeout fix for 6.12.y
Date: Sun, 13 Dec 2026 12:25:46 -0500
Message-ID: <2026-12-13-1-daily-reply-0004@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212-v3d-612-v1-0-7c9ae84142aa@certik.com>
References: <20261212-v3d-612-v1-0-7c9ae84142aa@certik.com>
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

> Two upstream commits for CVE-2026-74638 on 6.12.y.

Queued the series for 6.12, thanks.

-- 
Thanks,
Sasha
