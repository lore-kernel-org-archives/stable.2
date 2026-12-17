Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492092;
	b=JpU/3GoisR0WWhObCA4MTPqs+3meJ6UMaahFscOie+ubNqOpAi2q/S6lXARkHJkO4Ijf
	 gyuDXo49fNpXmxG6MCEk8OKX4QnZ/wepdKobXqPUs2RYbuAdXq/pm5YyoqeopZnynVBT8
	 4GumjJCDVJlzkHBHonPQAOw0X2iuCegPCavko9MuYS9Z03a2YJlTmnWYNF1g0nNVEg4Al
	 UrtNg/uJ6cC4e/frBWh80pWXntLbKV80d3t4jKKHmaiCdOCBKav8LJhuXnm5ozR7KG771
	 o5pkcrbbB6oqxIG/mVKDYzFLhxDBek6HBBvPd4CljMlcdVfAcXcBXckbro/OOGCD98Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492092;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hNsr2bkgA3tbV6XQKTZJqiHoqigbzawFGVPO6cVkHWQ=;
	b=Fb2G6oYaPkD4RjEtyikWqzOEJWxScrwbysNevFZyCm9C7OejWN6PkWcuOve3MeHSjS4Y
	 BR2/1VyHxQH4k7+Qm9aXnI068fPRpyJeLgtkSXj3QatfTpQdasE2KSAXv7BNt1I0YvcCE
	 v9JdwSWrcBzy4djYrGdkFH5Gr9IlzwEqywG8+LOsFZfG0FQBqhhFmw19NOY6a0SrtYfP0
	 k9Sia/Si8H3zupDXVeMfft4s0jGFKGMutqQXI9VD7poOiLNvkIEwzJstaSD2imAleP+RC
	 xZcAVNVTwp39+rK7Ie/WvxrVu3pxcXAqkOZWVlxliUXETKr2TArsdbaJg843uk/cdXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b="mk+y/cCI";
	arc=none smtp.remote-ip=115.124.28.51
Received: from out28-51.mail.aliyun.com (out28-51.mail.aliyun.com [115.124.28.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B12D6606A693;
	Thu, 17 Dec 2026 07:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B12D6606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=mk+y/cCI
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797492083; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=hNsr2bkgA3tbV6XQKTZJqiHoqigbzawFGVPO6cVkHWQ=;
	b=mk+y/cCIsbXgPO7bc2srI3L13GjSRwWw8xzM4kB4f8+wJfvKcwm9GPWgaqOFj/qjR833/LFWPe0KYeIFns48jxPy6NIS4mBmqFpggxs9D2t4BZFrhsEVzzpgPGO0N2f+GRi8C83rOG8SE+dfFvoX1J7CJ4rWauhZQwZdnbZ530U=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.0826778|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.0107684-0.0214757-0.967756;FP=3250580466688622235|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045005058;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kQ-03yM_1797492082;
Received: from localhost(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kQ-03yM_1797492082 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 15:21:23 +0800
From: Guo Zihao <guozh23@xiaopeng.com>
To: Nishanth Menon <nm@ti.com>,
	Tero Kristo <kristo@kernel.org>,
	Santosh Shilimkar <ssantosh@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] firmware: ti_sci: reject a response with an out of range sequence
Date: Thu, 17 Dec 2026 15:21:22 +0800
Message-ID: <20261217072122.2322963-1-guozh23@xiaopeng.com>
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

ti_sci_rx_callback() takes the sequence number of an incoming message from
the message header and uses it as the index of the transfer that it
belongs to:

    xfer_id = hdr->seq;

    if (!test_bit(xfer_id, minfo->xfer_alloc_table)) {

The sequence number is a byte and comes from the firmware, while the
allocation table and the array of transfers are sized for the number of
messages that the firmware supports: a message that carries a sequence
number above that makes the driver test a bit outside of the table, and
the index is then used to reach into memory that does not belong to it.

Reject a message whose sequence number is not one that can be in flight.

A userspace copy of ti_sci_rx_callback(), given a message with seq 100
while the descriptors allow 20 messages, is reported by AddressSanitizer:

  ERROR: AddressSanitizer: heap-buffer-overflow
  READ of size 8
  0 bytes to the right of 8-byte region

Fixes: aa276781a64a ("firmware: Add basic support for TI System Control Interface (TI-SCI) protocol")
Cc: stable@vger.kernel.org
Reviewed-by: Weibin Liu <liuwb@xiaopeng.com>
Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
---
 drivers/firmware/ti_sci.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/firmware/ti_sci.c b/drivers/firmware/ti_sci.c
index 33d7c4a4181e..179d53e05258 100644
--- a/drivers/firmware/ti_sci.c
+++ b/drivers/firmware/ti_sci.c
@@ -261,6 +261,11 @@ static void ti_sci_rx_callback(struct mbox_client *cl, void *m)
 
 	xfer_id = hdr->seq;
 
+	if (xfer_id >= info->desc->max_msgs) {
+		dev_err(dev, "Message for %d is out of range\n", xfer_id);
+		return;
+	}
+
 	/*
 	 * Are we even expecting this?
 	 * NOTE: barriers were implicit in locks used for modifying the bitmap
-- 
2.50.1

