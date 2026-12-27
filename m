Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798384257;
	b=HUduyr+8I3uEgq2bDxkKtojGOLsIG/G604aT3SWqla55PtBv5JnHifrI6Hcz/PQmqv6m
	 p3MBuKMGKCHdE0skXZXYpYEA+OamLtu79JsvIAgZjatk0AZ5+rQQzFlNpSbAOdSSCnbr1
	 kaGFbAHrFD3kx7eAJNAg7vFkjSx7HGpjMFLhYDYcUAOWDGGXEJIMISWkfQrfUiDk/CJqX
	 o+bD/PVIDAIueGSyeND2AjoVUvlHiG0De0Hq14j+xWR4qtjDul8Zungpphjk686D4WABB
	 MBfbtTAQ/Z6ypCtT01gZ82PWjCZUUIPTIX8QRaGYrvLW3mMT0C2cqPfu0JgRMaOJEAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384257;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ZyCXmC2dYQe3QA5wGau9fZxhVIvjrNFj/j48ElokQ6M=;
	b=vXTBBKiCoSbb0j0RGmZAuD0Ol5dsHEqmP9YqQfFkCOw8l6Fs9pfNs7zd6NTb+z++FDRL
	 GOl7MIFpDlgWwgBoCOSZcItbri7usyoT53lppqGfK9RHBT8RKWCUd2gaTx7fqGCsxDNyb
	 dRlNRdIrZ2QeIt1BT6bK2BCdhkyikBS54o8pdN/p7HiVnV3555CESOy8HHe6dW/nORoqr
	 RQYz7yDeWPGuu/i5S+mkO+s1RQ8d7bdi3J6Z8Fgrv/jCQOiALTsfAQikt5aFApd34nj+O
	 TgfNS7N/OnKSsZL5LPu/iSZGPJFhfYIFTLmyYjJt/o8PGug6dUH8+IdgU+Ex+5kTrcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dIQcTUcH;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B9B5606A31A;
	Sun, 27 Dec 2026 15:10:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B9B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dIQcTUcH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Zy
	CXmC2dYQe3QA5wGau9fZxhVIvjrNFj/j48ElokQ6M=; b=dIQcTUcHMnwURYqpxk
	x5JzwWfFfjybnMwpYTs7K4363FG28rh3gkFukzAcv/kc1b1BJY5v8yAZb+zTxCef
	Zp6aNX+UgNiG1AR6KOEcM9bGYllteArMhb4HRDwvkKQtJcfciTQgZUdJaNN/IDBH
	ManwtjUmIJg04b04s1jwy9vdM=
Received: from 163.com (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgCXDkJfKjFr3cbEOQ--.53857S2;
	Sun, 27 Dec 2026 23:10:24 +0800 (CST)
From: Zeknes <zeknes@163.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Wangao Wang <wangao.wang@oss.qualcomm.com>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: iris: only allocate the IBC buffer for AV1 decode
Date: Sun, 27 Dec 2026 23:10:23 +0800
Message-ID: <20261227151023.1259410-1-zeknes@163.com>
X-Mailer: git-send-email 2.98.0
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
X-CM-TRANSID:PigvCgCXDkJfKjFr3cbEOQ--.53857S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cw4kJr4furWfXr18ury5twb_yoW8uFyrpa
	1FkFWfCrW8GF40yw4kCa1FvFs0yFyqgFW5uFZ293sxAw15ZFZF9rn5tFyfGFykZF1Iv3W5
	uFnrXFWS9ws0vr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UvoGdUUUUU=
X-CM-SenderInfo: x2hn0vrv6rljoofrz/xtbC7gDJRWsxKmAlGQAA3O

The HFI Gen2 decoder input internal buffer table
(sm8550_dec_ip_int_buf_tbl) includes BUF_PARTIAL for every codec,
including platforms using iris_hfi_gen2_no_av1_data. Because
iris_vpu_dec_partial_size() unconditionally calls
hfi_buffer_ibc_av1d(), H.264, HEVC, and VP9 decode sessions also
allocate a full UBWC AV1 intra block copy surface.

At 1920x1080, 3840x2160, and 7680x4320 this wastes 4,210,688,
16,736,256, and 66,670,592 bytes respectively per set of input internal
buffers. At the first source change, the replacement set is allocated
before firmware release replies free the previous set, doubling the
wasted DMA/IOVA space.

Return zero for codecs other than V4L2_PIX_FMT_AV1.
iris_create_internal_buffer() already skips zero-sized buffers.

Fixes: 819fcf055438 ("media: iris: Add internal buffer calculation for AV1 decoder")
Cc: stable@vger.kernel.org
Signed-off-by: Zeknes <zeknes@163.com>
---
Tested on Lenovo Legion Tab Y700 5th Gen (TB323FU, Kaanapali / Iris4
VPU4x): 34/34 bit-exact V4L2 hardware decode runs (H.264 8-bit, HEVC
8/10-bit, VP9 8/10-bit, AV1 8/10-bit across 720p/1080p/1440p/4K and
portrait), plus H.264 and HEVC 1080p hardware encode, with 0 Iris
errors in dmesg.

Note: this also protects VPU4x once the pending AV1 buffer patch
(which adds BUF_PARTIAL to iris_vpu4x_buf_size()) lands.

 drivers/media/platform/qcom/iris/iris_vpu_buffer.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
index 574df1b8e..eb151337f 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
@@ -1294,6 +1294,9 @@ static u32 iris_vpu_dec_partial_size(struct iris_inst *inst)
 	u32 height = f->fmt.pix_mp.height;
 	u32 width = f->fmt.pix_mp.width;
 
+	if (inst->codec != V4L2_PIX_FMT_AV1)
+		return 0;
+
 	return hfi_buffer_ibc_av1d(width, height);
 }
 

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.56.1

