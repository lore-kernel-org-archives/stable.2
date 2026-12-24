Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103220;
	b=hh0hmpJKiWz29+2acdnqTir3tRXbSH/RrS2hztYFbiPuwzsAMzqHWYQ9W3n074qyIQPn
	 M6PW4a0WPeGE04X86bgNtEiSo509iy+j2IzZkpfhY7g0X8A8YfsGE6BVuWeAVX4DO36zT
	 xMtCDtRV5UzF55E40AYQi4anT8SVy6EadWoME4WPNLwiNH0w+Xufm54O4j/1iaLI4fMLg
	 ZESSL7gTbguQmHcBB95a8cdhu/Ik5OiqlNWLO92+ILTBUbpwEn/W+klB308CeNEHGbXfT
	 Dh/iumm88Zwm3Pd2nGCNj0zYynShVhUWD9a1madyEWVIov392RziMtfpodJ85hn2nLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103220;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=uSS1Oslec5t7PYfGlF6O/BD1cDg+vxlVLFROvXMvMHc=;
	b=31T0n2DhI/fvchi2xOpmtKvCglxZUH+xTzuzJKEP9KNpLrmg1ZwLZAvuf74mjvSnTU2G
	 WpUrL1cG1WxcKltdgQ7/rHkd7VbgaAsSjSkKore+ilbjTB787LmMQ8clniOO9Uqc4ec9M
	 MHsPBVn6Xlgt/2DixnsK4qaYfzJgXQfBQhgshd0luddVXBh2+HOcvhlcNegswKkE3HIhS
	 wY0O+CkOvz4+pH4ISWS7lWo6UwYeGkiVjhpQinDEIpzImjqR5TKC5rMx/lDvd6g7CYvnA
	 1nZX2lTVbhQqEkIz+bJietg4NBp+dxTz8EpS8sL5VOuPBynopJ6mkHEnGxHJ52pawaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=irWxUZ3X;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE029606A31A;
	Thu, 24 Dec 2026 09:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE029606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=irWxUZ3X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=uS
	S1Oslec5t7PYfGlF6O/BD1cDg+vxlVLFROvXMvMHc=; b=irWxUZ3Xt1gNJPuogA
	9LSb/Fl5dgqkeJS8J6KKPQ9GgC8z7gD6bd+u7pdrVPZLLPTX9qcdQIaGC570pInv
	0bfPY1DOHQRCsUY2nr/EhctcfmWlohw3MBU/+exGMCOUJQWslGYLdoqSyukF90Pn
	pGPoBFwUQYrrlqUI7MdzIpNjI=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3H9aV4CxrY++JSA--.12663S2;
	Thu, 24 Dec 2026 17:06:29 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: "Anthony L. Nguyen" <anthony.l.nguyen@intel.com>,
	Przemyslaw Kitszel <przemyslaw.kitszel@intel.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3] e1000e: close interface if reopen fails after offline self-test
Date: Thu, 24 Dec 2026 17:06:28 +0800
Message-ID: <20261224090628.230682-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD3H9aV4CxrY++JSA--.12663S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3AF1UKFyDXr1rtw4xKr4DJwb_yoW3GF4kpF
	4UK3yDtrn5trnrXwn7Z3W8GF95Aa1fta95GF4a93sIkFy5J3WFgrW7KFWj9F4Uuws7Xr9r
	Kr1DZ3WxCr1DJ3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jjNtsUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RVDk2ss4JW+SAAA3s

In e1000_diag_test(), the offline self-test calls e1000e_close()
directly (keeping IFF_UP and netif_running() set so routes and
addresses survive a normal self-test) and later calls e1000e_open()
without checking its return value.

If e1000e_open() fails, rings are left freed (and on err_req_irq the
PM QoS request is also removed), IRQs remain released (from the initial
self-test close or IRQ setup failure), and NAPI remains disabled, while
IFF_UP and netif_running() remain set. A subsequent e1000e_close() (from
ifdown, unregister_netdev(), or another offline self-test) or other
netif_running()-gated paths (e1000_set_ringparam(), e1000_change_mtu(),
e1000e_reinit_locked(), suspend) then call e1000e_down() on an
already-closed adapter: hanging in napi_synchronize() under RTNL on SMP,
faulting in e1000_clean_tx_ring()/e1000_clean_rx_ring() on !SMP
(use-after-free on dangling buffer_info or NULL dereference), and
double-tearing down IRQs, NAPI, and PM QoS.

Check the return value of e1000e_open() in e1000_diag_test(). On
failure, log the error, mark ETH_TEST_FL_FAILED, call netif_close()
under the RTNL lock already held by dev_ethtool() (rather than
dev_close(), since dev_ethtool() already calls netdev_lock_ops()) so
IFF_UP and netif_running() are cleared, and set if_running = false.
Setting if_running = false lets execution fall through to the existing
if (!if_running) block at the end of e1000_diag_test(), which runs
e1000e_reset() with !netif_running() to power down the PHY and handles
AMT hardware control release (if FLAG_HAS_AMT is set) after
netif_close() instead of calling e1000e_release_hw_control() directly
before netif_close(). (Note: on err_req_irq, the pre-existing
e1000e_open() unwind still calls e1000e_release_hw_control() before
returning.)

Track open state with __E1000_OPEN (set at the end of e1000e_open(),
tested and cleared at the start of e1000e_close()) so the ndo_stop()
callback invoked by netif_close() becomes a safe no-op when
e1000e_open() already unwound, without interfering with suspend/resume
or reset paths where __E1000_DOWN is set while rings, NAPI, and PM QoS
remain active. Also clear ring->buffer_info to NULL after vfree() in
e1000e_setup_tx_resources() and e1000e_setup_rx_resources() error paths.

Found by LLM-assisted static analysis. Compile-tested on x86_64 (W=1);
runtime-tested in QEMU (x86_64 SMP, -device e1000e, KASAN + lockdep)
with clean and fault-injected modules; not tested on real Intel
hardware.

Fixes: d5ea45da1f04 ("e1000e: call ndo_stop() instead of dev_close() when running offline selftest")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
Changes in v3:
- Remove the premature e1000e_release_hw_control() call before
  netif_close() and set if_running = false after netif_close() so the
  existing if (!if_running) block powers down the PHY via
  e1000e_reset() with !netif_running() and releases AMT control after
  netif_close() completes (reported by Sashiko AI review [Medium]).
- Add a stable backport note: on stable trees without netif_close()
  (e.g., 6.12 and older), the equivalent call under RTNL is
  dev_close() (noted by netdev-bot+sashiko [Low]).
- v2: https://lore.kernel.org/r/20261220084649.83189-1-zihengw03@163.com

Changes in v2:
- Fix the root cause by checking e1000e_open() failure in
  e1000_diag_test(), calling netif_close(), and gating e1000e_close()
  on __E1000_OPEN instead of only adding NULL guards in ring free
  helpers (reported by Sashiko AI review).
- Keep buffer_info = NULL cleanup on ring setup error paths, update the
  crash-site description accurately, and point Fixes: to d5ea45da1f04.
- Leave the pre-existing e1000e_open() err_req_irq RX-disable-before-
  free ordering issue for a separate patch.
- v1: https://lore.kernel.org/r/20261214132621.227871-1-zihengw03@163.com

QEMU (x86_64 SMP, -device e1000e, KASAN + lockdep) runtime test
details (zero KASAN, lockdep, or oops reports):
- Unmodified v3 module: up -> offline self-test (IFF_UP=1) -> down ->
  up -> down -> rmmod (PASS).
- Fault-injected v3 module (failing e1000e_open() at err_setup_tx,
  err_setup_rx, and err_req_irq): offline self-test marked
  ETH_TEST_FL_FAILED and cleared IFF_UP=0 in all 3 cases; follow-up
  ifdown, sringparam, MTU 1400/1500, second offline self-test, re-up,
  and rmmod all succeeded; e1000_power_down_phy() ran under
  !netif_running() (PHY_POWERDOWN_CALLS=8 across the test sequence).

 drivers/net/ethernet/intel/e1000e/e1000.h   |  3 ++-
 drivers/net/ethernet/intel/e1000e/ethtool.c | 13 +++++++++++--
 drivers/net/ethernet/intel/e1000e/netdev.c  |  7 +++++++
 3 files changed, 20 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/e1000e/e1000.h b/drivers/net/ethernet/intel/e1000e/e1000.h
index 63ebe00376f5..aa45c615352e 100644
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
index 6f45a37b17d4..41b86564b8ca 100644
--- a/drivers/net/ethernet/intel/e1000e/ethtool.c
+++ b/drivers/net/ethernet/intel/e1000e/ethtool.c
@@ -1854,8 +1854,17 @@ static void e1000_diag_test(struct net_device *netdev,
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
+				netif_close(netdev);
+				if_running = false;
+			}
+		}
 	} else {
 		/* Online tests */
 
diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 6f85dab5c55c..c4955da29830 100644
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
 
-- 
2.43.0

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa

