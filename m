Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402458;
	b=ZcB/3lYx9FbNELFSfAzYu8s6PfYwIUugPpyfiRiDXdIxwqVaEre9M/bs0uduzNVc0Pnz
	 Zv0C5qwoO3FmNqY4hKDjRmW4u1p53emfkRY4jkF8p3/5ziW+Q6vQCYqNbP1BHJffQhLJN
	 JDhVP3bQMPQ9GI6jquSiKYO47SlmmLZMtaPiFzGHpQF0tjyufBGp2OGQuflaIbC8HHKVH
	 aiQCq9thEz6X/ElbovTLi96Z7IsSf8jbHKfuRNh4Jg0WjkAhf6AJY0L97y+ZIv4Gawcrm
	 bWs2wvN+R5JfQmwLa4PzSVhSb+PxUOX5FqJBGPz+Or4AputZFcoU7WgVGH0uEvOFoLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402458;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=PspRppQXze7hHGGFSnd8MbAe/en9FML0kVAjxE0U0Mw=;
	b=tsWdagz9/+4062/XXcZQzG3DIWPBVGOzm+voXJD+jY5jyPUpjUnvvYnFCkRFfGZABwcp
	 pUFmu8/2cI7UBzGgaidEuKk2SSlX+Ibm3uKca06ck6wuqUY2dB8ZelCdQehlbbmbrryir
	 6steHLx8pEe4Cz6IsIY1k+ICUlcc47e5rbfYNRgC9slaNFQJjZTs7TkgYwzcxYVueX3dP
	 44QTf+vrpsvvHtMHopqwp1nBMCW3Fs1rPKM6Zy87ypkiGsqusnFyQpmzFaO8wF5JBI+o4
	 morApfyXdSozz28NBVsmwWYcvOtIcmZAx/g+Jf5OJKb7UYcBhA8zMEZPsq2VppVtujw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 945A3606A31D;
	Wed, 16 Dec 2026 06:27:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 945A3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=PspRppQXze
	7hHGGFSnd8MbAe/en9FML0kVAjxE0U0Mw=; b=lEnO59LGJMsoARAVMC60iGfAq8
	CfX29y3RDYP3smdDKC3c8gLPFMnzD1GmB42bg0YaO+ncS1oIM6YAL6ENrZzVtEUE
	60lns1OK3JcBz7TqDp3PhSnUXhgCLRs7Wm0kPzmICUI7Tl7+kOw6Jui5UW1FEhAP
	Pj3o8GKNvgHolYekI=
Received: from localhost.localdomain (unknown [113.200.174.23])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkDmDZQvLyJrE1hXAA--.1992S2;
	Wed, 16 Dec 2026 14:27:09 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Elad Nachman <eladv6@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH] net: marvell: prestera: Destroy the software FIB cache only once
Date: Wed, 16 Dec 2026 14:25:49 +0800
Message-Id: <20261216062550.2959-1-23159100078@stu.xidian.edu.cn>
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
X-CM-TRANSID:BbQMCkDmDZQvLyJrE1hXAA--.1992S2
X-Coremail-Antispam: 1UD129KBjvJXoW7tr1xKF1ftr48Cr4fAry5Jwb_yoW8WFy7pF
	W0yFyayry7tw48A39rJ3y7AF1Fqa98XrWUKF4kAw4fZa1kKr9rAFyUuFn7uFnIyr4rXry2
	vr4Yy34DurnxJw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPF14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr
	1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40E
	FcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr
	0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8v
	x2IErcIFxwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4
	vE14v_GF1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG
	67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MI
	IYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E
	14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJV
	W8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjfUnOJ5
	UUUUU
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAQUJCWshUwF8rwAAsP

KASAN reported a use-after-free in prestera_router_fini() during
QEMU fuzzing. The free trace points to prestera_k_arb_abort(), which
already frees the entries and destroys kern_fib_cache_ht.

Remove the second call to destroy the table from prestera_router_fini().
Keep the cleanup in prestera_router_init() since its error path does
not call prestera_k_arb_abort().
AI assisted with review and drafting. Compile-tested on x86_64 only.

Link: https://lore.kernel.org/r/178952253180.22033.10137454952622538480@kernel.org
Fixes: 333fe4d033fa ("net: marvell: prestera: Add strict cleanup of fib arbiter")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
 drivers/net/ethernet/marvell/prestera/prestera_router.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/net/ethernet/marvell/prestera/prestera_router.c b/drivers/net/ethernet/marvell/prestera/prestera_router.c
index 0c4f462baa6ef44deea97236b8c8066a0becc4f0..5d958e0737c7390a99c6d84e97cc1eaeac4cd3e8 100644
--- a/drivers/net/ethernet/marvell/prestera/prestera_router.c
+++ b/drivers/net/ethernet/marvell/prestera/prestera_router.c
@@ -1636,7 +1636,6 @@ void prestera_router_fini(struct prestera_switch *sw)
 	prestera_k_arb_abort(sw);
 
 	kfree(sw->router->nhgrp_hw_state_cache);
-	rhashtable_destroy(&sw->router->kern_fib_cache_ht);
 	prestera_router_hw_fini(sw);
 	kfree(sw->router);
 	sw->router = NULL;
-- 
2.34.1

