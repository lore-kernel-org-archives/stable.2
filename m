Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798383507;
	b=s8k4w6cjWN1y2bx8GdhmrN1AhDGEcMf2FEN0oW18rEkECqDqaJ2hICCSzK2LtQkSeblP
	 pvRga//+7v8QgfDwOZvmMgAN3exjw0zdKbMz6YZL7dtKij0US2hn5T+T95ZJLmUkPO61J
	 gCPIEG2M2CQLBruzkFM/MLW6UoGBvFDr2/8kuDnSAl5OlEtq4FdoiNEsxf4/0RcqwFsTr
	 yzSA9Lj6An2cuFfvZuBGzVfrLLbvzmQEJpwYl93GkFMyEEFFrR6BgTt2tAYKAyDK/NBSs
	 Ja3xsYPV498AYAavDl+d7Dd1Vc65PXz+5/Jb0TQXTxAOQILx1swfCnJ2ny8BuMNcAWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383507;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Vc6raiiKn5Z+3O4oUkVFqp7uCUk9oRF7640Ig62H/js=;
	b=D1Q5ZfP++XqWnQ25js5W9qQS5XNsPSQaGbOY4sDU+L8beBF1R3zvmOKncJtOJDzsTqT+
	 MdLV2JjsXNJDj/8VkMKbBdUwMKR1DpTSW155i2eU4l/TTjKzs9oCXQbhlppDD2agbuKMW
	 SiIv1Hv66P0TSwvyA/N5ZBWRJ/blmeip3ISMLEJ41j2DcHzacvM0ZyLFtVKrnY7TfIQBI
	 7FRhpcKUT/18IO8g+UoyS/r91kEWlb9onXxSPUpzdJPDMdlmvXGyAqLGPquRuGYELQDZU
	 QhxZ/7OlWUbLHoj7+dZysDO7Zrc0tQRYaqBW857mVawiWsIaMrlwnAyT7dSy+1Ao6hQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i87Ppyzr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3885C606A31A;
	Sun, 27 Dec 2026 14:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i87Ppyzr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798383507;
	b=G2l7Bi3NiBRRjWzoTSZQmqE5pNZQxzm3DIvGlb9HT75zLTcYUuisPXvCgOxFtec+CV2o
	 J5FYfedo8gYNGRFWkGK20oOR800yFS03IghSIWAoDuTmTdSVx/jwKgH/spzQsG8f6pYL+
	 Ny4VVuhahiH9vAnN7GeMvchdec0loFUtGZ9UM2r7oNG0IUFh/nMWwTa6bRH+Ymea8165M
	 uj1z/r2LfCLC9PJrBIWc2+AFNVZojq7SH5Qptmk3a/kFsP70RKRv+l2Iawttbum9yvqs6
	 VvAKp83jIyTuijBStJZpGwpD5OzJigpsGNEPVXekVpIlwkSmWJFSnlOEll10rB6gevg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798383507;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Vc6raiiKn5Z+3O4oUkVFqp7uCUk9oRF7640Ig62H/js=;
	b=EX7RyPwW2hfL4tuSgKRledpbkjvLkWaDxnmLaatkZe1TlrB/hd5w8EPurgy/E0MV9kT4
	 74/gIofbvteflei0+MJxdwE0NXpzl06d4Gg853jLPY+PYLWTiDt6BnT4PAGrYzwQ8JjOX
	 E7tzTurDUaJ4ICd5gBzEpT13aGrpGyJhL11CRpoRqiWzSbe9ZItXH+R/R2JkZEvDvRljI
	 uYaUhKgOHLpj9X+HaxLOL34p8ODjwROp8sM4ChoGzrbPGv3zIyx9Jz7fdLHBPKNX8v8//
	 GSlb8j5GvtBgCDRWKtoCt6RaAaej3MULHgT6sg9tozJfYbwSt6AmwKRKzcerAwMJwyA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7177C1F000D9;
	Sun, 27 Dec 2026 14:58:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798383507;
	bh=Vc6raiiKn5Z+3O4oUkVFqp7uCUk9oRF7640Ig62H/js=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=i87PpyzrqciZmnp7wChDjtr+Lhcw1NGV7pvr72m6MR5WTesVMTXcbC4flF5lcMn+y
	 Duw+FiWKti8rnMPauFduCMRlq5IpzKMX1JaXl3taDbIGRWvyqnWLiQ1FWjtvekYGIx
	 iNj9kaGnQfJ5+3C2ItUCwWNjr4pkK/xgrIACjtfz588TPPMNCTMohfpUaxVY2shap8
	 WhR0T9b4+LO5HTeRUC5CWRoGjzN2W5nTNCLRWuzIC9IwLE9YKKIGRem1aOKxNU9u/y
	 uYb+youg80jxMdUK129b8KE9FVbS2MRUh8eHuBNMURW6jqW9XMwZmm0o2GJ7W6W2BL
	 pcRSPI25KxPLg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E466A580DD;
	Sun, 27 Dec 2026 14:58:25 +0000 (UTC)
From: SefFox via B4 Relay <devnull+seffox.proton.me@kernel.org>
Date: Sun, 27 Dec 2026 14:58:25 +0000
Subject: [PATCH net] net: openvswitch: keep room for the packet when an
 upcall dumps actions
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
Message-Id: <20261227-ovs-upcall-room-v1-1-3e57c2fa7125@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQrCMBAFf6W8swtmkRb8FfGQxk1dqUnJtkUo/
 XdTPc7AzAaTomK4NhuKrGqaUwV3ahCePg1C+qgMPnPrmDvKq9EyBT+OVHJ+U+9i60PnWOIFtZq
 KRP38jjckmXH/S1v6l4T5eGHfv4qEq/h4AAAA
X-Change-ID: 20261227-ovs-upcall-room-b1f6ac712ef4
To: Aaron Conole <aconole@ovn.org>, Eelco Chaudron <echaudron@ovn.org>, 
 Ilya Maximets <i.maximets@ovn.org>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org, dev@openvswitch.org, stable@vger.kernel.org, 
 SefFox <seffox@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798383505; l=5972;
 i=seffox@proton.me; s=default; h=from:subject:message-id;
 bh=XZ3alvg6B842ZjgeP26XpSdcXk6ZRrJdVw/HwrPfAbI=;
 b=HWom6nz9wpi4kj0VAgFC/wMFktVbzPzAE+FvWBwkDYjIuNaC0xzk1hiHJ5we0NsXOxH3PqdW9
 +/O779EIrffBGeHWJOMnTEXLq6fIiG69JASkfCnR2lXUjXeySFt9+nN
X-Developer-Key: i=seffox@proton.me; a=ed25519;
 pk=UgrPrsQGu+/rBqLSwu1sgae0F51f2LCJdUg8i+bqCP4=
X-Endpoint-Received: by B4 Relay for seffox@proton.me/default with
 auth_id=2010
X-Original-From: SefFox <seffox@proton.me>
Reply-To: seffox@proton.me
Content-Transfer-Encoding: 7bit

From: SefFox <seffox@proton.me>

queue_userspace_packet() reserves room for OVS_PACKET_ATTR_ACTIONS based
on acts_origlen, the length of the actions as userspace sent them. The
kernel writes them back from its own parsed form, which can be longer.

nla_put() only checks the total tailroom, so the extra bytes are taken
from the room of the attributes that follow. The packet is the last of
them, and skb_zerocopy() then runs into skb_over_panic(). Configuring a
datapath takes CAP_NET_ADMIN in the user namespace that owns the network
namespace.

Trimmed, from a 7.3.9 distro kernel:

 skbuff: skb_over_panic: len:4708 put:1500 tail:0x1264 end:0xec0 dev:<NULL>
 kernel BUG at net/core/skbuff.c:214!
 Call Trace:
  skb_zerocopy+0x642/0x690
  queue_userspace_packet+0x5e7/0x6a0 [openvswitch]
  ovs_dp_upcall+0xa2/0x280 [openvswitch]
  do_execute_actions+0x915/0x1ce0 [openvswitch]
  ovs_execute_actions+0x56/0x130 [openvswitch]
  ovs_packet_cmd_execute+0x2f3/0x330 [openvswitch]
 Kernel panic - not syncing: Fatal exception in interrupt

Leave the actions out when the rest of the message would no longer fit,
so that userspace still gets the upcall with the complete packet. The
kernel already omits them when writing them fails. ovs-vswitchd treats
the attribute as optional and falls back to its own copy of the actions.

The bug was found by reviewing the code with an AI assistant, which also
wrote the fix and this changelog. Tested in a VM with KASAN, including
the openvswitch selftests.

Fixes: 494bea39f320 ("openvswitch: fix skb_panic due to the incorrect actions attrlen")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: SefFox <seffox@proton.me>
---
Hi,

Claude (an AI) found this bug and wrote the patch. I'd sent it hunting
through network code that doesn't get read much.

What goes wrong, as I understand it from reading the reproducer and
Claude's report: when openvswitch passes a packet up to userspace, it
sizes the message from the action list you sent it. But the kernel
writes that list back out itself, and it can come out longer. Then
there's no room left for the packet, skb_put() hits a BUG() and the
whole machine goes down. A normal user can do it if they're allowed to
make user namespaces.

What the patch does, in my own words: it checks there's still room for
the packet. If there isn't, it throws away the action list but not the
packet, because if we threw away the packet we'd lose data. So it can't
crash the kernel any more.

What I did myself: I read the patch line by line. I asked if you could
do this from inside a container (some of them, yes). And I ran it on my
own PC (7.3.9, a distro kernel) and it died, twice. The testing on
mainline (902b6b938e50), in a VM with and without the patch, was
Claude's, and the patch fixes it there.

I'm not a kernel developer. If you ask me something I don't know I'll
ask Claude, and I'll say so.

A reproducer exists. I'm sending it to the openvswitch maintainers in a
separate private mail.

Seth (SefFox) and Cloudy (the Claude)

P.S. I was playing Minecraft while it found this.
---
 net/openvswitch/datapath.c | 34 +++++++++++++++++++++++++++-------
 1 file changed, 27 insertions(+), 7 deletions(-)

diff --git a/net/openvswitch/datapath.c b/net/openvswitch/datapath.c
index b2a0b09fd..931760878 100644
--- a/net/openvswitch/datapath.c
+++ b/net/openvswitch/datapath.c
@@ -411,14 +411,30 @@ static int queue_gso_packets(struct datapath *dp, struct sk_buff *skb,
 	return err;
 }
 
+/* Size of the attributes that are added after OVS_PACKET_ATTR_ACTIONS. */
+static size_t upcall_tail_size(const struct dp_upcall_info *upcall_info,
+			       unsigned int hdrlen, bool truncated)
+{
+	size_t size = nla_total_size(hdrlen) /* OVS_PACKET_ATTR_PACKET */
+		+ nla_total_size(sizeof(u64)); /* OVS_PACKET_ATTR_HASH */
+
+	/* OVS_PACKET_ATTR_LEN */
+	if (truncated)
+		size += nla_total_size(sizeof(unsigned int));
+
+	/* OVS_PACKET_ATTR_MRU */
+	if (upcall_info->mru)
+		size += nla_total_size(sizeof(upcall_info->mru));
+
+	return size;
+}
+
 static size_t upcall_msg_size(const struct dp_upcall_info *upcall_info,
 			      unsigned int hdrlen, int actions_attrlen)
 {
 	size_t size = NLMSG_ALIGN(sizeof(struct ovs_header))
-		+ nla_total_size(hdrlen) /* OVS_PACKET_ATTR_PACKET */
 		+ nla_total_size(ovs_key_attr_size()) /* OVS_PACKET_ATTR_KEY */
-		+ nla_total_size(sizeof(unsigned int)) /* OVS_PACKET_ATTR_LEN */
-		+ nla_total_size(sizeof(u64)); /* OVS_PACKET_ATTR_HASH */
+		+ upcall_tail_size(upcall_info, hdrlen, true);
 
 	/* OVS_PACKET_ATTR_USERDATA */
 	if (upcall_info->userdata)
@@ -432,10 +448,6 @@ static size_t upcall_msg_size(const struct dp_upcall_info *upcall_info,
 	if (upcall_info->actions_len)
 		size += nla_total_size(actions_attrlen);
 
-	/* OVS_PACKET_ATTR_MRU */
-	if (upcall_info->mru)
-		size += nla_total_size(sizeof(upcall_info->mru));
-
 	return size;
 }
 
@@ -544,6 +556,9 @@ static int queue_userspace_packet(struct datapath *dp, struct sk_buff *skb,
 	}
 
 	if (upcall_info->actions_len) {
+		size_t tail_size = upcall_tail_size(upcall_info, hlen,
+						    skb_len < skb->len);
+
 		nla = nla_nest_start_noflag(user_skb, OVS_PACKET_ATTR_ACTIONS);
 		if (!nla) {
 			err = -EMSGSIZE;
@@ -552,6 +567,11 @@ static int queue_userspace_packet(struct datapath *dp, struct sk_buff *skb,
 		err = ovs_nla_put_actions(upcall_info->actions,
 					  upcall_info->actions_len,
 					  user_skb);
+		/* The dumped actions can be longer than acts_origlen.  Leave
+		 * them out if they take the room of the remaining attributes.
+		 */
+		if (!err && skb_tailroom(user_skb) < tail_size)
+			err = -EMSGSIZE;
 		if (!err)
 			nla_nest_end(user_skb, nla);
 		else

---
base-commit: 38541e1876059ae879107224d2e9e86d11bb7504
change-id: 20261227-ovs-upcall-room-b1f6ac712ef4

Best regards,
--  
SefFox <seffox@proton.me>


