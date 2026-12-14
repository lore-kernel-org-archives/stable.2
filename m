Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271894;
	b=V2yRU6jB91IYr9HrM4Do9s5CczQTCf2ZWpDct7n2GCII5AoN18r1SFM54l/t6fylH/8r
	 ClD8lz7Dl+B90vg09ZBtYmx4k16+K2BId8Yx0u3KmCARWV0etJWkaJOKUL23RpeKKfYXi
	 oIYz0VCONPq/L3s664k6KvXx52PvZG9clk63nAIcrTbXF9IMwiqLnIHI3KtLql8Ix0b+4
	 7sOlxx+x0h8866MmEkh3CB8KIXovT9BXiOMoIXoo6n52NT/YzzprT30k1Rj5JvqMN3Fvl
	 tZ+mFJ/AO34/X9dyhS8C5mrow58SHSkI2NW80z0RGbx6vUUJXr+rVLactg1WFxMVEKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271894;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=Gt6t4amSQLj/JxoMNqNjEqLGWx7piBMFNIChfiAWVEo=;
	b=j9dsaoxEFL5HAaIN3yhudJNkTnR7wVwf1PO572FaKAXmNwc/q9hv+s1O5MV6hfwv15hn
	 u9SU45kcsbbBRdT+ihrFHn6BXqB0reqGTOgYtXrgeL06VHJkNWxQ/MpCTxdmLmsjmfzVZ
	 0mfvswg5UxUlybg1eyESX5NKTaVdIRfrVXFUtn28ZRByux3d2iln25yYshdmPkRNM/87o
	 w6lsfxmnGVlq6XVagJicUOpT47h5obWAUIsffRvNJnHPfC75fCZS0na9JfxUGUOloe5Zf
	 4retVs+1VVuNdgB42Uw0erSanReIZfy8pYiTe9iXH1BS3pwrVoNP7JiqikURAMjzlKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=cbdZbGV0;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C21D606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 18:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C21D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=cbdZbGV0
Received: from pps.filterd (m0044010.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEG9dGM2909759
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:11:33 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=Gt6t4amSQLj/JxoMNqNjEqLGWx7piBMFNIChf
	iAWVEo=; b=cbdZbGV0KTk55oVFbBMUir68G1Rg0pnIyjlbDGMPUdq7neZ0jEBgI
	9LCxoJaG3Ekxgz2kmEta5lbJOcs/k3IWPuWiEBHGVRTZoTOUCWbu+XTuK4rbyANd
	KhJHcLFrukJPdKJ1l7XpXVidtaWtwbSppohtur1SqJfwgEAHqbk6VD2Ezan9ijB3
	CobUAFyUzwRz8IJy7GTZlBVvwqAAiUall32bh8RC82FqhgpvcaOEZE+px9RixOJ3
	qbGSChcqCF1F43AU2QwWeXnOBR13kfoxFqLoooG0eiP+seDKPqBBcBHt/Xnx9DGB
	GRfWG53bpqw6cHDcOJOiD6O6TwPw5zPkA==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jh2f231sg-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:11:33 -0800 (PST)
Received: from twshared51487.51.prn1.facebook.com (2620:10d:c085:108::150d) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 18:11:32 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 2A20C30AC43D5; Mon, 14 Dec 2026 09:51:58 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <axboe@kernel.dk>, <linux-block@vger.kernel.org>
CC: <linux-nvme@lists.infradead.org>, <hch@lst.de>, <mkp@kernel.org>,
        <joshi.k@samsung.com>, <anuj20.g@samsung.com>,
        Keith Busch
	<kbusch@kernel.org>, <stable@vger.kernel.org>
Subject: [PATCH 02/11] blk-mq-dma: don't coalesce integrity mappings
Date: Mon, 14 Dec 2026 09:51:43 -0800
Message-ID: <20261214175152.2978421-3-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261214175152.2978421-1-kbusch@meta.com>
References: <20261214175152.2978421-1-kbusch@meta.com>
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
X-Proofpoint-ORIG-GUID: ZzCR4zp5CpQHmH2Lsq6klrfapFtdVwn_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MiBTYWx0ZWRfXxH/d0zT+TDp1
 CngskHqvftTyqDyhp6laWUk9Ilyl7UohL1m8z2fHFUkDmPGU4gMKyjZ/ZTcM/xtG1tSnFSPAL86
 WVW5/j87k9Y89x43iLQsrIB8ajATTg0=
X-Authority-Analysis: v=2.4 cv=Yp6a1IYX c=1 sm=1 tr=0 ts=6b203155 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=8elwO82fXORLTBIkMd32:22 a=VwQbUJbxAAAA:8 a=rMJywy_Cj2s-HsxYqbEA:9
X-Proofpoint-GUID: ZzCR4zp5CpQHmH2Lsq6klrfapFtdVwn_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MiBTYWx0ZWRfX/rggwv31GoXD
 cgGwm/U5U8drLFyW8i16wWepRJab3lDmhgsUGcdf9mGHNRDK4UtgVVytT5y0nHR9SBIyoUxz+1K
 rfS5KK+AXswAkuUqtsAhDTFNgox0Nuq7wbB+KNayq0nvLdgXzH3T1uufm9nquyLmjlRUv/lHfHq
 oxnkrJ6hny3ruD1PBy4BIHeO14hrupPZnP06iJUTorsrKFUssjQb36HQVPSLOHIC5Aue6rB8mYo
 Vh0uf2KQRtzQZqY/yn6fTvKT1QaH0/suvAyxSNC4J1QwaCsmJnvKeRAQr3D1fPRlHdub2xt0S34
 dQqsvmL+9dcNpGDT0+pMcwnD6sN8EouawEh3sjIJfszBSGqhekiVrHmgqCVjTa4YCDJ4be7kStm
 l27RbWR7npbYC5xia6SkydQlrd2NKSaXGOPvKpiB+DdjHyC6v72xwMN1MtHxEeAcv/H5y8tkn4p
 zdvdDY4qd3y/2Y4RMUw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01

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


