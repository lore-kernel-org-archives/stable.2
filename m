Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050496;
	b=EuXEB2YDxFRE1i+/2/Y/036jlBGEZ3sp9KzAUwB8FLWy6y9YzB5b50AhzE3IcPfpCLcA
	 COkgnST+bLnCRRZ2SHp+m299OLY2G5QSPYQgSo2AB9tT58PgQ+NWJZuTdMGIlfy9eDtL5
	 o0PRLxu1+Ne6EUOBGFb2bYOTsznPFR7y5bVjYPY6ZANZMm+qVFSW35VftckKBdAoscGQ3
	 4BxCy3AqyRjmhD47vMjFnjXoXibHs6ggx+W8A3kdoOIVOcm6ufiWLRta3YxrD+SbGEa5P
	 VwuO1z5sshPZ/QZtXOB2kHi0r3qi1EbHqXKl0zQG8eRXYxTtFEuQ8StGfFfjrpVU9AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050496;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=ievG4gtIJZqbxb7kjMwt2Kt3tHlF2aOCfMJtV0YQYdE=;
	b=4ctltks13lJrrtcI3VKyPpidnQRaJjhE/KmYddxIUQ/1SXHfK/5VSRVAcvKScRGgUjBQ
	 IV2KiZFd3sy30Fj2fqs/GCqlM1kMNoPZejCdft+KHJsDI81shROHAE1bVa8+lf0l1Q+nf
	 BiaPWcZ9rl3D6qAOTyDIFS0FivBjwjtk9FajTQQB+vCXW8SUM/tQeWa/4TauzmqhZoUIl
	 kDwWQGEH5MULaXld8u6nPAo3xX8OuhSodQKmc/ygJRbzjp/UkydHGu12PZzWADajdtGEl
	 2mf+NClFXpiz8+8dyU2tWkTKlQquHwVG9e2uf0p9U64AyaHthVoMhTO0NNfctihqOSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=U5U6SyzF;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A4DA606A31A;
	Sat, 12 Dec 2026 04:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A4DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=U5U6SyzF
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70aa204f7;
	Sat, 12 Dec 2026 12:41:31 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Steen Hegelund <Steen.Hegelund@microchip.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	UNGLinuxDriver@microchip.com,
	netdev@vger.kernel.org
Cc: Quentin Freimanis <quentin@q-lab.dev>,
	Simon Horman <horms@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: sparx5: set up the injection timer before register_netdev()
Date: Sat, 12 Dec 2026 12:41:29 +0800
Message-ID: <20261212044129.2936026-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2688e616103a1kunmd70c1da31034bc
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGk4dVksfSUwfHRkZSBkdT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=U5U6SyzFldcCpPvlEyW0atjsweisILoxFbyBU2Va/0QhgNO1FOgolqcjkXAuTMyphmKdNMZu4n69yfbAWUSSBSC0qkTeZdpSxOIMAN7EnIfzEXKMq0w3xWLNTrpd/W5mdxvF8pntA9jFKw9uWuwcl0jaG+E+zj14DqKlW9S+Myk=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=ievG4gtIJZqbxb7kjMwt2Kt3tHlF2aOCfMJtV0YQYdE=;
	h=date:mime-version:subject:message-id:from;

sparx5_register_netdevs() publishes each port netdev with
register_netdev() and only then calls sparx5_port_inj_timer_setup(),
which runs hrtimer_setup() on port->inj_timer.  register_netdev()
releases the rtnl mutex before returning, so once it has returned the
netdev is visible and the port can be brought up and used from
userspace while the hrtimer is still all zero: port->inj_timer comes
from the zeroed netdev private area and nothing else initializes it.

In that window, a transmit that fills the injection queue hits the
QS_INJ_STATUS watermark in sparx5_inject() and calls
hrtimer_start() on the uninitialized timer
(drivers/net/ethernet/microchip/sparx5/sparx5_packet.c:223).  On a
kernel without CONFIG_DEBUG_OBJECTS_TIMERS this dereferences the NULL
timer->base in hrtimer_start_range_ns() and oopses; with debugobjects
enabled it reports "ODEBUG: assert_init not available ... object type:
hrtimer hint: 0x0" and fixes the object up with a stub timer.  The
watermark path is only taken with manual injection (fdma_irq <= 0,
e.g. no "fdma" interrupt in the device tree).

Trace from a v7.3 QEMU guest with CONFIG_DEBUG_OBJECTS_TIMERS=y,
running the unmodified sparx5 driver as an out-of-tree module: a
kretprobe held the probe for 2 s right after register_netdev() while
a packet generator drove the xmit path during the hold, and the
following appeared in 3/3 runs:

 ODEBUG: assert_init not available (active state 0) object: ...
 WARNING: lib/debugobjects.c:629 at debug_print_object+0xd1/0x120, CPU#1: kworker/1:2/58
 Call Trace:
  <TASK>
  debug_object_assert_init+0x1c2/0x250
  hrtimer_start_range_ns+0x34/0x110
  sparx5_port_xmit_impl+0x681/0x6e0 [sparx5_switch]
  dev_hard_start_xmit+0xd5/0x3a0
  sch_direct_xmit+0x182/0x420
  </TASK>

Move sparx5_port_inj_timer_setup() in front of register_netdev().  The
setup only takes the timer address and a static callback, so it does
not depend on anything register_netdev() does; the failure path is
unchanged because a timer that has not been started needs no
cancellation.

Found by a static analysis of probe() ordering in network drivers.

Fixes: f3cad2611a77 ("net: sparx5: add hostmode with phylink support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/net/ethernet/microchip/sparx5/sparx5_netdev.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN, lockdep and
CONFIG_DEBUG_OBJECTS_TIMERS=y, with the sparx5 driver built from the
unmodified source as an out-of-tree module, bound to a test platform
device with a hand-built device node and stubbed memory-mapped
registers.  A kretprobe held the probe for 2 s right after
register_netdev() and a packet generator drove the xmit path during
the hold: the ODEBUG report and the WARNING above appeared in 3/3
runs.  With this patch applied the same test gave no report in 1/1 run
and the injection timer was only started after being set up.  The
natural window without the kretprobe hold was not attempted.
checkpatch --strict is clean apart from a false-positive unknown
commit id warning for the Fixes: tag.  The order is the same on master
b3b75d4f18c4, where the patch applies.

A reproducer is available privately on request.

diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_netdev.c b/drivers/net/ethernet/microchip/sparx5/sparx5_netdev.c
index b3725cf2dd44..035c0636778b 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_netdev.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_netdev.c
@@ -306,6 +306,7 @@ int sparx5_register_netdevs(struct sparx5 *sparx5)
 
 	for (portno = 0; portno < sparx5->data->consts->n_ports; portno++)
 		if (sparx5->ports[portno]) {
+			sparx5_port_inj_timer_setup(sparx5->ports[portno]);
 			err = register_netdev(sparx5->ports[portno]->ndev);
 			if (err) {
 				dev_err(sparx5->dev,
@@ -313,7 +314,6 @@ int sparx5_register_netdevs(struct sparx5 *sparx5)
 					portno);
 				return err;
 			}
-			sparx5_port_inj_timer_setup(sparx5->ports[portno]);
 		}
 	return 0;
 }
-- 
2.43.0

