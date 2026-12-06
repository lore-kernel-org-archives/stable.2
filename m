Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573799;
	b=eJFVLIJwWO4o93KD/t4Mnfxs+jkcO7zPMICaz5CbHcKXWrE1VaeUrXwYww9tALOJqFva
	 O1hT6+hrX/5+3BV1PoFBlpKoPNJsQUFpI1/SL4SrGgXVBD0C8f4ONMQmkP4TLPdROu9U5
	 FPUNXEgmcoabOH2TgBPuLXuzLdJ5IT4TAXS5pusXzffBpIqOVS7WQetmihPtwxH4zSXLC
	 n/aBNewezAgiqzGHqaJs5hlzreZuLuBHJCEhhYYyrS8YQLj+kzPUX8vME5wbuHVl1DTeL
	 C9TyPhaxsKR/HeNy+/5i9aaxWHJG/P+WaCjUzOojUvdDwAIVoA8XmJnQ2RwR+zHhC8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573799;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=+Jwzwd2rrT9ijTBDJS0ATHF3+7kp1uvTIS37Kra/1dc=;
	b=ZldIySw8xHROtaRjb2zLl6uuYB46oAEMXlS+GMu3CDqEhbnXiUE7NKYLYpBg/wVCM70x
	 GuFdRIRlmZOtEyJccu7xMdzVp2SfwDcHhUact6A4hN6FpIOIIJgE4w8PEsMUVRItuerK6
	 g9/veOi9ZK+kYLjGDxki4X7wtMK3f/E1Be+taUxmHbH28VLUdOBdc6dC7oxSQ8/gxmuSK
	 Nqkh+Arto5MKfSvzONvt1Ozi/vNzMp/SkkANjprUDSEzEYftgcVejatdrdM6uiP72oI6t
	 RE6kZ8GKK3AHepTLm/YMH3XRBZKpmOrq8drVOGTcmwyh1fXzchxfejLbx7h7Dv1/SJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BFDF6606A321;
	Sun,  6 Dec 2026 16:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFDF6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=+Jwzwd2rrT9ijTBDJS0ATHF3+7kp1uvTIS
	37Kra/1dc=; b=Cmtwg+NK/KopqPUPEa6dQDmNJnU478q630RiGCtzP4UG6dzdbY
	4DkNq4LU+9J71AO0kaYT+3r3WnFFMdF+rgVaBIviQVPpWUfJTfVNo2IgEI5ayvcq
	VTlts1nvrKk4FA94LNyqvxSPu67WEho7uYGZ/asgRB6FJYGEmml4nhxz4=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.72])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkDW+5FfihVrG2EAAA--.455S2;
	Mon, 07 Dec 2026 00:16:32 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Kalle Valo <kvalo@kernel.org>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH v2] wifi: mt7601u: serialise RX URB submission
Date: Mon,  7 Dec 2026 00:16:31 +0800
Message-Id: <20261206161631.18081-1-25031212351@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204161813.17351-1-25031212351@stu.xidian.edu.cn>
References: <20261204161813.17351-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BbQMCkDW+5FfihVrG2EAAA--.455S2
X-Coremail-Antispam: 1UD129KBjvJXoWxWF17AF18Xw1fZFyUCFWktFb_yoW5GF1UpF
	Z0ga4akFykXFn7KwsrAr1xAwn5Aas3Jry7WFWrtw1rA3s8JrnY9a45tFWUJaykJas2kFya
	qFWUtFsxCry5uaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Ib7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r126r1DMc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	c7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r1l42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr
	0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJb
	IYCTnIWIevJa73UjIFyTuYvjxUs8nYUUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAgUTD2sVd14IBQACsD

mt7601u_submit_rx() submits the RX buffers without holding dev->rx_lock,
so the completion handler can run while the queue is only partially
submitted.  A buffer that completes that early is resubmitted by the RX
tasklet ahead of the buffers that have not been submitted yet, and its
next completion no longer matches rx_q.end:

  RX urb mismatch
  WARNING: ... at mt7601u_complete_rx

The completion is then dropped and the buffer is not resubmitted.

Submit the buffers under dev->rx_lock, as mt76u_submit_rx_buffers() does,
so that no completion is processed until the whole queue is submitted and
the URB order on the endpoint matches the queue order.  Submissions are
made with GFP_ATOMIC while the lock is held.

Fixes: c869f77d6abb5 ("add mt7601u driver")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
Changes in v2:
 - Serialise the initial submission instead of adding per-entry completion
   accounting.  The accounting fixed the warning but could delay a buffer
   behind up to 15 later completions and deliver its frame out of order.
---
 drivers/net/wireless/mediatek/mt7601u/dma.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt7601u/dma.c b/drivers/net/wireless/mediatek/mt7601u/dma.c
index 9a2e8b0511c7..1c8ddb8d9351 100644
--- a/drivers/net/wireless/mediatek/mt7601u/dma.c
+++ b/drivers/net/wireless/mediatek/mt7601u/dma.c
@@ -418,15 +418,23 @@ static int mt7601u_submit_rx_buf(struct mt7601u_dev *dev,
 
 static int mt7601u_submit_rx(struct mt7601u_dev *dev)
 {
-	int i, ret;
+	unsigned long flags;
+	int i, ret = 0;
 
+	/* Hold off completion handling until all buffers are submitted,
+	 * otherwise a buffer that completes early is resubmitted by the RX
+	 * tasklet ahead of the buffers that are not submitted yet and the
+	 * completion order no longer matches the queue order.
+	 */
+	spin_lock_irqsave(&dev->rx_lock, flags);
 	for (i = 0; i < dev->rx_q.entries; i++) {
-		ret = mt7601u_submit_rx_buf(dev, &dev->rx_q.e[i], GFP_KERNEL);
+		ret = mt7601u_submit_rx_buf(dev, &dev->rx_q.e[i], GFP_ATOMIC);
 		if (ret)
-			return ret;
+			break;
 	}
+	spin_unlock_irqrestore(&dev->rx_lock, flags);
 
-	return 0;
+	return ret;
 }
 
 static void mt7601u_free_rx(struct mt7601u_dev *dev)
-- 
2.34.1

