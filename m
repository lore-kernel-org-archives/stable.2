Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135079;
	b=UajGPx9FbD1QnBBA3him3X7zknZdM+mQh+BPnMHgRQ7zTqdLusexddlX9jAGVqgN4/E1
	 LEqP7wJ+zIKXEjcgpu/QWEK3AJRATKhNXWAB1YPjssQexlScgRV0xZWcJxyLEGsoKpFco
	 Gcnxedmkq0YnHy5ktfIRr7w7uP0U5UNqBLU97KjGX5z/eHjlytEIYrcnSS31tcQK3kfjp
	 9f6nTKVtr59aEkokmVnLko3FIXt3xY7wPvpsnvAgMZRKnNTXPHQRFuU3sydRfOB3KORnT
	 mC9p/rGi+ktvsieiskakGPHrHfEvKL4/QDHnKkX1rJdRaldI0kSHVZb++Wi2Jxku5gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135079;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PEtoaL/TFNO+S2ijoP8TODGjNyI/+Su1sJ7WO5uJeso=;
	b=3FiDPha+yhy/uC8YoxFvZU7QOg1+t9InqYc25c4ILe6SKAOoRDgVogtmnxaFkiS/C198
	 zvYL/WtAL1Kw6PUWPAUjq+sPAQVucZcsGTc0KZGP3wHp89xqB5jaeKWIOzlt/+KEWgn3E
	 I1WHWuAUBaxsw5IGY0lQJvX+Pb19S9I9YB9apabWNgJ2cX9UYuvwjpXbxD83YQyECw6sI
	 rdtkpi42QFNMGvJ2Veli+ek5SBjefAyHX5awfAJUZqoUEH9KKBGoOcVSnGGGnZJr4R1zt
	 VqsAAMp5bmnoMjzoD3hGHA4S7wiFm7ZJP6sLRQ9TQX6un33B+4xt8fyXoq/iXOfxsjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Uu7jc+aF;
	arc=none smtp.remote-ip=203.205.221.221
Received: from out203-205-221-221.mail.qq.com (out203-205-221-221.mail.qq.com [203.205.221.221])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D079606A31D;
	Sun, 13 Dec 2026 04:11:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D079606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Uu7jc+aF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797135076; bh=PEtoaL/TFNO+S2ijoP8TODGjNyI/+Su1sJ7WO5uJeso=;
	h=From:To:Cc:Subject:Date;
	b=Uu7jc+aF5icfW2++E4kSJo7vjJtNm4KrT7S9/jvC37hBJISB33CFG8CiHKpaH099C
	 BVOBJ/Bb61Hxz4LzgBXXM99rFMr8Dfwfd50Ol7j4h2dt99HxmQpnndj4oHz6LTEwHB
	 f6EDhUwTXStZE6rrHmFv7H2SK5JcZH1q8G/bm/3Q=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 2C830E01; Sun, 13 Dec 2026 12:11:08 +0800
X-QQ-mid: xmsmtpt1797135068t77rwyvvr
Message-ID: <tencent_19927BAEEE7A459290017C005A770BF9A906@qq.com>
X-QQ-XMAILINFO: Mfa2ogpi8We77J7aPkfoz3P2Rr46AosPYo4sbXKjg6iS3Bc83xbjQ+MUwD4Rji
	 mapG5ZYZHEj+8dFO92jKwvb+BAhOz3Hbp07+lZ6YTVzWgLTCjr219aI6fpkhPZXwRXJFkVO3pZ0C
	 U6oc8fbnOh+hlY0iXUmwcOkqmA8Cw3vIl3kkUZNrvZP2iX2zQYhmqVaYZIqwQ9fbHKlXS+GdQOJG
	 FQooHvXM+7NZ5Ttoi5VMkZyi4zDa4AJ4ud782Tmo7QVyhBSY0qLJOKhtJrmz9jGyV+IzgRWEzYDZ
	 qP3WP1NEm4PknGBATr3Z2fpB1YHtHpGXAvW7sSG0NiQ4pTEN/HYUGj32rCoNDtt6AO6tffyNYlUQ
	 V2xbMTbMCD71XdCtFnu8j7Qi8yxzfTtrW49EJFdB7mJzHVgQpeBFQa9LBNkfpNRTIoP5kSEAinJc
	 yEt3HOUjluht64z423AD7ImngMHQhtnMK0xYOrzmqsLwhp8UN5xUQpIftt37D6993z+lmlGtXzns
	 QsEIuJjTs7b+IVqpUCDAVVx4TenSpKk1Jl+gdToWon7GvnrdHQDz0ZvHwnUXSEkSXce2L/j6XgRE
	 LAeoj5kt1eh7o5DKp9A7OkCJPq9ErjtD+IE9XNDqY+I67Anj6UEfwOgEQc1hS+3bORoAreeNpbqE
	 ctv/8vkNBMzrrrAKghk4uUr3F6ICCgPn6ZrCFitXCISMTNeP4EDtBUnkgPHPYK5wlLc3POubLKPu
	 JdGcypGhMXV/8dYDOxEYYrA7IGQzQYwkC3+DrJCxmB2bXfq5Q7L65IKbfJLnrp3pZG1YYyMzUuXZ
	 sGUpXFAGAh5xnQcjY6n/R+F85iGNAZnSYbku1aG3Nly6EE1Vdtm7Ffexd7i5lu6kimrPBCi1qtND
	 gbBp8W+v0YBwfYN19B8+zZES5IuOjft++974otkwQW3BiWwydc0VCVbLQ5zYirvsa5iXxQU/w9uF
	 TJhxZW92h0OzVpk3cNjPbSmWVHkLgeIPJB7SwWflqx+nApxRx0VdZl6OnhV9NehAfHXxpszMyImA
	 trO4K4lvTKZW+HcA8Y8TFV238w05FXBeStVJsWPrnkgej5dBhaH/w7BaktVSqUoSx2v7VLZqedKp
	 1H8qYi
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Jingyi Sun <1045704958@qq.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Heiko Stuebner <heiko@sntech.de>
Cc: linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] clk: rockchip: avoid 32-bit overflow in fractional PLL rate calculation
Date: Sun, 13 Dec 2026 12:11:05 +0800
X-OQ-MSGID: <20261213041105.29764-1-1045704958@qq.com>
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

In both rockchip_rk3036_pll_recalc_rate() and
rockchip_rk3399_pll_recalc_rate(), prate is an unsigned long (typically
24 MHz) and cur.frac is a 24-bit unsigned integer (up to 16,777,215).
On 32-bit ARM platforms (such as RK3036, RK3228, and RV1108), computing
"prate * cur.frac" without a 64-bit cast performs 32-bit multiplication
before assigning to u64 frac_rate64.

Whenever cur.frac >= 179 (at prate = 24 MHz), the product exceeds
UINT_MAX and silently truncates before the subsequent do_div() and
">> 24" shift.  For example, cur.frac = 2^23 (0.5 fractional step) gives
24,000,000 * 8,388,608 = 0 mod 2^32, dropping the entire 12 MHz
fractional component.

Cast prate to u64 before multiplying by cur.frac, matching the 64-bit
cast already used in rockchip_rk3588_pll_recalc_rate().

Fixes: 9c4d6e55377b ("clk: rockchip: add new pll-type for rk3036 and similar socs")
Fixes: b40baccd236a ("clk: rockchip: add new pll-type for rk3399 and similar socs")
Cc: stable@vger.kernel.org

Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 drivers/clk/rockchip/clk-pll.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/rockchip/clk-pll.c b/drivers/clk/rockchip/clk-pll.c
index 7204b09243d4..fe75e469bc1c 100644
--- a/drivers/clk/rockchip/clk-pll.c
+++ b/drivers/clk/rockchip/clk-pll.c
@@ -180,7 +180,7 @@ static unsigned long rockchip_rk3036_pll_recalc_rate(struct clk_hw *hw,
 
 	if (cur.dsmpd == 0) {
 		/* fractional mode */
-		u64 frac_rate64 = prate * cur.frac;
+		u64 frac_rate64 = (u64)prate * cur.frac;
 
 		do_div(frac_rate64, cur.refdiv);
 		rate64 += frac_rate64 >> 24;
@@ -664,7 +664,7 @@ static unsigned long rockchip_rk3399_pll_recalc_rate(struct clk_hw *hw,
 
 	if (cur.dsmpd == 0) {
 		/* fractional mode */
-		u64 frac_rate64 = prate * cur.frac;
+		u64 frac_rate64 = (u64)prate * cur.frac;
 
 		do_div(frac_rate64, cur.refdiv);
 		rate64 += frac_rate64 >> 24;
-- 
2.43.0

