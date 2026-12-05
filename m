Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796474941;
	b=X9mNuXjxUFURHCbg9GimtTxSbLmgUkolGc2xIXV1mLb275z8Ytg4nuiwuJ9BlcotcTi2
	 bvYblG4OdIW+1WMOxQmtoNIN9k7sJyQSXkdc2MDrr5LfJu9H+EXELr8g5OivXowlUsThY
	 0+nC0TpsV0NP5dtxwnqmtGQt3KCIhFyDlfz1tqHYaQofFWh42Oia92uUeAb3wNdr+dWb8
	 xI62XrjbwEMGqEIo9EcfH7zjac3Df8i56cauCoD6aF+wBk0jnfp2U9sxnEXee64rNxM29
	 j0VPjQLlhNVZqkUlPOnbPleYZhy4w3UlH7oWbXcW/FqDmvDYz4KhVxlM0gI6WnRrsRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796474941;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/KVWyFF9Pybuo2q6P5Xjnvk1iS0vA3XyWq14TW2nf34=;
	b=ebvpxQU+Y42vcWcFfM7sQi6zj2ByiSuNUzLP4hU5qcRU4m9NWxLdFhdKpC3SMcv1hxac
	 MeKqp7t6+HD8MtuYrw6VKqmpKG6qU39cohM2HWRhd6FljhVvrek61GyTIwA6313Ph27h0
	 wbDfkrzkdrtST72fkCX1ZWeDqc/4FC8ozzosXv0HrpKMZGgIpRy0SZPiOUJlnbDCQgbLw
	 A18Ey5ZvS8aTjU2ZpFvlSTG3P0bpyrpLF+zOQSuL2NtOgd4eLvpSpWNBUiLrr0O+LVjMW
	 P377N6vo92/l/+jqa4+l6jNVAkyFkNNHCe97j6D15fB3vOiIvBYxaDEz/jkvUcU77HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZkmG7FK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7891A606A32F
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 12:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZkmG7FK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D1ED1F00A10;
	Sat,  5 Dec 2026 12:48:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796474941;
	bh=/KVWyFF9Pybuo2q6P5Xjnvk1iS0vA3XyWq14TW2nf34=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iZkmG7FKSRxbUxntppuwB7Sh7XHs6NjiVUPVb3b5bYiU+kn88ndEarmWQZwzLD33o
	 S9IY3lOOJATf5uduEF2sSwCGRVU4jhLk/KHR4zpBM4211Wu1gkN0hgP2E6zxQIot/Q
	 2NgUZnY6NQKOWzCRlhTeOghr+xY/ZJ/8tqRKk7HZt1wsCbUunwMLQgjg4uGXiShYYK
	 5MqFTrgK5NLuFxpXHY9nVlbzh2swB/pPtLI/a8DoajgGZUkUmld4K0K01Gxy+L4zW6
	 davTSdIsqFEYFAIhmd9R3MqYMKoexMF+vis1gioBINeTug5SmF/K5hVIvEzFCzHR2T
	 hVlD6NtmNZQGg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	akpm@linux-foundation.org,
	brendan.jackman@linux.dev,
	david@kernel.org,
	hannes@cmpxchg.org,
	harshit.m.mogalapalli@oracle.com,
	linux-mm@kvack.org,
	ljs@kernel.org,
	mhocko@suse.com,
	surenb@google.com,
	vbabka@kernel.org,
	ye.liu@linux.dev,
	ziy@nvidia.com,
	Artem Dinaburg <artem@trailofbits.com>
Subject: Re: [PATCH 6.18.y] mm/page_owner: use memcg_data snapshot to avoid TOCTOU in print_page_owner_memcg()
Date: Sat,  5 Dec 2026 07:48:50 -0500
Message-ID: <2026-12-04-2-daily-reply-0005@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204210556.47905-1-artem@trailofbits.com>
References: <20261204210556.47905-1-artem@trailofbits.com>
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

> Please apply this 6.18.y backport for CVE-2026-93216. The September
> review dropped the earlier version because it treated ordinary memcg
> pointers as obj_cgroup pointers. This version keeps the two encodings
> distinct.

Queued for 6.18, thanks.

-- 
Thanks,
Sasha
