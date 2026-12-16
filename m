Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436113;
	b=oJkCJmS8Ny1ggvvga2uM9WDbb7obHu3lTz5DLbhWKSafgrZSVI63Or3q5oJR5wmEK147
	 IcJBzM2x/NqD5YJtuzRrN1kRfL4sgtVCr9QcDhUhGYDc6wjoJhZa+wywyZw/AQajAgcm8
	 DlOkihOohsXuhn4IqirEpbiPGnvBPAlpkCVmcEi2KPx/aKyEAUhlk4ltKnBCUlPlLsFkB
	 xc4mrgzyy6WEz3pQRskpXq9099PcSmhappkBJGs1RixxUgpEpKJKT9SXyLxiwEXPoWYkd
	 dJX740abIPzD54EEoKdfjSvn9pAM3rPDIOjPF6qUJK/DlSstBdpQxMgzet7vQFiaf8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436113;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=oZsZmg8i8EOZqvWWXMPmIqYa2jckhhQgltSZ25NkUiU=;
	b=w428qi1UaKFGK+50n9IdOO4Rq86xSIABheWyqLW6NEeP9PBxQ/sAWxnILotCu92ar1nJ
	 jS3Je24DoU0gmRuyg5Nr9Gn5xYeuObPeGesdkgbfmUSFdH5vzLE8Pjl9tPnj31zDa1QIM
	 D3q05dIMF5T+ebqVcHh0uv09n23l7XwYafXYvNlRigDsRqy1u6QLdk13HzCWjtsZo7KIl
	 2trpK2IamnCip1bQdD7OvO1IcwpULf0bNkAbXDDdUfgmfsMjguDaRpNMBx9QOEhq9qgWQ
	 V01d6F3uyNCln8isSEQXpC7wgbfDPwRurFIn4H4nM+9aRgpeeLy+kXnqO9nQ9zzGaAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E3UOWFtb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E93C5606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E3UOWFtb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E34C1F01562;
	Wed, 16 Dec 2026 15:48:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436112;
	bh=oZsZmg8i8EOZqvWWXMPmIqYa2jckhhQgltSZ25NkUiU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E3UOWFtbwmavz3JRvyP9owDiqtXrbDvfwZizA2/+GmI2tMOhFzJnIzD1whcMnUqgv
	 L8U1+u3fi+aSEeSE7aZ5wzy9I6olqRGmAxCkULo56VY+8LSmIz1HAC8sufhsdsVPnD
	 PrkPTvWvVANJeXD9Wvj7Pw8L+VgOV1sYwg9L6RUWZ/wgDtf7n95djSd5AVgFcrrh8u
	 AhmlnE/Mm0V6tz0sUGGttEAvyHlixtMxhMWCUX58hMPVR5J25YPs9KdKVAr3UwKdEC
	 De6bgPYcqyH3SPuHh+4YjosvAIm4lUzk9u0seSD0OCNk3NGDD9d2i3GC+0ZOWZ10hV
	 UAV2XYjz4nihg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Chris Bannister <kernel@cbannister.uk>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 5/5] rtnetlink: queue the rtnl_getlink() reply before releasing RTNL
Date: Wed, 16 Dec 2026 10:48:27 -0500
Message-ID: <20261216124620.2912924-5-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216124620.2912924-1-sashal@kernel.org>
References: <2026121515-setback-expletive-9bfe@gregkh>
 <20261216124620.2912924-1-sashal@kernel.org>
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

From: Chris Bannister <kernel@cbannister.uk>

[ Upstream commit 7228acd588019fe7b5a00eba2dddb101cdc19614 ]

A socket that is subscribed to RTNLGRP_LINK and also sends RTM_GETLINK
requests for a single link can be sent a reply built from older link
state after a notification built from newer state. systemd-networkd
uses RTM_GETLINK during link initialisation to catch up with pending
RTM_NEWLINK messages (src/network/networkd-link.c) and applies the
reply as the current state, so such a reply can leave it recording a
link as having no carrier although the preceding notification reported
carrier. That is consistent with the VM boots where this was found:
the console showed the link gain carrier and then lose it, and DHCP
did not start. That networkd acted on a stale reply is inferred from
the networkd source, since no failing boot was traced. The
reply-after-notification order itself is shown by the reproducer and
the delayed-kernel comparison described below.

rtmsg_ifinfo() and its callers build and send link notifications in
one RTNL hold. Until the commit below, RTM_GETLINK was an RTNL-locked
doit, so rtnl_getlink() built its reply and passed it to
rtnl_unicast() inside the RTNL hold taken by rtnetlink_rcv_msg(). A
reply and such notifications addressed to the same socket were
therefore enqueued in the order in which they were built.

That commit made the handler RTNL_FLAG_DOIT_UNLOCKED so that
RTEXT_FILTER_NAME_ONLY requests could skip RTNL. Requests which still
need RTNL now take it inside rtnl_getlink(), but drop it between
rtnl_fill_ifinfo() and rtnl_unicast():

  CPU0 (RTM_GETLINK)                 CPU1 (linkwatch or RTM_SETLINK)
  rtnl_lock()
  rtnl_fill_ifinfo()  [carrier off]
  rtnl_unlock()
                                     rtnl_lock()
                                     netif_state_change()
                                       rtmsg_ifinfo()  [carrier on]
                                     rtnl_unlock()
  rtnl_unicast()      [carrier off]

Send the reply before releasing RTNL, as the handler did before.
nlmsg_unicast() passes MSG_DONTWAIT, so it does not wait for space in
the receive buffer, and the reply skb is new and unshared. The send
adds the netlink trim, socket filter, tap, enqueue and wakeup to the
RTNL hold of a successful request. rtnl_stats_get() is an existing
RTNL-locked doit that calls rtnl_unicast() in the same way.

What this restores is the enqueue order, on one socket, between a
single-link reply built under RTNL and notifications that are built and
sent in one RTNL hold. It does not make the content of a message
atomic: a driver changes the carrier bit without RTNL, also between the
reads of ifi_flags and IFLA_CARRIER. Notifications sent without RTNL,
such as the bridge port state changes sent from the STP timers and
wireless extension events, were not ordered against replies before the
commit below and are not now. Multipart dumps are not ordered either,
since netlink_dump() queues each skb after the dump callback has
released RTNL.

RTEXT_FILTER_NAME_ONLY requests remain lockless and their replies
remain unordered. Such a reply contains ifi_flags, so it can report a
carrier state older than a notification already received. No mainline
release has ordered these replies. A name-only request that falls back
to RTNL after -EMSGSIZE is sent before unlocking like any other reply
built under RTNL, and is still a name-only reply.

This was triggered in CI testing: VM boots of a 7.3 kernel under
systemd-networkd intermittently lost carrier just after gaining it and
got no DHCP lease. Source analysis pointed at the unlocked window
before rtnl_unicast(), and a reproducer confirmed it. On unmodified
kernel.org builds in a VM, with no kernel change and no error
injection, the reproducer bisects to e896e5c0734b: it shows the
inversion there and not on its parent, 00888feb6014. The reproducer,
nlrace.c [1], uses one socket subscribed to
RTNLGRP_LINK that sends RTM_GETLINK for a dummy device whose carrier
another thread toggles, and counts replies queued after a notification
built from newer state.

The effect on networkd was checked with modified kernels that widen
the window. v7.3.6 with msleep(50) inserted between rtnl_unlock() and
rtnl_unicast() lost DHCP on 17 of 100 boots of a stock Ubuntu 24.04
guest (systemd-networkd 255.4). The same kernel with the v7.3 backport
of this series and the same delay, which then follows the send, lost
DHCP on none of 100 boots.

Testing: on v7.4-rc4, nlrace.c saw 8 to 20 inversions in each of five
60-second runs, and none in any of five runs with this series applied,
with the same config, host and binary. A build of the series with
lockdep, PROVE_RCU, KASAN and DEBUG_ATOMIC_SLEEP ran the same
reproducers with no lockdep, KASAN, RCU or might-sleep report and
stayed untainted. There is no deterministic selftest for this
ordering; the selftest in 3/3 covers the netns case fixed by 1/3. No
other kernel selftests were run.

AI assistance: the investigation, the reproducers, the fix, the
selftest and these commit messages were produced by AI tools directed
by the submitter: Claude Opus 5.5, Claude Fable 5.2 and Claude Sonnet
5.5 (Anthropic), and OpenAI gpt-6.2-sol and gpt-6.2-astra via Codex.
Claude Fable 5.2 designed the fix and gpt-6.2-astra reviewed it.
The submitter reproduced the inversion with nlrace.c on a bare-metal
machine, reviewed nlrace.c, read rtnl_getlink() and reviewed this
patch.

Link: https://github.com/zariel/linux-rtnetlink-getlink-regressions/blob/main/nlrace/c/nlrace.c [1]
Fixes: e896e5c0734b ("rtnetlink: do not acquire RTNL in rtnl_getlink() with RTEXT_FILTER_NAME_ONLY")
Cc: stable@vger.kernel.org
Closes: https://lore.kernel.org/all/20261129214529.4059732-1-kernel@cbannister.uk/
Signed-off-by: Chris Bannister <kernel@cbannister.uk>
Link: https://patch.msgid.link/20261129223628.2167924-3-kernel@cbannister.uk
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/rtnetlink.c | 32 ++++++++++++++++++++------------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/net/core/rtnetlink.c b/net/core/rtnetlink.c
index 9ce9f5c71a154..35a5398bbdb81 100644
--- a/net/core/rtnetlink.c
+++ b/net/core/rtnetlink.c
@@ -4369,24 +4369,32 @@ static int rtnl_getlink(struct sk_buff *skb, struct nlmsghdr *nlh,
 				       0, NULL, 0, netnsid, GFP_KERNEL);
 	if (!need_rtnl)
 		netdev_put(dev, &dev_tracker);
+	if (!err) {
+		/* rtmsg_ifinfo() builds and queues link notifications in one
+		 * RTNL hold. A reply built under RTNL is queued before the
+		 * lock is released, so that it cannot reach a socket listening
+		 * to RTNLGRP_LINK after such a notification that was built
+		 * later.
+		 */
+		err = rtnl_unicast(nskb, net, NETLINK_CB(skb).portid);
+		if (need_rtnl)
+			rtnl_unlock();
+		goto out;
+	}
 
 unlock:
 	if (need_rtnl)
 		rtnl_unlock();
 
-	if (err < 0) {
-		kfree_skb(nskb);
-		if (err == -EMSGSIZE) {
-			if (!need_rtnl) {
-				/* Some altnames were added, retry with RTNL. */
-				need_rtnl = true;
-				goto retry;
-			}
-			/* -EMSGSIZE implies BUG in if_nlmsg_size */
-			WARN_ON_ONCE(1);
+	kfree_skb(nskb);
+	if (err == -EMSGSIZE) {
+		if (!need_rtnl) {
+			/* Some altnames were added, retry with RTNL. */
+			need_rtnl = true;
+			goto retry;
 		}
-	} else {
-		err = rtnl_unicast(nskb, net, NETLINK_CB(skb).portid);
+		/* -EMSGSIZE implies BUG in if_nlmsg_size */
+		WARN_ON_ONCE(1);
 	}
 out:
 	if (netnsid >= 0)
-- 
2.53.0

