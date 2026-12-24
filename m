Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798149068;
	b=vxhUoIKqSZed3cDYYC9GawUzm8yw4honRpSphCgrf18aXv9cvp+T0va5RGjgx3ayXcZj
	 SVn34GDwp5bOf0otzJzMhc6VTkPH6NWP5RpFnjUokj+OWTjWh6cXg74bqSSg85QdlBN1S
	 +eTE5/vcLoLtVv5UL05yFXH+WKBp6pIVIAyiIlqNxEhEsDYnwuMgSsOgx+8a1Z86rJizq
	 /1PsZkPVfTrKZiSCd1HryoZwb/x3XP8N1nAex6jX4yiT6XHS0BSd/jnUlVh2Co9Wp1h3x
	 /rRLfpRJKOqSWKs3kisI5C92wAyUO2oqpaRwNFG9YVmfdhUJ/8CyEfulOlelZ9/PQfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798149068;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tjVhVFbhU7hkcehoGpeZ7LUvq5RrM2JTP28q1RLh5+o=;
	b=48IbL6xyzZLHLv4+pi4c25nz2GrBTsltWHpFwSwXFr/02BEzFmblfKw+BJSk/rzx8V5y
	 9o6RIfndnJWwhPkScGDdM3JFmjAYb/nDzIjizGANZR2VE23DiBB/go7gAD7QCYZylgRV3
	 UzMFSvoyqUiIlTWnqk3eKw6opPAYI4GYfJIS+AQhLBpz/03X/8EuB6h+FDF0VWYrkkaPG
	 cxEPISkuAl/CLUsgOF497vuiMrU83GHi5qtrAznAaZDvrRQFTFhUt2GM29Y9xoyoft6XE
	 T4lJTDXEMdgMqiX5GnrMuJf7zxjw1y/dfg3F8tMRk9ZKxcx3EG3I3/OG6rDnYP16u0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tg+1Zk1r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA952606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 21:51:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tg+1Zk1r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 121C81F000D9;
	Thu, 24 Dec 2026 21:51:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798149068;
	bh=tjVhVFbhU7hkcehoGpeZ7LUvq5RrM2JTP28q1RLh5+o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tg+1Zk1rlNHHhBvarqWWKQ8SHfTLo/9YTbNCSTY95l9T1eK9EOqbUK6EcVN90BtXv
	 +uB2LI9BN7JuBRUSMO9FixP6PBHP/pnivMmbQbP0dGM2BGShDLVgz0nVFQVYKDSwHA
	 psetuj2lgyZwO+5yaa/xjbdt3NMPpatv8DFd9QJnS4cMmMPJYrbvQrWQ6y17XoVQTV
	 kOwQPlZfT4deAUgorsZ67efzdw9nIbcXl3MdQbcS7f2MruuHDWQPjFRMireH6HBCPL
	 bPsb+uHD1cVtKcSVAw/emv4n26X39yDr7tntvjkQR0uWRrOjqoku6HaeizsnlQcoZb
	 wDIhK1RvI3jaA==
From: Sasha Levin <sashal@kernel.org>
To: Mark Bundschuh <mkbund@amazon.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Usama Arif <usama.arif@linux.dev>,
	Steffen Klassert <steffen.klassert@secunet.com>
Subject: Re: [PATCH 6.6.y] xfrm: move policy_bydst RCU sync from per-netns .exit to .pre_exit
Date: Thu, 24 Dec 2026 16:50:59 -0500
Message-ID: <2026-12-24-1-daily-reply-0003@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223155040.55227-1-mkbund@amazon.com>
References: <20261223155040.55227-1-mkbund@amazon.com>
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

On Wed, Dec 23, 2026 at 03:50:55PM +0000, Mark Bundschuh wrote:
> [ 6.6 08f3e29665c3 ("xfrm: prevent policy_hthresh.work from racing with
>   netns teardown") on this branch uses a work_disabled flag and
>   cancel_work_sync() for disable_work_sync(), and that block moves into
>   xfrm_net_pre_exit() unchanged. ]

Queued for 6.6, thanks.

-- 
Thanks,
Sasha
