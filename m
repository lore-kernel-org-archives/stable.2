Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524667;
	b=w5ZOMpucgCR07VshfxhATWpToMWArb75LifLMzg/AU7p2Q/j0YKUPo6dd+KcMAgZO+fv
	 sRt6fvfbsxlzxTBIdzMeboeLQukuKa8HfDZbQmcQjmXrumdBNfnNxF/vrwqI9vPTMiei6
	 iM8cSDLmpJ6oJjN2/oZOPmwv9LROBUhtR4PtvIhh7QNN83ScMyPM5yKPuf2Uh0zF9AzAM
	 BnagVCBYIAiZ3iY2/jaOpC2hMUDDr+ez+VmdM+J11HFCSWoZ8U7H5OemY1VIKTlwcvRdm
	 uqwP+E39R3miLXrkOZ6Ju3RCHAr4I2umyW//aQe+MgbvhkMmzvsw04HyNLCTlPNjaIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524667;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=SKvf5xS09zEf8ZTOJZSV3r3FjjjSQt8qDGZnb5mVX5M=;
	b=K/F6sS61UPMbCG18Ad0msCzyeWIS8YWSOzaDr8IrPXY3PhCQwrSSuC2HeM0RkDXZAsPt
	 o7lS4DTthFRmBkrPmUjvT1zAYcBW2Jvg/toxPy6Sn8DnMDzLos5wQ5gbqREkWkV+gXgaB
	 pku4z0NbT6hCQUb1/1fxgDY4s0u8rDTAslRSndAjCa+2fhSBt04Tgys+df2FmUT46wrqL
	 rPwCgP6ihQqjSwh8FroJasjs8ZRLEBctOPNjUnxOQMHwc6nBtZa6+eZn3ReSkKhDHS8Aa
	 8ePosPAy3z67MutPZECYOP11jWGXJnCftxC1zopVjfmqDnOApakz0tbS12OnH72cHKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="d85+vV+/";
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB92606A333
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:24:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDB92606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=d85+vV+/
Received: from pps.filterd (m0109331.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHG1hRK572519
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 08:24:25 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=SKvf5xS09zEf8ZTOJZSV3r3FjjjSQt8qDGZnb
	5mVX5M=; b=d85+vV+/3ICAM7o/xUKDsFNBH2XEFt65jQirtjB4gvnv480o12nyH
	2glWHAn5KD/o84AaAnutjlIrn7BGozUdSZbK80uB9fOoSMVawN5wLom8LDBINpwQ
	cbKTRiLS58ZZbyczU2YrJi2a+OkeT3j391HJUgfb8V+bLOzSJNY+R8/gyxeIZHnk
	0d7g760DCETLKfS83dlbOxKLoPuOYtMES+uRDFmrtpoztNDk/qCmv7aMXr0Qk4IF
	sp5SSA6quHQkxJh7VQfkLfSvNlcAJYbb0SATSmd4b/wtn3AJDwY8StZQwRLfg6Kg
	xIBQTWqSb+jrBM0W1RjAD8qP/ae5xwswg==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jme1t1x2n-19
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 08:24:25 -0800 (PST)
Received: from twshared11016.03.snb2.facebook.com (2620:10d:c0a9:76::dac1) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Thu, 17 Dec 2026 16:24:18 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id D76B430D72FD8; Thu, 17 Dec 2026 08:24:15 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-block@vger.kernel.org>, <linux-nvme@lists.infradead.org>,
        <axboe@kernel.dk>, <hch@lst.de>, <mkp@kernel.org>
CC: <anuj20.g@samsung.com>, <cachen@purestorage.com>, <joshi.k@samsung.com>,
        Keith Busch <kbusch@kernel.org>, <stable@vger.kernel.org>
Subject: [PATCH v2 03/11] nvme-pci: fall back to the DMA iterator for a multi-vector MPTR payload
Date: Thu, 17 Dec 2026 08:24:05 -0800
Message-ID: <20261217162413.3308252-4-kbusch@meta.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfXwReExrIXSnb2
 LIBuR9B8FMJF/x6P2e78DUhQ0HXFuW9gJHuho0SOHjMVDOK++6MT9LnrUSaHyM7uZuGeEE8Oz7f
 kIK8W5EFSupszJScfEkcIYADB4MgwNnnr8npbR50d7AZ1y1MwFWBv7VheC5AqP+NxPPsI9ILuUx
 05c98raZ6yO828xuwwEuK5xgcoMq9u87NXxNwXOzfv1dIsM6G8RV5B99XZzRE0j/KDn5nzKNUVm
 B0b5oXBDXgGLFrtM1Yf9Uot1+eP18QkVfEJKbRV8NtCG4EnT9wjy67WDZsFQD/1d1wEr7HydPIO
 j4VvJlDDqgyylzxTACUjreOREcEd0RABLRJvEp+HChLjKpX+hUV3fS+9eGzFnQ94bj46ovTJyMM
 RSNBBXuBueqW1UtLz1uZpF9j0bfqANnRtsNlMfLo/QXsQdIwKN36Q+19Rds+8jwrLY8gKioAedm
 rnmiWVI7TvLQXz/y61Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX6Q8cdzH+9cVE
 20xiU6hzZuUqEgE+ywpnlhCExvrk2HFZIb19KWEbVVnlyOo4Mf3WabWJdpqO4Uy6/FSBOwLkEgW
 owPiBNy18tR18tVY2wZ4OFVoJxX2PVw=
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b240cb9 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=wpfVPzegXHpEFt3DAXn9:22 a=VwQbUJbxAAAA:8 a=JgwBFJ4kb2DjPBQR328A:9
X-Proofpoint-GUID: KxkK1tPnXVWLVye0xxfsooqR4Llo2BzJ
X-Proofpoint-ORIG-GUID: KxkK1tPnXVWLVye0xxfsooqR4Llo2BzJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01

From: Keith Busch <kbusch@kernel.org>

The single metadata pointer fast path maps only the first integrity
vector, but a single integrity segment can span several physically
contiguous vectors, or several bios in a request recounted for a stacked
queue. The controller then transfers metadata beyond the mapping. Use
the coalescing DMA iterator whenever the first vector doesn't cover the
command's metadata.

Fixes: 3d8b5a22d4043 ("block: add support to pass user meta buffer")
Fixes: 2c6e6a18a37b9 ("block: recompute nr_integrity_segments in blk_inse=
rt_cloned_request")
Cc: stable@vger.kernel.org
Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 drivers/nvme/host/pci.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 72c95342afeb1..f4a6c6105ae29 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -1602,7 +1602,10 @@ static blk_status_t nvme_pci_setup_meta_mptr(struc=
t request *req)
 	struct nvme_queue *nvmeq =3D req->mq_hctx->driver_data;
 	struct bio_vec bv =3D rq_integrity_vec(req);
=20
-	if (is_pci_p2pdma_page(bv.bv_page))
+	/* the payload may span multiple vectors or bios */
+	if (is_pci_p2pdma_page(bv.bv_page) ||
+	    bv.bv_len < bio_integrity_bytes(&req->q->limits.integrity,
+					    blk_rq_sectors(req)))
 		return nvme_pci_setup_meta_iter(req);
=20
 	iod->meta_dma =3D dma_map_bvec(nvmeq->dev->dev, &bv, rq_dma_dir(req), 0=
);
--=20
2.52.1


