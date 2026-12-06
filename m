Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573944;
	b=5I3nTt/508uVaxZYTVCNjQwJ6vmpmwo4atadhXdmIui8spP9wxSzyYUM19DnXC3KfO6Y
	 1pJJAlX8WRFFeDwLhYrz1/TTn0QZdD0rffSdKYAgW2Nb4gUQJspbG+xKs6bLg1vZB+1p5
	 kHGK1lHuZtWY5+C2CFcnJBIgTZhLGZCppfqJTG5WzJGs5e+Bcp1owubjyofRQV21v1lsN
	 mBtsQ6TqyE1KH26QU9WEho2pVE2uQLK4XIdx5DCOGKKG76jvuW3kekgD5wVJxN3x8TqdN
	 jOn/C5n4YReiDl1Ihq1pCrXlU5EC56BGBdnxFnPryLJT39fgPDhwXXKc/GY4iRVyudQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573944;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=gJieGWgNwQvFih+6h3PMCH3ne3owCp1w2szKYxU0voo=;
	b=cJVmdmG7HpdYfWwyaDK0NdPvW7XYPLnnqoK98TZBQfeq5NuiHg/BhO3JxoSy1oF+qU9d
	 7Lz2r8sHjsL7m70JM1OowbiHNTW16QX9rxXzwYM2COOkYYSo4vZxOHVJgD1/P+HasnyFb
	 0Daiap85HBv1IK9mtl0DWy2sl6azzq8nd9JhkQmp0hqmXwulupg/59HfcX3M18DZ370Sj
	 fedQT1xtH73MttdOKYnKFaBPIyuqDpgwuyZ5p5AexeFsX02eZb4rtYD5JNqYrBZkGTJxZ
	 U0nVMlOwi5r9dgzcxj4HGhilTblqWJswzjoRUW61yzOVWhYX+adD/2m+F1ew783LlJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5E0DB606A31F;
	Sun,  6 Dec 2026 16:19:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E0DB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=gJieGWgNwQvFih+6h3PMCH3ne3owCp1w2s
	zKYxU0voo=; b=UUedxi0udwj7c4XiZs72Fc6RB/zS1nFXjWeljxIBX89OCSwynN
	HieyPkQ0IvOyZu7rO3ktGYnQgQfugqttPx/CrgHpYQOnjAkC09YMSIRX5C8LHCet
	0QRBsMWHg5O7HxkSJcx8JS9eioD/VSZ8fM6Hf8KjFC7L8qJeX70Nc9PFg=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.72])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkAGLJL0ihVr0mUAAA--.288S2;
	Mon, 07 Dec 2026 00:19:00 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Brian Norris <briannorris@chromium.org>
Cc: Francesco Dolcini <francesco@dolcini.it>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH v2] wifi: mwifiex: fix NULL RX URB deref in firmware init error path
Date: Mon,  7 Dec 2026 00:18:59 +0800
Message-Id: <20261206161859.18151-1-25031212351@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204161922.17414-1-25031212351@stu.xidian.edu.cn>
References: <20261204161922.17414-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BbQMCkAGLJL0ihVr0mUAAA--.288S2
X-Coremail-Antispam: 1UD129KBjvJXoWxJw4UJFWfuFykKw4xWFy8Xwb_yoWrAw47pF
	Z8W3s5trWvgr4ak39xJF48XFyDKa1rtrWUCr48Gw1rCr15JasYvrW0g340gry8X34vva42
	yryDX3y8ua45J3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Ib7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r126r1DMc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	c7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r1l42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JF
	I_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJb
	IYCTnIWIevJa73UjIFyTuYvjxUs6wZUUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAQUTD2sVdX8JPwAAsa

When a command sent during mwifiex_init_fw() fails, the command response
handler recycles the command node.  mwifiex_insert_cmd_to_free_q() wakes
the thread waiting in mwifiex_send_cmd() before mwifiex_clean_cmd_node()
invokes the cmdrsp_complete() callback.

The woken firmware callback thread returns an error from mwifiex_init_fw()
and takes the error path in _mwifiex_fw_dpc().  That path calls
if_ops->unregister_dev() before mwifiex_terminate_workqueue().  For USB,
mwifiex_unregister_dev() calls mwifiex_usb_free(), which frees
card->rx_cmd.urb and sets it to NULL.

If the main workqueue thread has not yet reached mwifiex_clean_cmd_node(),
the subsequent cmdrsp_complete() callback,
mwifiex_usb_cmd_event_complete(), resubmits the command RX URB.  Since
rx_cmd_urb_pending is already zero and the URB context still has a valid
skb, mwifiex_usb_submit_rx_urb() passes a NULL urb to usb_fill_bulk_urb()
and the write of urb->dev faults in the workqueue.

Order the teardown so that nothing can touch the RX URBs after they have
been released, without destroying the workqueue while URB completion
handlers may still queue work on it:

 - set MWIFIEX_SURPRISE_REMOVED so newly queued main work returns early;
 - cancel_work_sync() the main work, draining a mwifiex_main_process()
   that could still resubmit the command RX URB;
 - shut the firmware down and release the command buffers, which may also
   recycle a pending command while the URBs are still valid;
 - unregister the device, which frees the URBs and, for PCIe/SDIO, tears
   down the interrupt;
 - destroy the work queues last, after every completion handler has been
   quiesced by the device unregister.

The failure was observed when the firmware returned an error for an
initialization command during probe.  This change is compile-tested only;
the race window was not reproduced on demand.

Fixes: f8c095f67962 ("mwifiex: handle race during mwifiex_usb_disconnect")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
v2:
 - Keep the work queues alive until after unregister_dev() so that URB
   completion handlers cannot queue work on a destroyed workqueue; drain
   the main work with cancel_work_sync() and destroy the queues last.
 drivers/net/wireless/marvell/mwifiex/main.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/marvell/mwifiex/main.c b/drivers/net/wireless/marvell/mwifiex/main.c
index c8df3edff675..a3982af50855 100644
--- a/drivers/net/wireless/marvell/mwifiex/main.c
+++ b/drivers/net/wireless/marvell/mwifiex/main.c
@@ -655,13 +655,9 @@ static int _mwifiex_fw_dpc(const struct firmware *firmware, void *context)
 	if (adapter->if_ops.disable_int)
 		adapter->if_ops.disable_int(adapter);
 err_dnld_fw:
-	mwifiex_dbg(adapter, ERROR,
-		    "info: %s: unregister device\n", __func__);
-	if (adapter->if_ops.unregister_dev)
-		adapter->if_ops.unregister_dev(adapter);
-
 	set_bit(MWIFIEX_SURPRISE_REMOVED, &adapter->work_flags);
-	mwifiex_terminate_workqueue(adapter);
+	/* Wait for a main process that may still resubmit the command RX URB. */
+	cancel_work_sync(&adapter->main_work);
 
 	if (adapter->hw_status == MWIFIEX_HW_STATUS_READY) {
 		pr_debug("info: %s: shutdown mwifiex\n", __func__);
@@ -669,6 +665,17 @@ static int _mwifiex_fw_dpc(const struct firmware *firmware, void *context)
 		mwifiex_free_cmd_buffers(adapter);
 	}
 
+	mwifiex_dbg(adapter, ERROR,
+		    "info: %s: unregister device\n", __func__);
+	if (adapter->if_ops.unregister_dev)
+		adapter->if_ops.unregister_dev(adapter);
+
+	/*
+	 * Destroy the workqueue last: URB completion handlers queue main work,
+	 * so it must stay alive until the device has been unregistered.
+	 */
+	mwifiex_terminate_workqueue(adapter);
+
 	init_failed = true;
 done:
 	if (adapter->firmware) {
-- 
2.34.1

