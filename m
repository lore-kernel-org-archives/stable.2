Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732811;
	b=LCPTQJ9W73xAiuBpOdkiTx6VeALOdS1+ZqQMh1tShrZIWNdsW/ltsu+H4qXWerV363n7
	 IVMJDg5N42raFER6SYH86invRtCo1W+W1qI3xhQF5maci1pT+WzC8nCUki1Z3dt0z0QQI
	 ZdpmuuIk6MzCXTQ0AXNESbu5QIz6o7nqFnYZzkzCvrWYbnjwkka19ksoN3FHn+BpaO2Wo
	 thmeup6YW4vio1QZJGGuRexFUzG/rQO2CKDJTru4KIr4lpzw28JmHs2mbcU7V5ClNugVg
	 yGbCFt8JqcRVJKVGvTxAI7BogbsPJAkOZPSoguX4UHLJ9jKnuexSckF+y/7YCkDQsmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732811;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=H4t4db1jm8Qu9gcjxo+NCS88JJxxzpzAZ7sFElFjrI8=;
	b=5dmDf/B7H/+MBSKJOakUVQBtRlblhwbRUbsP83b86G6U6V5TKPy1sET1a/R8K+qG09MC
	 elXWmMH1Jhai9e7gP7ThTJxETVo/HMiNMmWM04wTocW+7Wk15MI16/Dw9dtIX3JXTqZ9k
	 F1+LU3iicbHJXIl0ArJ+WtKXGmfndgqjYMDHlq1xH3FzDO5Rv7Nr9Kj6GysMs1/99uU1K
	 f3c5rLfrlEotIFn5IaQMxYB3siNtughah4LCl9yJRzc29T7tU7OcPBDeSjNASubTFS4XA
	 qWDxfzq/OKCKr1fSy7n8aWe1lmHIQmplghgtgDNrw9SQHpy2L03LhYyjPxRgm4OJB2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=VRADT1tx;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE8B606A333;
	Tue,  8 Dec 2026 12:26:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EE8B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=VRADT1tx
Received: from smtpclient.apple (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7029fbe48;
	Tue, 8 Dec 2026 20:26:44 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [PATCH net] net: lan966x: set phc->lan966x before
 ptp_clock_register()
Message-Id: <D896ED83-6D04-406F-A51A-3073B7FF0504@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 20:26:34 +0800
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: Horatiu Vultur <horatiu.vultur@microchip.com>,
 Daniel Machon <daniel.machon@microchip.com>,
 UNGLinuxDriver@microchip.com,
 netdev@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa2559edf0403a1kunm75e8e7f7164a70
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZT0pKVhofSUlKGBodSktJGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=VRADT1tx8eyx2/a1OIkZFMItja/k+Y27UkSCFDLC3oyXdlSYDv7OM27nt6eC/ifDkctv6yP+970KvPv8K9EKfT22obyg5BET27C+xkk4PKpj1EdUTfFoFIrWtSpHY/pcrDQf/uiwSOs+G1oVyaTJYDdjG3D+xO3sZxPGXKeW6rE=; c=relaxed/relaxed; s=default; d=stu.pku.edu.cn; v=1;
	bh=H4t4db1jm8Qu9gcjxo+NCS88JJxxzpzAZ7sFElFjrI8=;
	h=date:mime-version:subject:message-id:from;

lan966x_ptp_phc_init() registers the PTP clock before it stores the back
pointer: ptp_clock_register() is at
drivers/net/ethernet/microchip/lan966x/lan966x_ptp.c:1027 and phc->index
=3D index / phc->lan966x =3D lan966x follow at :1031-1032 (master
292ac9b693fa).  The caller lan966x_ptp_init() (:1037, reached from
lan966x_probe()) also runs spin_lock_init(&lan966x->ptp_clock_lock) and
the other lock initializers only after its registration loop
(:1046-1050, initializers at :1052-1054).

Once ptp_clock_register() has returned, the new /dev/ptpN node can be
opened and clock_gettime() on it reaches lan966x_ptp_gettime64() with
phc->lan966x still NULL: the container object comes from zeroed devm
allocation in lan966x_probe() and nothing writes the field in between.
The callback takes lan966x =3D phc->lan966x (:717) and then locks
lan966x->ptp_clock_lock (:722), a dereference of the NULL pointer.

Trace from a v7.3 KASAN test kernel with an unmodified lan966x driver
module.  The clock_gettime() came from a second CPU while the probe
thread was held for 1 s right after ptp_clock_register() by a kretprobe
test module:

 CPU: 1 UID: 0 PID: 249 Comm: trigger Tainted: G           O        =
7.3.0 #1 PREEMPT(lazy)
 Oops: general protection fault, probably for non-canonical address =
0xdffffc000000062c: 0000 [#1] SMP KASAN NOPTI
 KASAN: probably user-memory-access in range =
[0x0000000000003160-0x0000000000003167]
 RIP: 0010:kasan_byte_accessible+0x15/0x30
 Call Trace:
  <TASK>
  __kasan_check_byte+0x14/0x50
  lock_acquire+0x106/0x2f0
  _raw_spin_lock_irqsave+0x40/0x60
  lan966x_ptp_gettime64+0x39/0x110 [lan966x_switch]
  pc_clock_gettime+0x99/0xf0
  __x64_sys_clock_gettime+0xda/0x160
  do_syscall_64+0x116/0x5f0
  entry_SYSCALL_64_after_hwframe+0x77/0x7f
  </TASK>

The faulting address 0xdffffc000000062c is the KASAN shadow address of
0x3160, which kasan_byte_accessible() computes as (0x3160 >> 3) +
0xdffffc0000000000 and cannot read, because the shadow of an address
that low is not mapped; KASAN therefore flags 0x3160 as probably
user-memory-access.  0x3160 is the address of the lockdep map of
lan966x->ptp_clock_lock with lan966x =3D=3D NULL.  On a kernel without =
KASAN
the same NULL dereference in spin_lock_irqsave() kills the calling task
with an Oops.

Found by a static analysis of probe() ordering in network drivers.

Set phc->index and phc->lan966x before ptp_clock_register(), so that the
callbacks of the published clock always find the back pointer, and run
the spin_lock_init()/mutex_init() calls before the registration loop in
lan966x_ptp_init(), so that the callbacks also find initialized locks.
When ptp_clock_register() fails, the clock is never published, so the
fields written before it stay unreachable and the error path is
unchanged.

Fixes: d096459494a8 ("net: lan966x: Add support for ptp clocks")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/net/ethernet/microchip...66x/lan966x_ptp.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
lan966x-switch module built from an unmodified v7.3 driver source
(switchdev stubs are linked into the same out-of-tree module, the test
kernel has no CONFIG_NET_SWITCHDEV): a clock_gettime() on the new
/dev/ptp1 from a second CPU, inside a 1 s hold right after
ptp_clock_register() by a kretprobe test module, produced the report
above in 3/3 runs; with this patch applied, no report in 1/1 run and
clock_gettime() returned normally inside the window.  checkpatch
--strict is clean.  The order in lan966x_ptp_phc_init() is the same on
master 292ac9b693fa, where the patch applies.

A reproducer is available privately on request.

diff --git a/drivers/net/ethernet/microchip/lan966x/lan966x_ptp.c =
b/drivers/net/ethernet/microchip/lan966x/lan966x_ptp.c
index 8c40db90ee8f..7d0285aa036c 100644
--- a/drivers/net/ethernet/microchip/lan966x/lan966x_ptp.c
+++ b/drivers/net/ethernet/microchip/lan966x/lan966x_ptp.c
@@ -1018,13 +1018,12 @@ static int lan966x_ptp_phc_init(struct lan966x
=20
 	phc->info =3D *clock_info;
 	phc->info.pin_config =3D &phc->pins[0];
+	phc->index =3D index;
+	phc->lan966x =3D lan966x;
 	phc->clock =3D ptp_clock_register(&phc->info, lan966x->dev);
 	if (IS_ERR(phc->clock))
 		return PTR_ERR(phc->clock);
=20
-	phc->index =3D index;
-	phc->lan966x =3D lan966x;
-
 	return 0;
 }
=20
@@ -1037,16 +1036,16 @@ int lan966x_ptp_init(struct lan966x *lan966x)
 	if (!lan966x->ptp)
 		return 0;
=20
+	spin_lock_init(&lan966x->ptp_clock_lock);
+	spin_lock_init(&lan966x->ptp_ts_id_lock);
+	mutex_init(&lan966x->ptp_lock);
+
 	for (i =3D 0; i < LAN966X_PHC_COUNT; ++i) {
 		err =3D lan966x_ptp_phc_init(lan966x, i, =
&lan966x_ptp_clock_info);
 		if (err)
 			return err;
 	}
=20
-	spin_lock_init(&lan966x->ptp_clock_lock);
-	spin_lock_init(&lan966x->ptp_ts_id_lock);
-	mutex_init(&lan966x->ptp_lock);
-
 	/* Disable master counters */
 	lan_wr(PTP_DOM_CFG_ENA_SET(0), lan966x, PTP_DOM_CFG);
=20

