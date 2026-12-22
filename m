Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907078;
	b=H6bzkH7mygK4gQiyziC6+bLmzYIcm0wPDI1YPIEqHNK3ziu2IaLFOkwqkg0Mdka/Pf2P
	 hLjE/w4cCZ6r1KSpaXq3oe7jkgJjB6LbIi55oCVxZyiuNCMiMWu38Y1mZ5gs+elYQ7YOw
	 TDsIuholhXLSJ4SfAgPgrfQG4Lc5dqyBjLeEtnK14xzFrKORTGeanHmOOsu/6uEg2tv9A
	 iHw8zZMRYo8VEVcW83EKLRjrGMBL1+pFKJidcEH87ChVwhAA4h2HBT6+4S8Wux9e79YT+
	 6LSmJ0CvJ0kSDbTZiZiwaC9dais/1lOszzjRag51MXJ1tDMS6bLCKKHievdqEDS2Q3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907078;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Jg1awv0Ai0FPIgSLuPVHklzPwsnkyLiwknXHmX6VOyM=;
	b=WgkxY2iGkZeAi4SmflwKzWNmn5/Fj/oEFskR+bOGJvGrwjQZb0wRKNYBOin3c0PJ6OZh
	 +GZugUAxGv0aa+5Ldk29FHW9j6CXge4xRllaafIUDKi371X26Mnr+e5IDrdbYyAnHkDkB
	 h4wwd84ilgN11/ssxNiW/2KX8IO4RNJ34LQ3XFD1AhM7eTpjIYqodgg4tVWPufN7O3iyK
	 H65JhQEWuFv+ZWq/2iHULKv+d9mEZ24yqTEeOWrd8Z50YtiVtqPdSLtwWr5HC+Fy3Ru2B
	 6DpoqIVQpcbwUwriHHwfaWj3zcxgwU/oStXdI4YMk2C8TMNTeclmFwoxYN9QgdIDiGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b="gD/hqIPC";
	arc=none smtp.remote-ip=115.124.28.217
Received: from out28-217.mail.aliyun.com (out28-217.mail.aliyun.com [115.124.28.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C26EB606A31A;
	Tue, 22 Dec 2026 02:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C26EB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=gD/hqIPC
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797907068; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Jg1awv0Ai0FPIgSLuPVHklzPwsnkyLiwknXHmX6VOyM=;
	b=gD/hqIPCaYnzjq/qj5S55BAVpJIRIuTgEF9miTPZn8fvhd9DtTD8DmAHZrRPEkZXbH0CR6+gOlkQOnp/dBCPi5ld7MAif4lhJbF5E10EM3l3i2L+MCvQbnULcYaT5GlkHCFYCjXdyoaNHFetb+wQDx31enm37By4367vUg0Y2Ts=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07526238|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.130185-0.0352976-0.834517;FP=12787173465283849411|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034254;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=7;RT=7;SR=0;TI=SMTPD_---.kTK0SHV_1797907067;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kTK0SHV_1797907067 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 10:37:48 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: sudeep.holla@arm.com
Cc: cristian.marussi@arm.com,
	arm-scmi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>,
	fangxy@xiaopeng.com,
	stable@vger.kernel.org
Subject: [PATCH v2] firmware: arm_scmi: reject a clock description without rates
Date: Tue, 22 Dec 2026 10:37:47 +0800
Message-ID: <20261222023747.299440-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211101643.1859615-1-zhugl3@xiaopeng.com>
References: <20261211101643.1859615-1-zhugl3@xiaopeng.com>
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

From: Liu Chao <liuc63@xiaopeng.com>

The supported rates of a clock are collected into an array that is sized
after the number of rates the firmware reports, and the first entry of
that array is read as the minimum rate.  A description that reports no
rate at all leaves an empty allocation, so the driver dereferences the
zero sized pointer it gets back while looking for the minimum.

The number of rates that end up stored can also stay at zero when the
firmware reports remaining rates but returns none, in which case the
lookup of the maximum rate indexes the array with an unsigned underflow.

Reject a description that reports no rates before the array is
allocated, and one that stored no rate before the array is read.

Fixes: 26d04d592a47 ("firmware: arm_scmi: Use bound iterators to minimize discovered rates")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
---
 drivers/firmware/arm/scmi/clock.c | 9 +++++++++
 1 file changed, 9 insertions(+)

v2: also reject the reply in iter_clk_describe_update_state() when it
announces no rate at all, so that no zero sized allocation is stored in
the rate array, and test clkd->r.num_rates instead of clkd->tot_rates in
scmi_clock_describe_rates_get(), as the latter counts the rates the
firmware announced rather than the ones it returned (Sashiko report).
Add the Fixes tag.  Rebased onto drivers/firmware/arm/scmi/.

Compiled in an arm64 allmodconfig build, zero warnings.  Exercised
with a userspace ASan replica of the clock iterator and of
scmi_clock_describe_rates_get(), with the bytes past rx_len poisoned: a
reply that announces four remaining rates and returns none makes the
current code read rates[] with an index of UINT_MAX, and a reply without
any rate makes it read through ZERO_SIZE_PTR; both are rejected here,
while a discrete triplet, a triplet, a reply whose last rate is fetched
on a second run, and a two-part reply still give the same minimum and
maximum.  Requires an SCMI platform firmware behind a mailbox transport;
not exercised at runtime.

diff --git a/drivers/firmware/arm/scmi/clock.c b/drivers/firmware/arm/scmi/clock.c
index 6b5d50b35..d64ccb20f 100644
--- a/drivers/firmware/arm/scmi/clock.c
+++ b/drivers/firmware/arm/scmi/clock.c
@@ -484,6 +484,12 @@ iter_clk_describe_update_state(struct scmi_iterator_state *st,
 	if (!st->max_resources) {
 		unsigned int tot_rates = st->num_returned + st->num_remaining;
 
+		if (!tot_rates) {
+			dev_err(p->dev, "No rates returned for %s\n",
+				p->clkd->info.name);
+			return -EINVAL;
+		}
+
 		p->clkd->r.rates = devm_kzalloc_objs(p->dev, *p->clkd->r.rates,
 						     tot_rates);
 		if (!p->clkd->r.rates)
@@ -622,6 +628,9 @@ scmi_clock_describe_rates_get(const struct scmi_protocol_handle *ph,
 	if (ret)
 		return ret;
 
+	if (!clkd->r.num_rates)
+		return -EINVAL;
+
 	clkd->info.min_rate = clkd->r.rates[RATE_MIN];
 	if (!clkd->r.rate_discrete) {
 		clkd->info.max_rate = clkd->r.rates[RATE_MAX];
-- 
2.43.0

