Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796530869;
	b=Uh5c/f2CO1vTmfUue87yByyaP3/3ib8c0HgA5R/UKCAn4q7RU/BqxuZGtwkbgZu+gr/4
	 EGf1zBPSpXnO+ebTtKMnGP0BIBvmZ6w6KwqEM2u9c5wuvAD4sq05y3mllu2rFz9gv3FAg
	 1c98iz8EjTX/S/ustmd8J78/Ujhd4mGXiF+8NMVQZK4/C6EHV6XAuG4z4x+WeOVpWc02m
	 b8kIjeFQb/3Kjwnd495GSUvX4cgByVCry7G3UklqZGvz/W8josLi15FpOqvZV8TJWcPQF
	 WLp0eVeoFXyyGCotLr61R1U66X9c0ySh4qmtplzZzvmEdlfLMYj+L6u/kwglFYfsquw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796530869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lguHIDDFiXARP9KrjfY9d4gSZEsJQGjOXfiB4wiRSQc=;
	b=dZ1H02vc+B4gLSkLuUpy6G8wJc/Wls4sbhqxExx3KzDSU0Ft9uobwO7+9Uw93Y7EoEBt
	 +rFtIBixCCnybpulqQ2aLVgR15OXqT+DsD2MEr8QpqwE824qzqOhcxzSEOVdcEQcCYcEo
	 AhqSEMj7IQgiQQ7fAY4w6qgRYgucPVNoyPuiVDFP7qimvTH3fEivfa3fdfRG3x0fe7d3u
	 SB5yS9hcBXYi+2vafRs/gnCfXOAihOJT4fu3mibL2Le0N36zrfxZqsSRzb2Nt+oyOA5sg
	 BTLA0v+EP4EX71sSb5UGUGGMpSdUK6PBvkCKFdYHW81JUo01EWaF2SZaPg86rElWN6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3CNwk4t;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE6C606A321
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 04:21:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FE6C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3CNwk4t
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33fb4680717so1300780eec.1
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 20:21:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796530867; x=1797135667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lguHIDDFiXARP9KrjfY9d4gSZEsJQGjOXfiB4wiRSQc=;
        b=s3CNwk4tB0M0Sg1FwSM1Sv86QnROmUgESCpiXKVNxG6ounP4EB0fIpIJ+S0FPulzxl
         b/htb84/Nzvvgz7cSyfrtZxKLjuvxK75+idlw7KLVMhtC4bPlhuO0jYh1WGH3Zer+OWS
         otIwl8dcpIfWFw2F5p/jMyURJKp9EIF9ufZ593dfJb8DmxlfTe42zMCly3OUj/syXhv9
         XIanGHzHJizBTkhq/Nlue3tuocJPmYa863jszEn+iap3szUEGIr1CNUOzx0MVkCJIGYh
         SQHPnPZmsAT0g05cD90hCmuj9I0ZLdQyoFHBk2xyjZAorbkLNNlxIjxVkeIpX1KE2JRj
         9LYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796530867; x=1797135667;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lguHIDDFiXARP9KrjfY9d4gSZEsJQGjOXfiB4wiRSQc=;
        b=YPuByWEfrhYFGkkAv7O/k3/BrbZFEAgiPYLg4hK/wWy7CSpGMUOzS4JZRaFwHgKARA
         Q56RkaE8TQjpmXxbhiQNJzZrk+4jUHXrMzjvw6LfJUIu5b8FmDnwDKEXDMPx+F8jStNw
         Cd8/EfYMcfIvL9zJL22jLxOtxTBXlG3rJgqisCEpf4MNWpk1o0KCCsiOkiDfXlH403BI
         yLp8qIeCFsuZObxptE/nxvdE3CjWKVimr5g59Ipth8iYE91cC/DdJJyspXqH/irCYFrS
         3D6tr2sGyGMDoeXQSejIa9vrn0alPfpgUjXGAKFnhIDYeTZIQBJVPzlsNVQ/ThLnSNyV
         qZyg==
X-Forwarded-Encrypted: i=1; AL+hErFCSyDa+VrrND1m2ZwgnMNg56/0ueZnyZ8Vm8GDtVkq/b3sx6sIX9ECxi6S/JIuoTfABjCBF4Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGB3frDfoePHIfoacRZAV+gLM4G5w1wkTx3ygIC0HFe081NUzbR
	VWK4Bz649k3CkAyqp+riOc0co/zA4ZteDKpJ+YImKSMXGFfd/9c+q+h8
X-Gm-Gg: AZFdTZckhomN8qYnT05rCLGHOP3HIRDUBKSX1o2hBHsYAF4M1j9QJhQrx7/+Z6rXd+G
	nFBxK99rqTmov5XC5NillvkKrwm5IU0HnkkKWOuJsAyBIptKPWRT9AtDanpi3Td+oNvbaT/nWDy
	bA5SZCS4nGlvivYjYEkQG87ulaBwsEn+t++HnPNFYxOSv3Tb6yxGeNbte/C0MgwiBaH7hl797A9
	Rwy+ZF9DZvHQRxnKkBFCGDdF0Vbqhb35PwO+/s7LPg2Gjh+ZXa4t062Xmu5jqHiUFUaQOIduT20
	NnjQh4Pdqrb9k3b3qo7fS8zLiO5Avfjh0XwwfrXJlEw6K7VrmRC1kXxq/id5W20PZJy/Orr+4cV
	Kg6G6YDo2Mt7JTbzCIhllrjZziu3Qa1G98aPrD4kQpXFd+F+ZONzVqinsr+ilgLG+yJCTucieD5
	iSLeDRo83fv7SuYjP1eZNcQKZt3FDzy3/vrrD7PK95ID4qqyB5j9uCMHxltcaGtijzpf1ReO+FU
	/rXA6CQ8kT0TXOBQxzFF4GHSWMY69vulXlK35ysxgDAmToxm62Rg8arwegODCEiRGERzz+D5bSt
	1SPCQXTRE1Km9WMC488lSA7tQRJW6qrMm/RMeGg+KrSg9asKtavsmhECm/koyodKLA==
X-Received: by 2002:a05:693c:41d6:10b0:387:4fda:8134 with SMTP id 5a478bee46e88-387521b1308mr6718536eec.39.1796530866997;
        Sat, 05 Dec 2026 20:21:06 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm25908248eec.12.2026.12.05.20.21.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:21:06 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Yang Xiuwei <yangxiuwei@kylinos.cn>,
	io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] io_uring/futex: don't fail a cancelled futexv wait that got woken
Date: Sun,  6 Dec 2026 04:21:01 +0000
Message-ID: <20261206042101.2023015-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Commit 9a7cbe50dd95 ("io_uring/futex: fail soft links when cancelling a
wait") marks the request failed in __io_futex_cancel(). Since
commit 7faaa6812aba ("io_uring/futex: ensure partial wakes are
appropriately dequeued"), a wakeup of a FUTEX_WAITV can still mark one
of its futexes woken after the cancel has claimed the request, and
io_futexv_complete() then replaces -ECANCELED with the index of that
futex. The request completes with that index but is still marked
failed: its links are cancelled, and with IOSQE_CQE_SKIP_SUCCESS the
success CQE is posted while the CQEs of the links are not.

Mark the request failed when it completes, based on the final result.

Found, fixed and tested by Claude Code, I handled the review process.

Fixes: 9a7cbe50dd95 ("io_uring/futex: fail soft links when cancelling a wait")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
Tested on io_uring-7.4 in a KVM guest, with a FUTEX_WAITV linked to a
NOP, then a cancel of the wait and a wake of its futex in one submit:
the wait posts 0 and the NOP -ECANCELED without this patch, in 5 of 5
runs, and both post 0 with it. A cancel without a wake still cancels
the NOP. The full liburing suite shows no new failures against the
unpatched kernel. I'll send a liburing test separately.

6.12.y and 6.18.y have 9a7cbe50dd95 but not 7faaa6812aba, so a wakeup
there doesn't mark the futex and they aren't affected; 7.3.7 has both
(from reading the code; I haven't tested 7.3.7).

 io_uring/futex.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/io_uring/futex.c b/io_uring/futex.c
index 615eaa9104b1..10cd09712b5e 100644
--- a/io_uring/futex.c
+++ b/io_uring/futex.c
@@ -47,7 +47,12 @@ void io_futex_cache_free(struct io_ring_ctx *ctx)
 
 static void __io_futex_complete(struct io_tw_req tw_req, io_tw_token_t tw)
 {
-	hlist_del_init(&tw_req.req->hash_node);
+	struct io_kiocb *req = tw_req.req;
+
+	/* a cancelled futexv may still complete as woken */
+	if (req->cqe.res < 0)
+		req_set_fail(req);
+	hlist_del_init(&req->hash_node);
 	io_req_task_complete(tw_req, tw);
 }
 
@@ -107,7 +112,6 @@ static bool __io_futex_cancel(struct io_kiocb *req)
 	}
 
 	hlist_del_init(&req->hash_node);
-	req_set_fail(req);
 	io_req_set_res(req, -ECANCELED, 0);
 	io_req_task_work_add(req);
 	return true;

base-commit: fc66b07da5f49aed1740b2007bf69e8774e17a1b
-- 
2.53.0

