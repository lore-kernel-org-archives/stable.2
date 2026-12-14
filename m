Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272118;
	b=p26mSkgBqVeeuEVtxfwJn6FO+cKGb62FKZF1K6un71d7aUnSFNWozr9pPpDtEEbGwOzo
	 Rx2ZIc83kC9qjlnM802lQbfLtKf2AOaJ2Ez7Nj8MWRuLsztVV4r7ffD7GR3cLmSgudU/7
	 e+sp3l0E7dW2i0nnLmK8Mak3NuHp49VwzeyohOIDXpr6hYpFF49F75uDswp6bBUH9xD/R
	 R8DbQMEycYV0xwQg/NbhAJLaGIQQqTxJC3NBLKdd2UIPw280Wq8Ed+4N9ILlTEEkwcX0R
	 I9A8DDK+sbRxwSyYJz0UQPyZbSehUy/eDeCPTkJKOAm+t61YwIhQ+TBqoLgrSo/IoNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272118;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=YRN0XKTeHCef7o1Ea9VZZsyw0HU7Rakd9sbIVaMouGU=;
	b=pJj/wAGwJUCe671G7fM0KShEQqvXL8putU8vcgeVgyHs78FdD3xcYOzM/puch8E++KSo
	 CA/8fxhpDVBmGw0t+g7lz66u6ZU/TY1u4wf/fx2rsUPRtH+ZXXzSIC34g+hHxOuJUE6aD
	 hDTJm3ajFKlIoBbDDrq4gmlcI+ARK7rRlfr+WBslsZVXNiVdDrqcyrzgWSlsJBw0QY9SL
	 qBI2RYFb+dpg+5WUy7QvYukvC4hGKMxU3JfZPXYFQqfmp/bF7ZAPr0Z3diKIsyW6D01AD
	 J2+MafJ+NLD63GwPeGXEb+mariI0t/tBfrNcpF1RMruz8zh8RhAohQaFffnIm9xTFNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=bdyl0vhw;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F41BC606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 18:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F41BC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=bdyl0vhw
Received: from pps.filterd (m0109334.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEG9foV1287212
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:15:17 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=YRN0XKTeHCef7o1Ea9VZZsyw0HU7Rakd9sbIV
	aMouGU=; b=bdyl0vhw9zX6d5qGfC3W+vqmQK/onsrD9zvb1qGEOdEOQu4GljVX5
	Lo3q8MqrVOdRupVj75DxngacB3xLWDXP8McSdOsUFgsKNtWI8FmEFlD2NL8qElw8
	AnTErDvMGcKPXgK6jvX/Affq+t72wToCDKAn8f7FNCk/V1R3ZRMqSuNhue7aVES2
	iAmyYq3ICfKGQHylZt7Qzep0+TRZ0HqguvEFSr4Zvo4wvZm+oKQaE8uoCjBi1gbx
	Bey0XwFTPWfXrwbHDkTeC+X8CosT4PgnmSRG1DKtWhtxBzKHyW6Cg6tZv0PpRtw2
	L81y4XK9bz5pQy8gCu7mOCFIDSll9qNQQ==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jh6ekjeb1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:15:17 -0800 (PST)
Received: from twshared98031.17.frc2.facebook.com (2620:10d:c0a8:fe::f072) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 18:15:15 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 73DEB30AC43DD; Mon, 14 Dec 2026 09:52:00 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <axboe@kernel.dk>, <linux-block@vger.kernel.org>
CC: <linux-nvme@lists.infradead.org>, <hch@lst.de>, <mkp@kernel.org>,
        <joshi.k@samsung.com>, <anuj20.g@samsung.com>,
        Keith Busch
	<kbusch@kernel.org>, <stable@vger.kernel.org>
Subject: [PATCH 03/11] nvme-pci: fall back to the DMA iterator for a multi-vector MPTR payload
Date: Mon, 14 Dec 2026 09:51:44 -0800
Message-ID: <20261214175152.2978421-4-kbusch@meta.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MiBTYWx0ZWRfX8gPcw/judPpQ
 x/YGq+QlxB0GS3Onrkprk2Wy5DrH1BEWBrL0Ds93eoE3TwUP0/kccoRJDR2WGGy6TXNB0s6TmdV
 2hJ24s4uZaXiCJ5HsHmPBvo4z98fxyc=
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b203235 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=crHB47gyY4rKiduisYu9:22 a=VwQbUJbxAAAA:8 a=JgwBFJ4kb2DjPBQR328A:9
X-Proofpoint-GUID: 54amHt84kvOuRZJ0Ti3fhmUU3QTCzi44
X-Proofpoint-ORIG-GUID: 54amHt84kvOuRZJ0Ti3fhmUU3QTCzi44
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MiBTYWx0ZWRfX++NhtVYF6Q5G
 E3CPAtuOQ3IP2qD/am5JHGv9c36LUcrEq+xINprDjr+0P1PZXruiTSIKFRJ5wZVihpSBNOgNyuv
 JIPTIwfZwArQWgsKhDfSawx5oCY+E/OPduQcQNAmgkHbf5IhmvdrJmmxDb5gIj3HjHafcREjb5h
 XC9nCGUDn9nlFFIxOCXCQwHUPSauz70n8mrKOVW4aOy9q2IRY8EEWN+KIyem5Ve1tnzTippro9k
 VML6nh5RdmpdxW2kk7yj0JI+BaOy5rZNi/kcUMYIGlceVgHidUIj35gBden6cz7ePewyAdPtJJZ
 KnrOTiFK7udchTp+TDvoFzoO0bS+rAOiK9afPuy6ToYvGwKFSeZxviiEkUlGFpLDg/2SAUgg4gr
 ONyYFghiYoMzMaNFo5rFSt2pCzrhhgvdGxw6i4jFPOp6WjNxlltru0mpl0tm7inSKDmr5Qjk9hy
 4LhOMLl1AOqYQPFISlA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01

From: Keith Busch <kbusch@kernel.org>

The single metadata pointer fast path maps only the first integrity
vector, but a single integrity segment can span several physically
contiguous vectors, or several bios in a request recounted for a stacked
queue. The controller then transfers metadata beyond the DMA mapping.
Use the coalescing DMA iterator whenever the first vector doesn't cover
the command's metadata.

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


