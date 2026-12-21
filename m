Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848465;
	b=FY1IWG0n63aPFqfwl1WveLGz1MLkoC8Wt8NXcyblW6pQiyMr0YUpgVPDxpS+PzsFE6GI
	 qC3pzpZ/jZ2AIIFLAdVb63hNW5lqLVdE/ZCvlPnnq+SR0I9SZ8zUDsGKGxJ/H2XjG48jN
	 nJ4CPYs+E6FN569qahu1bauMXn+HnLAE1sipI97r5J14VZZkho73DRuKGcrYmmCnROGTM
	 6kIgmhnlmTTuWrcIA8gdu5S/uqQ0snOfB7sexuvk2yIaScocTa7/Cxfcr/htsIHusqi4E
	 8l/83QI387GGobq0zw6ebZcYf4xeoIBmyl5YyNZhru2kaPCMmiBPitb0TyGJMwA8SAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848465;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p54OTCucfhaWK1hJgFxCrFQvghsZGTyQ+eBXcjdTIwQ=;
	b=fWkQh7O67NOmvtuI4N9jJ1HNvz6sR3y3vzg0FGn47bYCHd8c9FtFpuqdCZBVb/ixOZlK
	 f0gzWJHxKbHUthurRKjOuyEpjfdbXnoBd4HEPVAf7yqeuXykzpqwaMH1XS4gSwFLjFU+n
	 Rmogk3syNbOHgbWTO4u1WHmffPAZRtcj9PaKlbOHjdMYe1JEYyT0Xl1MG3IhJPmTqNn23
	 SVhsPt08HRfkY7to7PxhvFL4DWj16zytRJAs5u8NBm9gPw+mswJnbsg8qEQ98MDonVwdR
	 zgbFXDQ/miWnpdvnOkAsDzSU43dWtpw2/uKbkSVQIuRLBADXZgkl2PCh6HEsMoEp88w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=fU2qPXo7;
	arc=none smtp.remote-ip=115.124.28.135
Received: from out28-135.mail.aliyun.com (out28-135.mail.aliyun.com [115.124.28.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18792606A31A;
	Mon, 21 Dec 2026 10:21:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18792606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=fU2qPXo7
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797848456; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=p54OTCucfhaWK1hJgFxCrFQvghsZGTyQ+eBXcjdTIwQ=;
	b=fU2qPXo7+dB7zEILODmy9XvnD3wdm5xRXnN+bWQmvYzhtNJIo/8IMq3SXemuRPmAG3jlY7BJwi331ENm4OrhAKaIGu8xDuOT9bXL8daE67jy3V4S7NWHlpg/euTAiCM44PsuJ5lLmXoqQt/1efR+ZTsiA/eDm0XCJFeyc9cz1+g=
X-Alimail-AntiSpam:AC=SUSPECT;BC=0.6204661|-1;BR=01201311R151b1;CH=blue;DM=|SUSPECT|false|;DS=CONTINUE|ham_system_inform|0.0146043-0.00107505-0.984321;FP=10156964320901607234|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034184;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kSrAZ09_1797848454;
Received: from localhost(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kSrAZ09_1797848454 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 18:20:55 +0800
From: Guo Zihao <guozh23@xiaopeng.com>
To: Lino Sanfilippo <LinoSanfilippo@gmx.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v2] net: slicoss: reject transmit completions that name an invalid buffer
Date: Mon, 21 Dec 2026 18:20:54 +0800
Message-ID: <20261221102054.757760-1-guozh23@xiaopeng.com>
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

slic_next_compl_idx() derives the transmit buffer index from the status
descriptor the device writes:

        idx = (le32_to_cpu(stat->hnd) & 0xffff) - 1;

The value is only compared against SLIC_INVALID_STAT_DESC_IDX, so only a
low field of zero is rejected.  Every other result up to 65534 is returned
as an index into txq->txbuffs[], which holds SLIC_NUM_TX_DESCS entries, and
slic_xmit_complete() then unmaps the DMA address stored there and frees the
skb pointer stored there.

The handles are written by the driver in slic_init_tx_queue() as i + 1 for
i in 0 .. SLIC_NUM_TX_DESCS - 1, so a device that behaves correctly only
echoes a value that maps into the ring.  An index that does not name a ring
entry can only come from faulty or malicious hardware.

Return SLIC_SKIP_STAT_DESC_IDX for such an index and have
slic_xmit_complete() warn about it and continue draining the status ring,
in the same way as it already does for a completion that has no skb.  A
low field of zero, whose computed index is 0xffffffff, now takes this path
too instead of ending the loop.

The out of range index is produced by a userspace copy of
slic_xmit_complete(), not by real hardware.  Given a status descriptor
with hnd = 0x101, that copy indexes txbuffs[256] and is reported by
AddressSanitizer:

  ERROR: AddressSanitizer: heap-buffer-overflow
  READ of size 8
  0 bytes to the right of 10240-byte region

Fixes: 60c140df15db ("net: ethernet: slicoss: add slicoss gigabit ethernet driver")
Cc: stable@vger.kernel.org
Reviewed-by: Weibin Liu <liuwb@xiaopeng.com>
Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
---
v2: Report an out of range completion index as SLIC_SKIP_STAT_DESC_IDX and in
    slic_xmit_complete() warn about it and keep draining the ring, instead of
    returning SLIC_INVALID_STAT_DESC_IDX (which ends the loop) and losing the
    completions behind it (Sashiko).  Also say in the commit message that the
    handle is written by the driver, so only faulty hardware triggers this,
    and that the ASan report comes from a userspace copy.

 drivers/net/ethernet/alacritech/slic.h    | 1 +
 drivers/net/ethernet/alacritech/slicoss.c | 8 ++++++++
 2 files changed, 9 insertions(+)

diff --git a/drivers/net/ethernet/alacritech/slic.h b/drivers/net/ethernet/alacritech/slic.h
index f5bb2d9a61be8..0ca4d89f90d5f 100644
--- a/drivers/net/ethernet/alacritech/slic.h
+++ b/drivers/net/ethernet/alacritech/slic.h
@@ -264,6 +264,7 @@
 
 #define SLIC_NUM_STAT_DESC_ARRAYS	4
 #define SLIC_INVALID_STAT_DESC_IDX	0xffffffff
+#define SLIC_SKIP_STAT_DESC_IDX		0xfffffffe
 
 #define SLIC_UPR_LSTAT			0
 #define SLIC_UPR_CONFIG			1
diff --git a/drivers/net/ethernet/alacritech/slicoss.c b/drivers/net/ethernet/alacritech/slicoss.c
index c1949ca060ca8..3e0cfad675d75 100644
--- a/drivers/net/ethernet/alacritech/slicoss.c
+++ b/drivers/net/ethernet/alacritech/slicoss.c
@@ -90,6 +90,8 @@ static unsigned int slic_next_compl_idx(struct slic_device *sdev)
 		return SLIC_INVALID_STAT_DESC_IDX;
 
 	idx = (le32_to_cpu(stat->hnd) & 0xffff) - 1;
+	if (idx >= SLIC_NUM_TX_DESCS)
+		idx = SLIC_SKIP_STAT_DESC_IDX;
 	/* reset desc */
 	stat->hnd = 0;
 	stat->status = 0;
@@ -356,6 +358,12 @@ static void slic_xmit_complete(struct slic_device *sdev)
 		if (idx == SLIC_INVALID_STAT_DESC_IDX)
 			break;
 
+		if (unlikely(idx == SLIC_SKIP_STAT_DESC_IDX)) {
+			if (net_ratelimit())
+				netdev_warn(dev, "invalid tx completion idx\n");
+			continue;
+		}
+
 		txq->done_idx = idx;
 		buff = &txq->txbuffs[idx];
 
-- 
2.50.1

