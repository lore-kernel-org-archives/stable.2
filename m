Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895873;
	b=AqN7uc7JaTlEz2PfPJqF+SpYppADmR2EeQ9inOvTAa9yez0gcDNF4MsGlmC5lQ4Bo5YI
	 oBjkasPaABhHuUWkQ/IWpF9uLsUV/SX8ycvihS6pqk5z56ndAXLqGkZcoa5xnlb1hWyEh
	 vshPHDLlR5mQVrOKEKGLVPc524oijJ4IUCEucTWOR3DCselp0mMSKniJjkwGgWmcApoKH
	 3FMUU5+zO5ZSbIi4fLokw+mGC67YRXXyr2d8DtJi/IG9vMzxbX2difmMkbrbTGjEP7KWQ
	 75zcz8k/vlNQ1laETOG/onhQTDTb/zigVqKzSiDMqO6Szc0VKFSst/etEbx63i8OZzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895873;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hZWqB9fam25VUJE02bN2EQFm4h6hrzAIfA06sS9nasc=;
	b=5WChCtoUOQnSBUYiut3aiknbBNaXlqYp+Rwncj900SwrSoFIsccbp3RigdCMYKK6tWg3
	 ME1IcC1TieCk79wUpLwHgWoNCPct8RzNr7i7OW0HH0LFqFxQp77nNN1oYh8x3ZhIQenBt
	 d7PdrjkkNYKzErXTIlWHYoh0cxXJsNXqTcftFMB8uf7GucrBHhC7hcafNhypV1qf4dCkH
	 c5Hm/hh+BIRLCwHfACv+ZBjRTVtGdrjBxI+/yoq/fTxyQy8mI2H30VNtuT8zhcjajRA/d
	 E9POhqRl6nJ9emDZ/tzSOmMIu4omCpwXRE58RI91MC6RsgFruv5xJukSpaDDIVE+V1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="W/6+lLKb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4409F606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:44:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W/6+lLKb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 556CC1F00A07;
	Thu, 10 Dec 2026 09:44:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796895872;
	bh=hZWqB9fam25VUJE02bN2EQFm4h6hrzAIfA06sS9nasc=;
	h=Subject:To:Cc:From:Date;
	b=W/6+lLKb+RNGMvt3V56Qdp33nhBlvE+79DL/ue75fRY10KfdPkt4TA++uuCP6YdJz
	 CEs0OYbGKQG/eWGqEHg51xYWMSPyETeNV/PO2HiQ9Tdfuu8wIjH7BglrEj062zjGs9
	 y54h6sl2xzzFPXbjAIhsOATqzGoIyxJGlOAFGAoA=
Subject: FAILED: patch "[PATCH] xsk: set network header on skb at generic transmit" failed to apply to 6.18-stable tree
To: kerneljasonxing@gmail.com,jamessawyer@outlook.com,maciej.fijalkowski@intel.com,willemb@google.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 10:44:30 +0100
Message-ID: <2026121030-siesta-vagabond-1491@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x ef7bf0628915c18d9391fb0c1fa78b581ab2c4be
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121030-siesta-vagabond-1491@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From ef7bf0628915c18d9391fb0c1fa78b581ab2c4be Mon Sep 17 00:00:00 2001
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Fri, 20 Nov 2026 15:39:17 +0800
Subject: [PATCH] xsk: set network header on skb at generic transmit

When constructing an skb in the XSK generic transmit path, neither
xsk_build_skb() nor xsk_build_skb_zerocopy() calls
skb_reset_network_header(). After __finalize_skb_around(), the
network_header offset defaults to 0 (pointing to skb->head). The
subsequent skb_reserve(skb, hr) moves skb->data forward by hr bytes,
but leaves network_header still at 0. This makes skb_network_offset()
return a negative value (-hr).

When such an skb reaches a tunnel driver like ipgre_xmit(), the call
chain pskb_inet_may_pull() -> pskb_network_may_pull_reason() computes:

    pskb_may_pull_reason(skb, skb_network_offset(skb) + nhlen)

The negative int from skb_network_offset() is implicitly promoted to
unsigned int, wrapping around to a huge value. This triggers the
DEBUG_NET_WARN_ON_ONCE(len > INT_MAX) in pskb_may_pull_reason().

Call trace from syzkaller:
  ipgre_xmit+0x958/0xcd0 net/ipv4/ip_gre.c:658
  __netdev_start_xmit include/linux/netdevice.h:5400
  netdev_start_xmit include/linux/netdevice.h:5409
  __dev_direct_xmit+0x4b6/0x730 net/core/dev.c:4942
  __xsk_generic_xmit net/xdp/xsk.c:1079
  xsk_generic_xmit+0x277a/0x40a0 net/xdp/xsk.c:1120

Reset the network header so skb_network_offset() is valid (0). For the
non-CHECKSUM_PARTIAL case, unlike AF_PACKET, AF_XDP does not need to
locate the real L2/L3 boundary: an AF_XDP frame is always a complete,
opaque blob from userspace. So resetting the network header is enough
to restore the invariant and avoid the crash.

Note this is not sufficient for CHECKSUM_PARTIAL skbs, where drivers
derive the L2/L3 split from the header offsets for checksum offload;
that will be handled separately after this patch.

Fixes: 3914d88f7608 ("xsk: Respect device's headroom and tailroom on generic xmit path")
Cc: stable@vger.kernel.org
Reported-by: James Sawyer <jamessawyer@outlook.com>
Reported-by: syzbot+f16c1b285c9f63994eec@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=f16c1b285c9f63994eec
Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
Tested-by: James Sawyer <jamessawyer@outlook.com>
Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Link: https://patch.msgid.link/20261120073917.63158-1-kerneljasonxing@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>

diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index ab2e4fa87a4f..18cbd50047d8 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -948,6 +948,8 @@ static int xsk_skb_init_misc(struct sk_buff *skb, struct xdp_sock *xs,
 {
 	int err;
 
+	skb_reset_network_header(skb);
+
 	err = xsk_skb_destructor_set_addr(skb, addr);
 	if (unlikely(err))
 		return err;

