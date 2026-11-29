Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978830;
	b=kI0C0rsfbjbn3Gf25IawS5aAnFeV28XLVL+4t7Lb9heAxzVMgjft8UUaQGs/zhx+4+zu
	 rY50lM1e/L2svomQOn0H8q7iklioljIPPGWDa1/ij8dFsJ5qOIB9GbESoamXGMD2dqbA3
	 pSM+IiOQwFvck800AirvzC1TL92n5wYNk/wkxZDeVtD9ejw0d/3d9owhi/LfZRPQl4/BB
	 kYHRyJd+6LcmuS8ZkWa7d6nUC+MJWjIwd23/lgUPQ1XRORWSNK3IpP6ds0OcbrONWsIOx
	 +VAHEkTCTiTLEopboU3txxSmdcmdYSNiQcTkxi8vl9I/aMDDJ2cQBJcZqLfZAC0d6HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978830;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=RaczgxB9OkrsHC9tXJjIUJbbmO2CURh0GHnOW/AoU7g=;
	b=hc2hPt2t0Y7w/5Br/EXY6WynhIMUiCcPDmYv3xSbMS20HvofZnkSZr+tDDkb2hK72HJE
	 KGLcRTNquSMTR9gZ1X64doRXVZl/pi74QMKCilP9gB2S0H+m+PIn5JEPcek5b1faog9o2
	 ixfLtzP+/3mzredqHGV8LBc0ev8Dlck2OiTcT7oEp7KZkTSZnFszmNEZfCQTKgJUBArAs
	 rrkKwLrxpc49OSY1dbuORVjcCCEPcStk4YeJiGubBkVTgL52MzxYAxXGK65rsQmhNwawS
	 M2xNn8hyCOAc0OrkejaTc/TTuxDyvJB23wFOBd6Dk7KqSQ1vefm5zPsCN6zNnjbeVcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=japHj7tk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59AE1606A31C
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 19:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=japHj7tk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CACC51F000C1;
	Sun, 29 Nov 2026 19:00:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978829;
	bh=RaczgxB9OkrsHC9tXJjIUJbbmO2CURh0GHnOW/AoU7g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=japHj7tkpjVhJnSo5hWXGDGlfmLO5L0cnyQhjbw5qlhUUyHs/8r8hR72YngUjyKQR
	 x1x9BCeepYuHm5zk3PRDiyR1Lnw3bUrygrhfDvAFOu8kKuZ/aBFrks0YDQaQ83uyMX
	 j6usr3BKMJ6HVTpbL3zGYuuHsvOuPt6twKMMPFEY7qSI0xOeJmb6v++gLJrAbtlywZ
	 1ENKkxxHBAOJn8tz02Ran/WZFvrLXqI/slspFX619mUc/nCFF4oLkgYV8bvLQsKD/U
	 FpVKtL6dmPC8dwpyzCnELvBh7hjVbGo1IuKpgqOV5LOjNNNvCnCpage8H4HJrYVoIP
	 q2653t3GHKMCg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Pu Lehui <pulehui@huawei.com>,
	Lorenzo Stoakes <lorenzo.stoakes@oracle.com>,
	David Hildenbrand <david@redhat.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.6.y] mm: fix uprobe pte be overwritten when expanding vma
Date: Sun, 29 Nov 2026 13:59:47 -0500
Message-ID: <2026-11-28-1-daily-reply-0020@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128-uprobe-66c-v1-1-aadfd58e836f@certik.com>
References: <20261128-uprobe-66c-v1-1-aadfd58e836f@certik.com>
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

> commit 2b12d06c37fd3a394376f42f026a7478d826ed63 upstream.

Queued for 6.6, thanks.

-- 
Thanks,
Sasha
