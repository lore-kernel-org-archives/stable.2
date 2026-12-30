Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636760;
	b=H+Mv4oTR9JJvmBlIJyewnBMnkE7mGuDtZzPtpcGM2vnqfUw4cWai4R6z7TaY7FUWUpNS
	 X1XBovrM8TJcZu+I3vIwxyZT3D/9zPun9XKPkSf0GRhblEZMJrSUMb/SR/y+3qEnfPhX1
	 dUCJDoZbHgpcladP2GWMjEMUD9f5JDsy3osglCLnloRpkadw0rVUTHiIhtXk/JiLzlV0J
	 +MO94dTvabt94uWqEqZQPIbGQf59+oGyoMnvTkNNpFRX0gRTiqT3tDHt8QUQmnIem2fVw
	 th1ETsAkk9ITJ4VG6pTziHgFgp77MuBEJefU9usQk+qnLuGe/NEQsEM0zEzEHCcowlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636760;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pGHE/eAos4qgFAqQjwsn4XgMk8zUDGJo4a1N7vU+Iyw=;
	b=DegHr2LTMF7NVYOOlxipevBtDO7b4hpxQynRrjEIHmJ1ZUVy4rfrr7ef2fiZzBlYPtc/
	 NTOUsptJDL6lP3L+CGt9+iPvYXIsK5nMPJnUAZW+qHsVbCh2QgKopqwMmA7tbexv7i8lh
	 CC/oTlmvBJqhkheMsA49UYEEK1TvF3vSscnEAIzFu5c9wD/Whxj+KNp5nkwfqh1bcHzfb
	 U07pbf5hd0Eteow7HFenildKiaUUwYYBe051iTy3H7KD7yU+oKAgMr2nq2uO56kp7/DvM
	 IcGEbhqGPbDuRnfyx7A6mYlMeM4a0MtzYAWVJwjOcI5xTcBTxpNxK5WYHRDlVMnbJxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Xt1cVqXb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48B2B606A688;
	Wed, 30 Dec 2026 13:19:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Xt1cVqXb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB6431F000D9;
	Wed, 30 Dec 2026 13:19:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798636760;
	bh=pGHE/eAos4qgFAqQjwsn4XgMk8zUDGJo4a1N7vU+Iyw=;
	h=From:To:Cc:Subject:Date;
	b=Xt1cVqXb/u6+dbhdqO95RYJhWO7txMqsXVGjylNuhmxPzr3A46BbQXwAKXSdidwmB
	 nisBxth5hnCWNoaAf+XnzT+EmoIgEaDM+s4Il5ZfcUq6ydy7cXo2DDHQGEI1J/Omr1
	 yJnVhXQvF3kg6eombatBdEu6OF8llgO+ZJ5Ed0aE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org,
	torvalds@linux-foundation.org,
	stable@vger.kernel.org
Cc: lwn@lwn.net,
	jslaby@suse.cz,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Linux 6.1.197
Date: Wed, 30 Dec 2026 14:19:45 +0100
Message-ID: <2026123046-manger-revise-7878@gregkh>
X-Mailer: git-send-email 2.56.1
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

I'm announcing the release of the 6.1.197 kernel.

All users of the 6.1 kernel series must upgrade.

The updated 6.1.y git tree can be found at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git linux-6.1.y
and can be browsed at the normal kernel.org git web browser:
	https://git.kernel.org/?p=linux/kernel/git/stable/linux-stable.git;a=summary

thanks,

greg k-h

------------

 Makefile                        |    2 -
 drivers/i2c/busses/i2c-virtio.c |   15 +++-----
 drivers/net/macsec.c            |    3 +
 drivers/net/macvlan.c           |    1 
 drivers/net/tun.c               |   11 ++++--
 fs/fs-writeback.c               |    7 +++
 fs/overlayfs/namei.c            |    3 +
 fs/overlayfs/super.c            |    8 ++++
 include/linux/mm_inline.h       |    6 ++-
 include/linux/mm_types.h        |    3 +
 kernel/fork.c                   |    2 -
 mm/rmap.c                       |   73 ++++++++++++++++------------------------
 net/ipv4/ipmr.c                 |    5 ++
 net/ipv4/route.c                |    3 +
 net/ipv4/tcp_ipv4.c             |   28 +++++++++++++++
 net/ipv4/tcp_metrics.c          |   49 ++++++++++++++++----------
 net/ipv4/tcp_minisocks.c        |    4 ++
 net/ipv4/tcp_output.c           |   10 ++++-
 net/ipv4/udp.c                  |   35 ++++++++++++++++---
 net/ipv6/mcast.c                |    3 +
 net/mptcp/protocol.c            |   29 +++++++--------
 net/mptcp/protocol.h            |    2 -
 net/mptcp/subflow.c             |    7 ++-
 net/sched/sch_api.c             |    8 ++--
 24 files changed, 208 insertions(+), 109 deletions(-)

Chris Mason (4):
      ovl: check ownership before changing system.* xattrs
      mptcp: close a subflow reset for a bad mapping
      mptcp: arm the rtx timer if a push leaves data behind
      ovl: reject file handles with len below the header size

David Hildenbrand (Arm) (1):
      mm/rmap: avoid reusing batched TLB flush generations

Dominik Maier (1):
      udp: only quit inuse scan early on identical SO_REUSEPORT sockets

Eric Hagberg (1):
      ipv6: mcast: do not send empty MODE_IS_INCLUDE records

Greg Kroah-Hartman (1):
      Linux 6.1.197

Ido Schimmel (1):
      ipmr: Fix use-after-free when resolving queued packets

Janis Edvarts Lacis (1):
      tun: reject iterators that are not user backed in NAPI frags mode

Juan Agustin Niccolini (4):
      ipv4: ignore ICMP errors for IPv6 sockets that never send IPv4
      macvlan: drop the conntrack entry of source-mode clones to fix a double free
      macsec: drop the conntrack entry of delivered clones to fix a double free
      tcp_metrics: use SipHash to fix remote infoleak of client addresses

Matthieu Baerts (NGI0) (1):
      mptcp: reset the subflow on abort after fallback

Paul Moses (2):
      tcp: reset congestion-control state when the route selects a new CA
      tcp: clear inherited congestion-control state for a cloned child

Pavee Zheng (1):
      writeback: pin bdi in inode_switch_wbs_work_fn() for root wb

Weiming Shi (1):
      net/sched: fix rate estimator use-after-free when clearing NOLOCK

Yuho Choi (1):
      Revert "i2c: virtio: Avoid hang by using interruptible completion wait"

