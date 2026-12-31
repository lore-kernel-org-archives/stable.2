Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798723898;
	b=mjwdhTDtv7onRHRQz6eJ7kh/bHLnyENpkWMcHp0qloWWQM1DmzmbZgkZZTzDCuPf2ZG3
	 +k6Bk/T2f1wFI4U/3iVoVJxZR9aYJ8/13xVKFS7vZkGyauDWPozq5czXJpavEiLkHNqIK
	 zw4tH2YxjW//i6p2P1ZcQBBj0TU1LNcFncM/y/PSth1aORAvrRPMKI1MmxNp/sNh0MZS9
	 H+hz5RLpTl4gwUmYr2nBJRU34layWn5M28TSeFoWgxk4SJe2a5DLyI9KR0erlugthLfk4
	 JnVN/5oN6OKcgDD12DPMMZ/OKFWzPwH//ZNsZVC/pjDmJriNV0R3y9pf36k1obqZm8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798723898;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=GpEP62vQrvBNPELwRz7N2CPHHlZe9lvVtFbuZd1PaYQ=;
	b=YNoTc/87TzL1RcRKlo23/OdGFOPh38Zt+a5A2cFsO77VEi5xO4smxIbUD9UHOFu0Nwak
	 pjV6d988NcT16u0t88SfNzwefYrDRqQNjRb19qnk/eN9VoNXudBBMUtQFTcPjNhKvEuwI
	 KuFzsnlBG66YYaTM9ljfi1v5aBm6bKSVPHqEOZDBTj5fJQslAXxafjyl2/PRMlq/xb9MD
	 S8vfN+suaj8UdSwQDRKGjTv2wTqffz3I6uz4PE/FNxpAI3TA1UyfrpYPu9pz+yirarKa2
	 Llo8nROMhhnctvhTxYQnWbdeKP6/SfYQnDz0kSrjtuapSz2RPq1V5IsfHg33cXrfUHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IoDJfJJX;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8647606A31F;
	Thu, 31 Dec 2026 13:31:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8647606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IoDJfJJX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Gp
	EP62vQrvBNPELwRz7N2CPHHlZe9lvVtFbuZd1PaYQ=; b=IoDJfJJXOk2OTCNrjX
	6mcvtakaLB+m31pdvXg1V+1QOnW9s5tSkgyhTPbGlGIyNhsOMCc9nnsRhPUOolyP
	G2Iq7fGdHYoixmJ4jeVvMpdr8Fvp1VVMRpdEOTaBJTbXDvEWnu22Q1DdFlodq1T+
	DezL8d9BWWbn6d49LYBnFQKec=
Received: from colol4bi5.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wDXH7_yWDZrxbUkTw--.23200S2;
	Thu, 31 Dec 2026 21:30:27 +0800 (CST)
From: Binbin Deng <18983559317@163.com>
To: osmocom-net-gprs@lists.osmocom.org,
	netdev@vger.kernel.org
Cc: pablo@netfilter.org,
	laforge@gnumonks.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	Binbin Deng <18983559317@163.com>,
	stable@vger.kernel.org
Subject: [PATCH net v1] gtp: Take RCU read lock in gtp_genl_send_echo_req()
Date: Thu, 31 Dec 2026 21:30:24 +0800
Message-ID: <20261231133024.745436-1-18983559317@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wDXH7_yWDZrxbUkTw--.23200S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZr43GFWkZFWkGFyxAryfXrb_yoW5Cry7pF
	Z0kFsYkrWDJryfuw18Za18uw1j9w1kXFyUGFWvk345uws0vF1v9FW09FyYqr15ArZ3u3WU
	ZFWFqws3C3s8ZrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piPCztUUUUU=
X-CM-SenderInfo: jprymmytvvmjmrxbiqqrwthudrp/xtbC3xS7n2s2WPRTCAAA3F

gtp_genl_send_echo_req() resolves GTPA_LINK through gtp_find_dev(), which
calls dev_get_by_index_rcu() and returns the struct gtp_dev embedded in
the matching net_device without taking a reference.  dev_get_by_index_rcu()
requires the caller to hold the RCU read lock (see its comment in
net/core/dev.c).  The other users of gtp_find_dev() comply:
gtp_genl_new_pdp() calls it under rtnl_lock(), and the del/get paths call
it inside the rcu_read_lock() section they already hold for
gtp_find_pdp().  gtp_genl_send_echo_req() calls it with neither, and then
keeps using gtp->sk_created, gtp->dev->flags, gtp->sk0/gtp->sk1u and
dev_net(gtp->dev), allocates an skb on gtp->dev with
netdev_alloc_skb_ip_align() and transmits it on gtp->sk0/gtp->sk1u.

If the device is deleted concurrently (RTM_DELLINK for the gtp interface,
or the exit of the network namespace), rollback_registered_many() unlists
the net_device and calls synchronize_net(), then runs ndo_uninit()
(gtp_dev_uninit(), which releases gtp->sk0/gtp->sk1u through
gtp_encap_disable()); netdev_run_todo() later runs priv_destructor()
(gtp_destructor(), which frees the two pdp hash tables) and free_netdev().
The synchronize_net() calls only wait for readers that are inside an RCU
read-side critical section, so the echo request path can read gtp->dev
or use a socket after it has been released, or hand
netdev_alloc_skb_ip_align() a device whose private data is about to be
freed.

Fix by entering an RCU read-side critical section before the lookup and
holding it until the skb has been transmitted.  Nothing in that section
sleeps: netdev_alloc_skb_ip_align() uses GFP_ATOMIC, and the same
ip4_route_output_gtp() followed by udp_tunnel_xmit_skb() sequence is
already run under rcu_read_lock_bh() by gtp_xmit_ipv4()/gtp_xmit_ipv6(),
so the xmit path has always been an RCU reader; this change puts the
echo request path on the same footing.

Requires CAP_NET_ADMIN in the user namespace that owns the network
namespace (GTP_CMD_ECHOREQ is GENL_ADMIN_PERM): GTP_CMD_ECHOREQ racing
with the deletion of the GTP device.

Fixes: d33bd757d362 ("gtp: Implement GTP echo request")
Cc: stable@vger.kernel.org
Signed-off-by: Binbin Deng <18983559317@163.com>
---
 drivers/net/gtp.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/gtp.c b/drivers/net/gtp.c
index 69fe571..373ba2d 100644
--- a/drivers/net/gtp.c
+++ b/drivers/net/gtp.c
@@ -13,6 +13,7 @@
 
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/cleanup.h>
 #include <linux/skbuff.h>
 #include <linux/udp.h>
 #include <linux/rculist.h>
@@ -2366,6 +2367,8 @@ static int gtp_genl_send_echo_req(struct sk_buff *skb, struct genl_info *info)
 	dst_ip = nla_get_be32(info->attrs[GTPA_PEER_ADDRESS]);
 	src_ip = nla_get_be32(info->attrs[GTPA_MS_ADDRESS]);
 
+	guard(rcu)();
+
 	gtp = gtp_find_dev(sock_net(skb->sk), info->attrs);
 	if (!gtp)
 		return -ENODEV;

