Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756451;
	b=ytJYyb5ICSDJ4nKq9dbaYfCnBO4uUD/CimHkiL7TSKXBiESy6tueKhjosBPZKFLZ+BKF
	 cd50VBKNOx6YVRcm1Gn77UnerOfTaOJHy+wPu2cy1zIX8FHy5tXkkvK5i6K/4Cf5Hbjjh
	 mhaZIrq16GDiuRaxzF8AQ9NlwLjIWN5OFnGxcmKW0WmFgF7+GAYzTHsDQQSuMqIhlRQt7
	 lIMy0ogiJyNNPlKKpw3ngH1Eughg6Xd3KQKZq9KrKmaXtVq7JUZTIRtCIaCI1rBIOGo+n
	 9GWND6eE97vzgNBQnPGgZI2I7LtEKQrQhhghVOBmcUfUIV8yZ1dKOMLqPxljujfOnAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756451;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=1mvb4dbmjIXsoF/RjkHHtd++aOQtZrYtNGApmKCACp0=;
	b=pE5O+C3j0+CPh/MtanrB25Stz+P+CFhoT9PwbzkHAvGt10l2+pT+M8BdEvejzTMhSaYG
	 5HLVXEBjTqVpvxUfiLpXw7Xh7mhVbG4VSNJt5Qu9luBUD83foyEo9o4QVhXKR+DUSPFiy
	 CG8NT4wquqxYM2EeU7tfBMAp8MG//6Wb/T3DCJhiaheyryNrHoP57CqMdp2tgzehGcuPN
	 Tl3KqOJJoVmDhoaEjGwtkKs0BcDuhTFlgBTUagEXBoznt+qCruTN4cDJw4WTxuEhzWwnM
	 pCkTKvJ8YQjjQe+UBUy9PDpI+a1Cgj9dtV4BjygjwHZ/fj9BLl/8AqOTRatMvcF699Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KiyIxxcJ;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B3D4606A31A;
	Sun, 20 Dec 2026 08:47:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B3D4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KiyIxxcJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=1m
	vb4dbmjIXsoF/RjkHHtd++aOQtZrYtNGApmKCACp0=; b=KiyIxxcJbOgivCFEhl
	mR3EUsuDehFoTLCKzRJ/ewOky++MH8YAmSl3nFWHVL3BhqjYyZ73I8DTYjAAOaht
	M+P5aPRHYddL+fTWII5SnX3Cu39AOHS6ad3ZuaeHgsbHk4KcTbJhqr+5sko2PI1v
	MaPZWr1DAi8PsqE4wrpGezqbc=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wDnxhL5lSdrFrAIQA--.2474S2;
	Sun, 20 Dec 2026 16:46:50 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v2] e1000e: close interface if reopen fails after offline self-test
Date: Sun, 20 Dec 2026 16:46:49 +0800
Message-ID: <20261220084649.83189-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wDnxhL5lSdrFrAIQA--.2474S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3AF15WF1UAF1UAF18ZFykGrg_yoWxGr4kpa
	1UKayqkrn5trnrWwn7Z3W8CF98Aa18ta95CF4fu3sI9Fy5Jr1FgrW3KFWj9F4Uuws7Xr93
	tw1DZw1fCFn8X3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jjLvNUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RpImGsnlfpeAQAA3b

In e1000_diag_test(), the offline self-test calls e1000e_close()
directly (keeping IFF_UP and netif_running() set so routes and
addresses survive a normal self-test) and later calls e1000e_open()
without checking its return value.

If e1000e_open() fails, its error unwind frees rings, removes the PM
QoS request, releases IRQs, and leaves NAPI disabled, while IFF_UP and
netif_running() remain set.  A subsequent e1000e_close() (from ifdown,
unregister_netdev(), or another offline self-test) or other
netif_running()-gated paths (e1000_set_ringparam(), e1000_change_mtu(),
e1000e_reinit_locked(), suspend) then call e1000e_down() on an
already-closed adapter: hanging in napi_synchronize() under RTNL on SMP,
faulting in e1000_clean_tx_ring()/e1000_clean_rx_ring() on !SMP
(use-after-free on dangling buffer_info or NULL dereference), and
double-tearing down IRQs, NAPI, and PM QoS.

Check the return value of e1000e_open() in e1000_diag_test().  On
failure, log the error, mark ETH_TEST_FL_FAILED, release AMT hardware
control if FLAG_HAS_AMT is set (skipped by the earlier close while
__E1000_TESTING was set), and call netif_close() under the RTNL lock
already held by dev_ethtool() (using netif_close() rather than
dev_close() since dev_ethtool() already calls netdev_lock_ops()) so
IFF_UP and netif_running() are cleanly cleared.

Track open state with __E1000_OPEN (set at the end of e1000e_open(),
tested and cleared at the start of e1000e_close()) so the ndo_stop()
callback invoked by netif_close() becomes a safe no-op when
e1000e_open() already unwound, without interfering with suspend/resume
or reset paths where __E1000_DOWN is set while rings, NAPI, and PM QoS
remain active.  Also clear ring->buffer_info to NULL after vfree() in
e1000e_setup_tx_resources() and e1000e_setup_rx_resources() error paths.

Fixes: d5ea45da1f04 ("e1000e: call ndo_stop() instead of dev_close() when running offline selftest")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
Found by LLM-assisted static analysis. Compile-tested on x86_64 (W=1).
Not tested on physical Intel hardware; runtime-tested in QEMU (x86_64
SMP, -device e1000e, KASAN + lockdep + hung-task detector) both with an
unmodified v2 module (up -> offline self-test -> down -> rmmod) and
with temporary fault-injection hooks in e1000e_open() (tx ring alloc,
rx ring alloc, and request_irq failures): unpatched left IFF_UP set
after offline self-test and hung on the subsequent ifdown; v2 cleared
IFF_UP, handled follow-up ifdown/ringparam/MTU/offline-test/re-open/
rmmod cleanly, and produced zero KASAN or lockdep reports.

v1 -> v2:
- Fix the root cause by checking e1000e_open() failure in
  e1000_diag_test(), calling netif_close(), and gating e1000e_close() on
  __E1000_OPEN instead of only adding NULL guards in ring free helpers
  (reported by Sashiko AI review).
- Keep buffer_info = NULL cleanup on ring setup error paths, update the
  crash-site description accurately, and point Fixes: to d5ea45da1f04.
- Leave the pre-existing e1000e_open() err_req_irq RX-disable-before-free
  ordering issue for a separate patch.

v1: https://lore.kernel.org/r/20261214132621.227871-1-zihengw03@163.com
 drivers/net/ethernet/intel/e1000e/e1000.h   |  3 ++-
 drivers/net/ethernet/intel/e1000e/ethtool.c | 14 ++++++++++++--
 drivers/net/ethernet/intel/e1000e/netdev.c  |  7 +++++++
 3 files changed, 21 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/e1000e/e1000.h b/drivers/net/ethernet/intel/e1000e/e1000.h
index 63ebe0037..aa45c6153 100644
--- a/drivers/net/ethernet/intel/e1000e/e1000.h
+++ b/drivers/net/ethernet/intel/e1000e/e1000.h
@@ -476,7 +476,8 @@ enum e1000_state_t {
 	__E1000_TESTING,
 	__E1000_RESETTING,
 	__E1000_ACCESS_SHARED_RESOURCE,
-	__E1000_DOWN
+	__E1000_DOWN,
+	__E1000_OPEN
 };
 
 enum latency_range {
diff --git a/drivers/net/ethernet/intel/e1000e/ethtool.c b/drivers/net/ethernet/intel/e1000e/ethtool.c
index 6f45a37b1..28634b036 100644
--- a/drivers/net/ethernet/intel/e1000e/ethtool.c
+++ b/drivers/net/ethernet/intel/e1000e/ethtool.c
@@ -1854,8 +1854,18 @@ static void e1000_diag_test(struct net_device *netdev,
 		e1000e_reset(adapter);
 
 		clear_bit(__E1000_TESTING, &adapter->state);
-		if (if_running)
-			e1000e_open(netdev);
+		if (if_running) {
+			int err = e1000e_open(netdev);
+
+			if (err) {
+				e_err("Failed to reopen interface after offline test: %d\n",
+				      err);
+				eth_test->flags |= ETH_TEST_FL_FAILED;
+				if (adapter->flags & FLAG_HAS_AMT)
+					e1000e_release_hw_control(adapter);
+				netif_close(netdev);
+			}
+		}
 	} else {
 		/* Online tests */
 
diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 6f85dab5c..c4955da29 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -2370,6 +2370,7 @@ int e1000e_setup_tx_resources(struct e1000_ring *tx_ring)
 	return 0;
 err:
 	vfree(tx_ring->buffer_info);
+	tx_ring->buffer_info = NULL;
 	e_err("Unable to allocate memory for the transmit descriptor ring\n");
 	return err;
 }
@@ -2422,6 +2423,7 @@ int e1000e_setup_rx_resources(struct e1000_ring *rx_ring)
 	}
 err:
 	vfree(rx_ring->buffer_info);
+	rx_ring->buffer_info = NULL;
 	e_err("Unable to allocate memory for the receive descriptor ring\n");
 	return err;
 }
@@ -4734,6 +4736,8 @@ int e1000e_open(struct net_device *netdev)
 
 	e1000e_trigger_lsc(adapter);
 
+	set_bit(__E1000_OPEN, &adapter->state);
+
 	return 0;
 
 err_req_irq:
@@ -4767,6 +4771,9 @@ int e1000e_close(struct net_device *netdev)
 	struct pci_dev *pdev = adapter->pdev;
 	int count = E1000_CHECK_RESET_COUNT;
 
+	if (!test_and_clear_bit(__E1000_OPEN, &adapter->state))
+		return 0;
+
 	while (test_bit(__E1000_RESETTING, &adapter->state) && count--)
 		usleep_range(10000, 11000);
 

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

