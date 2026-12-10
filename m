Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872904;
	b=2M7egI/6cC2VD7TdNln02KphCcd7VOSggliB3ralg1vNBHAlpsNq8Ll4AJlk1clpAVPX
	 txAwHtrIJZwmH1X4/3lL+C9fZfeI0sQ9+ptyc2MGaHRNWst8t9yaDmamxkiHnN/UVsyeh
	 oIXkHggW390cZqhL5EkFZ8QPxWIMSSN0P76IJ1GIQWHT2Y6kAjzZ4yJuRynJQUN2xbgZ+
	 tdwq6JL9jfFXnB7TzNfeE3uE8JXtm5YpguNDUrdetcTbTaNQUQijQW0COfA1afPIW5gqY
	 C88NuyIrPBh8MLQPU1vPww2gA/ReQQ4eFduJAHsxHNlPze6mBjFs8OKXAWCrbhUzbtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872904;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=YbzvXjQjbwdpC+70KvP9YyIRT/URD/ZXMEEydTAv9Mw=;
	b=XWQEAMZa4IJUKShXlMS1vUhhsdLCbj/oKzKC9Yc7vJabyzVkq8jjJ02blgUJZ6hXC+f9
	 4S/Y4ogzbOWH8wyx2pu1W6iUQ2AVo69DjpS0opWAwYYqtYPNbqzIUWJxcW77BMa7Psfgh
	 J1jIf2fwahBLCRK3Qoo3ZErZ89+/6Zhe6S3tir0Mz48BMzQyk48+//zgDlCDOl0jXqpex
	 o+tjhcEYPArBEnc6xkEUwZ4uRhzE4TNLvzrnM/mQHdXNZbz5kMuH516q6FznuAretIjxz
	 A1T7h/RmU6G6fFhqfqIiVLyxg3hZig33n2+SuccqBw2Gzosa1Ry33PZh1C1kLfRxVfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=T1w0vFzA;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4287606A31A;
	Thu, 10 Dec 2026 03:21:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4287606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=T1w0vFzA
Received: from PC-202605011814.localdomain (unknown [58.241.16.34])
	by smtp.qiye.163.com (Hmail) with ESMTP id 706353809;
	Thu, 10 Dec 2026 11:21:38 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Lee Jones <lee@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Samuel Ortiz <sameo@linux.intel.com>,
	Milo Kim <Milo.Kim@ti.com>,
	runyu.xiao@seu.edu.cn,
	jianhao.xu@seu.edu.cn,
	stable@vger.kernel.org,
	Siying Cheng <chengsiying@seu.edu.cn>,
	Xiaohan Li <xiaohan-li@foxmail.com>
Subject: [PATCH] mfd: lp8788: Free IRQ with the registered dev_id
Date: Thu, 10 Dec 2026 12:21:11 +0900
Message-Id: <20261210032111.360429-1-runyu.xiao@seu.edu.cn>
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
X-HM-Tid: 0aa25df8874003a1kunm030d18c3726a3
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSk8eVhoZSR9NSBhISUkdTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJT0pVSk1VSE9ZV1kWGg8SFR0UWUFZT0tIVUpLSEpPSE
	xVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=T1w0vFzAUR5jOxkObk2WTfiY0BwPALRSievtZ4mttahPZedcOKuxP93M8Ht85WaKgav0lol+FRESmLfvQ1/A9tw5aGPLo1T8ZfnfDzCq7zsyK68zVQW/S4Fg/F2OLaUAyVr+z/Jsg/HfwFpSBXkC+Q7MgVhwA8MGaMM1lAvJN+c=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=YbzvXjQjbwdpC+70KvP9YyIRT/URD/ZXMEEydTAv9Mw=;
	h=date:mime-version:subject:message-id:from;

lp8788_irq_init() passes the struct lp8788_irq_data pointer (irqd) as
the dev_id cookie to request_threaded_irq() and stores it as host_data
on the IRQ domain. However, lp8788_irq_exit() calls free_irq(lp->irq,
lp->irqdm), passing the struct irq_domain pointer instead of irqd.

Because the dev_id cookie does not match, free_irq() warns about freeing
an already-free IRQ and leaves the threaded IRQ handler active while
lp8788_remove() or the mfd_add_devices() error path in lp8788_probe()
destroys the IRQ domain and devres frees irqd, regmap, and lp. A
subsequent interrupt can then cause a use-after-free in
lp8788_irq_handler().

Pass lp->irqdm->host_data (with a NULL check on lp->irqdm) to free_irq()
so the handler is properly unregistered and synchronized before removing
the IRQ domain.

Fixes: eea6b7cc53aa ("mfd: Add lp8788 mfd driver")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Co-developed-by: Siying Cheng <chengsiying@seu.edu.cn>
Signed-off-by: Siying Cheng <chengsiying@seu.edu.cn>
Co-developed-by: Xiaohan Li <xiaohan-li@foxmail.com>
Signed-off-by: Xiaohan Li <xiaohan-li@foxmail.com>
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
 drivers/mfd/lp8788-irq.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/mfd/lp8788-irq.c b/drivers/mfd/lp8788-irq.c
index 476bda247ec5..359f4f445b0d 100644
--- a/drivers/mfd/lp8788-irq.c
+++ b/drivers/mfd/lp8788-irq.c
@@ -187,8 +187,9 @@ int lp8788_irq_init(struct lp8788 *lp, int irq)
 
 void lp8788_irq_exit(struct lp8788 *lp)
 {
-	if (lp->irq)
-		free_irq(lp->irq, lp->irqdm);
+	/* The domain's host_data holds the dev_id used to request the IRQ. */
+	if (lp->irq && lp->irqdm)
+		free_irq(lp->irq, lp->irqdm->host_data);
 	if (lp->irqdm)
 		irq_domain_remove(lp->irqdm);
 }
-- 
2.34.1

