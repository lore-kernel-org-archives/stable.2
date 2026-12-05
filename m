Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796474938;
	b=m0aPEgHY2hc8lgZre4eSQJKASg8z4+g3HMsn+uWy/AkkXp29sv1kOsE+QPMGbx2Lq72u
	 SSUHlrIBhndd0nSUSfXe0JIA7l7/XHZfC/hMpgKPHuQRwRqFnAHs+73hC/aBk8oIIyNdq
	 fTJ4orWk3xtEdkZuPSqh5dqDMTiiSW7FIOCwTh3pWOJKhrpjDNm6OmXykwsqiFUAIryTm
	 avgi3P0KyEJXSH7xTKmNnP8wOW0yUGQgzJ3KPuxRd8S1+sW+VnrrHWqC4kdag+XurUmHb
	 y8CncfIPVxC0NxEW1ciEHwaQ2JU0uHhaayMy7pLMe6MSyuN1vA5bSXYEx38Uqop7T3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796474938;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VBkRKyeO0BkGzgSzFsJ8z3gR3xz3j8FgO3KDajSCDQ4=;
	b=1tp8/P0PN8pTh2Z8h1E5NBGJUxjwJ/dc9avYSuqYrfEwfe8bqYcbOPv2jm3j+bGAHSm/
	 MlLcOuEOFpV4U754fDMMwiBslR26/Uc+xbm5uR3hBlw6FDTtalNh5dFPz0ZSmUf4eni8e
	 q4mJdn8qnSWbXzAV9qwzWRZPeAa6iohMsIFdZGu4NyR+4jdDFvMa2decSyW1oR7tebVAt
	 fNgKMEW4bZKWh3EkpQwfHmgdKeI06mey2+0gY1wjnFj37ceQkcSK9LJdooD7NB/wiJD4X
	 Js1EEtRLq0j5mBr8S0j6T6KaMiVHF+24E7PWg2tk7L3w2dAb9FgtExlsDT/ouQOtGEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IHf2rL42;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2EE4606A68F
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 12:48:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IHf2rL42
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EB221F00A11;
	Sat,  5 Dec 2026 12:48:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796474937;
	bh=VBkRKyeO0BkGzgSzFsJ8z3gR3xz3j8FgO3KDajSCDQ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IHf2rL425OALDuTUMKoLbF2RICLmsKaKkSCUWjx+ICNVLWuTKEg8i5VtYnaYWeRTh
	 4bo9ypNqY62wgiyp41SRLbhQozPj2oyCsXhAemvv/klUh4sLzx0kkrGBBJvyhZ67wo
	 SiGttfsGY5367ep6/a/40pFtri/tVErd2nK8jMyVQ29CwMLHpXR6mLb4mtjPEbEMCW
	 m9/cR1Gtu+SnPMlsIGD9uMoAQHQMgo/y3mQWZUK30xBS4KIn4wcphsIsCPHVekBqQP
	 QyjkdShxvJ8nDtai7Q3UDfJ0ImrGQKc/KdTVJmSYY4rMduZ6hwPmpEQ0rErlPfMpQ7
	 J1ChZNvGXPz6g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	lance.yang@linux.dev,
	ziy@nvidia.com,
	david@kernel.org,
	usama.arif@linux.dev,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	Artem Dinaburg <artem@trailofbits.com>
Subject: Re: [6.18.y] Please pick the THP migration deferred-split fix
Date: Sat,  5 Dec 2026 07:48:48 -0500
Message-ID: <2026-12-04-2-daily-reply-0003@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204211807.9645-1-artem@trailofbits.com>
References: <20261204211807.9645-1-artem@trailofbits.com>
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

> Please pick the following commit for 6.18.y to fix CVE-2026-46017.
>
> commit 3bac01168982ec3e3bf87efdc1807c7933590a85 ("mm: fix deferred split
> queue races during migration")

Queued for 6.18, thanks.

-- 
Thanks,
Sasha
