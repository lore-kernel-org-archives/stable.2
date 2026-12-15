Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336710;
	b=bd6W011kr4xWi/MQVwylVUEA3a61mZiQNtyxB7djEKQa820JZQl3XpuO2FX0v074pG3o
	 NkcfTKzxnQkzXVHdA1e6OYwsdstsAscudgqnlRvhIYETFw3+m37hLLd6DQKetofncyCem
	 SYhyspIeZAjfNtT94rF+H5IbP5P2oBbuVZ450fgTd3VJ5bbqKMeyT9sf29orVIs1/5AI/
	 lXZm/lxzyUaJAB0LLl5Jh3GHROLhEtkZeep2bz5b/YBpXvjzKgsV7OjpnBbPM5mBM1E/M
	 kuYv+oLhf2w6Dec8Ama1CT+/pX7O+KqOKG5rFIsm8oi7Tod97tZLWP+pgSZ+BcaUZhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336710;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UjjAof4AjQvEH0eOs87RB7fn+CvleExVsiCvta9I84w=;
	b=vvTmfLJInnxxA5L++23yDLZAmIjY6z66aVxzHgSlj5iyi5PHHMacL+HJZsNamtrN/0k7
	 lbcNH2pbaPt/Oai/WEUdDqtpBXTBtecqc+9mT8jkq0FeE+08pOLtF0K+CQPg2PnDl5rmD
	 wok1rJ6yrKvoFtKbTxLmcooVRejBMMRB9DvOMO+badmFLjU/J5GvdMMdPyFx+rCl+AkRL
	 HIqGEOzsNtD0Tp1UOqEqdT3F+Bx5e1M/sOojpEAr8UxrJZITdNWhe+dd3uNLLEtPZ5WCZ
	 xtKZIZCN5WLevckjAF7m5ZOv0S2HLlrSE4kwSPDHYCTFqX/ZWrZRla/iL2CFOSBS86w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=mVj0iTwv;
	arc=none smtp.remote-ip=115.124.28.218
Received: from out28-218.mail.aliyun.com (out28-218.mail.aliyun.com [115.124.28.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4495A606A329;
	Tue, 15 Dec 2026 12:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4495A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=mVj0iTwv
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797336698; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=UjjAof4AjQvEH0eOs87RB7fn+CvleExVsiCvta9I84w=;
	b=mVj0iTwvujBTNOKdTzbljvfQldxLVwkNxsZYYU5L1b2ke/IY1ejVpka8q8ZvvwaqXa6DKFIKfGdoDe2EsxODre+a+k/hA70VsAOFRzik7v5Qu3Bu5nB7i93Iz61yeTmVcWAoOpExKmLzFlBohB7axIsI9eoZNvw78SUB1+jFkis=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07858293|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00637078-0.000985139-0.992644;FP=4573079584829425314|8|2|7|0|-1|-1|-1;HT=maildocker-contentspam033037028158;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kOTaBlK_1797336697;
Received: from localhost(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kOTaBlK_1797336697 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 20:11:37 +0800
From: Guo Zihao <guozh23@xiaopeng.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Andreas Larsson <andreas@gaisler.com>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] gpio: grgpio: reject irqmap values outside the uirqs array
Date: Tue, 15 Dec 2026 20:11:36 +0800
Message-ID: <20261215121136.1731486-2-guozh23@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261215121136.1731486-1-guozh23@xiaopeng.com>
References: <20261214082312.3537528-1-guozh23@xiaopeng.com>
 <20261215121136.1731486-1-guozh23@xiaopeng.com>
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

grgpio_probe() takes the index of the underlying irq that serves a line
from the irqmap property and stores it in lirq->index, which is used to
index priv->uirqs[].  The previous patch made sure that the property is
long enough to be read; this one bounds the values themselves.

	for (i = 0; i < gc->ngpio; i++) {
		lirq = &priv->lirqs[i];
		lirq->index = irqmap[i];

		if (lirq->index < 0)
			continue;

		ret = platform_get_irq(ofdev, lirq->index);
		if (ret <= 0)
			continue;

		priv->uirqs[lirq->index].uirq = ret;
		atomic_set(&priv->uirqs[lirq->index].refcnt, 0);
	}

uirqs[] holds GRGPIO_MAX_NGPIO (32) entries and the property value is
not bounded.  A value between 32 and 127 passes the "no irq" test and
both assignments write past the end of the array.  grgpio_irq_map(),
which a consumer reaches through gpiod_to_irq(), takes the address of
priv->uirqs[index] as well, so such a value hands it a pointer outside
the array.

A value of 0x100 fails in a different way: lirq->index is an s8, so the
store truncates it to 0 and the line silently moves to the first
underlying irq.

Ignore the values that do not name one of the underlying irqs, and leave
those lines without an irq.

A userspace copy of the probe, given irqmap = <100> for a chip with 32
lines and a platform with interrupt entries to match, is reported by
AddressSanitizer:

  ERROR: AddressSanitizer: heap-buffer-overflow
  WRITE of size 1

uirqs[100] sits 800 bytes into the 256-byte array, and the same input
makes no access outside it once the values are checked.

Fixes: 08ffb2229faf ("gpio: grgpio: Add irq support")
Cc: stable@vger.kernel.org
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
---

v2: No changes to this patch.

 drivers/gpio/gpio-grgpio.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/gpio/gpio-grgpio.c b/drivers/gpio/gpio-grgpio.c
index c2e8abdcc36f..10543f86d252 100644
--- a/drivers/gpio/gpio-grgpio.c
+++ b/drivers/gpio/gpio-grgpio.c
@@ -407,13 +407,17 @@ static int grgpio_probe(struct platform_device *ofdev)
 
 		for (i = 0; i < gc->ngpio; i++) {
 			struct grgpio_lirq *lirq;
+			int index;
 			int ret;
 
 			lirq = &priv->lirqs[i];
-			lirq->index = irqmap[i];
-
-			if (lirq->index < 0)
+			index = irqmap[i];
+			if (index < 0 || index >= GRGPIO_MAX_NGPIO) {
+				lirq->index = -1;
 				continue;
+			}
+
+			lirq->index = index;
 
 			ret = platform_get_irq(ofdev, lirq->index);
 			if (ret <= 0) {
-- 
2.50.1

