Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.250
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884853;
	b=UGZxRvGSr8ZHxWjpB4+9+BL4ANFcJRyQKZbUtjcpDfADAY8CFS0yn3uHksvkVZiC1wqt
	 BRTUYqZGP8EkcMFLryF7QCLbWIKci5VMPC2FyCFHLz2Q59wr4WkSOtxkFr8vL9xd0UfTf
	 Z7avpEskNovQ+1ifRQ2Iba5ZKCFhbRfWKlbTZGi6gqSdgroxPpmrwsO+I+2cEZZkRdJto
	 0kSQeNxMUtJRiDjwrnzfK+JyPAakIOnTjLu8VlF3hFKgV09tQSc6O5Uflp5towt1GNioX
	 SQPOgO61BgWmb6AIiota3D6ya5QtRbMqCKShSll/o79EmQG6laWi/hVqBg/04D1bRuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884853;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-USESPAMBG:From:To:Cc:Subject:Date:
	 X-OQ-MSGID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=FFPV3cBRk3O14nyY7CPd+YmUccQCKbLRFkWfAnJ4oss=;
	b=HYV8H7ZyT09UAownSAiYxsEXKwikzCOpPWNoPz3SlvEFceub01yqlepQB3cFQXqtyhgx
	 Sq7bQOEO0yefuaSasQAF+1j5HNKifU1KIyo7tK4Xy8XKUUzeJRM+CMktM9HK5kBOw+d61
	 K8OqVThqwu/qH1/S8XCmTBh3JKbVmWe72f80wqNjb7LkStvQM3XlD1eoq9IzNA2hbtPlm
	 ZSQvkIUiZxTAtkWYzYTl42BhzYjUIwlzy74QlbWSMMrZedq7RNU521a9g5FHi+8gRuNMQ
	 Mr7bywAvehi6Unu58rZTknCJwNieLSSV6L1nHpFbkUzt0p3QNzmv6T5rNxT9cRFt1Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=LgLkN3mc;
	arc=none smtp.remote-ip=203.205.221.250
Received: from out203-205-221-250.mail.qq.com (out203-205-221-250.mail.qq.com [203.205.221.250])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13248606A696;
	Sat,  2 Jan 2027 10:14:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13248606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=LgLkN3mc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798884849; bh=FFPV3cBRk3O14nyY7CPd+YmUccQCKbLRFkWfAnJ4oss=;
	h=From:To:Cc:Subject:Date;
	b=LgLkN3mco6q36qAsQxdZqz6dG/y888OVsvj1iY1UuPJQjPCciwG0uI5IFC9CAWip1
	 9iyfG+ZloW4m0xB0afbOwkIMOHuwurteVdGQjcC/3kBdZKOa89kkIajfCeyHY2MEg3
	 dKJT4kzZwy16xzLOlO6pV1ESAf1xXF4/FVtAQ9rA=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id 37AB7800; Sat, 02 Jan 2027 18:13:58 +0800
X-QQ-mid: xmsmtpt1798884838to5dwx3hv
Message-ID: <tencent_FF67428FF0E2686D2D6BA74FEEACBA261508@qq.com>
X-QQ-XMAILINFO: NrM9BYvseEOFeSBjXflxM0mwmH7zxsAkcpC8PL+2ZbYLp7lr+oZBAbu2MhdiDr
	 6za5dysdcUbk0TIMV49KxCYm9nTrf/BCHs6/YLy6IdfUBB4B+wuxEDuzxJhaojTBwObvk4AksDHl
	 xpiuYvYkpmCGrVvJdRkO+MAIB+zYR0EZGsLc/L3H8Ns/c9kJ5YZI8+KFbwNfh+Ykj1LZa0Am6Sm8
	 plydxh+tDWRmcdVurv/kY4mdPeZqelaMniVTI5qEINQnRxInSQBsjWYMV2ROuEkE7pCZG9/0EqQ/
	 58rbJ9Or/gVmn0VNezf3v/CqtFtGAGdfBvR3fhu3hduK49vmtWE0MtEFuYplmNsQ5VXAqX5a37XM
	 hPtaLdqNU8wcWRWyW/6tkEjgyVqXtxLVoA3jr9Yv0qZcxvgbpRFcYsAnFJnKtbHmPojjT+a23x6N
	 TqluFLdqtOrpordVC+41BremU0y5helxPA0xm2b5Xn+Rtv1h7xd75J3IYBZSEFWa9pYtPRikpmWu
	 qskcuDsScfr/f0ZAKugXdi0/7g0JQUcs8zAkZMoTC4s6rIlCt/gwt440qXNOhG1x7rG02N2LdsRI
	 CZBo77OdYO55aGAsBXYpfrDQ8h8T0VrNMsPa32BOzVxZNR7Dxh75JoC0jjz3mZPe6t+MVrf+rNKE
	 9aXx9vOa4KADPliH1/YeWdCiNsehfgbBopnZDbOSv1A4AJyvo6qYCyvIGhahVIE5sQ8wvkbNAZ1U
	 KDwt5XJFyoou+X10PlSv8jAuhGf22nT+3Qjw/25QYX7kMDjMtEiNcVhRHNuZw91aMr3vBonZk1du
	 +9vg0oZyGEJmLfyJLT80vesizsodTb4eDIre71jBmC1bVkpTvOdyPz65TzGsdusam0bXuWJggHsV
	 Fl8wjC4WJuGVgs7cRiEjE0m/+LCjy/u8k143K1mi8pmZdcr5AgPQdZI7BSkES6XSxrA3N9oIxohD
	 IEFcwzeDtu3bMTGNCe7GM3TxqlosYqNXYWDOOpXEAc8CLKrNQCw+HVAHtdJeZma4EcwxwzXYeyJR
	 NYVHrZRK6EhQgrSXi7bz7W7luPghCx1ke20A4AVeMGnoS1hkN5+ZM9lQh5Nrm8aEAqoS5YJzWUVZ
	 iLoOc9n5SA4+v1CkQ=
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-USESPAMBG: true
From: Jingyi Sun <1045704958@qq.com>
To: Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	Jacob Keller <jacob.e.keller@intel.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>
Subject: [PATCH net] devlink: region: use min_t(u64, ...) in devlink_nl_region_read_fill()
Date: Sat,  2 Jan 2027 18:13:54 +0800
X-OQ-MSGID: <20270102101354.31206-1-1045704958@qq.com>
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

In devlink_nl_region_read_fill(), start_offset, end_offset, and
curr_offset are all u64 values matching devlink_region_create()'s u64
region_size. Commit 28e0c250f17a ("devlink: use min_t to calculate
data_size") replaced the 64-bit comparison

	if (end_offset - curr_offset < DEVLINK_REGION_READ_CHUNK_SIZE)

with:

	min_t(u32, end_offset - curr_offset,
	      DEVLINK_REGION_READ_CHUNK_SIZE)

Because min_t(u32, ...) casts `end_offset - curr_offset` to u32 before
comparing with DEVLINK_REGION_READ_CHUNK_SIZE (256), the upper 32 bits
are silently discarded whenever the remaining range is >= 4 GiB. In
particular, if `end_offset - curr_offset` is an exact multiple of 4 GiB,
data_size evaluates to 0, leaving `curr_offset += data_size` unchanged
and trapping the `while (curr_offset < end_offset)` loop forever.

Use min_t(u64, ...) so the remaining length is compared without 32-bit
truncation.

Fixes: 28e0c250f17a ("devlink: use min_t to calculate data_size")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 net/devlink/region.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/devlink/region.c b/net/devlink/region.c
index c22016f23a4a..51ce73120ff1 100644
--- a/net/devlink/region.c
+++ b/net/devlink/region.c
@@ -813,7 +813,7 @@ devlink_nl_region_read_fill(struct sk_buff *skb, devlink_chunk_fill_t *cb,
 	while (curr_offset < end_offset) {
 		u32 data_size;
 
-		data_size = min_t(u32, end_offset - curr_offset,
+		data_size = min_t(u64, end_offset - curr_offset,
 				  DEVLINK_REGION_READ_CHUNK_SIZE);
 
 		err = cb(cb_priv, data, data_size, curr_offset, extack);
-- 
2.43.0

