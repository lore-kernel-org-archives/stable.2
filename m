Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636737;
	b=gYdiNl3kJ0LcKqpb/36xxidaH12R9+TH/iKYvlEwf05e7FQRynuSmJP3Vp44BsiDeGrq
	 Xuu0SQisf2XalmYP9ui555W0fGXSywtbvf4fmk1xPFOH6+I0gRvtb6kxcyPGwf1QMe4wK
	 M2rp6jeCvtdlSRfPNRZOa1TOBVmJ+G9g585OjBcIR5roZo2nX5fWotDWnUlAwZbGvqiJs
	 bXUaB08B02kQIUfk8OhHAOw4EsGwm8IUHa2jsKsNntySnfMhingX0/ionVH/BH41QIbZ1
	 MouDgtsqKgfOqGxDPB+k0h3rAzaaX6p8UhX96R+BrbUnOHXNs/6FStWP6BEodwgA1Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636737;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x8UCsk55ceeubWFAD+lUQlVj8eTxV64U9yqycEDCJiE=;
	b=dIusOQi6Fbm49pl1WzFJ9DWQ8XsUe25+JIgcNN8S//AYXs6RPnEjl6WzZLLfwv/J6+aD
	 FGjsZ59fB+g7ohbWKeAg4TWZe95nl6mGX8rYG7VLy0aBMPLXzfXHdZ+D1C/0iYIlW/3V7
	 OtPyB26c0wTwCiq4XzRlDOKuRw62iR78F45ay+Looe33wYIZ59d1CScdp5Q1H1hjhAVq2
	 TexpOIf8cpMZ3slWOcG1Sxozb48zkNFoeKo4TfIF5VWXnQMVMOw6TqnjJ0mOTpSvytks8
	 Xr/98xLz4X97dHITJhO0HBPedWoBw4z5rfQr0VeJEAkuWrnPtml31WJKBQwb8r24R0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GeusriwB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B62B4606A683;
	Wed, 30 Dec 2026 13:18:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GeusriwB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E506A1F000DA;
	Wed, 30 Dec 2026 13:18:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798636737;
	bh=x8UCsk55ceeubWFAD+lUQlVj8eTxV64U9yqycEDCJiE=;
	h=From:To:Cc:Subject:Date;
	b=GeusriwBskTOSsDX7xq3jQsd3sigtZS9tkK+q/2xiw0D8WxtQWmNvheWHMQ6kZ1do
	 XvUbwOggtjlM/HT/t8pJ0tC/x9mIBWGlPmHZOS4rx+NiM6Qj6DoV1Xgh0HvWz/CU7R
	 nizYpV+cT3Jje25fsXyIa2fvHJY7F/mEsSLESF/M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org,
	torvalds@linux-foundation.org,
	stable@vger.kernel.org
Cc: lwn@lwn.net,
	jslaby@suse.cz,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Linux 6.12.124
Date: Wed, 30 Dec 2026 14:19:27 +0100
Message-ID: <2026123028-amusement-survey-0212@gregkh>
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

I'm announcing the release of the 6.12.124 kernel.

All users of the 6.12 kernel series must upgrade.

The updated 6.12.y git tree can be found at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git linux-6.12.y
and can be browsed at the normal kernel.org git web browser:
	https://git.kernel.org/?p=linux/kernel/git/stable/linux-stable.git;a=summary

thanks,

greg k-h

------------

 Makefile                         |    2 -
 drivers/i2c/busses/i2c-virtio.c  |   15 +++-----
 drivers/net/macsec.c             |    3 +
 drivers/net/macvlan.c            |    1 
 drivers/net/tun.c                |   11 +++++-
 fs/fs-writeback.c                |    7 +++
 fs/overlayfs/namei.c             |    3 +
 fs/overlayfs/xattrs.c            |    8 ++++
 include/linux/mm_inline.h        |    6 ++-
 include/linux/mm_types.h         |    3 +
 include/net/bluetooth/hci_core.h |   11 +++---
 kernel/fork.c                    |    2 -
 mm/rmap.c                        |   70 +++++++++++++++++----------------------
 net/bluetooth/hci_core.c         |   49 ++++++++-------------------
 net/bluetooth/iso.c              |   30 +++++++++++++---
 net/bluetooth/l2cap_core.c       |   23 ++++++++++--
 net/ipv4/ipmr.c                  |    5 ++
 net/ipv4/route.c                 |    3 +
 net/ipv4/tcp_ipv4.c              |   28 +++++++++++++++
 net/ipv4/tcp_metrics.c           |   49 ++++++++++++++++-----------
 net/ipv4/tcp_minisocks.c         |    4 ++
 net/ipv4/tcp_output.c            |   10 ++++-
 net/ipv4/udp.c                   |   35 ++++++++++++++++---
 net/ipv6/mcast.c                 |    3 +
 net/mptcp/protocol.c             |   37 +++++++++++---------
 net/mptcp/protocol.h             |    2 -
 net/mptcp/subflow.c              |    7 ++-
 net/sched/sch_api.c              |    8 ++--
 28 files changed, 282 insertions(+), 153 deletions(-)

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
      Linux 6.12.124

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

Pauli Virtanen (1):
      Bluetooth: hci_core: lookup hci_conn on RX path on protocol side

Pavee Zheng (1):
      writeback: pin bdi in inode_switch_wbs_work_fn() for root wb

Weiming Shi (1):
      net/sched: fix rate estimator use-after-free when clearing NOLOCK

Yuho Choi (1):
      Revert "i2c: virtio: Avoid hang by using interruptible completion wait"

