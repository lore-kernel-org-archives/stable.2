Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413814;
	b=3Qjcg7j03whj2TsMuHAnZxDsBOwD6KqkMIDN8EGCTx9DNp5L6zg+0zg8Ox9PMqrM3RD0
	 IwMQnuDAnmNTWvHo7pVpyeHFFk8uJLaDZWZmtEN51+iB/Ec6+lqkJd1hd4EhhPWTHQBx0
	 maCJMWGwjj+XleDdXF+T1gZZL4RKBwC28sFLwUXViHG8GhKO8gIIbfCxCk4jAaO3zYBAT
	 rIQtPrREvHEotLt3iIL2XbWkj7LczU+jMzwRZcaGSL8RMje81gZ5On4mKRLbovWwf/Khm
	 u0ZYmPhBbkt9Ri77HGxuVRpMKQROgLB/zkgYXK3dW4ySrHIeEUGTcKEdT+V/dTcRJXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413814;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ceep0cO3NSlDbvqkDi+m/qLJZCCnhht5v3kXDkkKlYg=;
	b=s/YSGdzXEso/0b6Wbf+KHwad+LbTH60KDZcqxjl2HMgUXyc8ilUZmcCYFJPmOcjjA6Ny
	 m1tcXWZxXmCr28pnCEuAjLOAcTuSaz6Ew3HuYhc3etOV+HlZHbnVSUklaBxBlcaSYX+pL
	 iN542tzwPTLUdrofIw/L2Bn16T3ZUTUcF/GEzpJgqAhsjHCu5N6P7OEg1aAKCLczQaF9/
	 I1P2FIxodhilgyIfmtKHOI4AeLKYfujV/W7KVIU8In/x0gSq2t343qbHDXwmrybk8Pa/v
	 NVJV9+FaSV+gfkOyv+xa+99kbn+NsmhnfAIpKhdr2u/N5zFcwTQ1l2pN0mpjL2xORdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MzfsSooH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33B45606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 19:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MzfsSooH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0B801F00A07;
	Fri,  4 Dec 2026 19:50:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413813;
	bh=ceep0cO3NSlDbvqkDi+m/qLJZCCnhht5v3kXDkkKlYg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MzfsSooH7O0SM0fpRVN8azaAzESSTftfFd8FU3KMCHCKTSn1+8NlH8MchsAt7G1p3
	 Sjigu/nIsI7DhvX1MehHTQKMJtJt/j+SLfug8xXcHcGwKKUMea3tcbwQD2/CozVZ9F
	 tX+wR/f2SwOXcAwKniYsOHE/wJVVKYfeW4Kxb62btj8qq5pxifYUr8nXkOWEWUTPT7
	 6eR3aOvIHCFLyykEyBe1f4RqtRjEI5wq9k6Lg8qaEhvnZgdbPMqcktWvIBYHNv+XSA
	 HlO4z0X2oc1ojnTUHZWxmg/KVIavAaMN4JdcXDAcDUsIEroQfcNwWbEXf/l1LLZwwc
	 ERHEiCwqJOtIg==
From: Sasha Levin <sashal@kernel.org>
To: kernelci-results@groups.io
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	KernelCI bot <bot@kernelci.org>
Subject: =?UTF-8?q?Re=3A=20=5BREGRESSION=5D=20stable-rc/linux-6=2E6=2Ey=3A=20=28build=29implicit=20declaration=20of=20function=20=E2=80=98kzalloc=5Fobj=E2=80=99=3B=20did=20you=20mean=20=E2=80=98kzall=2E=2E=2E?=
Date: Fri,  4 Dec 2026 14:49:51 -0500
Message-ID: <2026-12-04-1-daily-reply-0011@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179638554370.581550.8575136402922781935@kernelci.org>
References: <179638554370.581550.8575136402922781935@kernelci.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /tmp/kci/linux/arch/s390/kernel/cert_store.c:427:23: error: implicit declaration of function ‘kzalloc_obj’; did you mean ‘kzalloc_node’? [-Wimplicit-function-declaration]
>   427 |         restriction = kzalloc_obj(*restriction);

Dropped "s390/cert_store: Allocate keyring with link restriction" from
the 6.6 queue: 6.6 doesn't have kzalloc_obj(). Thanks.

-- 
Thanks,
Sasha
