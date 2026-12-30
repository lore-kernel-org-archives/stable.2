Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798642903;
	b=cB8XgJYP349t1+c/s3m7Q55QgoPykU3OTdvZZqAm4swjd1GMIR01I8/ldyKLqi7rOKIq
	 TB/WsxWchKj5FPJs0NstRI/zA6GayT3PpoRL/6wcZDVC1Be5dWFHOGIxBaHduIZDwFWn6
	 1pKrwx9lZ8nbFs2x+q9w/j9ltNBFaRrwgWSNY7yjvFPFIY4DbemqF9PIKTIs5g9tLAzlz
	 HlE1fRhXYZHxEtzbiVUUusT8WVcpBDD2T1tKwm2A2yO5w2p16+xzabwPUN5zlqm4KoWcu
	 OrYnb1hXqk59a0P5/eMljjrUTCpXvgT7+7m71mEGxatIe1gdnWygy1NBl1ETt5uX85Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642903;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+DgkBG7pZliMfcc2fOkW5n1uq3nCeNGj237Q1HsV6+w=;
	b=1TFR4L5BuvJYe3xBhI2PdTEp50Cv1anoR/X9yQ8Eu3nQL1Wf57iYtVuyj5cK0uXjS37o
	 qtR5iU1cb2U9v0hYB7439WGqyngLF39FownxCRBieG7kZt4VQuU9x07CfagxEhp3HDl1R
	 RD2LroTTAc6oWaaK92F8E2XRAx4LtqA60ti3aKypGK63F2UtyU+QfIyt5tICeo9djK0Vq
	 e+mVxlMlfJQ/VAkqneizE10nzgndVBdM9teSR7sryR8Xy8sN+Q7L3iaIIT8CigVkTDW4n
	 01CzTkNUwX9JsHZHBTvhUlzMCKq1eC2pIfKD1aUIoCmgcdjhj5CCCCWFka40FB0TEvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c52bbbNZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F6B1606A688;
	Wed, 30 Dec 2026 15:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c52bbbNZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798642903;
	b=qM6gVTaOoS9PZua0GfwRPzd/pmfHOMkNqZ0FEbU8Hsa+b0ysoW43y7iDpkAa9UCPoeIW
	 IhFjW4JA1Olb8rZ0+A/tVUVvN8qPxXJNoh6y1ivvnZiUb1j6Am9ZJ4LfT92YkWGoVggtb
	 /RdSJwMkjwCkb32opxHkB6iAgTXc//vXhk2q2059YsGtTMRNnk7bNOP1KhxbgbLk/NX6c
	 7VzjiIx0yfTAk4ULe0qSIktzxntBGz55ZoFK2yGoDW/ja6O8R0UhDXTdbJOiNhWs6EtZ7
	 08tlJy+E1lo7ssqT21Ki/2BiagNApxqaG3pV/KOSU0FqpTXn6FUFAIqlHsvnQbctzJw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798642903;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+DgkBG7pZliMfcc2fOkW5n1uq3nCeNGj237Q1HsV6+w=;
	b=Wt6EdaRs7Fvqyt408jhnR+XFQkAUbKyfh3Tus6006p7c6TqrtwQB3a/4I1BjB6HNpRFQ
	 mNOzaV8iUvLBoaERK7SQ5qCpWODaJkfeI8w0/f3lZ+ESz54ibrazOUXpm+yyGie7O2tLJ
	 igG9ArCZo7ytjjUQkoyVi5ltkUE08RD4gk8qaPqsu7flmXlgmRczlI9P873E8bEDDINrE
	 yJJ0ZkdOYovJTDn1Ktcn4oqcgY2EjEGJcpQAn18L4VaY0kENHm8Sr1zmjhJuLR8YgD/qC
	 n8oCfcF9fx11Xjv1igonW0J1dYz+glp/F/5ZUup0GI+LDgbMsOKiqzcO2sMXoML+mfw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A53AA1F000DA;
	Wed, 30 Dec 2026 15:01:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798642903;
	bh=+DgkBG7pZliMfcc2fOkW5n1uq3nCeNGj237Q1HsV6+w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=c52bbbNZiyE/YIre0oA+9/Gh1C44BXpBS0x6U+qpstRv9Xi1ykqVU5oFt4ouXOYT+
	 6Hl6WcKhmIkAvhMrQFkGtdOMQzIdFLUpZSBetEPsnHzKfanaQ02cDqpcnEWO0izb7P
	 MmuyrTbGUAOx8g1ZmJ0OjpNSuwhtBkFey8hR6V8hji+e4WrAfsQvhd+IDqb3MWNdQf
	 4hP7Du3h7NiC2IDnnDucPfIAEErXutxYXx27UPLf6BQpd+k1u2WZaxHZKJtPi0cw0d
	 v0W0oir/0yWINoPRlrU4skEzj+wNErzEQ4czd21Mffsxch02Y6ae2vycZYsXAWg+HI
	 YaSv+4dIIfqtg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3004558B92;
	Wed, 30 Dec 2026 15:01:42 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Wed, 30 Dec 2026 15:01:38 +0000
Subject: [PATCH net 1/2] net/sched: em_meta: do not read the VLAN tag from
 the network header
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
Message-Id: <20261230-tc-vlan-ingress-v1-1-80bb9c34e2b4@jamessawyer.co.uk>
References: <20261230-tc-vlan-ingress-v1-0-80bb9c34e2b4@jamessawyer.co.uk>
In-Reply-To: <20261230-tc-vlan-ingress-v1-0-80bb9c34e2b4@jamessawyer.co.uk>
To: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, 
 Stephen Hemminger <stephen@networkplumber.org>, netdev@vger.kernel.org, 
 stable@vger.kernel.org, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798642901; l=3209;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=2LAkk+XVUhTV4oXYefU67DCSL8CTFOwYnkH9LSDWbxs=;
 b=I7IGBVjG/TumDUhwdRTb5CQeZLAL9jWd6pF/gTqTMa+TNkzCWlUM9pWMdaLccBNAtSdAl8bth
 6aqW1bBue7DCScnI0kNFAfwuUHDv9H0bfG5b80AtYXwK5HNYFmBAtUI
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

If a packet has no hardware accelerated VLAN tag, meta(vlan) calls
__vlan_get_tag(). That helper is for the transmit path: it reads
skb->data as a VLAN Ethernet header. On ingress, and on egress of a
device without an Ethernet header, skb->data is the network header.
Address bytes of an untagged packet can then be used as the VLAN tag, and
the packet matches a filter for a VLAN that it does not belong to.
Filters with 'protocol 802.1Q' are not affected, because they do not see
untagged packets.

The helper also does not check the length, so it can read past the end of
a short frame.

Add tcf_vlan_get_tag(). It uses the accelerated tag if there is one.
Otherwise it requires a VLAN skb->protocol, as the flow dissector does,
and reads the tag at the MAC header with a length check.

A frame with a VLAN header in the payload but another skb->protocol no
longer matches. Only a packet socket that sets the wrong protocol should
produce that.

Tested on net/main with veth, tun and a routed sender.
Untagged packets and frames shorter than 18 bytes no longer match, and
frames with a real tag still match, on ingress and egress.
A reproducer is available to maintainers on request.

The bug was found, and the fix and this text were written, with AI
assistance (Claude).

Fixes: 3113e88c3cb3 ("[PKT_SCHED]: vlan tag match")
Cc: stable@vger.kernel.org

Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
 include/net/pkt_cls.h | 24 ++++++++++++++++++++++++
 net/sched/em_meta.c   |  6 ++----
 2 files changed, 26 insertions(+), 4 deletions(-)

diff --git a/include/net/pkt_cls.h b/include/net/pkt_cls.h
index 68ea87271c4c..a4abdd115c9d 100644
--- a/include/net/pkt_cls.h
+++ b/include/net/pkt_cls.h
@@ -2,6 +2,7 @@
 #ifndef __NET_PKT_CLS_H
 #define __NET_PKT_CLS_H
 
+#include <linux/if_vlan.h>
 #include <linux/pkt_cls.h>
 #include <linux/workqueue.h>
 #include <net/sch_generic.h>
@@ -13,6 +14,29 @@
 
 /* Basic packet classifier frontend definitions. */
 
+/* skb->data is the network header on ingress and on devices without an
+ * Ethernet header, so __vlan_get_tag() must not be used by classifiers.
+ */
+static inline int tcf_vlan_get_tag(const struct sk_buff *skb, u16 *vlan_tci)
+{
+	const struct vlan_ethhdr *veth;
+	struct vlan_ethhdr _veth;
+
+	if (!__vlan_hwaccel_get_tag(skb, vlan_tci))
+		return 0;
+
+	if (!eth_type_vlan(skb->protocol))
+		return -ENODATA;
+
+	veth = skb_header_pointer(skb, skb_mac_offset(skb), sizeof(_veth),
+				  &_veth);
+	if (!veth || !eth_type_vlan(veth->h_vlan_proto))
+		return -ENODATA;
+
+	*vlan_tci = ntohs(veth->h_vlan_TCI);
+	return 0;
+}
+
 struct tcf_walker {
 	int	stop;
 	int	skip;
diff --git a/net/sched/em_meta.c b/net/sched/em_meta.c
index 48bdd77df0a3..89236c56567f 100644
--- a/net/sched/em_meta.c
+++ b/net/sched/em_meta.c
@@ -171,11 +171,9 @@ META_COLLECTOR(var_dev)
 
 META_COLLECTOR(int_vlan_tag)
 {
-	unsigned short tag;
+	u16 tag;
 
-	if (skb_vlan_tag_present(skb))
-		dst->value = skb_vlan_tag_get(skb);
-	else if (!__vlan_get_tag(skb, &tag))
+	if (!tcf_vlan_get_tag(skb, &tag))
 		dst->value = tag;
 	else
 		*err = -1;

-- 
2.98.0


