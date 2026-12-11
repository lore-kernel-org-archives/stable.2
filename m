Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016822;
	b=5KQv1fyymQetYlEYegI52xTqYJkZLBGHmlf5YclUdoVtKAbkCkYa2ZPQ6SXmiOc9UGsV
	 WQc7BGzuMtvGof9g2qo1lqPTHUF3CB4Jbyh3uCJYKT/loUsK4v/3d7Sx7TVlW21dcqvCX
	 Yz5zFYcN/7RhYRe/wa8eG5EO+3ypVklsJLhqPyJcDwlNySrHRF62B1b5k1fAbjqlaFCi3
	 hoVifzsQ5Z7T78YV0iI316J3XcxWpCg6dl8j4c3pDuKnE4NM6ugGcqKvdQexa7cHQA3kz
	 gjMq74HG3+s5U6btmD7NhD355ubANqx4yzzN42AsG12OagvU9SJBdKD/qGhxqHs+Eig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016822;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=PG+pE1FZqLhPCXMoxYsKYuBog1BVyPWQyQzVEsHF69I=;
	b=inIyiCb0OiXuCiDJwbrvFZnWvnw3R1kkO1cOl/tIydsBsIls0yq53shT+6CnBoiXr2dV
	 Thg1SoickbG/8ziGfG9wLWGDBDMlbTD+KSI8NqGIduogqLq1NCHI+3hVtvdFLl3o/voyQ
	 ibQmkrTM64qkJdUQpnsLhdcfDDRYP1jRDKWHtoTdDIImXj7jee9AKv6kHnaNVCI+iliLa
	 33oJMC+SyLbsuc349fXYN6Xg2nzdeL2kfsqCocrk3JKnHAu1h9bvsyvqOx62Ju75aAiVP
	 zWxUunPhCDoq1bpj0emeunod3C7T+Ec1NEzEbcAPrchclj34hno98lAmCR6sYnIOF1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=CUJKtov9;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1FDE606A325;
	Fri, 11 Dec 2026 19:20:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1FDE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=CUJKtov9
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a2bfeb2;
	Sat, 12 Dec 2026 03:20:17 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>,
	linux-wireless@vger.kernel.org,
	ath12k@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] wifi: ath12k: init userpd completions before enabling IRQs
Date: Sat, 12 Dec 2026 03:20:14 +0800
Message-ID: <20261211192015.2236521-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2668c8d7e03a1kunm985640ddec722
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGU9DVksaQ01NSxpLSh1JS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=CUJKtov9FvvWgsQWZUxSB+NW2rJKkqSuPPrvp0go1XcJzix8JjPuO75REQ9WjUKpyra9jef4sdGODU1fxrP8rJBt4P09DD4NJ27k/IgQGybzGA5bUrNr8SU4GsvvJAREcdv5L4IBzyr9ljUdytS4Ef3fCazC6IqKVJTOCm1Sr8U=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=PG+pE1FZqLhPCXMoxYsKYuBog1BVyPWQyQzVEsHF69I=;
	h=date:mime-version:subject:message-id:from;

ath12k_ahb_config_rproc_irq() requests the three UserPD threaded
interrupts in a loop and initializes ab_ahb->userpd_spawned,
userpd_ready and userpd_stopped only after the loop. The interrupt is
enabled from inside devm_request_threaded_irq(), before it returns, and
ath12k_userpd_irq_handler() calls complete() on these completions. The
ath12k_ahb object is zeroed by kzalloc(), so an interrupt that arrives in
that window calls complete() on a completion whose wait.lock and
task_list have not been initialized. That reports a non-static lockdep
key and then dereferences an invalid list entry through
swake_up_locked().

Move the three init_completion() calls ahead of the request loop so the
completions are initialized before the handler can run.

A reproducer is available privately on request.

Fixes: f73e089745a000b6eb99457f71b47dc862ab221a ("wifi: ath12k: Register various userPD interrupts and save SMEM entries")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Tested on v7.3 (x86_64, KASAN and lockdep) with the v7.3 ath12k
sources built out of tree. The window was widened with a kretprobe
that holds each devm_request_threaded_irq() return for one second,
and the interrupt was injected with generic_handle_irq(): the
unmodified module then reports a non-static lockdep key and a KASAN
out-of-bounds read in complete(); with this patch applied, the same
run shows neither. The changed object builds with no new warnings
(default and W=1) and checkpatch --strict is clean. On master the
patch applies and passes checkpatch; it was not built there.

 drivers/net/wireless/ath/ath12k/ahb.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/ahb.c b/drivers/net/wireless/ath/ath12k/ahb.c
index e5bbfca2b2ac..5c8989825dc6 100644
--- a/drivers/net/wireless/ath/ath12k/ahb.c
+++ b/drivers/net/wireless/ath/ath12k/ahb.c
@@ -816,6 +816,10 @@ static int ath12k_ahb_config_rproc_irq(struct ath12k_base *ab)
 	int i, ret;
 	char *upd_irq_name;
 
+	init_completion(&ab_ahb->userpd_spawned);
+	init_completion(&ab_ahb->userpd_ready);
+	init_completion(&ab_ahb->userpd_stopped);
+
 	for (i = 0; i < ATH12K_USERPD_MAX_IRQ; i++) {
 		ab_ahb->userpd_irq_num[i] = platform_get_irq_byname(ab->pdev,
 								    ath12k_userpd_irq[i]);
@@ -851,9 +855,6 @@ static int ath12k_ahb_config_rproc_irq(struct ath12k_base *ab)
 		return dev_err_probe(&ab->pdev->dev, PTR_ERR(ab_ahb->stop_state),
 				     "Failed to acquire stop state\n");
 
-	init_completion(&ab_ahb->userpd_spawned);
-	init_completion(&ab_ahb->userpd_ready);
-	init_completion(&ab_ahb->userpd_stopped);
 	return 0;
 }
 
-- 
2.43.0

