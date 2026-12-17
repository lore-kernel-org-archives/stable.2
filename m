Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492085;
	b=YkoFpbvEWpiktsDOD2/AALfBoqs76ZWFUqglFRB3jHjYuUG1eODJQnD4I53PdfWVo/qM
	 IHWlGV3Dnd9BH4av3Q9PtxaikT2DOK0q2Ut+C86IBBtRPO+wCcFhmDY6Hsa9P+cgVTC/1
	 e0oTczserMguWLYrajM2Ilek9ewUOIFO1pWftihpAuaPjrtgjEPX5bGD4cZxPFQEXObtJ
	 UnEQHk4qsJ7F9Q4T8Pi1vlo8ENMIxy2q/+Xm1ec1yerl1c46QLa858rm/sM6Blg1/+ZjY
	 NIVRAW7E5qJMADPVxBBSfnGbCzbH79ucqL3OXqavB9fgF1u/N4NGIRAeu9mXjaYMU+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492085;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BKp9mMYfIs3BE5bgAXcK8z80Xy4iDaDsYxSTWWJMkXE=;
	b=gRk2a3YOr8X2ZfE3ZN9gMdoDBU+2ueiLe63Iu9ifK6dd5mCXllWE/ePilm20nSrWwwhd
	 DszczCQgs59+1wujRHtsvUvFB0WjeaRLvCmRhBDBKTaqItcoYMvHZRhkPE+rWXCtBiPaa
	 kSHgCXnuRjjN+nOs699gxV1xU/Dls7xzpsRg8dPBcKo4gW/efrqAL1A1KOx7smqyhjmJg
	 8hcTqeWrURarqpOH7+STk5Q/i0/Jr4yRuoMIHP4LIofADTAlcboQHzJ2tw8E7y8yCdlDa
	 4OCGE01kb99Sh/I64FyZYeaKKVsMF2A0ed8uYK/vypbIUqfFtqIueXkzssuWD5KbhTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=g6FLVFuO;
	arc=none smtp.remote-ip=115.124.28.145
Received: from out28-145.mail.aliyun.com (out28-145.mail.aliyun.com [115.124.28.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC38D606A329;
	Thu, 17 Dec 2026 07:21:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC38D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=g6FLVFuO
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797492079; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=BKp9mMYfIs3BE5bgAXcK8z80Xy4iDaDsYxSTWWJMkXE=;
	b=g6FLVFuOl2sJLluC1Eg23utPWoEF22thk7ijS8bOcqQ60fjbADya7XMywlXj9hlME44jNruHJzXZFy3JxwOKLfxWYLyF1m9TW/a1xffEMv8Vg50/ZMb6H2tbNkMYWoA2Qtk+96SiMaLvhZZ3TNm1y1Idk0jlfC5DzAMDV4vkJmk=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.2843753|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00300176-0.000508656-0.99649;FP=10156884056515110854|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032056217;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kPyUr8X_1797492078;
Received: from localhost(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kPyUr8X_1797492078 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 15:21:19 +0800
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
Subject: [PATCH net] net: slicoss: reject transmit completions that name an invalid buffer
Date: Thu, 17 Dec 2026 15:21:18 +0800
Message-ID: <20261217072118.2322030-1-guozh23@xiaopeng.com>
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

Treat an index that does not describe a ring entry as an invalid
completion, the same way as the empty descriptor above.

A userspace copy of slic_xmit_complete(), given a status descriptor with
hnd = 0x101, indexes txbuffs[256] and is reported by AddressSanitizer:

  ERROR: AddressSanitizer: heap-buffer-overflow
  READ of size 8
  0 bytes to the right of 10240-byte region

Fixes: 60c140df15db ("net: ethernet: slicoss: add slicoss gigabit ethernet driver")
Cc: stable@vger.kernel.org
Reviewed-by: Weibin Liu <liuwb@xiaopeng.com>
Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
---
 drivers/net/ethernet/alacritech/slicoss.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/alacritech/slicoss.c b/drivers/net/ethernet/alacritech/slicoss.c
index c1949ca060ca..15e4e7a1bc3f 100644
--- a/drivers/net/ethernet/alacritech/slicoss.c
+++ b/drivers/net/ethernet/alacritech/slicoss.c
@@ -90,6 +90,8 @@ static unsigned int slic_next_compl_idx(struct slic_device *sdev)
 		return SLIC_INVALID_STAT_DESC_IDX;
 
 	idx = (le32_to_cpu(stat->hnd) & 0xffff) - 1;
+	if (idx >= SLIC_NUM_TX_DESCS)
+		idx = SLIC_INVALID_STAT_DESC_IDX;
 	/* reset desc */
 	stat->hnd = 0;
 	stat->status = 0;
-- 
2.50.1

