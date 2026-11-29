Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978827;
	b=QfREPGacplbaOXPXKfjrwq7au7bJb3iKtVMuQ0rvX9edmX2E4xi0jgiK2CfJGQ8haukT
	 1d8bONPPb5vfAu8ONAkCKl/XaF4nyzon+6tvkE8sRHZf42qBk8BQDQ6oSvnqUZ3fX/ZPP
	 afeFQ3qvsklwfikdrleNAM5s6gAxWD7qlBf47LuWPcJOEelIH+R0qhBWUALCuL0vpP3we
	 GkSwzk0ujHCCtkDXchr4AqsIxegsqvltW9extn5mVpVDnMDaC6R9JxxP4SGRW5KXyQUT4
	 rzFS7t3/3O+OZJ3jG5ixAp+rjPmnEyNP6h2YMLJDu1dDgjRNQF+XMHLg+CW1acdCrPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978827;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NWn8NnJqvwskY4gvr7lZHtwEIvyP/q9b40SRndGZnZ8=;
	b=uiGftCxmgky2Qu7lPb2jnkUvO3em/9UNtaOrRKKnnIbJT3NldFITV+2zIpUy4SuWLGPx
	 Tppc0MCjF1wRAfBPvpW7iyEt5UDhAd/LBBSQDh8/5P6eT/7ku6cNCU7T0z6pVfsuRQRVZ
	 YG8fq7v9BzRJhZ3WoG4nfH8kFus80ANtJEpWamN7wwLa9n/fEbnKE6/kOFmaBv3foTdox
	 vnQ/m+uN9eqR0mbIXtfmi5UQ20oei70DpOt/ZNRVzN4o8hhPyEPta+4sYrBw8ZWe6y1O2
	 wxochZI0FYF9Whitjwca0WeE4ZCDqENLfxDoUaFVkrtqjUFvn219CUiNeKW3IkE3w8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=luID7RzJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D9BD606A329
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 19:00:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=luID7RzJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 057881F00919;
	Sun, 29 Nov 2026 19:00:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978827;
	bh=NWn8NnJqvwskY4gvr7lZHtwEIvyP/q9b40SRndGZnZ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=luID7RzJ54oxxKBh7YspgGpfHWeIBgIs9JjOvdKbFCt9Fab9LaGhp/rNQ+VYzIq7d
	 19wq3Oa0R+1jFrawu+yFE11SF3dKgrxQvTWdDK/Pgqx8VfXnzMOCVO+edIHzyQp3Pq
	 +Q3aZAlhW6JwgM7N17yfJz2drbyJx1RINyylKf7TqFWWBkXi8JuLuzlk0UQAKbQjfY
	 1F9Y/eOamKi6/a5iyQqKqnN5FWlQwgndlU2gT7R2IKa/vL2/E5HBIo0KNsGZfxsqq1
	 VHB4oAZAk1Tr5T47PCBo8XIEJ58J1tDEwhR4IR0WSwQLKyeIBc/5DSv0BpAj4zxGqT
	 LcbU50+OBEMIQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Muchun Song <muchun.song@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Vlastimil Babka <vbabka@suse.cz>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.6.y] mm: list_lru: fix UAF for memory cgroup
Date: Sun, 29 Nov 2026 13:59:45 -0500
Message-ID: <2026-11-28-1-daily-reply-0018@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128-listlru-66b-v1-1-38119b440740@certik.com>
References: <20261128-listlru-66b-v1-1-38119b440740@certik.com>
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

> 6.6.y picked up the code this fixes later than the other branches:
> 0a97c01cd20b came to 6.6.y as 32d7120a499d in 6.6.160, but this
> follow-up didn't come with it, so 6.6 has the unprotected
> mem_cgroup_from_slab_obj() calls in list_lru_add_obj() and
> list_lru_del_obj(). It applies cleanly.

Queued for 6.6, thanks.

-- 
Thanks,
Sasha
