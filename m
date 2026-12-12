Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797059584;
	b=H++wHOQo5V/MXnQKTguVTkgFqCQan9aoIGj/4xyR7OYwG5YnraM5eznhihQ8CkSFDeuo
	 yKTI5l4p8dP++URlXPleZTwJ2OwZTX1gG6In1r0RRH8I/gZvV0OkkNRxB5WbfUDsdJV/A
	 fNVilEBby8nkg6G7hxvq9NJtV0diXquEq6mlte1wBRIaziv3iL61OAHThOdnh8rm4Fzyh
	 q3NCg0Po871uWld++vguOj3MHBlhwR5XpyadVYQNT3veeNvOZMliN6daiVvR555zAdd36
	 nKrqcl5Uc6WMcl5FVuCNcPGRqsQBHlJW3LxPFsM7SalnPynScpWOuC6v11pFkWYxZpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797059584;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=V66ELV+IreaaVG0mWaYTZmk3UZ3h+AhtTCd/x5mf8uA=;
	b=qPE6yWNAlkXHLYzMnvj1Z3RjGLnxaVzSntTQavUo2HPeCa02FMmSTa2K2BQ/6Bhd6TK6
	 l91ujg/VrMLaVIbDTzCzUVT++GppftjvC/iO8uQitTYvFuy4aBcu9p92vALymyOC6yrrS
	 s//TlMuVkut1Y1V4oaHeejVzyosD/XyE4SHxaf3Xbneth6CYst/dqokNK5oHuwngTE1Ng
	 251q2NXVPFZ6f7Dp4gllbnW1Fkordk5FNy4fyRGPdHtW1HzXXLEJM7enGXhQkiyj0J52f
	 rJW0jI1euRBu1UyuSRG04sPxHYGGrDz7ZQbvuXzS18dx2nIsXDljIovn6Vr63bTz/CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB1FD606A31A;
	Sat, 12 Dec 2026 07:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB1FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=V66ELV+Ire
	aaVG0mWaYTZmk3UZ3h+AhtTCd/x5mf8uA=; b=6DdaN7T4/Hi6IpxobzS8qOkig8
	5Mr90gf/J92qB5qba5ROTTDHo7IpM/u9rYHFHzoRUsDgO5xTKh2cnJYMmnG1Hgwr
	1Cm+bveUbv5G+nEdkCJ78421UgQZqX8Mu7LZbzGX6CJsuM9UQZPQKnMq6WkJLx5h
	94LFXUpZNA0uhUbOI=
Received: from q.localdomain (unknown [113.200.174.35])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkBmi5Hq8xxrBMonAA--.28665S2;
	Sat, 12 Dec 2026 15:12:43 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Rasesh Mody <rmody@marvell.com>,
	Sudarsana Kalluru <skalluru@marvell.com>,
	GR-Linux-NIC-Dev@marvell.com
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH net] bna: Keep debugfs accesses within the device resource lifetime
Date: Sat, 12 Dec 2026 15:12:41 +0800
Message-Id: <20261212071241.166589-1-23159100078@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:BbQMCkBmi5Hq8xxrBMonAA--.28665S2
X-Coremail-Antispam: 1UD129KBjvJXoWxGr15XF4rZFyrAryxZr4xWFg_yoW5Kr18pa
	n3uFZ8GrWkJr4Igw15Aw43tFyrCa97tF4UGrWxuw1fZwnIkFySvr18tFW8AFn5ZFZYyF15
	JFyayw1UAFWDJw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBjb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8I
	j28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_Jr
	ylYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxG
	rwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwI
	xGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480
	Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7
	IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k2
	6cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxV
	AFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jU_-9UUUUU=
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAgUFCWscDt9TwwABs8

KASAN reported a use-after-free in bfa_nw_ioc_debug_fwsave() while
bnad_pci_remove() was tearing down the device. The debugfs callbacks
can still access IOC buffers and registers after the driver releases
them. The same ordering occurs on probe failure.

Publish debugfs only on paths that return success, including the
diagnostic path taken when bnad_ioceth_enable() fails. Remove the
entries before releasing any resources in bnad_pci_remove(). Keep
conf_mutex unlocked while waiting for active callbacks to finish,
since the driver information callback takes it.

The reported access and free stacks were checked against the driver.
The fix was build-tested on x86-64 with allmodconfig. It has not been
tested on hardware, against the original workload or with selftests.

Fixes: 7afc5dbde091 ("bna: Add debugfs interface.")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
 drivers/net/ethernet/brocade/bna/bnad.c | 21 ++++++++-------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/drivers/net/ethernet/brocade/bna/bnad.c b/drivers/net/ethernet/brocade/bna/bnad.c
index 55dfd48967851e523b4107d02c3b1564b57d569f..8f6b4b33b4dd416b7f091dc2b02797cf76112629 100644
--- a/drivers/net/ethernet/brocade/bna/bnad.c
+++ b/drivers/net/ethernet/brocade/bna/bnad.c
@@ -3638,10 +3638,6 @@ bnad_pci_probe(struct pci_dev *pdev,
 	/* Set link to down state */
 	netif_carrier_off(netdev);
 
-	/* Setup the debugfs node for this bfad */
-	if (bna_debugfs_enable)
-		bnad_debugfs_init(bnad);
-
 	/* Get resource requirement form bna */
 	spin_lock_irqsave(&bnad->bna_lock, flags);
 	bna_res_req(&bnad->res_info[0]);
@@ -3686,7 +3682,7 @@ bnad_pci_probe(struct pci_dev *pdev,
 	err = bnad_ioceth_enable(bnad);
 	if (err) {
 		dev_err(&pdev->dev, "initialization failed err=%d\n", err);
-		goto probe_success;
+		goto probe_success_unlock;
 	}
 
 	spin_lock_irqsave(&bnad->bna_lock, flags);
@@ -3731,11 +3727,13 @@ bnad_pci_probe(struct pci_dev *pdev,
 		goto probe_uninit;
 	}
 	set_bit(BNAD_RF_NETDEV_REGISTERED, &bnad->run_flags);
+	goto probe_success;
 
-	return 0;
-
-probe_success:
+probe_success_unlock:
 	mutex_unlock(&bnad->conf_mutex);
+probe_success:
+	if (bna_debugfs_enable)
+		bnad_debugfs_init(bnad);
 	return 0;
 
 probe_uninit:
@@ -3752,9 +3750,6 @@ bnad_pci_probe(struct pci_dev *pdev,
 res_free:
 	bnad_res_free(bnad, &bnad->res_info[0], BNA_RES_T_MAX);
 drv_uninit:
-	/* Remove the debugfs node for this bnad */
-	kfree(bnad->regdata);
-	bnad_debugfs_uninit(bnad);
 	bnad_uninit(bnad);
 pci_uninit:
 	bnad_pci_uninit(pdev);
@@ -3779,6 +3774,8 @@ bnad_pci_remove(struct pci_dev *pdev)
 	bnad = netdev_priv(netdev);
 	bna = &bnad->bna;
 
+	bnad_debugfs_uninit(bnad);
+
 	if (test_and_clear_bit(BNAD_RF_NETDEV_REGISTERED, &bnad->run_flags))
 		unregister_netdev(netdev);
 
@@ -3796,9 +3793,7 @@ bnad_pci_remove(struct pci_dev *pdev)
 	bnad_pci_uninit(pdev);
 	mutex_unlock(&bnad->conf_mutex);
 	bnad_lock_uninit(bnad);
-	/* Remove the debugfs node for this bnad */
 	kfree(bnad->regdata);
-	bnad_debugfs_uninit(bnad);
 	bnad_uninit(bnad);
 	free_netdev(netdev);
 }
-- 
2.34.1

