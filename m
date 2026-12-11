Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001042;
	b=T+hFIXX6G4dl4opNtPm8JxkjJqu2Goqm8qlCeZX0VDa6n0IooeqkZhNrL/xM7H/B/w6a
	 hQhbSUfk0AuScsendH8L+04YiCKeRiIt1Y1LchLt1wdtzLYgHpcXsHbSsSisagReKllbw
	 0U2fTSRQy27uf+FY2E6m7hiWmZQz6FmwDS/gMGqeLmWa9BJQqH5xD8n3KlNn5sTla9mE7
	 +ALpI/pI6wuvZaNpNzrpOEHJ0OYiJMA53bRZdPfqABxVMDZPYMm+I5J56IgXY34MOEUkx
	 pcRe7bSCgOhdIh1k+NSwRQe+ao7/mDhgYjsyd9iPubtycd9t7clZMhDKAEHtQZzON/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001042;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=GqCa6QZMkXMQi0NiLzuAzTI4CO0wmwsB+Vew1d1vCBw=;
	b=SL/UAL+mY0i+LClPXY0In97NmBLp/MSRhgDUHxcaSaZot+c9kkvxG96I3UPGrfliY+Z8
	 gmuPI3Lbyi0n1IgooHU+pgf8Jwk0qhQYdhDK99UxzIh1DjDL1wtF+yDG7/MBRb6rI8lQQ
	 IK7hWXrsNcbCLOvYN6aiRgMD49On6DpiYSNVHXy5kQxJLMWgECNFZb7wSp2o7pXNNksK3
	 phrQTctwlGf1ubGKDHgiROtPp/wu8BRvZWnPPd/jl8Qq18fZa1JDlRVkytILxlkj3SbH4
	 JhhcfK0t5HxiIjjKFpW6GiDBQ/jKJx8cMKzv2+EhxOmaF4w36WshLwHIPuy91Oi+mIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=bpl6v9KW;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90CE5606A325;
	Fri, 11 Dec 2026 14:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90CE5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=bpl6v9KW
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709ea4f25;
	Fri, 11 Dec 2026 22:57:17 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	davem@davemloft.net,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Cc: Alexandre Bounine <alexandre.bounine@idt.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] rionet: initialize per-net state before register_netdev
Date: Fri, 11 Dec 2026 22:57:14 +0800
Message-ID: <20261211145715.1650779-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2659bc4b803a1kunmf51c7e27e2d3f
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZThgaVk5LS0oYT0IYGkJKGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=bpl6v9KWYVSqIY2QEClWGECnosgMd5RPBGLWQZ7/YXA5ZwTzmaSkCr3eCNBSJijpj3afevi/ZaGeUSJCVX+r4+rmhhELnDx2i+BCvu6ajMf1U76e5GTQHhjEdWZBZl96kuEAJXYtbMbytvNNIt7ESEela0jfWqdnVSksQh9XK1w=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=GqCa6QZMkXMQi0NiLzuAzTI4CO0wmwsB+Vew1d1vCBw=;
	h=date:mime-version:subject:message-id:from;

rionet_add_dev() registers the net_device before it initializes the
per-net state that rionet_open() depends on: register_netdev() happens
inside rionet_setup_netdev() (drivers/net/rionet.c:527), while
INIT_LIST_HEAD(&nets[netid].peers), spin_lock_init(&nets[netid].lock)
and the nact/ndev assignments run only afterwards, at
drivers/net/rionet.c:590-593.  nets[] is zero-initialized at boot, so
in the window between registration and those four lines
nets[netid].peers.next is NULL and nets[netid].lock is an unstructured
zeroed spinlock.

register_netdev() releases RTNL before it returns and the device is
visible to userspace at that point, so a concurrent dev_open() reaches
rionet_open() in that window.  rionet_open() takes
nets[netid].lock with spin_lock_irqsave() and walks nets[netid].peers
with list_for_each_entry() (drivers/net/rionet.c:354-358): with
CONFIG_DEBUG_SPINLOCK the zeroed lock makes the first
spin_lock_irqsave() a bad-magic BUG, and the NULL peers.next makes the
loop read peer->rdev at address 0x10, a kernel oops on any kernel.

Found by a static analysis of probe() ordering in network drivers.

From a v7.3 KASAN + lockdep test kernel with the unmodified rionet
module and a test module that holds register_netdev() for 1500 ms and
runs dev_open() in that window:

 BUG: spinlock bad magic on CPU#1, repro/78
  lock: nets+0x18/0x360 [rionet], .magic: 00000000, .owner: <none>/-1, .owner_cpu: 0
  rionet_open+0x1db/0x2c0 [rionet]
  __dev_open+0x231/0x460
  netif_open+0xba/0x110
  dev_open+0x5c/0x100
  trigger_thread+0xf3/0x180 [rio_stub]
 BUG: KASAN: null-ptr-deref in rionet_open+0x20a/0x2c0 [rionet]
 Read of size 8 at addr 0000000000000010 by task repro/78
 BUG: kernel NULL pointer dereference, address: 0000000000000010
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

Move the four initializations before rionet_setup_netdev() so the
net_device is never registered against partially initialized state,
and clear nets[netid].ndev on the setup failure path so no dangling
net_device pointer is left behind.

Fixes: 2fb717ec3ec7 ("rapidio/rionet: rework to support multiple RIO master ports")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/net/rionet.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

Tested in a QEMU guest on a v7.3 KASAN + lockdep kernel with an
unmodified rionet module built out of tree together with the rapidio
core (the guest has no RapidIO hardware).  A test module registers a
fake rio_mport and rio_dev, which reaches rionet_add_dev(), and holds
register_netdev() for 1500 ms with a kretprobe while another thread
runs dev_open() on the already registered net_device: the spinlock
bad-magic BUG, the KASAN null-ptr-deref in rionet_open() and the Oops
above appeared in 5/5 runs without the patch; with this patch applied
the same test gave no report in 2/2 runs and dev_open() returned 0.
The window in the unmodified code is only the version printk between
register_netdev() and the four lines, so without the kretprobe hold
the trigger was not attempted; the report above needs
CONFIG_DEBUG_SPINLOCK for the bad-magic BUG, the NULL deref and Oops
do not.  No rionet selftests exist, so none were run.  Both module
builds are warning-free at W=1 apart from two toolchain/pahole
environment messages.  The order is the same on master
b83b037f934ea2bc, where the patch applies; checkpatch --strict is
clean.

A reproducer is available privately on request.

diff --git a/drivers/net/rionet.c b/drivers/net/rionet.c
index 64b5d0a8ae4a..4da4bb69c83d 100644
--- a/drivers/net/rionet.c
+++ b/drivers/net/rionet.c
@@ -579,18 +579,19 @@ static int rionet_add_dev(struct device *dev, struct subsys_interface *sif)
 			goto out;
 		}
 
+		INIT_LIST_HEAD(&nets[netid].peers);
+		spin_lock_init(&nets[netid].lock);
+		nets[netid].nact = 0;
+		nets[netid].ndev = ndev;
+
 		rc = rionet_setup_netdev(rdev->net->hport, ndev);
 		if (rc) {
 			printk(KERN_ERR "%s: failed to setup netdev (rc=%d)\n",
 			       DRV_NAME, rc);
 			free_netdev(ndev);
+			nets[netid].ndev = NULL;
 			goto out;
 		}
-
-		INIT_LIST_HEAD(&nets[netid].peers);
-		spin_lock_init(&nets[netid].lock);
-		nets[netid].nact = 0;
-		nets[netid].ndev = ndev;
 	}
 
 	/*
-- 
2.43.0

