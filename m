Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236611;
	b=nTsiLZ0HILK6g8psrWywyF3PXvO2ihuRVSlnj3Vma+Yfsr0pKqVG2rgeVcOGDWDkK4HM
	 bvGQnd/pu05Ph13P49RtAQVm/Uc3TQ/9jOEZJ0B0nDbFEgqXfl0HMUH3z0lFytpKcBk7/
	 d/82GFjvsBtoup0i6BZAeGXLG12Ljm5t2iI3LL+Ige3C/G51XEV+lHFPo9o0JoFpfBIBk
	 hWXsglZTQkEFSnuy/XaidGbwmoR+/lcZTotLI+2gIGXYNOukP//OeHm/uj1U8ZsVjsVYc
	 PHbC6BjONCqOdn6t9uLDiT/ZjHDNoXFu3MyjwkXxMcoIfLwosAXQkBnm+uSsmmzS6aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236611;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B4qN3ZXivGUz/AVWWIswyxDODpK7b6s7pY6tsqLLm8Y=;
	b=4wOVENL/MgsqPIm5z3M8uHtlYe8/kItR4yOqaz8350RZww5N0tIjZsnx2908mGlk00Jd
	 3I8VqMgOU4fG1Rblb//e2/4018ESuibeEZoqxWb9j5hUpWP6VjaYZ1kf2selOZSKHGdkW
	 UVH++49FuxuNxTes+HnAO4WTcc4ndQQFMqOxXwIyR6BgoJ7xJr9+PjrUSS2r528tKjy+P
	 3B03nNQVn6C57Ddq9cWZd0fIyC8NUSZS1CViEQeSQ5813f5g1Rg/fz92XIpEpkVcBLy2o
	 OfrF3rIa5wW2ZJgNHSAVmLxb1hzhi4FPuRNq4md8igpfSnKq8MYhxzaEieN2pLDG16A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b="WW7J/uk8";
	arc=none smtp.remote-ip=115.124.28.101
Received: from out28-101.mail.aliyun.com (out28-101.mail.aliyun.com [115.124.28.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F177606A6A9;
	Mon, 14 Dec 2026 08:23:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F177606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=WW7J/uk8
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797236599; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=B4qN3ZXivGUz/AVWWIswyxDODpK7b6s7pY6tsqLLm8Y=;
	b=WW7J/uk8lT15dr1RcjDV2u25P27uE9JRWohUZnW8AAbZq0Bfy1HET0g2jXKK5WhJqRLXj1XCibUXwtnA1i4DHUs6/9Rr8f5r8vLSmBA1zfRAOFK4qcpVd0JMLg9AmPcNYD3cgOjvRJ5WXWL5Yb2a89oDKu6ZfBup/XRGZNu6XUg=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.080122|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00857914-0.00195349-0.989467;FP=16507317679743952518|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034020;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kNWIF1d_1797236598;
Received: from localhost(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kNWIF1d_1797236598 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 16:23:19 +0800
From: Guo Zihao <guozh23@xiaopeng.com>
To: Max Filippov <jcmvbkbc@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Michael Turquette <mturquette@linaro.org>,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] clk: cdce706: reject a divider rate that has no usable parent
Date: Mon, 14 Dec 2026 16:23:18 +0800
Message-ID: <20261214082318.3538175-1-guozh23@xiaopeng.com>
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

cdce706_divider_determine_rate() searches the dividers that bring the PLL
frequency into its supported range:

	unsigned long best_diff = rate;
	unsigned long best_div = 0;
	...
	for (div = CDCE706_PLL_FREQ_MIN / rate; best_diff &&
	     div <= CDCE706_PLL_FREQ_MAX / rate; ++div) {
		...
		if (diff < best_diff) {
			best_diff = diff;
			best_div = div;
		}
	}

	div = best_div;
	hwd->div = div;
	...
	req->rate = req->best_parent_rate / div;

best_div is only written when the loop finds a candidate.  A rate above
CDCE706_PLL_FREQ_MAX makes both bounds of the loop zero, so the loop makes
no usable iteration, best_div stays zero, and the rate request divides by
zero at the end.

Return an error when no divider was found.

A userspace copy of the function, asked for 400 MHz, is reported by UBSan:

  runtime error: division by zero

A request for 1 MHz picks divider 100 and is unaffected.

Fixes: 0c7665c35602 ("clk: TI CDCE706 clock synthesizer driver")
Cc: stable@vger.kernel.org
Reviewed-by: Guanglei Zhu <zhugl3@xiaopeng.com>
Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
---
 drivers/clk/clk-cdce706.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/clk/clk-cdce706.c b/drivers/clk/clk-cdce706.c
index 828125a8610b..b6c4b54f2426 100644
--- a/drivers/clk/clk-cdce706.c
+++ b/drivers/clk/clk-cdce706.c
@@ -343,6 +343,8 @@ static int cdce706_divider_determine_rate(struct clk_hw *hw,
 		}
 
 		div = best_div;
+		if (!div)
+			return -EINVAL;
 
 		dev_dbg(&hwd->dev_data->client->dev,
 			"%s, altering parent rate: %lu -> %lu\n",
-- 
2.50.1

