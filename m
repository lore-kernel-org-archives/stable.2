Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236604;
	b=isBW+ZveITG4BdfwVWpcOn+h5vmPbDPAlr2cXzOGly7bEmZAyOc2/bW8zTTPxL/NfBNe
	 EebBlmS7FISmi7bnG+JyMMWigkAubEJek55QSToSmb333QorTD14Kfxvj9UL6cNCE6ZDi
	 agT7dJcAAwrbKSrnbOl5lSgIxnnqiYys2ntbeKv+sg5d9jicmcVgrkQ2a8D4OL6F/LzfW
	 9bLjdaGafFJ7hlpwQb0LpwxB4sYDCm4eAIXXTaOr7nVFKVEniUYbV3ZunERdQPcOIf2AM
	 TN6E5HX+P2w1jW+mDCqB4at+Auzzm7gjFa+Hm4OFrb7gJ0adWnFEmvEeVi+CB/aunmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236604;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wiInuE5k+M8dUMa7wdCQlze6b5fhv3jvit4mIWApzmQ=;
	b=IQVA4u+tuKwsa8vffqsZ4QsbwTDYVkAbUV3cZxAWt9bJ/H+3998ex9cILnAKW55voJAq
	 Gw/UE0ww8Tm/6TpRoSWKGgWF7YuPkxW+C/EFwXQ76NmJ55sgeWU+E4zRT72/eeunHs8cI
	 OuwzxUtDsTYOwdJCoo6JDYM3gvg+PPvgaY+CO2vzictNVkHDebLQ2tbolbTqpX6PlmI0Q
	 WRm5nbBVRqku25Dx6mMVInvDoO5yJHo5ahySCd90oo1rCl+UAl2AJvHvHoJgCXvtdgMy0
	 mzGYEQXoFvN1/ejxIl9Jk7waiQd2gaMtug8tmO4WX18aFDhaH/aolHThT3FfdGamVXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=TEiF7mH5;
	arc=none smtp.remote-ip=115.124.28.99
Received: from out28-99.mail.aliyun.com (out28-99.mail.aliyun.com [115.124.28.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3602606A31D;
	Mon, 14 Dec 2026 08:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3602606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=TEiF7mH5
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797236594; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=wiInuE5k+M8dUMa7wdCQlze6b5fhv3jvit4mIWApzmQ=;
	b=TEiF7mH51zuFcwnMXQmywmXLkTlirjCc2PvTp7sbYk9fWdlHkmiA4+/aY0lBVn8CpMmWjp58GYFsdr77ewtAqj+Kzyk5abfY+XOXMmQz2ZlfIr6wrM+DzuqEhWxSBBDQjN5mfjL3OKOy2hBIxlRHKPC/Tu9a4pPR4jhJ87W5RCU=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07719088|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.0061563-0.00101026-0.992833;FP=4573061992634992290|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033071069091;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kNLEjkd_1797236593;
Received: from localhost(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kNLEjkd_1797236593 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 16:23:14 +0800
From: Guo Zihao <guozh23@xiaopeng.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Andreas Larsson <andreas@gaisler.com>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] gpio: grgpio: reject irqmap values outside the uirqs array
Date: Mon, 14 Dec 2026 16:23:12 +0800
Message-ID: <20261214082312.3537528-2-guozh23@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214082312.3537528-1-guozh23@xiaopeng.com>
References: <20261214082312.3537528-1-guozh23@xiaopeng.com>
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
 drivers/gpio/gpio-grgpio.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/gpio/gpio-grgpio.c b/drivers/gpio/gpio-grgpio.c
index 82d9c70fd563..b9d308ccd83d 100644
--- a/drivers/gpio/gpio-grgpio.c
+++ b/drivers/gpio/gpio-grgpio.c
@@ -408,13 +408,17 @@ static int grgpio_probe(struct platform_device *ofdev)
 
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

