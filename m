Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679129;
	b=2zplz31gkFax6tIDofjudmdZOcJk0LANX1NmhA+Yt8HYU1chq8u4pS4EVsQ6y4SuQrte
	 L6kTmAP943DGuXXzEB3p3pxeypm8pJpjlyHMWRMw0vJYL74FZPNBFcSrBTdZHgJyeOcja
	 rul8qiFWBNCplxhaCwGnd4VJUuZg1g3wgrzBR0SCikhipPfILZsFTVebH9gmczvwLQjMz
	 iJV4MiklbX3hBbC5S0WBDIA5QuafbO7TjDNXkjx1/geicl0m1kwYxlafB8930P4KqzP2V
	 h2hLnNIHWaz1z3Vg3jcZ5ve0jbQDcvikQlviVQ3PaPxK/d/nGxk7WL3wEePr7GAWNGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679129;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RYQj+C7mfEbB0km0gfWlHy4Fr5WI3Pb1GqY5UiyMqEU=;
	b=uSpwvrtGOsvFzW0fnQHKxQQwBC0bqh9Kzr1yZVxLpPh7QBvEj5qXq6dvAZ52z2xup2Bp
	 YWIZI9hO2T1VESKzl1Cct+hgwz9Xx5JnU82hq2gj6xuZOVj4Zxgzmt3eJBCziHRHVQ6G9
	 hJh09BN7htw3gM+CtSjj+4LdqyqdLXC0UUPurmCn0Q0GtFUXTTt6vlQXnuXTOSblkiSyN
	 iUUS/qdKaxqWCyTP0b25l3PKx09XG61il0a1MZBkH2Xz5kQ1qh8zNNyG2Dwk2MnoSQKLI
	 F/9bnUAw9qkHD6xRIxev1rAeM0E7mH84dyExwfHuNC3eS65zLQ+fue/alqKM9XBUKjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=bpLfnkiU;
	arc=none smtp.remote-ip=115.124.28.145
Received: from out28-145.mail.aliyun.com (out28-145.mail.aliyun.com [115.124.28.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED2D3606A332;
	Sat, 19 Dec 2026 11:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED2D3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=bpLfnkiU
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797679123; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=RYQj+C7mfEbB0km0gfWlHy4Fr5WI3Pb1GqY5UiyMqEU=;
	b=bpLfnkiUk1fiqIDupYPS30EbQo1NtPgsREbzzh5+gB3CMO4kXhFpSwfLmzIWO+YXjzBfGgB458LcIzddFRdSjniEFs7l8PjxkOB4O+5jWmo2juPxi3Q0ClaTA4ReoEvs8VJA5SR6qXhs0rKIwC0IuzWu/jGlKCR2HqzMhBb7oSI=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07689951|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_enroll_verification|0.0118106-0.000561081-0.987628;FP=13206245414831515091|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032056217;MF=liuc63@xiaopeng.com;NM=1;PH=DS;RN=13;RT=13;SR=0;TI=SMTPD_---.kRcqmn0_1797679122;
Received: from localhost(mailfrom:liuc63@xiaopeng.com fp:SMTPD_---.kRcqmn0_1797679122 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sat, 19 Dec 2026 19:18:43 +0800
From: Liu Chao <liuc63@xiaopeng.com>
To: Rahul Pathak <rahul@summations.net>,
	Anup Patel <anup@brainfault.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Liu Chao <liuc63@xiaopeng.com>,
	Lin Qiaojie <linqj@xiaopeng.com>,
	Paul Walmsley <pjw@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-riscv@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] clk: rpmi: keep the number of discrete rates within the array
Date: Sat, 19 Dec 2026 19:18:41 +0800
Message-ID: <20261219111841.3283114-1-liuc63@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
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

The discrete rate list returned by the firmware is stored in the
rpmi_clk_rates union, whose discrete array holds
RPMI_CLK_DISCRETE_MAX_NUM_RATES entries, and both the first reply and
the follow up replies are copied without comparing their counts with that
size.  A firmware that reports more rates than the array holds makes the
driver write past the end of it.

Refuse rate lists that do not fit into the array.

Fixes: 5ba9f520f41a ("clk: Add clock driver for the RISC-V RPMI clock service group")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/clk/clk-rpmi.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/clk/clk-rpmi.c b/drivers/clk/clk-rpmi.c
index 921296aafa68..a1bed834d927 100644
--- a/drivers/clk/clk-rpmi.c
+++ b/drivers/clk/clk-rpmi.c
@@ -243,6 +243,9 @@ static int rpmi_clk_get_supported_rates(u32 clkid, struct rpmi_clk *rpmi_clk)
 	if (rpmi_clk->type == RPMI_CLK_DISCRETE) {
 		rate_discrete = (struct rpmi_clk_rate_discrete *)resp->rates;
 
+		if (le32_to_cpu(resp->returned) > RPMI_CLK_DISCRETE_MAX_NUM_RATES)
+			return -EINVAL;
+
 		for (rateidx = 0; rateidx < le32_to_cpu(resp->returned); rateidx++) {
 			rpmi_clk->rates->discrete[rateidx] =
 				rpmi_clkrate_u64(le32_to_cpu(rate_discrete[rateidx].hi),
@@ -275,6 +278,10 @@ static int rpmi_clk_get_supported_rates(u32 clkid, struct rpmi_clk *rpmi_clk)
 			if (!le32_to_cpu(resp->returned))
 				return -EINVAL;
 
+			if (clk_rate_idx + le32_to_cpu(resp->returned) >
+				RPMI_CLK_DISCRETE_MAX_NUM_RATES)
+				return -EINVAL;
+
 			for (j = 0; j < le32_to_cpu(resp->returned); j++) {
 				if (rateidx >= clk_rate_idx + le32_to_cpu(resp->returned))
 					break;
-- 
2.50.1

