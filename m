Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995678;
	b=VApcUufkAyyhY362VHOX1FswN6t3JwZBdCu9S4GCRD1wMrSayrB7HrnAoB5DaCOWJ9HN
	 l3XIbXRgyrewlXeh7aQ1RafNRe99ns3I1+ks0fggBWh61zxe35K6CkT5Wd3rOIdx1u5b5
	 KjA80qmzbsQv9tFn4hbjlFDxY/zoAvEL3lDSTr8dP09Z5JpKiD/J+bciT7oFLW46eQHXj
	 ER/01fcQb9H8DplYbeBOlhVEfeuPdpdNoXqJD84uNS4jJIJbfnXBq3XXa5CmBmBcZ3H5X
	 Hn7pQH55iJ3HOl8FyJO9BQSlSMzQOZgE6nXedw3nw9h8btb45dJagtXwHvEFcE2Va1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995678;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=5tvhNJ84kjtpz4z9q0Gz3Rp94ZcL2v35CRfYpddPFoI=;
	b=fhyeu+1vRjdDJZyV8N8Ehtl9ZG0M2XElvmo//bPyTGuvXmc0ick5fCyO9FYxzA5oCTw6
	 8O4ziYscj44fttRLo7B6rcjGC5IrpMaMuTpespFtgp1h/3Iuwfy4+PECJMyxQQAOeLJGa
	 K95CDLTH7dtVy5fQChIYQgEXRaJ1FkR+xVdE96sbzcD606NzLCEInnltMDJcpweYGm1Gw
	 8/53hjBrGOEuZneaUul0Km9E0Z2EGZCrnp34Od9pAR7RyXkH9Cgc+44gO0NaTrt8GCEtj
	 c6PKfRTnh58hQ3GOg9Z3M8M6SyUTRO13lPpjKkaC4zBOHX2WfnEWevqJtMdCl2A787g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="Ab/ZCSaq";
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC80606A695;
	Fri, 11 Dec 2026 13:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBC80606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Ab/ZCSaq
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709d029bb;
	Fri, 11 Dec 2026 21:27:50 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-gpio@vger.kernel.org
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] gpio: mt7621: install chained handler after probing the banks
Date: Fri, 11 Dec 2026 21:27:48 +0800
Message-ID: <20261211132749.1379614-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26549e33203a1kunm9bbb8584def0e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSh8ZVhoYTBpNGkNJTEoaTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Ab/ZCSaq3Cfn8oe0SRCYbip1y+I3j2IlrNqagn9mfmRLJ/Cpah1VgGN7nmpRFU/7RWd0VrRT1/binTtaNRpECBHLH+BSCFeHlM4/s78SqGZq6ausj3IrljmEwR6HY8Qd5KCeOjQKHZo0JOO/sKHVU8GWrNW9x4EHEPp+xWGkLIU=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=5tvhNJ84kjtpz4z9q0Gz3Rp94ZcL2v35CRfYpddPFoI=;
	h=date:mime-version:subject:message-id:from;

mt7621_gpio_probe() installs mt7621_gpio_irq_handler as the chained
handler of the parent interrupt before mt7621_gpio_bank_probe() fills
in bank->parent_priv for the three banks. If the parent interrupt
fires in that window, mt7621_gpio_irq_bank_handler() dereferences the
NULL parent_priv and the kernel crashes in hardirq context.

Keep creating the IRQ domain before the GPIO chips are registered,
but install the chained handler only after all banks have been
initialized.

The crash seen when the parent interrupt arrives during the window:

 BUG: KASAN: null-ptr-deref in mt7621_gpio_irq_handler+0x95/0x2a0
 Read of size 8 at addr 0000000000000010 by task swapper/1
 Call Trace:
  <IRQ>
  kasan_report+0x96/0xd0
  mt7621_gpio_irq_handler+0x95/0x2a0 [gpio_mt7621_ev]
  handle_irq_desc+0x60/0x80
  irq_work_single+0x94/0x110

Fixes: 0e024f58291d ("gpio: mt7621: be sure IRQ domain is created before exposing GPIO chips")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/gpio/gpio-mt7621.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

Tested on a v7.3 kernel (x86_64, KASAN + LOCKDEP) with the unmodified
driver built as a module and bound to a stub platform device (virtual
parent IRQ, memmap register page). Injecting the parent interrupt
between irq_set_chained_handler_and_data() and the bank setup
dereferences the NULL parent_priv in mt7621_gpio_irq_bank_handler()
(3/3 runs); with this change applied all three banks are initialized
before the handler is installed and the same PoC produces no warning.
Both builds are clean with W=1; checkpatch --strict passes.

diff --git a/drivers/gpio/gpio-mt7621.c b/drivers/gpio/gpio-mt7621.c
index e6a7f98656c8..2220649a7c18 100644
--- a/drivers/gpio/gpio-mt7621.c
+++ b/drivers/gpio/gpio-mt7621.c
@@ -359,10 +359,6 @@ mt7621_gpio_irq_setup(struct platform_device *pdev,
 		return -ENXIO;
 	}
 
-	irq_set_chained_handler_and_data(priv->gpio_irq,
-					 mt7621_gpio_irq_handler, priv);
-	irq_set_status_flags(priv->gpio_irq, IRQ_DISABLE_UNLAZY);
-
 	return 0;
 }
 
@@ -482,6 +478,12 @@ mt7621_gpio_probe(struct platform_device *pdev)
 			return ret;
 	}
 
+	if (mtk->gpio_irq > 0) {
+		irq_set_chained_handler_and_data(mtk->gpio_irq,
+						 mt7621_gpio_irq_handler, mtk);
+		irq_set_status_flags(mtk->gpio_irq, IRQ_DISABLE_UNLAZY);
+	}
+
 	return 0;
 }
 
