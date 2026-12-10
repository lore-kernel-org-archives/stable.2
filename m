Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895887;
	b=OC5zw9V0HwTUu5C3fvg8GuXeNZWjTObPaFQK1gvQ4pRZO30zSil0QT9PswNGX4voSB+R
	 gAR5NZ22Oi1hjeQRgeiTu3mqTljB4mls4fpTHdJtroH+b7maIFash4rWEfiqXOLk0svMF
	 u+Eb2EB5MAKz179H/gsSBooQTudQbZY+qZkZW0VukyBZX49ArdaqsiryOaLOoBmyDEmk4
	 DmUXPPCO6PJSx1FJ9IlAlUMDmsuMSKQhy+vcVxZhI5jsaap4lZc6VeyzA+h5e9v6xPHDI
	 Mz0HHGfY6JW0GvNgDMnhlEN4G75UNmUbgx4CvAYg5zxPZNwF+xQWTPJ4MWBLBl5PKxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895887;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/tjrYFXGUugnMpuHI+Op7HnNdKjviXk0lBi9U6GrMLI=;
	b=tZC8anCbBJyHYM3qXa9gdtFoxgC6z+OW+YEOtPXP1XrWSj3nS6J+578HcMs6pGX0Zcdo
	 ThKIkVJ7/S7/BZyt6BgHNdFA1E5Ic/ST/VwVMgsh/ID/sUBpvJwMtujbP754RwTim4TmV
	 KyJeYTaZDLtj3U2DrLYjsrLmOQNp9vo71NmZM7zmh7fbzpE9qr/2tw2VFxKyc1Ko+eM/q
	 DcSePHbLw/jkKb58rnhKlJSkWVOSqJPLSWliwy1O/9atIClWrmPewBOL7oAVRCxIMEd2j
	 kPxyBxyxiWD6gn8hFftkRakZ29quB3909AzmBDuPK7LOyTDYT1DVl7O5vU3C+0XlfXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RKHarmDR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60E13606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RKHarmDR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF89B1F0092B;
	Thu, 10 Dec 2026 09:44:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796895887;
	bh=/tjrYFXGUugnMpuHI+Op7HnNdKjviXk0lBi9U6GrMLI=;
	h=Subject:To:Cc:From:Date;
	b=RKHarmDRfu2Vx44alBEt8XyqlCsmMfS416hwmjJW94B2aVldmBMBsmN7OAeFRojHz
	 erlz/6ntr4ntfjAh2uPEYklpjIBonElu4sxCdQEEiDMH8feApDAF5IV8nkyWeqNcZo
	 ofpda809+ij3NEHorbYKPQNyNQlghi3KZ7jKkKqs=
Subject: FAILED: patch "[PATCH] xsk: set network header on skb at generic transmit" failed to apply to 6.6-stable tree
To: kerneljasonxing@gmail.com,jamessawyer@outlook.com,maciej.fijalkowski@intel.com,willemb@google.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 10:44:31 +0100
Message-ID: <2026121031-molecular-finishing-fa2a@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x ef7bf0628915c18d9391fb0c1fa78b581ab2c4be
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121031-molecular-finishing-fa2a@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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

