Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401174;
	b=MFB/o+4eIe+xI8f2zhHJoQJLBTrc6nHXqVsKdjmQH6Wd6tNbWxVLjSCx6u/nPMqM4kEI
	 g38TubFTp5UFkrxRDAv9IQzcrHxKxOz4kVOJYC0ykg7L6fu468kQbJI9qytFgyoMYjB0t
	 cjv7obukZQiHUn/eC3aCD79/Mh4Rswew9b0Agf7ZkBvxaTiOGs0YyNMwJXTEAoYuke3bL
	 ck9hToYXeXCAyYggJJoTxdfRL067e8RgKhe6j7/XOYco2xlJd1rsgPvYp532xcW1PIWQ9
	 LXm3RwkSRYlYmtTvV/ro1e+TFGQuHCn5J1w5RNp8f+XjTcQJe7j6QqyHq8yNsE3m7xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401174;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=7iJ8eFVv53PUoVZti2AhCvPgRJAISeZv8yFysUHabtM=;
	b=yC/3er54xLNaCjOuY3NV6vHXjFnpV1cJPU8RP8bXQiMjgoQAuECVDOPizXjuuWfvz3I8
	 GxPN8zrJEEuULwSF+jjlhwpMn+NXIt9Rzpr4I2JlLrPuBaTLkUBO5RGPis6MogpCmqvv0
	 OgLLkoVEyNcqZPYgt2hyc5qA5+3CCgc13hi0AugWYMwwjpDmoLxg9pdNDsTg74BilXwM/
	 LyLk0woi919vf69R67UwKBgBc0p9Bnz+xXJE/lU9bsfrUhgwkJ55cN8Q2mOWsNhIkuLqM
	 W2EJb1O81tkj7suzT4W86/NuyA1cWqqWUYy52OwrBatyzPhy2DPt13PQDApBaV678kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17F77606A322;
	Fri,  4 Dec 2026 16:19:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17F77606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=7iJ8eFVv53
	PUoVZti2AhCvPgRJAISeZv8yFysUHabtM=; b=jChcWWtmquvL/bgZnM2DXtkLhv
	mW7LjLTtscnAtNBZxp36VvwnXc4by5/zETq19+FfmpSTaErpSNAd8tpnUpO4BggR
	o/vRG7S3SZomHtR//glfKlY/3BlTcoj5+gZdLi5aenw+CTdwyIKtOxAYtuEOzWUZ
	wUcUM4GnC915Wn3fk=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.118])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkAmJ_oK6BJrzz+NAg--.16347S2;
	Sat, 05 Dec 2026 00:19:23 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Brian Norris <briannorris@chromium.org>
Cc: Francesco Dolcini <francesco@dolcini.it>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH] wifi: mwifiex: fix NULL RX URB deref in firmware init error path
Date: Sat,  5 Dec 2026 00:19:22 +0800
Message-Id: <20261204161922.17414-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BbQMCkAmJ_oK6BJrzz+NAg--.16347S2
X-Coremail-Antispam: 1UD129KBjvJXoWxJw4UJFWfuw43trWfKFW5Awb_yoW5uF4xpF
	s8Xas5trWvqrnIk39rJF40vFyjgan7KrWUCrykCw1rCr1rGas3ArW8K340gry8Z3yvva48
	AF1DX3y8u3W5A3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Sb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Gr0_Cr1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26r4j6r4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x0
	82IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUAVWUtw
	Av7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48J
	MxkF7I0En4kS14v26r126r1DMxkIecxEwVAFwVWUMxAIw28IcxkI7VAKI48JMxC20s026x
	CaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_
	JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r
	1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG
	6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr
	1UYxBIdaVFxhVjvjDU0xZFpf9x07jfzVUUUUUU=
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAgURD2sS2c0JawADsV

When a command sent during mwifiex_init_fw() fails, the command response
handler recycles the command node.  mwifiex_insert_cmd_to_free_q() wakes
the thread waiting in mwifiex_send_cmd() before mwifiex_clean_cmd_node()
invokes the cmdrsp_complete() callback.

The woken firmware callback thread returns an error from mwifiex_init_fw()
and takes the error path in _mwifiex_fw_dpc().  That path calls
if_ops->unregister_dev() before set_bit(MWIFIEX_SURPRISE_REMOVED) and
mwifiex_terminate_workqueue().  For USB, mwifiex_unregister_dev() calls
mwifiex_usb_free(), which frees card->rx_cmd.urb and sets it to NULL.

If the main workqueue thread has not yet reached mwifiex_clean_cmd_node(),
the subsequent cmdrsp_complete() callback,
mwifiex_usb_cmd_event_complete(), resubmits the command RX URB.  Since
rx_cmd_urb_pending is already zero and the URB context still has a valid
skb, mwifiex_usb_submit_rx_urb() calls usb_fill_bulk_urb() with a NULL urb
and dereferences urb->dev, producing a general protection fault in the
workqueue.

Restore the teardown order used by mwifiex_uninit_sw(): stop the workqueues
before unregistering the device so that no command response can resubmit
the RX URB after mwifiex_usb_free() has run.  Move the shutdown and command
buffer cleanup ahead of unregister_dev() as well, because
mwifiex_shutdown_drv() can recycle a pending command and invoke the same
completion callback.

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
 drivers/net/wireless/marvell/mwifiex/main.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/marvell/mwifiex/main.c b/drivers/net/wireless/marvell/mwifiex/main.c
index c8df3edff675..3f177aa041ae 100644
--- a/drivers/net/wireless/marvell/mwifiex/main.c
+++ b/drivers/net/wireless/marvell/mwifiex/main.c
@@ -655,11 +655,6 @@ static int _mwifiex_fw_dpc(const struct firmware *firmware, void *context)
 	if (adapter->if_ops.disable_int)
 		adapter->if_ops.disable_int(adapter);
 err_dnld_fw:
-	mwifiex_dbg(adapter, ERROR,
-		    "info: %s: unregister device\n", __func__);
-	if (adapter->if_ops.unregister_dev)
-		adapter->if_ops.unregister_dev(adapter);
-
 	set_bit(MWIFIEX_SURPRISE_REMOVED, &adapter->work_flags);
 	mwifiex_terminate_workqueue(adapter);
 
@@ -669,6 +664,11 @@ static int _mwifiex_fw_dpc(const struct firmware *firmware, void *context)
 		mwifiex_free_cmd_buffers(adapter);
 	}
 
+	mwifiex_dbg(adapter, ERROR,
+		    "info: %s: unregister device\n", __func__);
+	if (adapter->if_ops.unregister_dev)
+		adapter->if_ops.unregister_dev(adapter);
+
 	init_failed = true;
 done:
 	if (adapter->firmware) {
-- 
2.34.1

