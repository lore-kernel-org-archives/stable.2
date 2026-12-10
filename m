Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896525;
	b=OwEP6viWpSuv5ZckJmzjsztAIUIXNo3MdTK745gJ0tn2GYgnUHHJyUVnB4PVcM8Xw1WT
	 vWm6xWxTidSHjmWxDrAaKfLGWuPWrodRxQmHvmGWkjiX7ztkuO+0rqhYNlEDg8Z+21tNB
	 TtLU7DVa7EiSeyBtgahAXjxsr6frGeiL2oDxv+852Lp02Zb9Me+rCXn0zs7Kps1ilz9+r
	 NfKKp+P+o7YOksQAswsrt7oYSDvr2tcCsHFswZmCWd0f6PGMKwiJB8T6Wu9STWaJ10AT7
	 evUEr8KizmNm1U0FIBcIjHKhKU/oElEFe6Nyr3Xka2Zx1CssgnLuIkYbnI5HU5eJSfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896525;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=O4sFgEsNuFKACItIr7/v+bIVefKzudwCNEiMLgi8sGU=;
	b=lH6M3Cknzkx2nJxj5nDiwsz5OHXng5vmjy/XP3OkfMuIfyw5qdfY4s/vmwL3IQFeOIxq
	 jlzCOFe+aubS7AQwUjtPurY2jaAeGcNcZCRiQfaOP3rVRvAhPiTxiQ64JUEMWhih5rB1n
	 V9K9Zedanpj9R6M/udWv2+2t11UAstClC7NuGrw5MdM6pOHBrgYS5uNwVrWieBDI8Vn7g
	 2Vg4p49OaRTs4lEG+Vi5fQqE/RC9KI2TiuZAesFJHnAxDA1ecfir4xK+befKJ0VCPzfeH
	 KgzjiYXlXqplhfStzmbrmxP5Lo9XfjWtvnwOecDFooX6hqN4ivbyxLTImuDpN014cSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RCrRufXk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 811EA606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:55:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RCrRufXk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6ECA1F0092B;
	Thu, 10 Dec 2026 09:55:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796896525;
	bh=O4sFgEsNuFKACItIr7/v+bIVefKzudwCNEiMLgi8sGU=;
	h=Subject:To:Cc:From:Date;
	b=RCrRufXkS38k4I+oOuCzMcNDwfiYZZLt/8QJD/q00o6wz3aPF6yYECl7eqybEAL1I
	 EGuyFnIdHUycODniPc3lJ4B6CXcwS+UYHa1b/BAACCsRF0xb4xwYWySX9laORLsWSz
	 UyoGjidL8Zw0ZNCohG1wHdqGQ2xybwk29LV4/Ycc=
Subject: FAILED: patch "[PATCH] xfrm: check inner family via skb_dst for small_ipv6 DF" failed to apply to 6.1-stable tree
To: sewookseo@google.com,lorenzo@google.com,maze@google.com,steffen.klassert@secunet.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 10:55:16 +0100
Message-ID: <2026121016-wafer-halved-b965@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x fdec80191ba24cfa4f6f374156efa2dab3828bc1
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121016-wafer-halved-b965@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From fdec80191ba24cfa4f6f374156efa2dab3828bc1 Mon Sep 17 00:00:00 2001
From: Sewook Seo <sewookseo@google.com>
Date: Tue, 10 Nov 2026 09:25:12 +0000
Subject: [PATCH] xfrm: check inner family via skb_dst for small_ipv6 DF
 clearing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 6821ad877034 ("xfrm: do not set IPv4 DF flag when encapsulating
IPv6 frames <= 1280 bytes.") intended to clear the outer IPv4 DF bit in
xfrm4_tunnel_encap_add() when encapsulating inner IPv6 frames of at most
IPV6_MIN_MTU (1280) bytes, by checking skb->protocol == htons(ETH_P_IPV6).

However, its caller xfrm4_prepare_output() overwrites skb->protocol with
htons(ETH_P_IP) before invoking xfrm4_tunnel_encap_add(), since
commit 0c620e97b349 ("xfrm: remove output indirection from xfrm_mode").
As a result, small_ipv6 always evaluates to false, leaving IP_DF set on
outer IPv4 tunnel packets even when encapsulating <= 1280-byte IPv6
frames.

This issue was observed on devices in production use over IPv6-in-IPv4
ESP-in-UDP tunnels where an intermediate IPv4 link has an MTU smaller
than the encapsulated packet size (e.g. < 1362 bytes) and ICMPv4
Fragmentation Needed errors are either filtered or not actionable below
IPV6_MIN_MTU, causing encapsulated <= 1280-byte IPv6 packets to be
dropped instead of fragmented by the outer IPv4 router.

At the time xfrm4_tunnel_encap_add() runs, skb_dst(skb) has not been
popped yet and still represents the inner packet destination entry, as
already used a few lines below to set top_iph->protocol via
xfrm_af2proto(skb_dst(skb)->ops->family), while skb->len still holds the
unencapsulated inner packet length. Check dst->ops->family == AF_INET6
instead of skb->protocol so small_ipv6 works as intended.

Tested on User-Mode Linux (ARCH=um) with a four-namespace IPv6-over-IPv4
XFRM ESP tunnel reproducer across a 1300-byte MTU router link with ICMPv4
Fragmentation Needed filtered (verifying 1280-byte inner IPv6 frames fail
before the fix and pass via outer IPv4 fragmentation with the fix, while
larger frames still preserve outer IP_DF), and verified all tests pass in
tools/testing/selftests/net/xfrm_state.sh.

Fixes: 6821ad877034 ("xfrm: do not set IPv4 DF flag when encapsulating IPv6 frames <= 1280 bytes.")
Cc: stable@vger.kernel.org
Cc: Maciej Żenczykowski <maze@google.com>
Cc: Lorenzo Colitti <lorenzo@google.com>
Assisted-by: LLM
Signed-off-by: Sewook Seo <sewookseo@google.com>
Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index f1f612cd7b43..60ffe9549c09 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -275,11 +275,14 @@ static int xfrm4_beet_encap_add(struct xfrm_state *x, struct sk_buff *skb)
  */
 static int xfrm4_tunnel_encap_add(struct xfrm_state *x, struct sk_buff *skb)
 {
-	bool small_ipv6 = (skb->protocol == htons(ETH_P_IPV6)) && (skb->len <= IPV6_MIN_MTU);
 	struct dst_entry *dst = skb_dst(skb);
 	struct iphdr *top_iph;
+	bool small_ipv6;
 	int flags;
 
+	small_ipv6 = (dst->ops->family == AF_INET6) &&
+		     (skb->len <= IPV6_MIN_MTU);
+
 	if (!skb->inner_protocol) {
 		skb_set_inner_network_header(skb, skb_network_offset(skb));
 		skb_set_inner_transport_header(skb, skb_transport_offset(skb));

