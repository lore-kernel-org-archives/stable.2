Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.85
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382112;
	b=f0j7o/t7SczzoA4QVYZ1lZOqAk7ifDBagbKwE6I6pbh6PmIdcvV5mqcTleN5nYmJCHiP
	 GaoYXerTY3befUPIu3LYolOVWD5XQhMNACOFD+dM6LcCyf0LrxgJOvgn5pDVfR+hXF7n5
	 Qn3avFy0F+aaWnOa7DwMADPcLCGNVtqxu3ZgNs70RDH52RMKwWbEbQnFDB2Lhx5TNMhT8
	 vNHcH9TnNYvJYEiK9Xw88iFfHWibh6/etwtiaY2rvrz74KZ6BTFt3MG2yj89KEwh0cZIY
	 VesaMo/K5e3PSb7xMKtiLHNt/gj/qV5TW5BqGQZek1gbHUVx3Q6vYzfM7ogcJcrCz+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382112;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/AkEuaod7v27ceZ66oRjIvcp8Ole+voVOmX4RScRAkg=;
	b=EcOdmllCnw5BDMyTCp5h2AZFTCJWYDfKVa4ZM0nBWdwC7x4UQFSbtcvd4IqwIcl5BMmA
	 tU+IDVfZuOvfhEXdI2mKJrU6TJ9Tm4Azfna/CInnbXZD6k0hRkXk0Yavo+3PRoBzFpqx2
	 U9+8VTcJma794kr6WJ9BZRqIbSTAMYPBhrzNSuqkQ6bXOPkWr7Z0TCvEv/n6F8g2vN5is
	 EmiC1BIb76+divR7RhSdUD6NXIKrA8BWCcdtzNOM0B0eTqq+wIrEqh0NnZFawFq4nqRHO
	 W0gFM8KZRJPCPthOx+1X+79qJYAlh32EDcTcPvB8lrbVu4mfw1eIUJZQqpIdkg1tV/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pS94UK7l;
	arc=none smtp.remote-ip=91.218.175.85
Received: from mta0.migadu.com (out-85.mta0.migadu.com [91.218.175.85])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CB7B606A322
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CB7B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pS94UK7l
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=eFaAJxdnOuawUZU/4FPGPIzZGmwnrtSEt0yXC5Dcoxg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797382109; v=1; x=1797986909;
 b=pS94UK7lWjCQxSOrsehkUJOuCC8EOl2yuTxWZsVtHGXs+ngKkJVry3KDzsCKFWiLz5HhHKO1
 VIk6pGSW1wKuB3dRoQFxvmhaHnI8N8cyaCxc4FJkmi38D+A1SvxSVJE3BsZDrauhqVrgmeWwuF9
 pU0iATE+przuBZiyPhU/Ka4g=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1c42f919977843a7;
	Wed, 16 Dec 2026 00:48:29 +0000
X-Mizu-Trace-ID: 1c42f919977843a7
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 16:48:27 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Jin Huang <studyjinhuang@gmail.com>
Cc: Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, 
	Shuah Khan <shuah@kernel.org>, Mike Rapoport <rppt@kernel.org>, cgroups@vger.kernel.org, 
	linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
	Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH] selftests: cgroup: fix pipe fd leak in test_memcg_sock()
Message-ID: <ayHfx2Yo7w5vEyBS@linux.dev>
References: <20261210010125.723547-1-studyjinhuang@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210010125.723547-1-studyjinhuang@gmail.com>

On Wed, Dec 09, 2026 at 06:01:25PM -0700, Jin Huang wrote:
> test_memcg_sock() creates a pipe for each tcp_server child it starts,
> through which the child reports whether it could set up its listening
> socket. Two error paths jump to cleanup without closing that pipe:
> 
> - if cg_run_nowait() fails, both ends of the pipe are leaked;
> - if the report cannot be read, e.g. because the child exited or was
>   killed before writing it, the read end is leaked.
> 
> The leaked fds stay open until test_memcontrol exits.
> 
> Close the remaining pipe ends on both error paths.
> 
> Fixes: 5f8f019380b8 ("selftests: cgroup/memcontrol: add basic test for socket accounting")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-fe34da2e-65ed-4efa-8c39-30afefad3e4b
> Cc: stable@vger.kernel.org
> Signed-off-by: Jin Huang <studyjinhuang@gmail.com>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
