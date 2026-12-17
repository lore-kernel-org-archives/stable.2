Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524660;
	b=JDS9sNUQZFi8u7b328IX+BMjYJ0PJfNbjK0y4TxTSGKvp9ggbDPxkdeKa06MAToY7bMK
	 EW9Ssl1NP6363SFfDmuC1R4Y6eQrynFfqPeQGpeoJGBUq5WtpBC87rob9p9nr13bBozaa
	 9AfR5lOYCP+gu2cnZvF8UIZkabRzYcHURJjMunySonFI4VZXYnlhxaWYdq59tP4PFPFW/
	 06QY7ZwwfMnFZ1TdUoXtCG65b9fejnsFOAo1jV8+rIagSBXa1HU7NBxb4D+qixyKqBkLR
	 Txj63jVwmGhnjVEiWgLa9j4pExdW+zvObEmjVkZG86PODcnzOi2apw5Q0x3KqIP9BQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524660;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=Gt6t4amSQLj/JxoMNqNjEqLGWx7piBMFNIChfiAWVEo=;
	b=Bb+I8RQaC9+9vfQmg1kNXLfqdik26RHLt5DVl1BXnqVGVDNt+xq0swDjMhA2ABuAvbt9
	 2yYJ7bCWznM0NRUnkD2j4uu/FOl2WPB1WIC9C3sl4uBgxtBMfL1l0YtPQCUCNzrmqztXP
	 LzpJ3Gu++UoFBtniVdnzrMpU7U2fxW253W2LlKtcC5dCnXnj1HX8Z+wra6GQOE+ydHRdS
	 JC08dEjDyMujil1kucfXqWztCHiA9PMvXhTAzR5iwdtfBKjUnxCFw2Y9DbmNgNes9iIqU
	 u/QepfuBeIsgUupYv5VKlMoHNrN5musCs2miciKbopg3SlBqeot+6TR8+Js5DSd7PaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=DyDkrXeX;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B446606A32E
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:24:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B446606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=DyDkrXeX
Received: from pps.filterd (m0528008.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHG1cb1513214
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 08:24:19 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=Gt6t4amSQLj/JxoMNqNjEqLGWx7piBMFNIChf
	iAWVEo=; b=DyDkrXeXzy2fb2sNHsRs6VpppOPW4fg+P/tabP53YfKd513DItVrp
	07GmPBMt6/TFh5ueP5C5gOrzXVQJuG1q+RrR+LYld0htntPlMTp9Q21VfNu5YGFC
	VY1A2iwGYrOi1E3inkxMT5mLdWPQzDEXwPpIl1SX9bnYaE3bvNnZb8lvpJG+dnuC
	hIAtKTNG4ZcvET/kjO1H68OCn1Fnx017R5CWOWv6aGqlMMyPSyTiD96IwKZFBCtU
	/NyUM8OJ4hrk7FRMo16KMawIyaQp1xnJ7q8BSKSMQZxCFnCjrwJBxznb/s0r1F17
	t0KiEB2vZhTBsJdBOojBxeT9Y2OOHiN6g==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jm57uv8rj-3
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 08:24:19 -0800 (PST)
Received: from twshared11016.03.snb2.facebook.com (2620:10d:c0a9:76::9274) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Thu, 17 Dec 2026 16:24:17 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id C812930D72FD6; Thu, 17 Dec 2026 08:24:15 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-block@vger.kernel.org>, <linux-nvme@lists.infradead.org>,
        <axboe@kernel.dk>, <hch@lst.de>, <mkp@kernel.org>
CC: <anuj20.g@samsung.com>, <cachen@purestorage.com>, <joshi.k@samsung.com>,
        Keith Busch <kbusch@kernel.org>, <stable@vger.kernel.org>
Subject: [PATCH v2 02/11] blk-mq-dma: don't coalesce integrity mappings
Date: Thu, 17 Dec 2026 08:24:04 -0800
Message-ID: <20261217162413.3308252-3-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261217162413.3308252-1-kbusch@meta.com>
References: <20261217162413.3308252-1-kbusch@meta.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfXwdm5tIyizx0u
 BRyrlx8yqctKNGY2Y2AUkwPlQM7w4GthQelfjRwTae1AD1nQAlzloxNMmoZi5IAxiTXtFLdiMm/
 NNVy5tUT6X0g6Vp/eS31GU2ONT9rMnw=
X-Proofpoint-GUID: BGFdXP26wTpert2iFm3rFIYbuic6VriY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX+twSWCqmyNct
 K0JpGUZxOfwm/MHmKzFnJ+CJ0sHFtyRNkznR00+bWIDvEsz31XB/qkXPX/fgmr2Hg+zgM3RbiIL
 mtM5DlDeWTN/o1yflOi06fkUaGLKYzJOGAk1jydbZqRjzDd6X+H8N2wWnaehv60o/4Wc2CjlqtY
 eQwZ49Scj206vFWLMBgMRJvBitZGoAJ2BDAe7cTOglfpQ6L2HB+pzAZC6EaKuwdD/fXTPARtizp
 YmxoPMVhvhuMbCKa19pXMwQ6k9d0CR0sbS/nNb77J2ZYsQlvXZr2Im3rhhZyXHk8g5JphHEByi+
 DY3egOQ+/3Xhzzxw11JUWgtyfTt+I7KShzaB6BFoAUPXI3btEvcfXOpWU0ee1cFmnnvkzEh1+Iu
 4a3484N5ovAf8M9AlZx9uaWxkd+ZCy79A7IkKOQfJw2F5h+wS3yK7l/wTq3WKivlXtHPW9n6YSb
 skqxHZyVQpnaZ9cqiAw==
X-Authority-Analysis: v=2.4 cv=Zox4uN7G c=1 sm=1 tr=0 ts=6b240cb3 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=_1IyUuN4QrATX339ibzo:22 a=VwQbUJbxAAAA:8 a=rMJywy_Cj2s-HsxYqbEA:9
X-Proofpoint-ORIG-GUID: BGFdXP26wTpert2iFm3rFIYbuic6VriY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01

From: Keith Busch <kbusch@kernel.org>

The IOVA path requires every segment after the first to start and end on
the IOMMU merge boundary. The request's gap mask only describes the data
segments, so integrity segments that aren't aligned fail to link once
the data allows coalescing. Map integrity segments directly instead.

Fixes: 2f6b2565d43cd ("block: accumulate memory segment gaps per bio")
Cc: stable@vger.kernel.org
Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 block/blk-mq-dma.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/block/blk-mq-dma.c b/block/blk-mq-dma.c
index aa578d98233bc..5f17d8c2058c9 100644
--- a/block/blk-mq-dma.c
+++ b/block/blk-mq-dma.c
@@ -199,7 +199,8 @@ static bool blk_dma_map_iter_start(struct request *re=
q, struct device *dma_dev,
 		return false;
 	}
=20
-	if (blk_can_dma_map_iova(req, dma_dev) &&
+	/* the request's gap mask describes the data, not the integrity */
+	if (!iter->iter.is_integrity && blk_can_dma_map_iova(req, dma_dev) &&
 	    dma_iova_try_alloc(dma_dev, state, vec.paddr, total_len))
 		return blk_rq_dma_map_iova(req, dma_dev, state, iter, &vec);
 	memset(state, 0, sizeof(*state));
--=20
2.52.1


