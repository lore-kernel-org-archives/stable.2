Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927516;
	b=Bwx1e/N/yAiPrnOhntLFv8keSnh0e9jhoijJJnbefY7wiGHuGrHml/V0E1POuShibPES
	 Im8lpv2CutXzXTI7ton4/EuRJcmaeiVEsNR0/O+EgoP9GfVSS0SGWhWSoHKwnkAeg1Us3
	 tObpvsebFQKI7YacVaWbn9m6J+Wp7YS07MRlQFu2Be5ZD/L/znszap2gYukiD3o0CWI/Y
	 j81uzN7SU1MFLCbswDWW3Ipwks66xvuuAtm9APS+yFQ15nT7RatZOJnA8GrNPrHoi36Y9
	 DS1LKUexRE08JX/KBUu8cQgIbVGIKccCSYpJQyl4/5i1Pi4IctUUt2egWojpVIa2wmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927516;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=b+oOwjmGiRH8OeXJatSaXyMHParGknxzmxs2T4rT7sA=;
	b=pkhOu4vEO8ND0UXWZHDsN03dXI/SLMrJB9AOGfz2FIArSE++vf0WNj972xuF+gpAzcCU
	 eQSQj7qwF2eqB2Bdpljpr0ed3a0YIj/Z3sX9+A4OkAXliAqLylS8gyUmtAVkjkM9onv/p
	 QvnkE64eqmf+mOweeEut0l7y6Niov7AlzTHDtFD/KqbcS6u1NOUBG+te44HQV+2QKqF5h
	 +XeSezjygo/C0LehbD1PRdwe5kCWillNxKV60WFkICbIxeyomBfRBy578YztRcJzcgCnw
	 9285n4naIY0lG3FKx2m8lMmMEppLQvCrG0t6T3h8P3pLaf+P0Cj6fhQ2Bqj6AhWvSyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.100
Received: from out28-100.mail.aliyun.com (out28-100.mail.aliyun.com [115.124.28.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2FB1606A69C;
	Tue, 22 Dec 2026 08:18:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2FB1606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08764999|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00465724-0.000618272-0.994724;FP=12251442519334348772|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034017;MF=wangxiaolei01@kaihong.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kTVbK6R_1797927505;
Received: from nj-vm-261.pxvirt.local(mailfrom:wangxiaolei01@kaihong.com fp:SMTPD_---.kTVbK6R_1797927505 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 16:18:25 +0800
From: Xiaolei Wang <wangxiaolei01@kaihong.com>
To: andrea.porta@suse.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	florian.fainelli@broadcom.com,
	wangxiaolei01@kaihong.com
Cc: linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] clk: rp1: fix wrong rate in rp1_pll_divider_determine_rate()
Date: Tue, 22 Dec 2026 08:18:24 +0000
Message-Id: <20261222081824.2788589-1-wangxiaolei01@kaihong.com>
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

rp1_pll_divider_determine_rate() assigns the return value of
clk_divider_ops.determine_rate() to req->rate.  determine_rate() returns 0
on success (or a negative errno) and stores the resulting rate in
req->rate, so req->rate ends up being 0.

As a result, clk_set_rate() calls rp1_pll_divider_set_rate() with rate=0,
leading to a division by zero in DIV_ROUND_UP_ULL(parent_rate, rate).
The old code also silently discarded any error returned by
determine_rate() and always returned 0.

Return the result of clk_divider_ops.determine_rate() directly instead.

UBSAN: division-overflow in drivers/clk/clk-rp1.c:742:8
division by zero
Hardware name: Raspberry Pi 5 Model B Rev 1.0 (DT)
Workqueue: events_unbound deferred_probe_work_func
Call trace:
 show_stack+0x18/0x24 (C)
 dump_stack_lvl+0xc0/0xd0
 dump_stack+0x1c/0x28
 __ubsan_handle_divrem_overflow+0x8c/0x108
 rp1_pll_divider_set_rate+0x300/0x340
 clk_change_rate+0x33c/0xe5c
 clk_core_set_rate_nolock+0x3cc/0x5dc
 clk_set_rate+0x78/0x134
 of_clk_set_defaults+0x548/0x918

Fixes: 41c9570e4178 ("clk: rp1: convert from round_rate() to determine_rate()")
Cc: stable@vger.kernel.org
Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>
---
 drivers/clk/clk-rp1.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/clk/clk-rp1.c b/drivers/clk/clk-rp1.c
index 1dd276dd2bb3e..cfa7cbefad2ec 100644
--- a/drivers/clk/clk-rp1.c
+++ b/drivers/clk/clk-rp1.c
@@ -770,9 +770,7 @@ static unsigned long rp1_pll_divider_recalc_rate(struct clk_hw *hw,
 static int rp1_pll_divider_determine_rate(struct clk_hw *hw,
 					  struct clk_rate_request *req)
 {
-	req->rate = clk_divider_ops.determine_rate(hw, req);
-
-	return 0;
+	return clk_divider_ops.determine_rate(hw, req);
 }
 
 static int rp1_clock_is_on(struct clk_hw *hw)
-- 
2.34.1

