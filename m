Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358637;
	b=p/aQDZyFmOs/ttnkEBBuPdMDCmlX0YiTSFu56qtMJ2Yf76EqNWSUZ++geHQXCg5yT35v
	 Q/Y5VLRcz2HRNHzO5eJQH71phX9eix+TjD6kLLgHuRVnN4nmiuPFWcCWFfeG0K+WVByn6
	 Pspo1doBH+EaH9XbW8P9lY3S031/VEijLxJrDifGND2ob8aGXCd0nM+9NwjqaB429vMzB
	 xEIssy1Ctp2q5DEAt6I8eA9nuf1s+HBa939u5nWBDv77cIMQty9cgo49A7EwL/s7wQZTe
	 Nf120Ny1xgkuw7jRtzIV8xNBDN7pWU4YfUToWR2UUJjF0wV85r0MGZD7Gki8FHllBdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358637;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jkax1O7gbiMBz9neffJkjM/dw5XsaFTgvtmjNsjwFJ0=;
	b=qJ2SlWkydG+4feSOHN+FhlAQ1dqgp9hTLaPC4fRfYoZV6pH5pq+QuNRxYQnCTkth4yBZ
	 0xYji9UvUTDWsqXm87RDML2L7vdz1H95jGCeq+57MqGEUPaIg8IrjObWCH2QFospG9xLP
	 hc92C849mqIpsYUzjWGuWNhfuee/A7LLkNCzbqW5KzP6ND1BE34qEDuTTRG9W2Q+tP1N3
	 QbyosSwTRNnuJ74Tbi77w74weyxxHbXbiq2i0mxVtYhX3+XE1hUxLGtstrJAYtmfNuXcI
	 CtVjzxFtel29I+5VQXn/jhe3ZLeFyIM8ARBN1ddxTPZL/e8HKT66iM8uCY58sda5VSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=exYtci6R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67E87606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=exYtci6R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C17291F01566;
	Tue, 15 Dec 2026 18:17:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797358637;
	bh=jkax1O7gbiMBz9neffJkjM/dw5XsaFTgvtmjNsjwFJ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=exYtci6R2tptpij73cvVP0eI+dmUSS9e+7PMyjL3xQboHiw6T41fVp5eIUIOkF9kq
	 K4RxVyOn0sLSUenBNmMPagJ/u3FM0MrpydArq73pdJqAdDLtU+KS5Fc+5t7S4UQUhT
	 NaSqlBdDWsfTZ1r3AoPRVy0lCz4sZar3ujHTcJZVql8jGxS/9Q7JpmRqpaJAq+WqYH
	 dgAM8hoyvc4E2Hrpiw4U8TpJTqCHXu+Fy7+4pxNmrFrJ7oTjuZHl4kmfxfRRnqyGwZ
	 wL9ojmy92dsMubsBWdP3/d+cnbAvfMltaAH+vaPJ9mJ6wjC0rRpRmhnTYUDlvy0VWA
	 0VoWcvYXfsQDQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Amaan Cheval <amaan.cheval@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] gve: do not verify the XDP configuration on program or pool removal
Date: Tue, 15 Dec 2026 13:17:15 -0500
Message-ID: <20261215181659.1329131-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121539-tutu-showman-4d4e@gregkh>
References: <2026121539-tutu-showman-4d4e@gregkh>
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

From: Amaan Cheval <amaan.cheval@gmail.com>

[ Upstream commit e6df06398b2c6f5ceff6c825bcf3b79794575af7 ]

gve_xdp() runs gve_verify_xdp_configuration() before it looks at the
command, so the check also applies when a program is removed or an
AF_XDP zero-copy pool is disabled. gve has no ndo_change_mtu, so the
MTU can be raised past the XDP limit while a program is attached. From
then on every removal fails with -EOPNOTSUPP.

The core does not expect a removal to fail. With a netlink attach the
program cannot be removed until the MTU is lowered again:

  # ethtool -L eth0 rx 1 tx 1
  # ip link set dev eth0 mtu 1460
  # ip link set dev eth0 xdp obj xdp_pass.o sec xdp
  # ip link set dev eth0 mtu 4000
  # ip link set dev eth0 xdp off
  Error: gve: XDP is not supported for mtu 4000.

With a bpf_link the release path ignores the error. The core warns and
drops its reference while the driver keeps running the program:

  WARNING: net/core/dev.c:10824 at bpf_xdp_link_release+0x194/0x1a0, CPU#0: xdp-hold/1293

After that no program is listed on the device, but the driver still
runs it on received packets and it stays loaded.

Only run the check when a program is installed or a pool is enabled.
Installing at an unsupported MTU is still refused.

Reproduced on gVNIC in GQI-QPL mode (GCE n2-standard-4) on net at
commit ef3e21c61baa ("net/tcp-ao: fix reset key lookup for IPv4
segments on IPv6 listeners") with reproduce.sh at the Link below, on an
unmodified kernel and without error injection; the output above is from
that kernel. The script runs the equivalent of the commands above with
its own XDP program, and the bpf_link case with a small loader. On the
patched kernel both removals succeed, there is no warning, the program
stops processing packets, and a new attach at MTU 4000 is still refused.
gve_xdp() and the check are shared by the two queue formats that support
XDP. On DQO-RDA (c3-standard-4, HW-GRO off, 2K RX buffers) the
unmodified kernel fails in the same way and the patched kernel does not.
Unloading gve there with the program attached at MTU 4000 hits the
WARN_ON() in dev_xdp_uninstall() on the unmodified kernel and gives no
warning on the patched kernel.

drivers/net/queues.py passes on the patched kernel; drivers/net/xdp.py
was not run, it needs a second host.

The AF_XDP pool disable path was tested on a second n2-standard-4 VM
(GQI-QPL, network MTU 3000), because gve only enables a zero-copy
pool when one UMEM frame holds the device's maximum MTU. A zero-copy
socket was bound at MTU 1460 with no program attached, the MTU raised
to 3000 and the socket closed. The unmodified kernel logs:

  Failed to disable zero-copy!
  WARNING: net/xdp/xsk_buff_pool.c:160 at xp_disable_drv_zc+0xa7/0xd0, CPU#3: kworker/3:1/64

After the warning the core frees the pool anyway, while gve still has
it DMA-mapped and, if a program is attached, its queues still point at
it. That last case was found by reading the code and not reproduced.

On the patched kernel the pool is disabled and there is no warning.
The same warning appears at an unchanged MTU when the queue counts are
raised while the pool is bound, which gve allows when no program is
attached; on the patched kernel it does not.

This bug was found and fixed with the help of an AI coding assistant
over an interactive session; it read the driver and the XDP core, and
ran the tests above.

Link: https://github.com/AmaanC/sticky-xdp
Fixes: 75eaae158b1b ("gve: Add XDP DROP and TX support for GQI-QPL format")
Fixes: fd8e40321a12 ("gve: Add AF_XDP zero-copy support for GQI-QPL format")
Cc: stable@vger.kernel.org
Signed-off-by: Amaan Cheval <amaan.cheval@gmail.com>
Link: https://patch.msgid.link/20261204062857.730993-2-amaan.cheval@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
[ sashal: Changed gve_verify_xdp_configuration(dev, xdp->extack) calls to verify_xdp_configuration(dev). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/google/gve/gve_main.c | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/google/gve/gve_main.c b/drivers/net/ethernet/google/gve/gve_main.c
index 97677e1a02ae2..06d138b78dfa2 100644
--- a/drivers/net/ethernet/google/gve/gve_main.c
+++ b/drivers/net/ethernet/google/gve/gve_main.c
@@ -1748,17 +1748,27 @@ static int gve_xdp(struct net_device *dev, struct netdev_bpf *xdp)
 	struct gve_priv *priv = netdev_priv(dev);
 	int err;
 
-	err = verify_xdp_configuration(dev);
-	if (err)
-		return err;
 	switch (xdp->command) {
 	case XDP_SETUP_PROG:
+		/* Removing a program must not depend on the configuration
+		 * still being valid for XDP: the core does not expect an
+		 * uninstall to fail.
+		 */
+		if (xdp->prog) {
+			err = verify_xdp_configuration(dev);
+			if (err)
+				return err;
+		}
 		return gve_set_xdp(priv, xdp->prog, xdp->extack);
 	case XDP_SETUP_XSK_POOL:
-		if (xdp->xsk.pool)
-			return gve_xsk_pool_enable(dev, xdp->xsk.pool, xdp->xsk.queue_id);
-		else
+		if (!xdp->xsk.pool)
 			return gve_xsk_pool_disable(dev, xdp->xsk.queue_id);
+
+		err = verify_xdp_configuration(dev);
+		if (err)
+			return err;
+		return gve_xsk_pool_enable(dev, xdp->xsk.pool,
+					   xdp->xsk.queue_id);
 	default:
 		return -EINVAL;
 	}
-- 
2.53.0

