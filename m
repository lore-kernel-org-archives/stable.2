Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937515;
	b=5OQz8W/QcuwgxhrAKJcfWxCYxrhlRkELoFBjGYAmiJU43bY7jEwStswTfiUIl3NZxMac
	 5JI3MR5Qop9/TTzhZA0iRE7PDJVRrhAl2qO/K/JkAWO8J7cmrW6pcrHXItayFwpdffd/i
	 Cv2qg9QZDRObwOEn6QlmPSH4X6FskaUoqbhN9yMMqVDMdhIydLV4CYc0Gt73ZJRpt9bEF
	 R5HVOrz05Zi6lMlaI86jokeGLAmzB7GU0o580kFi+ghk+lwX+vuaoUFOaYGZTtjdLzgvG
	 QdbCPzQ7a3QcndP1NUNm7m0eXgRO3LYWpwx/OroI/o2M7Ib4VCBhBAs2GlbOaW85/+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937515;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:From:
	 Content-Language:To:Cc:Subject:Autocrypt:Organization:Content-Type:
	 Content-Transfer-Encoding;
	bh=Fq6fP6CjtGniQr5b9NUeyb009+m2ydnh0pFzLlzSEgs=;
	b=XfO3vkDUHZBmWDChXDrlnhX1P9XwB5ADmlcp7iITcwKCqjken7af0LmLVJVZN3aBf1C0
	 OIND9ikTlPp48eeH1hnYoEon786FU+IGQBy53G4vAsG2g5SodgqXSzZREkVUNEadGjAPr
	 ZwDbF8/a3nU3HNhEsJOJUtUlo0vpNikuyC9xHj4Mli/1u23+KJf8GeEjhZ4h/PWT5kDOH
	 FvejI60Wj011Y2wXIVpRTde3qfZZ3PwPIVZup2/0ubvSSmszCbBgIT9s4yIDAA8ZD69Vu
	 5D5ixN5W5Y4dX8nTe7wow2IBHcYnouaVIBjJm2/jl2DLHXpd3bjsFZX9P+qIrJ3UW/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F6s6pdpg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79FC4606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 11:05:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F6s6pdpg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 494DA1F000D9;
	Tue, 22 Dec 2026 11:05:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797937515;
	bh=Fq6fP6CjtGniQr5b9NUeyb009+m2ydnh0pFzLlzSEgs=;
	h=Date:From:To:Cc:Subject;
	b=F6s6pdpg8CelomBHh6kkIV11dRypMwEb8hnTExX048WJMfGRqn8m3dLGrXBqMOt9B
	 rVWiJBY0wB7mj09zCUVvCgZWF140qw+b1uTiyJYhFi0dDA8IUWqJtd0steBFa1y0WR
	 5YKRoRt8ZzEkTdcUWO6xXyhv8BPWZxH12dMfUEC7SF34upJpyklJ+AGxJohC/oIRBI
	 x+jmzjQQ4N2p9wBRUYdd8C0hFqeurjMmn7uj42bfqP5kIJd0wAfI6nkz+Cs2SLJ0bq
	 HxK4HIhS/giLenKJWn5gYap5KZCHl3H2Fa9ROHJfQCmyCsDTHBl502pL/1sWIbtx25
	 JO5JPbr7RTuew==
Message-ID: <d4fc8332-58f2-4c9f-96a7-d7a22ccfd7a8@kernel.org>
Date: Tue, 22 Dec 2026 12:05:12 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
From: Matthieu Baerts <matttbe@kernel.org>
Content-Language: fr
To: Sasha Levin <sashal@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, Kuniyuki Iwashima <kuniyu@google.com>
Subject: 6.6.167-rc1 / 6.1.197-rc1: UAF in inet_put_port() due to "tcp: Link
 bhash2 to bhash."
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Sasha, Greg,

Thank you for the recent backports!

The MPTCP CI hit a use-after-free with the current 6.6 and 6.1 queues. I
can reproduce it with 6.6.167-rc1 and KASAN, simply by running the MPTCP
diag.sh selftest:

  BUG: KASAN: slab-use-after-free in inet_put_port (net/ipv4/inet_hashtables.c:150)
  Write of size 8 at addr ffff888010a74048 by task kworker/0:1/11
  Workqueue: events mptcp_worker
  Call Trace:
   <IRQ>
   inet_put_port (net/ipv4/inet_hashtables.c:150)
   tcp_set_state (net/ipv4/tcp.c:2697)
   tcp_done (net/ipv4/tcp.c:4540)
   tcp_rcv_state_process (net/ipv4/tcp_input.c:6916)
   tcp_v4_do_rcv (net/ipv4/tcp_ipv4.c:1797)
   tcp_v4_rcv (net/ipv4/tcp_ipv4.c:2214)

https://github.com/multipath-tcp/mptcp_net-next/actions/runs/50849899752/job/156943975637#step:9:7186


(BTW: I can see the "Linux 6.6.167-rc1" commit, but no emails seem to
have been sent, and I don't see a trace "tcp: Link bhash2 to bhash."
being backported on lore. Maybe some issues on the ML/lore side?)


This issue is not specific to MPTCP: it comes from commit 822fb91fc724
("tcp: Link bhash2 to bhash."), backported as a dependency of
c104c8e6afc3 ("tcp: Use icsk_bind_hash->l3mdev in
__inet_bhash2_update_saddr() and __inet_inherit_port().").

With it, each bhash2 bucket is linked to its bhash one, but the bhash
bucket is still freed first, e.g. in __inet_put_port(): unlinking the
bhash2 bucket then writes to the freed memory. Upstream, the order was
changed later in the same series, by a patch which is not in the queues:

  8002d44fe84d ("tcp: Check hlist_empty(&tb->bhash2) instead of hlist_empty(&tb->owners).")

With this patch on top of 6.6.167-rc1, the issue is gone. But it would
also need its own fix, to be adapted as it was done for 6.12:

  947ccedf683e ("tcp: Fix fastreuse cache initialization on first bind")

So could you please either backport the two patches above, or drop these
patches from **both** 6.6 and 6.1?

  tcp-rearrange-tests-in-inet_bind2_bucket_-addr_match.patch
  tcp-save-v4-address-as-v4-mapped-v6-in-inet_bind2_bu.patch
  tcp-save-address-type-in-inet_bind2_bucket.patch
  tcp-rename-tb-in-inet_bind2_bucket_-init-create.patch
  tcp-link-bhash2-to-bhash.patch
  tcp-use-icsk_bind_hash-l3mdev-in-__inet_bhash2_updat.patch

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

