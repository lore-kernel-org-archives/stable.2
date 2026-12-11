Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.215.233.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016887;
	b=eIej1/PVGzOyTVLpPORzYKMpyCosUxwKi/mK1WOXEIg7GT5XIBS0a2WaYJb6Dn/53j5K
	 9mIpc9TYFtg4D+5Uq6Pp8eqvdB+q0TwSuUJR+Z9sVTqVkZ2ySVXkd40g1guTjeXT/AMCI
	 bESzJUzopaBRylyMmOCA+h82GxUHYhb+jDyYmILCfelGHrduV9HKcaivtcJ0AjWoGSgsl
	 0WN5Sg9D9zOaOrxasIH789fTJVmSoFTD8msrEHdRTag+uQ5ihdUrvq5ndAngMsr3MnnQd
	 1bEkiJSjW1W90kazOZ+0IWqaR3G3+xq0fC216H4+ntQ89FtdurQqmHBRaJFOPboKubQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016887;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2KsRbNGxv78WfDhaiL+JvrsCY1C5EvBe9A0gGnHXy/w=;
	b=Q0ywIuUVm/IfCM5zABFoCRkNeqayyDMLE2vJfMqbAXduKqyQcT6WeS08KrWT2n0igPLV
	 SI/EOlVCPyhgaqqwVC6xkkJYHTfySzfq2i039FLWnX9qeXHP4Zs9tNlSfUFG2iKeywnBM
	 NMD4Rv0BBW/ssqdDMRuIeP315c2qdMCPVUwuZ+FWiNzhKd2mEZ8tIKzR5/OTsazPtpj3g
	 6YKWqkyvnfLHywZZ5jpHKnYc787zgW/2OqYx5zgXatOx5laV0uphoFcfEGYb0ZTPaF2/j
	 kM5xNQTWSWzg5McalYNwoMECwGMgJmBH3kUvNXMx+sYuM0/nDY/QV6pr80fZNQsGCPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=janestreet.com;
	spf=pass smtp.mailfrom=janestreet.com;
	dkim=pass header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=aQf+8HMi;
	arc=none smtp.remote-ip=64.215.233.18
Received: from mxout5.mail.janestreet.com (mxout5.mail.janestreet.com [64.215.233.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F21B606A682
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 19:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F21B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=janestreet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=janestreet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=aQf+8HMi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=janestreet.com;
  s=waixah; t=1797016884;
  bh=2KsRbNGxv78WfDhaiL+JvrsCY1C5EvBe9A0gGnHXy/w=;
  h=From:To:Cc:Subject:Date:In-Reply-To:References;
  b=aQf+8HMiRe48oFHlRQNFg/9XRVJ/97aBUrDH3hUUdj2IMzkbTSsfpShCdazvSoRvD
  Km+oCsk9b5NyZAQGj98blwu7ucTDWJUv7NXWMx3N46jN8r3tVBpflT42yY85FGKLFh
  53Xh2YjxsuhwwnsOqwHB9a9DsuLQzrSuwtGsWZtTEcP2VtpSxF50CzpPNwD4muBaJU
  kGWoMXc3qoK/wpOsNrYjo712jJrDrjXPm/an1Bv7LWwVqtBwmSuK1yMxQWqOf0bx9r
  F8TdZUeD9hRnxe9BzxAlNFjhc03jAsDUEEWPXYW2WU5Mh2XQnwuYwFo06uMpqVpROA
  wi/I1e+yXGeLg==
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
Subject: [PATCH net 2/2] ipv6: mcast: do not send empty MODE_IS_INCLUDE records
Date: Fri, 11 Dec 2026 14:21:03 -0500
Message-ID: <20261211192103.207547-3-ehagberg@janestreet.com>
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

MLDv2 has the same problem that the previous patch fixes for IGMPv3.

RFC 3810 section 6.3 says, about the reply to a Multicast Address and
Source Specific Query:

   If the resulting Current State Record has an empty set of source
   addresses, then no response is sent.

and section 5.2.12 says:

   A MODE_IS_INCLUDE Record is never sent with an empty source list.

add_grec() emits a bare record header when no source qualifies
(stotal == 0), for both query response types. Commit 5ab4a6c81eb3
("[IPV6] mcast: Fix multiple issues in MLDv2 reports.") added this for
a source list that is not empty but has no source to report. That is
right for the other record types, but not for MODE_IS_INCLUDE: the
host sends it with zero sources when the queried source is dropped
while the response is pending:

  1. A socket has joined (S1, G) and (S2, G).
  2. The querier sends Q(G, {S2}).
  3. mld_marksources() marks S2 (sf_gsresp) and sets MAF_GSQUERY, and
     the delayed work of the group is scheduled.
  4. Before the work runs the socket leaves (S2, G). S2 is removed
     from pmc->mca_sources but MAF_GSQUERY stays set.
  5. mld_mca_work() runs. is_in() rejects S1 because it is not marked,
     so stotal is 0 and IS_IN(G, {}) is sent.

A querier that follows RFC 3810 section 7.4.1 adds nothing for an
IS_IN record with no sources, but an MLD snooping switch that reads it
as "no sources wanted" can stop forwarding the other sources of the
group to the host.

Skip the record header whenever the type is MODE_IS_INCLUDE and there
is no source to report. MAF_GSQUERY is still cleared, so later queries
are answered in full. Empty MODE_IS_EXCLUDE, CHANGE_TO_INCLUDE and
CHANGE_TO_EXCLUDE records are valid and are still sent.

This was found by reading the MLD code after the IGMP bug was seen on
a real network. It has not been seen on a real network itself. It was
triggered and the fix was tested on 7.3.7 (UML) with a veth pair and a
script that injects the queries. Without the patch the host answers
the raced query with IS_IN(G, {}). With the patch it sends nothing,
and it still answers the next General Query with IS_IN(G, {S1}).

Fixes: 5ab4a6c81eb3 ("[IPV6] mcast: Fix multiple issues in MLDv2 reports.")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Hagberg <ehagberg@janestreet.com>
---
 net/ipv6/mcast.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/ipv6/mcast.c b/net/ipv6/mcast.c
index bce7287ae709..4e86bfb51202 100644
--- a/net/ipv6/mcast.c
+++ b/net/ipv6/mcast.c
@@ -2057,7 +2057,8 @@ static struct sk_buff *add_grec(struct sk_buff *skb, struct ifmcaddr6 *pmc,
 		if (type == MLD2_ALLOW_NEW_SOURCES ||
 		    type == MLD2_BLOCK_OLD_SOURCES)
 			return skb;
-		if (pmc->mca_crcount || isquery || crsend) {
+		if (type != MLD2_MODE_IS_INCLUDE &&
+		    (pmc->mca_crcount || isquery || crsend)) {
 			/* make sure we have room for group header */
 			if (skb && AVAILABLE(skb) < sizeof(struct mld2_grec)) {
 				mld_sendpack(skb);
-- 
2.43.7

