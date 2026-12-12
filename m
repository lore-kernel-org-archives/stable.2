Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047275;
	b=wodbIptm+Me0yP5vJwDsztNNeR8PEpuINejAopK3CGfWGbFiVqR6SfqN6za/o9X+iCni
	 eKU27wqPID9MAE+4jYmy1iGsuuctTDbCpfvz+VKWkO5SIkBgxjehxg3gcOrCwdI+xx3pd
	 KWpzA0iZ82QnseiUk5LiDY3acrfl+BV00Yi4CvSwo+n0y/LouURUmumds0BVQJMUUHF+9
	 xwv1JPBnrszOnzHsvLZ+ocHYZzHhmA/Yq0Yn01X5zzAxHluc3lkDkZXJ2/QVjHO4MvGF8
	 AK5nHcn4AOQGIqAKQhqHi6l04vb/yrrzPdYcFu8tUfnwyK8GAwm8mySPtLbdjPji2jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047275;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=O8rdD/7aJjx87sfKwp/fZuwxG8/3exyuMvzCBrLZcnM=;
	b=E2P60FIL+aKYc4zsJg3sBcCUqsbCTFGfnAASZaxiyREyUOGCK/TqZQD0Kw2n+XpdX3Pz
	 3jqLP3z+EX+TnNWQWlRJBDv6luxHlMIl3Qora+sdHUzP0mo/TNtJ8AgqLihv8NJ1csvwc
	 5+SS3fSnWeiWQ7C1Y5ab2iOF3Ak593j3E32wCVF+jdacMVoJjzIsg+AdjhogtWPHSM9D/
	 J99KidwnE+ZU6Npsy6cRn2rgia4yxsV3grPO/ivkID8Hci5hp1lvmHQTgbz7cWkXE1YfE
	 eusg8BPRe9ob2mIG3YR88HPPTMKg5ko6QCFlitgbRn5tr+3Ff3Cq3R62YSz9MUagT0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Lt4ky0sx;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DFBA606A31A;
	Sat, 12 Dec 2026 03:47:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DFBA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Lt4ky0sx
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a97449a;
	Sat, 12 Dec 2026 11:47:51 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Ard Biesheuvel <ardb@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	linux-i2c@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] i2c: synquacer: initialize completion before requesting IRQ
Date: Sat, 12 Dec 2026 11:47:49 +0800
Message-ID: <20261212034750.2883173-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2685d411903a1kunm9e20f208100897
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQxlDVkMdShhOS0NCTR8YGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Lt4ky0sxDPEvR3uBLQyHxzHtTS2R8VvjEz09ClVoYks24pVS/YQz2YNBhmFKEFcLMIDjwCplruhjzwDK6fYy3//OjxdJRz4QwVL1B+i4tLeKx3n9qCB0mUuJHBqupQvvv29fMyDsbQQIOj8iNfpLCEFpE/UesojhbMUZD21rURM=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=O8rdD/7aJjx87sfKwp/fZuwxG8/3exyuMvzCBrLZcnM=;
	h=date:mime-version:subject:message-id:from;

synquacer_i2c_probe() registers synquacer_i2c_isr() with devm_request_irq()
at drivers/i2c/busses/i2c-synquacer.c:576 and initializes
i2c->completion only at :589. i2c comes from a zero-initializing devm
allocation at :542, so completion.wait.task_list is {NULL, NULL} while the
handler is already reachable.

synquacer_i2c_hw_init() is called at :596 and writes BCR at :245, after
both. An interrupt delivered in that window makes synquacer_i2c_isr()
(:357) read a BCR with MSS clear and take the arbitration-lost branch at
:374 into synquacer_i2c_stop() (:177), which calls
complete(&i2c->completion) at :195. swake_up_locked() treats the zeroed
list as non-empty, derives a list entry from NULL and passes it to
try_to_wake_up(), which faults:

  BUG: KASAN: out-of-bounds in complete+0x5f/0xe0
  Read of size 8 at addr fffffffffffffff8 by task repro/79
  Call Trace:
   <TASK>
   complete+0x5f/0xe0
   synquacer_i2c_isr+0x129/0x5c0 [i2c_synquacer]
   __handle_irq_event_percpu+0x115/0x430
   handle_irq_event+0x59/0xc0
   </TASK>

Initialize i2c->state, i2c->dev and i2c->completion before the handler is
registered. All three are plain assignments and initialization that do not
depend on anything done after devm_request_irq(). No failure path changes:
none of the three needs to be undone when a later step fails.

Fixes: 0d676a6c439028b046610f7593f4ddb62680f1fb ("i2c: add support for Socionext SynQuacer I2C controller")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on a v7.3 KASAN + lockdep test kernel (c03c1a14507d), driver built
out of tree as a module and bound to a stub platform device whose virtual
IRQ line is driven every 20 ms, with a kretprobe holding the return of
devm_request_threaded_irq(), the call devm_request_irq() expands to, for
1000 ms. Seven runs (six archived plus one verification run) with the
unmodified module each reported the KASAN out-of-bounds above; with this
change the same stimulus produced no report and no fault, and probe
completed. The module builds without new warnings at W=1. On master
b3b75d4f18c4 this change applies and checkpatch --strict is clean; it was
not booted on master.

 drivers/i2c/busses/i2c-synquacer.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/i2c/busses/i2c-synquacer.c b/drivers/i2c/busses/i2c-synquacer.c
index b34dd9b5c793..e5e4e162f6c7 100644
--- a/drivers/i2c/busses/i2c-synquacer.c
+++ b/drivers/i2c/busses/i2c-synquacer.c
@@ -573,20 +573,21 @@ static int synquacer_i2c_probe(struct platform_device *pdev)
 	if (i2c->irq < 0)
 		return i2c->irq;
 
+	i2c->state = STATE_IDLE;
+	i2c->dev = &pdev->dev;
+	init_completion(&i2c->completion);
+
 	ret = devm_request_irq(&pdev->dev, i2c->irq, synquacer_i2c_isr,
 			       0, dev_name(&pdev->dev), i2c);
 	if (ret < 0)
 		return ret;
 
-	i2c->state = STATE_IDLE;
-	i2c->dev = &pdev->dev;
 	i2c->adapter = synquacer_i2c_ops;
 	i2c_set_adapdata(&i2c->adapter, i2c);
 	i2c->adapter.dev.parent = &pdev->dev;
 	i2c->adapter.dev.of_node = pdev->dev.of_node;
 	ACPI_COMPANION_SET(&i2c->adapter.dev, ACPI_COMPANION(&pdev->dev));
 	i2c->adapter.nr = pdev->id;
-	init_completion(&i2c->completion);
 
 	if (bus_speed < I2C_MAX_FAST_MODE_FREQ)
 		i2c->speed_khz = SYNQUACER_I2C_SPEED_SM;
