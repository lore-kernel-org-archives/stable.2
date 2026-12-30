Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636755;
	b=ISby9g+MRFdx1/3zC9jU0cXIRCCRTBseudQ4JSY38OegVhKcL1PVXlHLQwE4k7BcffEG
	 pKBwHmcG/ablMMy9LHHRS+G6O1woA8HcVH40oQxXThE4d9/bbLxnxZuRG/mdMA7l2OI8E
	 p6I6mogeYYF70oI/VvVYWxE/DKlGk6WmVbwVFv6Fe7PmFhSTxjiTalMr7wgrIhJAzvpFh
	 UZY/vcznaPY5LeasuvYyK/JlHGtDQCC8z5FTJi6lGc4eAwy5yqGPaki7IUYj5KVub51mY
	 /IGmyhXIZk9/H1Pex8JNer1tMZkKxfsdVK4sI9ZH6Wu//H9/Hg9Fno3OO7ajiVAKDhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636755;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+PCkImzAEuPDM06cq/NoLHTUiV9mmNWaVrJwxOzQVLE=;
	b=kRAsoH4SsjOjYfy8Kvt7DDV7w3s9X1MME2AMbA+7cRXIptZlm3mXfWq06sAqvrRFmP72
	 6ww6rFIZPsDzFgk5zVMkkgb1sIJ+RK7MCNRzIbadJ4GleZX+E6cEeWfn+z52Fx1hqTsrL
	 Y9HvmxPK0WUFNlHiO9ktXLPac3uP/1kSXF3X4h2VDwSDl8WzhNIxfE4/QJyHmNwh1sLAd
	 0x6WHRwAKFrTHHCm1KUxLdF+dIXZWzyqyEVRoqvMkKBTvXaDJfr9rBD6dJKvJNOCFVHtZ
	 2rfzN3rxR9SYdtyVazCgQy0sBx046PwwIHH68zRHjTTU+qB3RZt9PVao2qCY7a2ASKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kyKn0v1z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C25606A683;
	Wed, 30 Dec 2026 13:19:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kyKn0v1z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 525731F000DD;
	Wed, 30 Dec 2026 13:19:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798636754;
	bh=+PCkImzAEuPDM06cq/NoLHTUiV9mmNWaVrJwxOzQVLE=;
	h=From:To:Cc:Subject:Date;
	b=kyKn0v1zMEzrZpnERwi73Y01O2lqj+getMSHQlM2oDjcEHC/5z2yQvJN3mO3NmB73
	 43raiy7VYk8Fa+SEsQb4O0jpgGpUIECxO1mueLvIxPc3gOIt6JEQpHVJbmc7Qeakv+
	 8vtPi6Bx+mbbeXzXRSYe9Wu0HGbWB4wGe29o3/7Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org,
	torvalds@linux-foundation.org,
	stable@vger.kernel.org
Cc: lwn@lwn.net,
	jslaby@suse.cz,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Linux 6.6.167
Date: Wed, 30 Dec 2026 14:19:39 +0100
Message-ID: <2026123039-guiding-precook-77c6@gregkh>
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

I'm announcing the release of the 6.6.167 kernel.

All users of the 6.6 kernel series must upgrade.

The updated 6.6.y git tree can be found at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git linux-6.6.y
and can be browsed at the normal kernel.org git web browser:
	https://git.kernel.org/?p=linux/kernel/git/stable/linux-stable.git;a=summary

thanks,

greg k-h

------------

 Makefile                        |    2 -
 drivers/i2c/busses/i2c-virtio.c |   15 ++++----
 drivers/net/macsec.c            |    3 +
 drivers/net/macvlan.c           |    1 
 drivers/net/tun.c               |   11 +++++-
 fs/fs-writeback.c               |    7 +++-
 fs/overlayfs/namei.c            |    3 +
 fs/overlayfs/super.c            |    8 ++++
 include/linux/mm_inline.h       |    6 ++-
 include/linux/mm_types.h        |    3 +
 kernel/fork.c                   |    2 -
 mm/rmap.c                       |   70 +++++++++++++++++-----------------------
 net/ipv4/ipmr.c                 |    5 ++
 net/ipv4/route.c                |    3 +
 net/ipv4/tcp_ipv4.c             |   28 ++++++++++++++++
 net/ipv4/tcp_metrics.c          |   49 +++++++++++++++++-----------
 net/ipv4/tcp_minisocks.c        |    4 ++
 net/ipv4/tcp_output.c           |   10 ++++-
 net/ipv4/udp.c                  |   35 +++++++++++++++++---
 net/ipv6/mcast.c                |    3 +
 net/mptcp/protocol.c            |   37 ++++++++++++---------
 net/mptcp/protocol.h            |    2 -
 net/mptcp/subflow.c             |    7 ++--
 net/sched/sch_api.c             |    8 ++--
 24 files changed, 216 insertions(+), 106 deletions(-)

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
      Linux 6.6.167

Ido Schimmel (1):
      ipmr: Fix use-after-free when resolving queued packets

Janis Edvarts Lacis (1):
      tun: reject iterators that are not user backed in NAPI frags mode

Juan Agustin Niccolini (4):
      ipv4: ignore ICMP errors for IPv6 sockets that never send IPv4
      macvlan: drop the conntrack entry of source-mode clones to fix a double free
      macsec: drop the conntrack entry of delivered clones to fix a double free
      tcp_metrics: use SipHash to fix remote infoleak of client addresses

Matthieu Baerts (NGI0) (2):
      mptcp: start close timeout on initial sf shutdown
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

