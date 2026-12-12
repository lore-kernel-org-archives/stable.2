Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061167;
	b=NlHTj35uIhdNND4nnY6rohEBzZ0tsiq7tF7jh5rD2RkK66kYPnfrsWLmS44o4L1HVt9X
	 UoDZW2xyGfQn48RfO/yx4herktx1nJfmwFcAYWawTCdWc3WO8/+H6kz8k3471609aDRIo
	 JPzI9n2td54Kiv9ywNyTOG+mn7ILo4bLbUOwWjBC6M5PXklc+lFLrrcatWz2B052ftSLr
	 WIad0k81iF1t/uVlvKF96fCshrBT6x8fU0hfVJH9EdKGrAHY8XGATofXNHL/NqQcyBpBb
	 FLz2m5Zg/6woTC5IXe4SiY0X3vTxt6MysnbwZYzYz915xQr1TDSO8UWGUlcRW5r0Dmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061167;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=KxM1nfUiiGUnRhtHp0ZdKVzBGTOtJEYLIIeJFB9FXrw=;
	b=1XbSzDA3NIhkn8pBUg68GyAqcvn3Wnvyg9O2eQ07Le1Cd2fN+z1xX6aqkR6wQK5w30cD
	 XKUtYkxYQtoby4hZtddLb7r3cJ360qfQfvaAB3ASEpGhY1s7Lk5mDj6VOLTurRt95+ql2
	 sqP2Fa2xE+FcjGABZbXu8pbry8/r1tLwogOT012E+0BoQiAIOEMVcyN0v+hyuY9OCGHfh
	 71/Qkr8Fy+ODdnNG3rr/f6H+daRITEJ5nH3ziJGD6dcEn5pzxpdgkptYSn3rqXUQTwF62
	 3rSUxPSD63ISvkkpBuuX30Qx40JUNZQSLKZhwwxKDYj1YhQSSha1LJ3Jc3FJhzUUPRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=gcbMMoxv;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3EE4606A31D;
	Sat, 12 Dec 2026 07:39:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3EE4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=gcbMMoxv
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ac47073;
	Sat, 12 Dec 2026 15:39:22 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	Steen.Hegelund@microchip.com,
	daniel.machon@microchip.com,
	UNGLinuxDriver@microchip.com,
	richardcochran@gmail.com,
	quentin@q-lab.dev,
	horms@kernel.org,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: stable@vger.kernel.org
Subject: [PATCH net] net: sparx5: init PHC state before registering clocks
Date: Sat, 12 Dec 2026 15:39:20 +0800
Message-ID: <20261212073921.3135573-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2693134a803a1kunm6e5f23f910bc91
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSkNPVhgeSU1DTEkdT0lPTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=gcbMMoxvV1Coc6H8scNEh+sZp2xFwf6dyDVKNefTfm1i4znYCZPaRsbn8Y3HJwi0JtHxa3xE+eGewRWstFGrWSuNlEDy2WMwJvFXXnLpZSP8YbWQ4LZu9RnbmGEGOjYqgxqEBnO/6HpfrC0eotN1GCNLkIB/HXCXN+yFBd/FBCU=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=KxM1nfUiiGUnRhtHp0ZdKVzBGTOtJEYLIIeJFB9FXrw=;
	h=date:mime-version:subject:message-id:from;

sparx5_ptp_phc_init() publishes the PTP hardware clock to user space
with ptp_clock_register() before the per-PHC state is set up:
phc->index and phc->sparx5 are only assigned after registration
returns, and the container is zero-initialised, so phc->sparx5 is NULL
while the clock is already reachable. The three PTP locks
(ptp_clock_lock, ptp_ts_id_lock, ptp_lock) are likewise initialised
only in sparx5_ptp_init() after all PHCs have been registered.

ptp_clock_register() exposes /dev/ptpN to user space during
registration, before it returns, so a clock_gettime() on the new clock
within that window reaches sparx5_ptp_gettime64(), which dereferences
the NULL phc->sparx5 (read at offsetof(struct sparx5, data)) and
crashes the kernel.

KASAN report on Linux 7.3.0:

  BUG: KASAN: user-memory-access in sparx5_ptp_gettime64+0x45/0x370 [sparx5_switch]
  Read of size 8 at addr 0000000000014940 by task trigger/89
  Call Trace:
   <TASK>
   sparx5_ptp_gettime64+0x45/0x370 [sparx5_switch]
   pc_clock_gettime+0x99/0xf0
   __x64_sys_clock_gettime+0xda/0x160
   do_syscall_64+0x116/0x5f0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>

Assign phc->index and phc->sparx5 before registering the clock, and
move the three lock initialisations ahead of the PHC loop. Both only
depend on the sparx5 pointer and the loop index, and no failure path
needs additional rollback.

Fixes: 0933bd04047c ("net: sparx5: Add support for ptp clocks")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/net/ethernet/microchip/sparx5/sparx5_ptp.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

Found by a static analysis of probe ordering in network drivers.
Tested on Linux v7.3 (KASAN) in an out-of-tree stub environment; the window
after ptp_clock_register() was widened to make the race deterministic, i.e.
the kernel under test was modified for reproduction. Without the patch the
crash reproduced in 3/3 runs; with only this change applied it did not occur.
The patched driver builds with W=1 and no new warnings; on master this change
was only git am'd and run through checkpatch. A reproducer is available on
request.

diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_ptp.c b/drivers/net/ethernet/microchip/sparx5/sparx5_ptp.c
index 9f61692b243b..e02f74281278 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_ptp.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_ptp.c
@@ -596,13 +596,12 @@ static int sparx5_ptp_phc_init(struct sparx5 *sparx5,
 	struct sparx5_phc *phc = &sparx5->phc[index];
 
 	phc->info = *clock_info;
+	phc->index = index;
+	phc->sparx5 = sparx5;
 	phc->clock = ptp_clock_register(&phc->info, sparx5->dev);
 	if (IS_ERR(phc->clock))
 		return PTR_ERR(phc->clock);
 
-	phc->index = index;
-	phc->sparx5 = sparx5;
-
 	/* PTP Rx stamping is always enabled.  */
 	phc->hwtstamp_config.rx_filter = HWTSTAMP_FILTER_PTP_V2_EVENT;
 
@@ -657,16 +656,16 @@ int sparx5_ptp_init(struct sparx5 *sparx5)
 	if (!sparx5->ptp)
 		return 0;
 
+	spin_lock_init(&sparx5->ptp_clock_lock);
+	spin_lock_init(&sparx5->ptp_ts_id_lock);
+	mutex_init(&sparx5->ptp_lock);
+
 	for (i = 0; i < SPARX5_PHC_COUNT; ++i) {
 		err = sparx5_ptp_phc_init(sparx5, i, &sparx5_ptp_clock_info);
 		if (err)
 			return err;
 	}
 
-	spin_lock_init(&sparx5->ptp_clock_lock);
-	spin_lock_init(&sparx5->ptp_ts_id_lock);
-	mutex_init(&sparx5->ptp_lock);
-
 	for (i = 0; i < sparx5->data->consts->n_ports; i++) {
 		port = sparx5->ports[i];
 		if (!port)
-- 
2.43.0

