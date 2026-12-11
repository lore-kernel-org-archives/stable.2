Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797012066;
	b=05WUKPwa9yaZ8NjH7QIDh1JCZLNbmrcUDC8QPBMtWR9q7f8OeU8+E4u6tj+/Rc8KGAkl
	 6izhn96/f3LD5bsZlsjsEYGka+aReZ+uET4zL/8YqvHnYZyPOv/wUoFA2VUgConnjEdOv
	 25dJRipAGLyky37W9VGJL8Lzfts9FyJrFRUcY4/ofrEMucgbHGcfvRTlf3aHtKItsfOhs
	 SnzfreetyESmlzmdosFlPzyXzeG77uFCukbvtv+6qMwCGdGgPr8jX6NWVkrceMLb9kmuO
	 QaW43gEpTn5rKea7Nr9hJnrPV89k2iTxrbwoo+ohZZ0pY8zaEozz9Yg3STJLrd0Q+Dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012066;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=8r/+Jrn8E9sCdI+cMCTiasR7yO1Vs8aK4Y37u/CjkSo=;
	b=vq+4lm5aNMafbUwhWqY3wzy6JQ82Y0DBn6GOdUR8fQGdwyJhdxbfPEowBTS8xE9ZJLRk
	 BykvKIvTwDk9s66T8/y0DQ2jZE9nXmzzN893+9Vwh5rPqpb9eAZXR0hc3b14DRdBTZ0mJ
	 v4uWmHi6ol7OzYVpXWLlLL6fykVGnAka1k5xKB48yDfaIAeUw0A3wEShEULSDwAmX439V
	 fTBam5gggPgd92CfRzsbfxsw/8Pq4DLL+LxvT00jfnAmTdh7nSWpEeW2tmQgsFRaYIXsH
	 BCgYhvrNcaMEgAlx3gDK2yq5OcyU2AdHAyOn/VWnYWe4Y9fQlBTlmvQIXD+0jzxRzAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TRbF2MMj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA027606A31A;
	Fri, 11 Dec 2026 18:01:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TRbF2MMj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797012066;
	b=kJoge92P5usRZmDXy6iC0ovpmZjwGqgp/1mFhnVlkOCtNzFJ+2B/IYH8RgihnRV7eSnD
	 nz51eygQpDZp6bNij1GiDgvTbJ5k2/Dl4zPEDzoFx/MuhVxaYdayMkMJ1YSGiN1fPCITK
	 f+jopS24FfxYpuJ42CWAcNFY2dBPKeo1ZF0nqdKYepzjhHnoQf95XelDheU2yLpkSUGKc
	 ccKJJsY7UBYfrNvdudPbI3CviyuOj4zS4VEdgJR3gn2X12e0MQ9HcHZATxUr9Pa9wE+LS
	 ON0nTqEfxb0uNoiXE46cAZdpmnWp46H4N9HBJ8GGThl2TMlDinMCA9zrfhhphqSPYzA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797012066;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=8r/+Jrn8E9sCdI+cMCTiasR7yO1Vs8aK4Y37u/CjkSo=;
	b=qmq6sfvBwHWcCtQZsmHEwmkIX5LuTPp7loU0LMoszafUE5/TnSqgj6hcx3JGS6SWDAri
	 aieaASf7/M52H9+jWtVLA6gSQkzAUwsR4AFvN+m/xy5bu3ybxo76YNyevk3p37lhOwfoe
	 2PQHT76KNpYvumiM1VCY3ATq6diyQib+dbO3dd+9NVdnWr77J/hMJiu8TxhNMKWB/+Xo3
	 izxjB/2XbjhjKcN/T1/YoYItBQ0Ed7abbocvGCgTR4+1yIjdnVU95MDnruGyz5saEyjKv
	 4Ae92V6wbaD7T5cAYK0UgcJkOyGwN7xnhxP3zZ/iCpcfENRuUps6epGGc7lIPM9+WBw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DDA5D1F01563;
	Fri, 11 Dec 2026 18:01:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797012066;
	bh=8r/+Jrn8E9sCdI+cMCTiasR7yO1Vs8aK4Y37u/CjkSo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=TRbF2MMjIGB/i3fhl1J6UgfuVxOphbfAqj8KG+O3FiawUNWcBOeP6RYgFKIYyv/w2
	 HJFAAxGNysB5EFkW9mf/iJh0n2OlyTLGs7x07CCA+BRMWkmKz05QtVr3GIKUThBXjr
	 xKIbRKGQ+4m0mBDDweEMyUtXuKhN1ttuIByIs4qplsiiyIPZiFJgYgP4dcAeTz9Vx8
	 5542GbVnUPUAYrga6NPw3CwVdgTwo7Gj8ugme3UiG1YlTYpqB5Y/jDTQn/OrFSrnH/
	 GFVS3d8wFTP9Vmsp2k8W5huHZWz7L5bSGtTUBqCnfJS8qk8yYZ6HQ59hXIzAr44YZZ
	 +LJ3tu3eYJzVQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6CE4552965;
	Fri, 11 Dec 2026 18:01:05 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Fri, 11 Dec 2026 17:55:57 +0000
Subject: [PATCH 6.6.y] net: restrict SO_RESERVE_MEM to TCP sockets and cap
 max value
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-sockmem-66-v1-1-44a48d4470fc@certik.com>
X-B4-Tracking: v=1; b=H4sIACw5HGsC/0WNQQ7CMAwEv1L5jAsJwkh8BXFIHEMDNKnigkBV/
 04DB4472p2dQKVEUTg0ExR5Ro05LcGsGuDOpYtgDEsGu7FkrDGomW+99EiEZJnDjp3f2y0sg6H
 IOb6+siNQS+0bTj+sD38VHquoFr1TQV9c4q4ilRTGnO9Y+fp/APP8AZ0AgOugAAAA
X-Change-ID: 20261211-sockmem-66-62ccd5cab723
To: stable@vger.kernel.org
Cc: Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, 
 netdev@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011757; l=3705;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=DH4UokGOpcMRA5LECtmRjyjc7PDcMke03lx4PiY05no=;
 b=6rXc3I/qaF7NfXjr8B8IEYr3+zb0uLNWp1cKp1uBC6bXY5RbOBEyk1aWfYum2K1vlspvB0bxM
 RAcOaPUU8E3D/9l3r1yIsa5KC9ec98DlvJNx2SfiBVuldGBawBrwiil
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Eric Dumazet <edumazet@google.com>

commit 37e02c42a00be692c06343e11779aadc45f45971 upstream.

Commit 2bb2f5fb21b0 ("net: add new socket option SO_RESERVE_MEM") and
commit d00c8ee31729 ("net: fix possible NULL deref in sock_reserve_memory")
only checked sk_has_account(sk), which is true for both TCP and UDP
sockets.

However, SO_RESERVE_MEM and sk_unused_reserved_mem() are currently only
supported by TCP:
- On UDP sockets, sk->sk_forward_alloc is protected by
  sk->sk_receive_queue.lock, whereas sock_reserve_memory() and
  sock_release_reserved_memory() only acquire lock_sock(sk). Concurrent
  UDP packet reception/release and setsockopt(SO_RESERVE_MEM) corrupt
  sk_forward_alloc and memcg accounting.
- udp_rmem_release() reclaims excess sk_forward_alloc without
  accounting for sk_unused_reserved_mem(sk).

Restrict sock_reserve_memory() to TCP sockets (sk_is_tcp(sk)) for now.
Supporting SO_RESERVE_MEM for UDP (acquiring sk_receive_queue.lock and
honoring sk_unused_reserved_mem() in udp_rmem_release()) can be done in
a future net-next series if needed.

In addition, reject val > SZ_1G with -EINVAL in
sk_setsockopt(SO_RESERVE_MEM). Without an upper bound, values near
INT_MAX cause sk_mem_pages(delta) and (pages << PAGE_SHIFT) to overflow
32-bit signed int, corrupting sk->sk_forward_alloc and
sk->sk_reserved_mem. Using a page-aligned cap (SZ_1G) ensures that the
page-rounded sk->sk_reserved_mem reported by getsockopt(SO_RESERVE_MEM)
can always be passed back to setsockopt(SO_RESERVE_MEM).

Fixes: 2bb2f5fb21b0 ("net: add new socket option SO_RESERVE_MEM")
Reported-by: Cai Xinchen <caixinchen1@huawei.com>
Closes: https://lore.kernel.org/netdev/5a88421d-10ef-4fca-9acb-85a27a3c1173@huawei.com/
Signed-off-by: Eric Dumazet <edumazet@google.com>
Reviewed-by: Wei Wang <weiwan@google.com>
Link: https://patch.msgid.link/20260925135244.3715196-2-edumazet@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ adapted to 6.6.y: retain the branch socket memcg checks ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
6.6.y has no mem_cgroup_sk_enabled() yet, so the existing
mem_cgroup_sockets_enabled and sk->sk_memcg checks stay in place and
only sk_has_account() becomes sk_is_tcp(). The range check is
upstream's.

Tested on v6.6.164: x86_64 allmodconfig W=1 build of net/core/sock.o,
base vs patched, no new warnings. Under QEMU/KVM the upstream
so_reserve_mem cases ran on both kernels: the patched kernel rejects
SO_RESERVE_MEM on UDP, UNIX stream and raw ICMP sockets and caps the
reservation, and the TCP cases (cgroup limit, accepted child,
reservation kept after traffic) pass on base and patched alike.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 net/core/sock.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/core/sock.c b/net/core/sock.c
index 0aab349934fd..c6fc3484fa70 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -1022,7 +1022,7 @@ static int sock_reserve_memory(struct sock *sk, int bytes)
 	bool charged;
 	int pages;
 
-	if (!mem_cgroup_sockets_enabled || !sk->sk_memcg || !sk_has_account(sk))
+	if (!mem_cgroup_sockets_enabled || !sk->sk_memcg || !sk_is_tcp(sk))
 		return -EOPNOTSUPP;
 
 	if (!bytes)
@@ -1529,7 +1529,7 @@ int sk_setsockopt(struct sock *sk, int level, int optname,
 	{
 		int delta;
 
-		if (val < 0) {
+		if (val < 0 || val > SZ_1G) {
 			ret = -EINVAL;
 			break;
 		}

---
base-commit: 5988c32aec6c8c13172e7cbec889a6f68e1baf6c
change-id: 20261211-sockmem-66-62ccd5cab723

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


