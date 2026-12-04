Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401100;
	b=KnxXyJxW4Xr5dF+7YZKr/gM1kYvQwn/7WkfFaP9YXfqqJFi2VmOfGr8zugtAld5iFstN
	 ZXFfFlc47V3lZOPse+Gm6v802QNGAy7VqV2/oFpQOyNcPbL/gdYVYZQZUPelYYo9nYf9V
	 8qpoL5ngoVdSZbcgVz3JTRFCFy7y7PAq0Fz1EWtSuXbWYMc4agNn4ZwjxgZ9+WUtqXl4n
	 ySkcG2/FN/5awM1L9BpVBe6qBPwYsnQs5V3hglA49yq2gBKWCFirr8WAGsSThdKBFQhzD
	 Zy1GQBVDCyIOS6nEG5KMNy2lylyXoD2eZeBsIO63WFA9kN0bbGtywLGtjqPPVZdB1mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401100;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Ag+Kx5FMWRWEPxsXX0g39bK1A6KIPcf7Ebg9cCQm2As=;
	b=E44WUv7E73z7r06KjlDHvmwitrk/rMtayWhgQB4twu28eHFtbA3wyvFP4bU/6gubUBRK
	 zjydw4DC/1cuhaPb/axLWn1CEPhZuUfSfvbDkf1IHfxLVlZXkPCamjhj2f+9sqrYskgrv
	 YTVIc/6IdJ4XWBJsJX6XoDnp/H7EgoWCcsDSFPbngMPYV492DKSnf/tN2P9Csbf7plsVF
	 kZDiMpIXzVc7NVqKRhyBRB4x23rwK7up6+ZjPZsbxOwpdGjsONbkoeiuoxyaQoj0avWx6
	 +AqndCS9ssdPdPtk08rkQ0QApb7RV/QoCY9JUZVzQO7ACXT8lACahY1fDStJiV90/bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9E6F606A322;
	Fri,  4 Dec 2026 16:18:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9E6F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=Ag+Kx5FMWR
	WEPxsXX0g39bK1A6KIPcf7Ebg9cCQm2As=; b=xRQvPodg6gW+CIInbH430mT/vv
	SKCONJAGgixHi3e/VjH935GyjgH8Ic39aIZwec9djSfqmuQFUklH9BHO6ofqg7T6
	tm7a+aZI5j/thLN7rH5iZxzoIaTLrXUSub8xaJ3jRpm9sncHxFwb+QlT90GAmAEC
	ZHmMCI/5FvPAasLrM=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.118])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkDW2v3G5xJreT6NAg--.45170S2;
	Sat, 05 Dec 2026 00:18:14 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Kalle Valo <kvalo@kernel.org>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH] wifi: mt7601u: handle out-of-order RX URB completion
Date: Sat,  5 Dec 2026 00:18:13 +0800
Message-Id: <20261204161813.17351-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BbQMCkDW2v3G5xJreT6NAg--.45170S2
X-Coremail-Antispam: 1UD129KBjvJXoWxWrW5GrWDKFWDWF1UXr1DZFb_yoWrCFW7pF
	WDKayakFy8Xr1Dtw4xC3WxZ3W3Wa4fXr17GFZakw15Xry5Ar1Fqa4FqFWUAayDXasFkFy3
	tF1UtF45GrykZa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Sb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Gr0_Cr1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26r4j6r4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x0
	82IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUAVWUtw
	Av7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48J
	MxkF7I0En4kS14v26r126r1DMxkIecxEwVAFwVWUMxAIw28IcxkI7VAKI48JMxC20s026x
	CaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_
	JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r
	1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG
	6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr
	1UYxBIdaVFxhVjvjDU0xZFpf9x07bc-BiUUUUU=
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAgURD2sS2c0JawABsX

The RX queue assumes that URBs complete in the order they were submitted
and advances rx_q.end for every completion.  USB does not guarantee such
ordering.  In particular, a buffer that completes while the initial
submit loop is still running is resubmitted by the RX tasklet and can
then complete ahead of URBs that have not been submitted yet.

The completion no longer matches rx_q.e[rx_q.end] and the driver reports

  RX urb mismatch
  WARNING: ... at mt7601u_complete_rx

and drops the completion without resubmitting the buffer, so that RX
buffer is lost until the queue is torn down.

Store the queue context in each RX entry, record completion per entry
and advance rx_q.end only over the entries that have completed
contiguously.  Out-of-order completions are then processed in queue
order instead of being discarded, and the warning remains as a check
for duplicate completions.

Fixes: c869f77d6abb5 ("add mt7601u driver")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
 drivers/net/wireless/mediatek/mt7601u/dma.c   | 32 +++++++++++++++----
 .../net/wireless/mediatek/mt7601u/mt7601u.h   |  2 ++
 2 files changed, 27 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt7601u/dma.c b/drivers/net/wireless/mediatek/mt7601u/dma.c
index 9a2e8b0511c7..ed6b243e7a9b 100644
--- a/drivers/net/wireless/mediatek/mt7601u/dma.c
+++ b/drivers/net/wireless/mediatek/mt7601u/dma.c
@@ -190,9 +190,12 @@ mt7601u_rx_get_pending_entry(struct mt7601u_dev *dev)
 
 static void mt7601u_complete_rx(struct urb *urb)
 {
-	struct mt7601u_dev *dev = urb->context;
-	struct mt7601u_rx_queue *q = &dev->rx_q;
+	struct mt7601u_dma_buf_rx *e = urb->context;
+	struct mt7601u_rx_queue *q = e->q;
+	struct mt7601u_dev *dev = q->dev;
+	unsigned int in_flight, pos;
 	unsigned long flags;
+	bool queued = false;
 
 	/* do no schedule rx tasklet if urb has been unlinked
 	 * or the device has been removed
@@ -212,14 +215,28 @@ static void mt7601u_complete_rx(struct urb *urb)
 	}
 
 	spin_lock_irqsave(&dev->rx_lock, flags);
-	if (WARN_ONCE(q->e[q->end].urb != urb, "RX urb mismatch"))
+
+	/* URBs do not necessarily complete in submission order.  Record the
+	 * completion on its own entry and only retire entries that have
+	 * completed contiguously.
+	 */
+	in_flight = q->entries - q->pending;
+	pos = (e - q->e + q->entries - q->end) % q->entries;
+	if (WARN_ONCE(pos >= in_flight, "RX urb mismatch"))
 		goto out;
 
-	q->end = (q->end + 1) % q->entries;
-	q->pending++;
-	tasklet_schedule(&dev->rx_tasklet);
+	e->done = true;
+	while (q->e[q->end].done) {
+		q->e[q->end].done = false;
+		q->end = (q->end + 1) % q->entries;
+		q->pending++;
+		queued = true;
+	}
 out:
 	spin_unlock_irqrestore(&dev->rx_lock, flags);
+
+	if (queued)
+		tasklet_schedule(&dev->rx_tasklet);
 }
 
 static void mt7601u_rx_tasklet(struct tasklet_struct *t)
@@ -406,7 +423,7 @@ static int mt7601u_submit_rx_buf(struct mt7601u_dev *dev,
 	pipe = usb_rcvbulkpipe(usb_dev, dev->in_eps[MT_EP_IN_PKT_RX]);
 
 	usb_fill_bulk_urb(e->urb, usb_dev, pipe, buf, MT_RX_URB_SIZE,
-			  mt7601u_complete_rx, dev);
+			  mt7601u_complete_rx, e);
 
 	trace_mt_submit_urb(dev, e->urb);
 	ret = usb_submit_urb(e->urb, gfp);
@@ -448,6 +465,7 @@ static int mt7601u_alloc_rx(struct mt7601u_dev *dev)
 	dev->rx_q.entries = N_RX_ENTRIES;
 
 	for (i = 0; i < N_RX_ENTRIES; i++) {
+		dev->rx_q.e[i].q = &dev->rx_q;
 		dev->rx_q.e[i].urb = usb_alloc_urb(0, GFP_KERNEL);
 		dev->rx_q.e[i].p = dev_alloc_pages(MT_RX_ORDER);
 
diff --git a/drivers/net/wireless/mediatek/mt7601u/mt7601u.h b/drivers/net/wireless/mediatek/mt7601u/mt7601u.h
index 118d43707853..4301cbb871a9 100644
--- a/drivers/net/wireless/mediatek/mt7601u/mt7601u.h
+++ b/drivers/net/wireless/mediatek/mt7601u/mt7601u.h
@@ -70,6 +70,8 @@ struct mt7601u_rx_queue {
 	struct mt7601u_dma_buf_rx {
 		struct urb *urb;
 		struct page *p;
+		struct mt7601u_rx_queue *q;
+		bool done;
 	} e[N_RX_ENTRIES];
 
 	unsigned int start;
-- 
2.34.1

