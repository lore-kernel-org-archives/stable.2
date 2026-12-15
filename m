Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340462;
	b=X4yrtI2WwgbaG1C4TIp58VIBaNtEvpiyPicEcDSwJ42kmjVV3XV3DAL1J6vLzY2K3SXJ
	 u+JodtFttoiHgUiQFvvcaXHghcZGvQ2KqmqdOdzTdPHXvcJoPtGK8T3oxNfrLcApaEhiA
	 lVPRB4O4FhyC+wGIrwdupTqeCO7WGyWqd7C/i3QUOGVyfVkDjaoGKPpfZd5arhfc8AR0i
	 5uMuWbnXywLB/mMzc1v2Uc62d7HEHIIs6OefwfoeeTC+scR0aI83Lj/3+SSsejJl95J6T
	 7DIuVlidG0PcFbFTghpw0K1olA4CyxZjmUXCG8GeDZhDu8k4ak2d3b6XSIv1fofUryA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340462;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=sx03sqQWb355CeL2LDbqvm/uHu3zKb3WtOZiyzf440A=;
	b=LB4PhSUrJO1Lozh3WPCxcFUF9zJd7z8/IrzhKlAGERIZ70mHvotqo2s8gCS1jnqO8sq9
	 4TXWkb8o89zgmURSZygBhP63/h8iFVDjBIUDIn8qG3HuP/UU2lK0sIJEPD0MfUqX4Ghrd
	 b6wPddQlvWFF3/L0KrDZcX+rdxrj1zhBEHD4lAaFdt7Sbouz0fGToqqpLkUj5YSXH1m+u
	 HL8OvEoOK3mjMyspSLj4hQ2fGP9GrGmEtGP2WHIXAiP8SgLwmSSB9TgWWj1ukfbk5gRvs
	 EsdAeddr9/A9oQeGaZG+Tl7KGTFYE1dtX9sRqRbTiaZhtR+fkGycoi+RetBpwaHN1Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UjwcwUrO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C57606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UjwcwUrO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 336361F00936;
	Tue, 15 Dec 2026 13:14:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340461;
	bh=sx03sqQWb355CeL2LDbqvm/uHu3zKb3WtOZiyzf440A=;
	h=Subject:To:Cc:From:Date;
	b=UjwcwUrOEcgze+GgTvhLFxFdZVFevxzSx8H3siOjq5nIrF7NwZCozCBmJKGB0Nhwu
	 w+ilYe1VUUmHHFv4vqeLtqQWCZuS9ty5UkPiO86IKyi5k/otOAlbqvz6YJYQdFVo85
	 Z+p5bpq/UXoF4BXF5ywHs4GSva9x6239kUwF1jGI=
Subject: FAILED: patch "[PATCH] gve: do not verify the XDP configuration on program or pool" failed to apply to 6.12-stable tree
To: amaan.cheval@gmail.com,willemb@google.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:09:38 +0100
Message-ID: <2026121538-fantastic-secluding-0082@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x e6df06398b2c6f5ceff6c825bcf3b79794575af7
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121538-fantastic-secluding-0082@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From e6df06398b2c6f5ceff6c825bcf3b79794575af7 Mon Sep 17 00:00:00 2001
From: Amaan Cheval <amaan.cheval@gmail.com>
Date: Fri, 4 Dec 2026 11:58:56 +0530
Subject: [PATCH] gve: do not verify the XDP configuration on program or pool
 removal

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

diff --git a/drivers/net/ethernet/google/gve/gve_main.c b/drivers/net/ethernet/google/gve/gve_main.c
index 35cf0f06a0f2..5156259232b2 100644
--- a/drivers/net/ethernet/google/gve/gve_main.c
+++ b/drivers/net/ethernet/google/gve/gve_main.c
@@ -1852,17 +1852,27 @@ static int gve_xdp(struct net_device *dev, struct netdev_bpf *xdp)
 	struct gve_priv *priv = netdev_priv(dev);
 	int err;
 
-	err = gve_verify_xdp_configuration(dev, xdp->extack);
-	if (err)
-		return err;
 	switch (xdp->command) {
 	case XDP_SETUP_PROG:
+		/* Removing a program must not depend on the configuration
+		 * still being valid for XDP: the core does not expect an
+		 * uninstall to fail.
+		 */
+		if (xdp->prog) {
+			err = gve_verify_xdp_configuration(dev, xdp->extack);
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
+		err = gve_verify_xdp_configuration(dev, xdp->extack);
+		if (err)
+			return err;
+		return gve_xsk_pool_enable(dev, xdp->xsk.pool,
+					   xdp->xsk.queue_id);
 	default:
 		return -EINVAL;
 	}

