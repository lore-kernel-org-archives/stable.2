Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870913;
	b=H9dtx8NKQN4/zk8vIk+598ptBg5faT72E0uON1UNtSEpZltnU31Vx7+SXzgTX+G3eb5+
	 7KreW0usrxD0a5ditmfjmuojIY5d5S6UNTMUKjU8INf/ZkIxcIZVtZjbksuZHNeR2US++
	 SSup/PnesLztmZix4mjEXPz4TuaE5Nu0rMGp/IYkqtRYcBMpeRwSdby85rI1i/rNu/T+m
	 eADtRDs1MgEuepqxnRPosBkfqmK+qF+RABVbZTQG+5ut4bdKDgUuT41yJTCEIShCBr/Xm
	 6MdoAzzPzigjN76i9Mlk7mTJ4R63nhaDJysHfNY0f3QKC8ZKDXHxa0zW88acTIrvmag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870913;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=I6QH/S8eFaexfTg+qcICQxAS6LdiqLYH/VUhm9DDe+E=;
	b=i5nPDemHEPXZLuMht5Wh8g/It7pNV2tbQDRO+wIxakQYSQ9/9EHWVhI6dd39Qr19/Cxw
	 uagRQ/SeTJI2+LmG02vRMt7PHTYEsF6n3O+s0gXaMbS0Dn1sBNXLQYUV2DDZWf33UjWtr
	 WX2p73GrmUrKt/+bdMZX523r1r0fJF0RCVf2GHOLakQZLu6wXDPgTimOXUbX6UxAsBzKU
	 UNPO5Sit9CjhJVwOXAgq6NvedymAqjTGVqjRVOCOdiF7Fh+hoSoTu5al2hRDhH3WFtDIG
	 I3z9TgozGBKMDAoNhx0wkfzqtffwOzodY3hN5WzfBXZzj2JSUvCrCBhYA/vgH3agjGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gIUkHOrc;
	arc=none smtp.remote-ip=95.215.58.114
Received: from mta1.migadu.com (out-114.mta1.migadu.com [95.215.58.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2549606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 02:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2549606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gIUkHOrc
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=bkvU+TU1K/xZVhgMUlftAAhzLGp3Pm4DYt84Z31MDb8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796870910; v=1; x=1797475710;
 b=gIUkHOrciPOlyFZUl/7fHdNAP5c/m2IiMA8Kd8SFIAABhRBQOhVIWbI8DoH+8DgtTuJUwNlb
 LGUXje1ajjja+iFqIrCbjERe8fyvzp0JYfCMYFF1j3BW0Mn+hW9iK9zkejekuseJrMKbTUxwLgK
 ztT5+ITK8qfatVNXywmqBONA=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b4d8afd518159116;
	Thu, 10 Dec 2026 02:48:29 +0000
X-Mizu-Trace-ID: b4d8afd518159116
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] selftests: cgroup: fix pipe fd leak in test_memcg_sock()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261210010125.723547-1-studyjinhuang@gmail.com>
Date: Thu, 10 Dec 2026 10:48:13 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Tejun Heo <tj@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 =?utf-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Shuah Khan <shuah@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org,
 Sashiko <sashiko-bot@kernel.org>,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <0F82A4FE-73FD-4F44-992F-21AB7AAB35C9@linux.dev>
References: <20261210010125.723547-1-studyjinhuang@gmail.com>
To: Jin Huang <studyjinhuang@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 10, 2026, at 09:01, Jin Huang <studyjinhuang@gmail.com> wrote:
>=20
> test_memcg_sock() creates a pipe for each tcp_server child it starts,
> through which the child reports whether it could set up its listening
> socket. Two error paths jump to cleanup without closing that pipe:
>=20
> - if cg_run_nowait() fails, both ends of the pipe are leaked;
> - if the report cannot be read, e.g. because the child exited or was
>  killed before writing it, the read end is leaked.
>=20
> The leaked fds stay open until test_memcontrol exits.
>=20
> Close the remaining pipe ends on both error paths.
>=20
> Fixes: 5f8f019380b8 ("selftests: cgroup/memcontrol: add basic test for =
socket accounting")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: =
https://sashiko.dev/#/bug/linux-fe34da2e-65ed-4efa-8c39-30afefad3e4b
> Cc: stable@vger.kernel.org
> Signed-off-by: Jin Huang <studyjinhuang@gmail.com>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

