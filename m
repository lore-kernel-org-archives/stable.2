Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663520;
	b=sERva11D/+6PpBLOTPhgiFE7ulOAYGvDKA02gUWjaUFt9IlerLMC1pBdkKl/NrZnK2Np
	 aSxXDMwSqr9Ui5f+uRTfGhP7xpworwEFPM+xqMElFMai+vLwr9w+OhCok5URuSJ7AWHJq
	 ngDO/lD1WznktG+rmJQHyIW+z4t7sLJzQq9VBE7DXjp1PDQvIqXljP+4/H0zmY8EyydED
	 5qWcLyc45a2CglM/P4HQ/0h87gHgycc1pkB37jwnAd5JVUrSEI99UvlgpSysF0X+3VW0k
	 mg6q3hmkjpXGUIpkbVIWmWPHxVGEqlH/mAeWF1WyGc9d6KCVva0r6nb9ov9Vmq4eLMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663520;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+ruoK/H4rqvrpX2rbzarqNBHA8Ri5BVxQd7dRWjrXXs=;
	b=Lq5PggGYFQdNvWoR9afgoJB0xnMs5ubqAAYG/6Mvjqky09J9feWC71JdGCHSeTad6gwm
	 6cGnFOhbdve1fJKNXltxSST1Aph5qqLb2TzfQjDUr+5aV4qRLAs0Ab2ON2mRs+59IkA6n
	 wKmefjPQrGV2nyuMuYyPASIZKfjyD7P3QT1MZnezi7n35jQwN2GK0Cg7Wxw/ui49r+Nyv
	 wLAM9j10j+OmwxE2HnM6Rc19YwRIkAbzgWhpYxJbRcqWDjcR3cxN/tFRJet3BQCX21zs6
	 k32rcfu98wXY1MPBSUrn+3OvlcDMEnHM78yKPE39I/4ccl7ptEKFWLs6a6b6+yEhEvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZ72t+Og;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89C26606A683
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 20:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZ72t+Og
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 585861F000DE;
	Wed, 30 Dec 2026 20:45:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663520;
	bh=+ruoK/H4rqvrpX2rbzarqNBHA8Ri5BVxQd7dRWjrXXs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SZ72t+Og5tGB5a/DDt8x/ylJCOaDc53oWyOlUPsCDQX+w7bb4gZwV4wB2gf8gBaC9
	 BabNwxC3pZD+9pccma9AclZjoh4MHY0AbN6kMkYj3fShLElZ16bwGvRyCSiPEVQ5rM
	 YVK6VsDeoGT9PR/mwFFopNzghIbmm0BB0bz/phY2RoFn7gBnt8/3tYVYGE8Cv3zKel
	 bWnDxBAe9OJuXvOxPNjEdwK080dfDHIl01ZggylML40e9Lcmd1yjBw7CKvFMJU9U3y
	 i9kvYvkKqxiEWokqIQJRjsSjBsZNT9BEvPS1W5TqXDqh1uousygq/9VP6SbmEOCtdR
	 38IAtZqyD5wDg==
From: Sasha Levin <sashal@kernel.org>
To: Mark Bundschuh <mkbund@amazon.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Diego Oliva <diego@bynar.io>,
	David Howells <dhowells@redhat.com>,
	Paulo Alcantara <pc@manguebit.org>
Subject: Re: [PATCH 6.6.y] smb: client: reject short or out-of-range FIND response parameters
Date: Wed, 30 Dec 2026 15:44:47 -0500
Message-ID: <2026-12-30-1-daily-reply-0015@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228182350.880320-1-mkbund@amazon.com>
References: <20261228182350.880320-1-mkbund@amazon.com>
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

On Mon, Dec 28, 2026 at 06:23:52PM +0000, Mark Bundschuh wrote:
> [ Upstream commit 531aa4239b0d80d7146b102b98f7aa7da989ccdd ]

Queued for 6.6, thanks.

-- 
Thanks,
Sasha
