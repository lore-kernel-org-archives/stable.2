Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278372;
	b=EcJT4ZovfRLzRq1MG4Lcoyh2zmNElhzSh7NxezB+HANb1ypUR64CA/q7J5FirFL18Kh2
	 xSS1gVYPlkbCKwwYWt4BvFuTGzhJEBhE5IIlesBIihbyyrY9oeWd8yt+1Dzs5hAh++WII
	 d2jnCDrdhJ4o5W2QXYxPO7eq5es5XkLMnzGKo5D6K/Rv0x7CJ9qsygajKjvBa09lJDESf
	 bkagufR6Af09KvNQZl059/NqlNtHcdbiJjNhK1ydOE72G+QBiLhP8sUI/Jz6HCk43Dj4Q
	 Hfn/jvmlWw1233J4McxVFDzyhjrHUBNjiy7HzVJnCU5IiJQbHBmE9JlvF05LrgKcg1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kd2cNHplcgbkAvOIeDwt9SaUxa+AdzoDGnZ38psuJHE=;
	b=lHhI1OeWBaGRrpWR0itycFvTi1nWLDswGt3r3EaQqs06teYu0hr+H9UoDVRbpntyal3X
	 75qN24jA70tB9BbKr1/KPuS0Mvc7uiaf9F2ImsoqlMiovNAdpsaEKJ54IumETNnjGwcTS
	 LkF4YuaqNUnmUaE5rEANjKw63Qcar7nWhbSJDGyNv/nzDcEfMrO5RPMpQ8pL1GsSRdANW
	 Yfj59V7B8o2uQ1hWtEZ4eIB6f6Bc0XJ6qBJcuWlKgaoYK8P35KERLorCxdHNv6HzT0TR9
	 /QGw55jG9zQ77jwrxZgP2pvSfsMhwb8/JF32gDZ5fsSBMLb3WcRRZNDmyEU/fpx73Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umx8osl5;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03BEA606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 06:12:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03BEA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umx8osl5
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b59dfe466bso7627945c88.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 22:12:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796278371; x=1796883171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kd2cNHplcgbkAvOIeDwt9SaUxa+AdzoDGnZ38psuJHE=;
        b=umx8osl5qbzlgckdKtSi6mMd+nvMSi5+CdF5xUMNeiObpPJVREcqoCaemT50+2thw0
         7V27kRoutE6ZDGv+9wFKBuQ2MXEtx2+bIAReLYc8QP3CBvs1G56rl1TiyCHcjzd5h88l
         vYPlCiVr90gJnXg/nPXKdPQ5ni54+pOtLTy7Y7WE0Xrz0km3eLAFalrlsrrWg7cfH2St
         10liqter5dfKIBzQSgOw78XnOrE9ISmgrIWFCb1OLS1tCYWpbgF6++GP22QpcqeYYS6h
         E50T0E/Fv6s1Fw9X86vXo1jS1wkvFKFaAqj38YlK2MQB6yn9paOy7/f/LuB0AveG/k1E
         6Bxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796278371; x=1796883171;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kd2cNHplcgbkAvOIeDwt9SaUxa+AdzoDGnZ38psuJHE=;
        b=TXfHcxEhbBnyllnZFPPXRIn7k4Qfq601VF3A3rIH6IzxvFB1p06Xx4aVaVnzHGE0rH
         oNcMfTpQw8lMz41TE21lDbunNTUkRgz3ZNcbpz/bVp4smzI5zcRwMvW2iywtCzxluJLU
         M/MSRMkqSTFRyfOYu5Zvd2sa7neUGV1mO0WqG6EYVz2P9gmsxAhxKtK07sdChKfjR9kA
         yziysNrGfCHiDCqFGhoNQ62Yekr9sM9X9K1v8KmqUnMhJ5O7CRZiu7UDoiFXGk95fDcf
         xIfKR/Qt+7ljNMpxH8j+cuPQJ7Icq4b3Ih6BNZfY39T6Ca4WhrB2SzoHal0D/cdr4Mi/
         314A==
X-Forwarded-Encrypted: i=1; AL+hErFSJxNr079IyNIX0rSpQmn+Eg3M0oMj8G701s3oA/OvoP74majXJvotfdKFEnomKBGeFOx/7bo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UEN9TnENkyO9IjSQEtdlL9JBGeOnCFtU5nYtdcCorYt7sVLXv
	2Mg0y+oLvlnM5BG+9T1O8C/8nEyC11Q72F3QDRINKgSQ8JAvl6xzeFr0
X-Gm-Gg: AZFdTZdhxSL4Xxp2s26lD122dsp/PbRu8VJ9elWkMs3qbNUvyRZr4iPkuubA6dWIo6R
	yBfzAUWYRQS/3XPFuMzbtFg84umkGryTTNaHqhdTmxt12Krp6jOSr6gbE5ACX1WDOoQRjJkXQsB
	S/bcveuVbXETG7yQaTcYqYVE6tOO0dFVadlP1+ggK1mKaYiEgcsxqT9/urv+TKhzagah2qmUj7+
	XDKevhRvCLpvihApbh6A4+69NIUuKU53zBnAQUcV9mGv5KwhE6xBF7iKhKJcs4JCrSf5uUNiooR
	1wA1wpTHVljazutvgdazjqn1C6fl1+xau8Y6VmH9xUlY9hqlsQmvpVU4XcBQZHpcV55kCf6wxib
	h5vwYud3tI6BPR1OyJVTMO0GmjXxSnrQNfzvGv5WgOwO0OC0PLgHVFEpFEXXECCoa0JOcqCXMtc
	PDnDMU9sXzmGk1Rdq+ZTErBvT/7wySl0vs1Az6vb/gUWobPapjY0/iU3WavLAUDmeBovm/q83qJ
	aSh6LnO/EQzW9QIZOibxuLnQNi+hl1SDn5jLala8QZh5sCP++G9efSfI9DmRGS7V3tFWL+Xiii9
	JN++5yw0sYyL7ZqRgFl45kcvRK36g5PVLtc6epbPjYJH
X-Received: by 2002:a05:7300:c7c4:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-3856c4b839cmr39579718eec.3.1796278370974;
        Wed, 02 Dec 2026 22:12:50 -0800 (PST)
Received: from localhost.localdomain ([2406:7400:51:44ac:c2b6:f9ff:fe77:10a0])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38730405b61sm12074437eec.24.2026.12.02.22.12.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:12:50 -0800 (PST)
From: Amaan Cheval <amaan.cheval@gmail.com>
To: netdev@vger.kernel.org
Cc: joshwash@google.com,
	hramamurthy@google.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	bpf@vger.kernel.org,
	willemb@google.com,
	jeroendb@google.com,
	pkaligineedi@google.com,
	nktgrg@google.com,
	jordanrhee@google.com,
	przemyslaw.kitszel@intel.com,
	debarghyak@google.com,
	treapking@google.com,
	Amaan Cheval <amaan.cheval@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net 1/2] gve: do not verify the XDP configuration on program or pool removal
Date: Thu,  3 Dec 2026 11:42:14 +0530
Message-ID: <20261203061215.487858-2-amaan.cheval@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261203061215.487858-1-amaan.cheval@gmail.com>
References: <20261203061215.487858-1-amaan.cheval@gmail.com>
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
---
 drivers/net/ethernet/google/gve/gve_main.c | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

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
-- 
2.47.3

