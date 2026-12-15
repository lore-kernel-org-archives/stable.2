Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797312390;
	b=eoB5klY9jtnEGZ24zq5GxylhOh0qrneHVz5Zslcg31OCQMeSeca205uo+WdgyrcPmDCs
	 doCMpigi8YWwO4cVCF3ms7UYsyCWaLQ3+bGqxi5U9TYSK4WXj/iJ4Snu2OgymxI4A/rf9
	 LYRHj+xE02TVKCjerpaJD4yb78A9DHiXflw3i5R8I+OnGt0kkLlin9VHUDYYLOFMysMpZ
	 QBCw16Mz0J0ediZkIDjvdBqG5TIMisntKfJi4nl0zBJCw36r+s7gux75Cqwk7kN2DUBZX
	 dKrTc42ttmzdkwj59D/PzhiWLoI12LAr61pa8GPtPOSAYOYoNo/QnS8LF4K75DOhMlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312390;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=1GA7uCeI2EL32Ep7oyeTvo8wYTeTILDOYdU+GNd4uO4=;
	b=Clk8YDBXdXNjVpUnj0EZYHPhks2z84I+sEXESQKcN05NE5zwMGPHEbrXtm0w4aEQnJY2
	 Vhy0+ue0cVN6RRnKUJKJVIvgAZZG9O+subxoE+XUkZakpF+D8CcujI7ujwlLUR5MEyJoX
	 9HwtIrTc6aU9rEROoXz+c9zi8qggqSz4pqw79mAXQRhA138FYRJLc+DNd0QKYNx67Oa5V
	 ywbdkRckp+aU84QRHEqZUd99cLGxAAtJBlXQItbMyfbkFSjINRSaqfNkqRUr3LQ2SXtRP
	 pTAHyl7E0OiDIABOFuCs0FHHkeYy5Un/sK9Q1BA3dup3Zeo7tv16tE3JSQC6NqF/MGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 56538606A69D;
	Tue, 15 Dec 2026 05:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56538606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=1GA7uCeI2E
	L32Ep7oyeTvo8wYTeTILDOYdU+GNd4uO4=; b=Yw5cPGaid5ThDFLgXrdrzH+B/U
	XD8GBgU4H5IzFyaZOf91mr8uvMEj/qnX5ZgP963BiaWUlghnITEfifSQhr4PewX+
	J4Z7hwRdV/p9h/kTx8FHzpWMKWf7AMwvF+SaQ8nK3xyN33FYVkRW6si9Lay3SWm4
	65ZmHtWTs31yahrjM=
Received: from stu.xidian.edu.cn (unknown [113.200.174.75])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkC22pCAzyBrZRRLAA--.55223S2;
	Tue, 15 Dec 2026 13:26:24 +0800 (CST)
From: Xincheng Wang <26031212453@stu.xidian.edu.cn>
To: Dave Penkler <dpenkler@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>
Subject: [PATCH] gpib: keep the autospoll wait condition non-blocking
Date: Tue, 15 Dec 2026 13:26:24 +0800
Message-Id: <20261215052624.37346-1-26031212453@stu.xidian.edu.cn>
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
X-CM-TRANSID:BbQMCkC22pCAzyBrZRRLAA--.55223S2
X-Coremail-Antispam: 1UD129KBjvJXoWxZr1rJw4kJrWrJw47try7KFg_yoW5ArWDpF
	47WF13KFyDKFW7XFWUX3W7ur45Aas7WayUG39rGa4Y9FnxArWFyFWDXa45CryUArWDAr40
	yFyxKr409a1rZ3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9vb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r
	17McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r4rMxAIw28IcxkI7VAKI48JMxC20s
	026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_
	JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14
	v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xva
	j40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JV
	W8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU8uHq7UUUUU==
X-CM-SenderInfo: yswqjiqsrskkut6v33wo0lvxldqovvfxof0/1tbiAgUIBWsgA2BfPQACsC

The wait condition in autospoll_thread() takes big_gpib_mutex.
The wait loop can evaluate the condition with the task already in
TASK_INTERRUPTIBLE, leading to the following diagnostic:

  do not call blocking ops when !TASK_RUNNING; state=1
  WARNING: kernel/sched/core.c:9187 at __might_sleep+0xea/0x150
  Call Trace:
   __mutex_lock+0xdf/0x1f30
   autospoll_wait_should_wake_up+0x24/0x160
   autospoll_thread+0x283/0x410

Use a non-blocking check in the wait condition. Make master a bool
so that READ_ONCE() can access it independently. Recheck the state
under big_gpib_mutex and consume the SRQ bit only there.

The fix was compile-tested on x86-64 with W=1 on Linux 7.3.1.
No runtime test of the fix was performed.

Fixes: 9dde4559e939 ("staging: gpib: Add GPIB common core driver")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Xincheng Wang <26031212453@stu.xidian.edu.cn>
---
 drivers/gpib/common/iblib.c       | 17 ++++++-----------
 drivers/gpib/include/gpib_types.h |  2 +-
 2 files changed, 7 insertions(+), 12 deletions(-)

diff --git a/drivers/gpib/common/iblib.c b/drivers/gpib/common/iblib.c
index 511e1d61c..78650dcdd 100644
--- a/drivers/gpib/common/iblib.c
+++ b/drivers/gpib/common/iblib.c
@@ -148,18 +148,11 @@ int ibgts(struct gpib_board *board)
 	return retval;
 }
 
-static int autospoll_wait_should_wake_up(struct gpib_board *board)
+static bool autospoll_wait_should_wake_up(struct gpib_board *board)
 {
-	int retval;
-
-	mutex_lock(&board->big_gpib_mutex);
-
-	retval = board->master && board->autospollers > 0 &&
+	return READ_ONCE(board->master) && READ_ONCE(board->autospollers) > 0 &&
 		!atomic_read(&board->stuck_srq) &&
-		test_and_clear_bit(SRQI_NUM, &board->status);
-
-	mutex_unlock(&board->big_gpib_mutex);
-	return retval;
+		test_bit(SRQI_NUM, &board->status);
 }
 
 static int autospoll_thread(void *board_void)
@@ -179,7 +172,9 @@ static int autospoll_thread(void *board_void)
 
 		mutex_lock(&board->big_gpib_mutex);
 		/* make sure we are still good after we have lock */
-		if (board->autospollers <= 0 || board->master == 0) {
+		if (board->autospollers <= 0 || !board->master ||
+		    atomic_read(&board->stuck_srq) ||
+		    !test_and_clear_bit(SRQI_NUM, &board->status)) {
 			mutex_unlock(&board->big_gpib_mutex);
 			continue;
 		}
diff --git a/drivers/gpib/include/gpib_types.h b/drivers/gpib/include/gpib_types.h
index 28b73157f..335c75ddd 100644
--- a/drivers/gpib/include/gpib_types.h
+++ b/drivers/gpib/include/gpib_types.h
@@ -318,7 +318,7 @@ struct gpib_board {
 	atomic_t stuck_srq;
 	struct gpib_board_config config;
 	/* Flag that indicates whether board is system controller of the bus */
-	unsigned master : 1;
+	bool master;
 	/* individual status bit */
 	unsigned ist : 1;
 	/*
-- 
2.34.1

