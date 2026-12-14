Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236984;
	b=iB13kbxhnSAmuQTjanhVmjG0RhTGx/McOldyjnbhzQHT5An6djOUSUCDsMCH/0spy8EY
	 ike5+l3Xjb1ljQ7fsBJTyUlXeqTyzrk6Rrbo8aUciNNhOi1+7IYpDx1TjQ+K6xThq+MYW
	 tLXesgPyDTC8CeYwfJV/sunGg0HcL6t4aJMHqrczWWxe71mznfbMS21cPMYW8V3si1Y+a
	 JOzuxZaKz+aNxLvDCLEsl40dePblUDK7hJ8o7YNxtC4OGPoWFhbmzk8SDM0/zCAeEtd3A
	 ETuI3pWp9A27xaytCgpJfsaG7H9xwXSA2WrqzJssN1hIndVAllrJlpml0lLG94IByMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236984;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=o51yB0vZg18ee2HT1GJngFB87COHdT2ObyxKp5pOIQk=;
	b=OoyjmAohGTbNP446m5xEOB21RUUuxd4B87Nhe7sjlJeQf74xjvn9ORGoYqqrdbDd3D9/
	 yHwXMrBge980whF2t7mUiieW0M5VYKqaUBSQ34xQs9ndRTc4Os8p4wXOOKMLOouFMczVr
	 LFesprHwPMN66Xy/5Ro7mU04rRxY3AZ0UN6kD/xumQXe5UPXds85QlgqYCHX2ajdfyRtJ
	 453A9L/AHQXeLi63oYXinJt01cDFr/bOOJ0irGQO+0b9hnU7sf8AAmL0s9t5aQT0mkcWk
	 jdy4x+WFqCUbeSkcNL5M7UUVeqcyespJxC5ogA3Hifo9uT1K5kI2Qi8ae0p7w0puoHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=V38xDq+h;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB70260A260F;
	Mon, 14 Dec 2026 08:29:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB70260A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=V38xDq+h
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70d389484;
	Mon, 14 Dec 2026 16:29:39 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org
Cc: Richard Cochran <richardcochran@gmail.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] ixgbe: ptp: init timecounter before registering the clock
Date: Mon, 14 Dec 2026 16:29:39 +0800
Message-ID: <20261214082939.2497544-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa273abf7ae03a1kunmadddab6b1902ed
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTE5IVkofH0JCQ0hMHhhNH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=V38xDq+hsZTsiwrxDCzOZrR6LolQP0pxYUOATm6I1cqvvnKjfx+N1RFGx+DHBB75oCqmZUhtBVXhO/7w722+YYwaVF4Axw17nTps2fctdmCuwI0zED3+Zab3VcEiR5qlPBXHRhoJLPFiaAHXqoFGtwRLgpEeuYdqk1sQSv0g4jI=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=o51yB0vZg18ee2HT1GJngFB87COHdT2ObyxKp5pOIQk=;
	h=date:mime-version:subject:message-id:from;

ixgbe_ptp_init() registers the PTP clock, and thus exposes /dev/ptpN,
before ixgbe_ptp_reset() initializes adapter->hw_cc and adapter->hw_tc.
A process with access to the clock device that reads it in that window
reaches timecounter_cyc2time() with tc->cc == NULL, and clock_settime()
calls through the zero cc->read pointer.  Initialize the timecounter and
ptp_tx_work before ptp_clock_register().

Found by static analysis; compile-tested only (no runtime test on
hardware).

Fixes: 1a71ab24914b ("ixgbe: (PTP) refactor init, cyclecounter and reset")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Compile-tested on v7.3 (c03c1a14507d) at the object level with the
default and W=1 configurations: no new warnings.  The patch applies
cleanly to v7.4-rc6 (292ac9b693fa).  Not runtime-tested: the PTP clock
is only registered on 82599/X540/X550 hardware, which is not available
here.

 drivers/net/ethernet/intel/ixgbe/ixgbe_ptp.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ptp.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_ptp.c
index 6885d2343c48..43f2ced4031d 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ptp.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ptp.c
@@ -1375,8 +1375,10 @@ static long ixgbe_ptp_create_clock(struct ixgbe_adapter *adapter)
 	long err;
 
 	/* do nothing if we already have a clock device */
-	if (!IS_ERR_OR_NULL(adapter->ptp_clock))
+	if (!IS_ERR_OR_NULL(adapter->ptp_clock)) {
+		ixgbe_ptp_reset(adapter);
 		return 0;
+	}
 
 	switch (adapter->hw.mac.type) {
 	case ixgbe_mac_X540:
@@ -1436,6 +1438,8 @@ static long ixgbe_ptp_create_clock(struct ixgbe_adapter *adapter)
 		return -EOPNOTSUPP;
 	}
 
+	ixgbe_ptp_reset(adapter);
+
 	adapter->ptp_clock = ptp_clock_register(&adapter->ptp_caps,
 						&adapter->pdev->dev);
 	if (IS_ERR(adapter->ptp_clock)) {
@@ -1472,16 +1476,12 @@ void ixgbe_ptp_init(struct ixgbe_adapter *adapter)
 	 */
 	spin_lock_init(&adapter->tmreg_lock);
 
+	INIT_WORK(&adapter->ptp_tx_work, ixgbe_ptp_tx_hwtstamp_work);
+
 	/* obtain a PTP device, or re-use an existing device */
 	if (ixgbe_ptp_create_clock(adapter))
 		return;
 
-	/* we have a clock so we can initialize work now */
-	INIT_WORK(&adapter->ptp_tx_work, ixgbe_ptp_tx_hwtstamp_work);
-
-	/* reset the PTP related hardware bits */
-	ixgbe_ptp_reset(adapter);
-
 	/* enter the IXGBE_PTP_RUNNING state */
 	set_bit(__IXGBE_PTP_RUNNING, &adapter->state);
 
-- 
2.43.0

