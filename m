Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=4.193.249.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452205;
	b=JDU/kw168ZDFEt6ImwHcmM5+qyQJlJJtTm/+LwyFVGsw8yjCBGEPNaCSd8PJx6fUDLqs
	 Kbz1yjzQq6QA0qrcc7M0tuAI1u1y9f8P9cleh66PKtCzsJxuW98o7mxnGaYLZvrdupeTx
	 m0Sv183wew9zlXJRFoJlP9dfgFDDpzyVH7rYR0eWF9fVlgVuSb+TiBU9K8i60vP3tGIjc
	 4vvXosXJ0P8vC/aXjPIwOzXFpTBoLHLvhAgWzQZUQG13255z1CHE3vMi6KV8Q7/BBKyPR
	 W5odxiONL3RSDGbwe5aYOzTunbOn52QM/rQP7nb57VrTI7tvga9W9YAZP0coyjfa1hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452205;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=dWyOcmxLwAxA1lygbLmw9ZfFAHmxbLZdreRBKvNl1Os=;
	b=k/sLXFpuWk+8dCq/QySMmmRu7XRhSgVdSWi0oSAyzoviPNX6f2WvQdBF+Ll8G1HcotUV
	 ieRP4So5LzsgFVmSPxoa0drLxSrWbZsA3oOAbzjgvQZoKYuQbid4qRrd+TzabfPGy7/lC
	 QGT2dgjYJm9FS5fr4wEMBXko87K/gMJEg6bNfMF5Kx1z/HxHStjY9NxQRvSGfBNwEUYE0
	 B2cM7KGdEUbEtLbZ9gRA+z59YKzZffnLTrDm9OnH1jRXF+z7f1R+JO1oPwADie6KtxIHc
	 MXk/Wu7wWGg94Vn5mJAVYT2edNyP+jPMn+xLhGT4YE0aHNUDBIebnp1OaT9iyz8ztCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Fidugxkk;
	arc=none smtp.remote-ip=4.193.249.245
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [4.193.249.245])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EC110606A31F;
	Mon, 28 Dec 2026 10:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC110606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Fidugxkk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=dWyOc
	mxLwAxA1lygbLmw9ZfFAHmxbLZdreRBKvNl1Os=; b=FidugxkkRw2c5U90o7MhV
	Hfgj66cLlDS5L3VBkzDr8qmXdBC6Gxu0WPdkCAwNI6ixMxu1RInXpDIWusTXKU66
	Cnv5NajL0CcaPM3TOP6BpEsDsfsi4C+Wa4YnWu3WQ/qAY1uVhiHjk4cDaVzrh22f
	O4WmwC7lphwamPQoFQtlQc=
Received: from Mac-mini.lan (unknown [166.111.237.36])
	by web4 (Coremail) with UTF8SMTPA id ywQGZQAX6DvOMzJrGyFCAA--.29806S2;
	Mon, 28 Dec 2026 18:02:55 +0800 (CST)
From: Yizhou Zhao <zhaoyz24@mails.tsinghua.edu.cn>
To: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Yizhou Zhao <zhaoyz24@mails.tsinghua.edu.cn>,
	Simon Horman <horms@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH net] xfrm: limit the ICMP policy exception to ICMP error messages
Date: Mon, 28 Dec 2026 02:02:50 -0800
Message-ID: <20261228100252.78969-1-zhaoyz24@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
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
X-CM-TRANSID:ywQGZQAX6DvOMzJrGyFCAA--.29806S2
X-Coremail-Antispam: 1UD129KBjvJXoWxZF43ur13Zr17WF4rtrWDJwb_yoWrGr1kpa
	y3Kan3KFn8ur1Yyrn2gF10v34F9r4kGF43WFW0934Yk3Z8WFyrAFyFq34Y9FyUKrWIyayr
	Jr15XrWUJF1DXrJanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPj14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j
	6r4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oV
	Cq3wAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv7VC2z280aVAFwI0_Gr0_Cr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IE
	rcIFxwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14
	v_Gw1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AK
	xVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrx
	kI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v2
	6r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJw
	CI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjfUOrcfUUUU
	U
X-CM-SenderInfo: 52kd05r2suqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAQUPAWsxjX-LnAAAs1

When a message fails the inbound policy check in icmp_rcv() or
icmpv6_rcv() and arrived on an SA with the "icmp" flag, the kernel moves
the network header past the 8-octet ICMP header and repeats the check,
reversed, on the packet quoted there. RFC 4301 section 6 describes this
handling for ICMP error messages only.

The message type is not looked at. An Echo Request or another
informational message quotes no packet: what follows the 8 octets is
message data (Echo payload, Neighbor Discovery fields and options). It
is read as an IP header, and the message is accepted if the reverse of
that flow passes the check. A message that the SA selectors or the
inbound policies reject can therefore be processed.

The peer of such an SA can use this to get informational ICMP and ICMPv6
messages accepted by the host from any inner source address. It is
enough to put suitable addresses where the kernel reads the quoted ones:
octets 20 to 27 of an ICMP message (with an IHL of at least 5 in octet
8), or octets 16 to 47 of an ICMPv6 message. In an Echo Request (ICMP or
ICMPv6) these are payload; the Echo is answered, and the reply can go
into another peer's tunnel. A Router Advertisement can carry them too,
and then installs a default route on an interface that accepts it.
Neighbor Solicitation, Neighbor Advertisement and Redirect have fixed
fields in these octets, which makes them harder to build; they were not
tested.

Use the exception only for error messages: those icmp_is_err() names for
ICMP, and types with the high-order bit clear for ICMPv6 (RFC 4443
section 2.1). Error messages are handled as before, including ICMPv6
error messages of unknown type.

This was confirmed on mainline of 2026-12-24, without kernel
modifications or error injection, with tunnel-mode ESP between network
namespaces: an informational message from outside the inbound policy was
processed. A reproducer exists. With this patch such a message is
dropped (XFRM_POLICY). An echo inside the policy, and Packet Too Big and
Fragmentation Needed from outside it that quote an allowed flow, are
handled as before. The xfrm_state.sh and xfrm_policy.sh selftests pass
before and after (xfrm_state.sh with a wrapper for the test host's old
iproute2).

Fixes: 8b7817f3a959 ("[IPSEC]: Add ICMP host relookup support")
Cc: stable@vger.kernel.org
Signed-off-by: Yizhou Zhao <zhaoyz24@mails.tsinghua.edu.cn>
---
This patch was assisted by Claude Code: Claude Sonnet 5.6.

 net/ipv4/icmp.c | 6 ++++++
 net/ipv6/icmp.c | 6 ++++++
 2 files changed, 12 insertions(+)

diff --git a/net/ipv4/icmp.c b/net/ipv4/icmp.c
index 02cf9d9c11e2..ba795727ccbc 100644
--- a/net/ipv4/icmp.c
+++ b/net/ipv4/icmp.c
@@ -1482,6 +1482,12 @@ int icmp_rcv(struct sk_buff *skb)
 		if (!pskb_may_pull(skb, sizeof(*icmph) + sizeof(struct iphdr)))
 			goto drop;
 
+		/* Only an error message quotes a packet after its header. */
+		if (!icmp_is_err(icmp_hdr(skb)->type)) {
+			reason = SKB_DROP_REASON_XFRM_POLICY;
+			goto drop;
+		}
+
 		nh = skb_network_offset(skb);
 		skb_set_network_header(skb, sizeof(*icmph));
 
diff --git a/net/ipv6/icmp.c b/net/ipv6/icmp.c
index 7bba9d393295..8e8acbb75f5b 100644
--- a/net/ipv6/icmp.c
+++ b/net/ipv6/icmp.c
@@ -1151,6 +1151,12 @@ static int icmpv6_rcv(struct sk_buff *skb)
 		if (!pskb_may_pull(skb, sizeof(*hdr) + sizeof(struct ipv6hdr)))
 			goto drop_no_count;
 
+		/* Only an error message quotes a packet after its header. */
+		if (icmp6_hdr(skb)->icmp6_type & ICMPV6_INFOMSG_MASK) {
+			reason = SKB_DROP_REASON_XFRM_POLICY;
+			goto drop_no_count;
+		}
+
 		nh = skb_network_offset(skb);
 		skb_set_network_header(skb, sizeof(*hdr));
 

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.34.1

