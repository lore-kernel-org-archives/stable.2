Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.215.233.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016887;
	b=Sgeqq/DDxbXVRwXHbEfs3DsZjcj4yooWiBMx9i7MoOgEtSo5CQtYnmIbR9vzFMwIYfuV
	 +1DR709kWS4xGLNvQkEfBkTr+z5PCKfsbZ1NyDajiFOvqvP9jSqeDWdMKX8KBf1lU3M1I
	 tafrgGEZ4Vbf2N2X1AvpROHsScAXy4GbuyjdM1NWURy6Nnp52zVi1WLDYW2YYWq1V6if6
	 /ekGPWcOBmN/rWzTNEcqOVcGQCdDaC5eOHsJguldcIUA9z+EVugJuVw5k6EphCv/ZArY0
	 z56pJhgPaulnInznn7mXwJiQYy0070qGS8CnkjvERunFhgK1LsVurOSJRr0s8LZA04A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016887;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DnfQjCVRQuJuwZmToSILNamrcDO3EbCwgyo5Zje3VIA=;
	b=Y49VC/l68tJMYcQ6wQoJkQiHbkGXXdG4KVvxKuGONKYDyy4S3R8bZSJtsXko1M3/5/zv
	 7aFQP1NE8baKJn45sDYw2hFfI7q8omMq+2eTGbZnYIYxq63M498ZBCGKyEXMKuGMlTRTf
	 FVZJ+qRAZsLkt/wQZxAcYCA8VSxIdQD6r5ak+5V4E+uEKnIzX1YRLuozj2X6aaYISTayT
	 x0mY0VEaJR2eJ4Vp2dMz/dWuHkVzDJO6qBWAT3iz3OZ9upfPVEkQ+TBCv3wlGDpKUvhAV
	 9wgG0Y+K5lY1pmVMfXBRcGFlcLcnfeMqh5vTbrP4+xQpAgfSdSKLZ6yGWJ4a2jn9JPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=janestreet.com;
	spf=pass smtp.mailfrom=janestreet.com;
	dkim=pass header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=jMoN9Mgj;
	arc=none smtp.remote-ip=64.215.233.18
Received: from mxout5.mail.janestreet.com (mxout5.mail.janestreet.com [64.215.233.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 714ED606A688
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 19:21:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 714ED606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=janestreet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=janestreet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=jMoN9Mgj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=janestreet.com;
  s=waixah; t=1797016881;
  bh=DnfQjCVRQuJuwZmToSILNamrcDO3EbCwgyo5Zje3VIA=;
  h=From:To:Cc:Subject:Date:In-Reply-To:References;
  b=jMoN9MgjR8/GOvj8j7XMSguTBW+XMMWnQMHDx/MUlWLF+LTqrzH1ghNHtM3m5BRLp
  g1JB6loTjyt4qff8mbS8gznGk5pP1gTrpStVZMG1F+j7R8Xrbr01zX5AUtO4+mL+7U
  xq2HZVU3Ui5xovPzatl6rFXOmCXZGDQtOrzjq7w8bds0SQNdTnvqhKkDZUuCTjnac5
  2zsETjm2NXh4q1PCMfn5fDS5Odogn5e/bALWOqYRLpZQl9mG9sVxoQqoV5YxffxJS4
  Il+G8rKbmS5Cpl1wu2V50p3brgzLPIo31Y6e/TjpLN5bKwQYtyU/DLMnZsG66zfKEc
  qt7OlIQHIruHg==
From: Eric Hagberg <ehagberg@janestreet.com>
To: "David S. Miller" <davem@davemloft.net>,
 	Eric Dumazet <edumazet@kernel.org>,
 	Jakub Kicinski <kuba@kernel.org>,
 	Paolo Abeni <pabeni@redhat.com>,
 	Willem de Bruijn <willemb@google.com>,
 	David Ahern <dsahern@kernel.org>,
 	Ido Schimmel <idosch@nvidia.com>
Cc: Simon Horman <horms@kernel.org>,
 	netdev@vger.kernel.org,
 	linux-kernel@vger.kernel.org,
 	stable@vger.kernel.org,
 	James Hageman <jhageman@janestreet.com>,
 	Eric Hagberg <ehagberg@janestreet.com>
Subject: [PATCH net 1/2] ipv4: igmp: do not send empty MODE_IS_INCLUDE records
Date: Fri, 11 Dec 2026 14:21:02 -0500
Message-ID: <20261211192103.207547-2-ehagberg@janestreet.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261211192103.207547-1-ehagberg@janestreet.com>
References: <20261211192103.207547-1-ehagberg@janestreet.com>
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

RFC 3376 section 5.2 describes the reply to a Group-and-Source-Specific
Query. The Current-State Record carries the queried sources that are
in the interface's source list, and:

   If the resulting Current-State Record has an empty set of source
   addresses, then no response is sent.

add_grec() does not do this. When no source qualifies (stotal == 0) it
emits a bare group record header for both query response types, so the
host sends MODE_IS_INCLUDE with zero sources. Commit ad12583f46bc
("[IPV4]: Fix multiple bugs in IGMPv3") added this for a source list
that is not empty but has no source to report. That is right for the
other record types, but not for MODE_IS_INCLUDE.

This happens when the queried source is dropped while the response is
pending:

  1. A socket has joined (S1, G) and (S2, G).
  2. The querier sends Q(G, {S2}), for example because another host on
     the link has just left (S2, G).
  3. igmp_marksources() marks S2 (sf_gsresp) and sets pmc->gsquery, and
     the group timer is armed.
  4. Before the timer fires the socket leaves (S2, G). S2 is removed
     from pmc->sources but pmc->gsquery stays set.
  5. The timer fires. is_in() rejects S1 because it is not marked, so
     stotal is 0 and IS_IN(G, {}) is sent.

A querier that follows RFC 3376 section 6.4.1 adds nothing for an
IS_IN record with no sources. Some IGMP snooping switches do act on it.
We found this on a network where several hosts drop the same source of
an SSM group within about a second of each other. After the empty
record the switch (Arista EOS 4.35.4M) removed the host's port from
every (S, G) entry of the group. The host then lost the traffic from S1
until the next General Query, which can take the whole query interval
(125 seconds by default).

MODE_IS_INCLUDE with no sources is never useful. INCLUDE with an empty
source list is how RFC 3376 (sections 3.1 and 5.1) describes an
interface that has no reception state for the group. So skip the record
header whenever the type is MODE_IS_INCLUDE and there is no source to
report, whichever query asked for it. pmc->gsquery is still cleared, so
later queries are answered in full. Empty MODE_IS_EXCLUDE,
CHANGE_TO_INCLUDE and CHANGE_TO_EXCLUDE records are valid and are still
sent.

The problem was found from packet captures while debugging
intermittent multicast loss. The fix was tested on 6.12.117 hosts
behind that switch: 0 of 76 staggered leaves lost traffic on two
patched hosts, against 8 of 38 on an unpatched host that ran next to
them. It was also tested on 7.3.7 (UML) with a veth pair and a script
that injects the queries. Without the patch the host answers the raced
query with IS_IN(G, {}). With the patch it sends nothing, and it still
answers the next General Query with IS_IN(G, {S1}).

Fixes: ad12583f46bc ("[IPV4]: Fix multiple bugs in IGMPv3")
Cc: stable@vger.kernel.org
Reported-by: James Hageman <jhageman@janestreet.com>
Tested-by: James Hageman <jhageman@janestreet.com>
Signed-off-by: Eric Hagberg <ehagberg@janestreet.com>
---
 net/ipv4/igmp.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/igmp.c b/net/ipv4/igmp.c
index 52cde8782eeb..38cb5323f915 100644
--- a/net/ipv4/igmp.c
+++ b/net/ipv4/igmp.c
@@ -622,7 +622,8 @@ static struct sk_buff *add_grec(struct sk_buff *skb, struct ip_mc_list *pmc,
 		if (type == IGMPV3_ALLOW_NEW_SOURCES ||
 		    type == IGMPV3_BLOCK_OLD_SOURCES)
 			return skb;
-		if (pmc->crcount || isquery) {
+		if (type != IGMPV3_MODE_IS_INCLUDE &&
+		    (pmc->crcount || isquery)) {
 			/* make sure we have room for group header */
 			if (skb && AVAILABLE(skb) < sizeof(struct igmpv3_grec)) {
 				igmpv3_sendpack(skb);
-- 
2.43.7

