Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358479;
	b=F0wAqKfpuLq1Z4Wb0Ky686sy0WidDVHCOOYF79t6pziKoBWWOePD6rT1HTTpCe8RfGG7
	 See26C7mKorN96WTODtoPKBivvKzfYhDWfXTfQqFM8/DJbX9ZE4vR2taesvwvw/YxeP/7
	 WiuCubY3izjMQJI7MU1fJWUJM6ABzp+JTEi7vhjmm/oItQg87lKnuCxWhDcX7W7oiZP4y
	 2l69AxVgrE0d8VfdKE1Y+8B+BA0hDwUPYNNJuLJBThgvb5vvM/dCfsEdh89TVFzaMV8j7
	 kWgNvWo+ELLmYRXDkjrjlpoQxfUoENS3E9MoapSTxpUARM0bDbBkpeWz7GtBzDpOG0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358479;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WjlZyn/0COJQaUPpNGKvnAOTU399lisxSDMCeV0lOSs=;
	b=fnogX29psW/6tQhjuqAupRKwmelGSKiBbFQW5tqHi7e5NUin5F+xEj4XaBsw/KM+2dTG
	 orpBPwkAzuQnHuFD0ZGTqecDeid5s1APYslsGybZf0qCqPHVPCHCIVzTicpe//MQCwlRt
	 2jaZlKEtOhjyc/GqWiyj/JIjju8oxtF4Ltw5/ZDIIAIsuZIjrZ6Q0be7M8nlx2ow6Ip+0
	 AQviRREaNiV3vGecoYr4erOsU4xfQNz2XqRBjhWlBNF2MgyPSuvYCn15Jx4V3DeDMUvYc
	 SCa6AaSGf+ewMGnzBbvmHVReA3QFHWrAvRKXdnLzmnQI+vVyODzYE8uyz5p5qMWyJgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h3uTjB1d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8655C606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:14:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h3uTjB1d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E26F11F00936;
	Tue, 15 Dec 2026 18:14:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797358479;
	bh=WjlZyn/0COJQaUPpNGKvnAOTU399lisxSDMCeV0lOSs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h3uTjB1dsvbHtzjuBNLR9eF0ObuoKSOeT7SlYP2ZJn18dtKimvyJt3hBEQRzPATX5
	 EedRWCd/uV2bvpR/nKlbBSxABNfW0SqYDOZmtWGF5n10CokyG7rXEigCaAvD2O68gK
	 +sL3eM/zDXzSrLwA5PPd6lWCBaGNukGQYxzaKkM5nIrDbRdKxLjaRKhLkflvpU9m7Y
	 O3fLl4d5J6mpEzMFcZmNJKZB30gcPK80kJiti8/nSx7/l1qSBFunQIvG1Vmcw8pe1Z
	 kVMj9LFi/VgtzIrn9o6s7ipgeXdbV80CRi3tewCkiAt6yHNpYWHrAj+Sg7xoOnP9IR
	 f1VDxLs6fjkXA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Amaan Cheval <amaan.cheval@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] gve: do not verify the XDP configuration on program or pool removal
Date: Tue, 15 Dec 2026 13:14:37 -0500
Message-ID: <20261215181422.1311266-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121538-fantastic-secluding-0082@gregkh>
References: <2026121538-fantastic-secluding-0082@gregkh>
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
[ sashal: Adapted both validation calls to use verify_xdp_configuration(dev) without the extack argument. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/google/gve/gve_main.c | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/google/gve/gve_main.c b/drivers/net/ethernet/google/gve/gve_main.c
index 892bed5000a29..defa5942200f0 100644
--- a/drivers/net/ethernet/google/gve/gve_main.c
+++ b/drivers/net/ethernet/google/gve/gve_main.c
@@ -1833,17 +1833,27 @@ static int gve_xdp(struct net_device *dev, struct netdev_bpf *xdp)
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

