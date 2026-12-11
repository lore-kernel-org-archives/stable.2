Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980841;
	b=3RIKsB2629liGl3PHeHb6UJQso96L21uIX2klZSKq8OQyLLLP1LBgZixCUTt88VD6QTn
	 LyJHHBsd8BmcQpdVLnD7JFq3YzsdZ2YN041AG5hvX5e5pJrRp+kYyL3s2enw3QfXNRAX0
	 Frcrc4TuHIdpZj0E/Pabl+urEo2+OjOc3dzT6bN0dkgyVUfrSRGBE123opasmEEURiHXj
	 tu/rs7BIp6ZAGdP82kfF1cjJ8rb8MHcoN4gSdrC1nzYb7sJJ+rMwr9haT9Pgm2aiAvzT4
	 nWkR5JSxnOYBA72XI+0Bbc7cpvyqdguBrQUWJ32F6vjlOx3HWvvSYYpzOi54ms06dxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980841;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=Lj38iESltvGnpivyY2uK9UOVkcjcLuHf5d9y9jM0Ocs=;
	b=fNR5iH5jMJTUYveBBIVdjGDNhvI/1UpgDYf+UcgKx7zNg/4a8QbAvfqyVpXgkoA37CAj
	 Rpnho/b6OTwxcpqqFgkpopbmca6riAR+gXzTxlS3W7buo4qgvEie8QHQDmiXl9a5hPjKJ
	 Q299NaI2rwGpHiAJl1Yc5jO+aSi7mVt9HSe5JYXZyKGlqX8ZKqqWYGWWX2VCbOV5aL2iK
	 yGjBVhzL7Uj9+Y9SgTh3AJMXy87EGumYcrVWnuV43HxGajOwOkwBR/GEQ5XRYLhz6nTwX
	 WQRFhIZWWlKi7CCPpDodbx6skEg5PboKtpIHbDpuTBAl0Mk+uhtbiQO7QQ3hKvfcIWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Cl6R+doG;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35A09606A31A;
	Fri, 11 Dec 2026 09:20:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35A09606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Cl6R+doG
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70965f87b;
	Fri, 11 Dec 2026 17:20:37 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Richard Cochran <richardcochran@gmail.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] igb: initialize PTP before publishing the clock device
Date: Fri, 11 Dec 2026 17:20:35 +0800
Message-ID: <20261211092035.561022-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa264678b5003a1kunm11b0bad8cf9d8
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSRpKVkMYTBhLTExLS0hMGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Cl6R+doGXrA3KaQvsCI2KtZrhpaPMUb/8kj1gzD6LU28byai4evb+xyYSDIcI/63de4DKLSCacWugnZUbt4kCSJHwvusIFw3lznkNxynwZuYlxqO4ZuNgqSEAvJncNcLZou11vEQnO3p3lw0TVzc4JsyeJK5rkxOBMrSPswkyN0=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=Lj38iESltvGnpivyY2uK9UOVkcjcLuHf5d9y9jM0Ocs=;
	h=date:mime-version:subject:message-id:from;

igb_probe() registers the netdev before igb_ptp_init() runs, and
igb_ptp_init() registers the PTP clock before initializing tmreg_lock,
ptp_tx_work and the timecounter.  The PTP character device is created
inside ptp_clock_register() (posix_clock_register() ->
cdev_device_add()), so /dev/ptpN is openable before the function
returns.

Userspace can reach the callbacks while the state behind them is still
zero: a PTP_SYS_OFFSET ioctl on /dev/ptpN goes to
igb_ptp_gettimex_82576(), which takes tmreg_lock and calls
timecounter_cyc2time(), and a transmitting socket with hardware
timestamping goes to igb_xmit_frame_ring() and calls schedule_work()
on ptp_tx_work.  On a lockdep build the first is reported as
"trying to register non-static key" for tmreg_lock, followed by a
KASAN null-ptr-deref in igb_ptp_gettimex_82576 when the uninitialized
timecounter is used (tc->cc is NULL).

Move igb_ptp_init() before register_netdev(), and perform all of the
PTP setup - lock, work items, timestamping config and
igb_ptp_reset() - before ptp_clock_register().  igb_ptp_reset() then
runs before the clock is registered, so cancel the overflow work if
registration fails, preserving the intent of commit b888c510f7b3
("igb: Avoid starting unnecessary workqueues").  Stop the PTP
clock when register_netdev() fails.

Found by a static analysis of probe() ordering in network drivers.

The crash seen when a PTP clock read is issued during the window:

 BUG: KASAN: null-ptr-deref in igb_ptp_gettimex_82576+0xe0/0x200 [igb]
 Read of size 8 at addr 0000000000000008 by task trigger_ptp/618
 Call Trace:
  <TASK>
  igb_ptp_gettimex_82576+0xe0/0x200 [igb]
  ptp_ioctl+0x18d/0xef0
  posix_clock_ioctl+0x82/0xd0
  __x64_sys_ioctl+0xc6/0x110
  do_syscall_64+0x116/0x5f0
  </TASK>

Fixes: b888c510f7b3 ("igb: Avoid starting unnecessary workqueues")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/net/ethernet/intel/igb/igb_main.c |  7 +++---
 drivers/net/ethernet/intel/igb/igb_ptp.c  | 26 ++++++++++++-----------
 2 files changed, 18 insertions(+), 15 deletions(-)

Tested on v7.3 (c03c1a14507d) with KASAN and lockdep, using QEMU's
e1000_82576 device model and the unmodified driver built from that tree.
A kprobe widened the ptp_clock_register() return by one second while a
PTP_SYS_OFFSET ioctl was issued on the appearing /dev/ptpN from the other
CPU.  Before the patch, 3/3 runs hit "trying to register non-static key"
followed by a KASAN null-ptr-deref in igb_ptp_gettimex_82576; with the
patch, the same ioctl returned 0 and no splat was reported (1/1).
The patch applies to v7.4-rc6 (292ac9b693fa) and checkpatch --strict is
clean; W=1 and default builds add no new warnings.

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index 131df3e09ba1..4302aeb38380 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -3535,6 +3535,9 @@ static int igb_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	 */
 	igb_get_hw_control(adapter);
 
+	/* do hw tstamp init after resetting */
+	igb_ptp_init(adapter);
+
 	strcpy(netdev->name, "eth%d");
 	err = register_netdev(netdev);
 	if (err)
@@ -3582,9 +3585,6 @@ static int igb_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	if (hw->dev_spec._82575.mas_capable)
 		igb_init_mas(adapter);
 
-	/* do hw tstamp init after resetting */
-	igb_ptp_init(adapter);
-
 	dev_info(&pdev->dev, "Intel(R) Gigabit Ethernet Network Connection\n");
 	/* print bus type/speed/width info, not applicable to i354 */
 	if (hw->mac.type != e1000_i354) {
@@ -3656,6 +3656,7 @@ static int igb_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	return 0;
 
 err_register:
+	igb_ptp_stop(adapter);
 	igb_release_hw_control(adapter);
 	memset(&adapter->i2c_adap, 0, sizeof(adapter->i2c_adap));
 err_eeprom:
diff --git a/drivers/net/ethernet/intel/igb/igb_ptp.c b/drivers/net/ethernet/intel/igb/igb_ptp.c
index 638d8242b66b..85b0df5b71d6 100644
--- a/drivers/net/ethernet/intel/igb/igb_ptp.c
+++ b/drivers/net/ethernet/intel/igb/igb_ptp.c
@@ -1378,27 +1378,29 @@ void igb_ptp_init(struct igb_adapter *adapter)
 		return;
 	}
 
+	spin_lock_init(&adapter->tmreg_lock);
+	INIT_WORK(&adapter->ptp_tx_work, igb_ptp_tx_work);
+
+	if (adapter->ptp_flags & IGB_PTP_OVERFLOW_CHECK)
+		INIT_DELAYED_WORK(&adapter->ptp_overflow_work,
+				  igb_ptp_overflow_check);
+
+	adapter->tstamp_config.rx_filter = HWTSTAMP_FILTER_NONE;
+	adapter->tstamp_config.tx_type = HWTSTAMP_TX_OFF;
+
+	igb_ptp_reset(adapter);
+
 	adapter->ptp_clock = ptp_clock_register(&adapter->ptp_caps,
 						&adapter->pdev->dev);
 	if (IS_ERR(adapter->ptp_clock)) {
 		adapter->ptp_clock = NULL;
 		dev_err(&adapter->pdev->dev, "ptp_clock_register failed\n");
+		if (adapter->ptp_flags & IGB_PTP_OVERFLOW_CHECK)
+			cancel_delayed_work_sync(&adapter->ptp_overflow_work);
 	} else if (adapter->ptp_clock) {
 		dev_info(&adapter->pdev->dev, "added PHC on %s\n",
 			 adapter->netdev->name);
 		adapter->ptp_flags |= IGB_PTP_ENABLED;
-
-		spin_lock_init(&adapter->tmreg_lock);
-		INIT_WORK(&adapter->ptp_tx_work, igb_ptp_tx_work);
-
-		if (adapter->ptp_flags & IGB_PTP_OVERFLOW_CHECK)
-			INIT_DELAYED_WORK(&adapter->ptp_overflow_work,
-					  igb_ptp_overflow_check);
-
-		adapter->tstamp_config.rx_filter = HWTSTAMP_FILTER_NONE;
-		adapter->tstamp_config.tx_type = HWTSTAMP_TX_OFF;
-
-		igb_ptp_reset(adapter);
 	}
 }
 
