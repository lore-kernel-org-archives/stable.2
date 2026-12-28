Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798422236;
	b=r5Ub7Gs3zOixkXcTZVOQMf8MqJGwOCZ4zO6JwrfGVaicRsXPNGn6AUGwMZbQJiH0TzFX
	 68Fcav3cLtyJwlNRaG9l9QYm1HV4ENB8DsKhkT2GtxGSJGpLgizBb45tOAd+TWFALZEvr
	 zrOwULartuVwDsBlT696NoCMH0bm0RnWe4lgJLL3ljQxSOVn0VaXraIh8Re+F6nPcL4RR
	 k7kpqNPEC5qjp/LevftFRhAEBDZUA3kah3W4euVxDdoITP1P54EpvgWkp9K2j0sEfIiEC
	 ctxARzPwR8yt3vXGpIFN/ias+8eNDzLDLnf1MUAxXKV/CdViFHzejQix1YLd5uZR31A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798422236;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=U4j9WIbPB0kdDvjsK6IpUPI3BEuIqHZn24IfzVEI9oc=;
	b=xd17ilPf1v/P7exI4sEiCbm+tIBQnz9aan7PXRoP0TIQ8qBd3XGUGasZDGlyPVavX0gG
	 eo0hu3ywbIQ6Nhy54MpFIQGSGnjG1tBXxiliwcHrBu8XdZ9gps6swA2GnB30YLWm6OITo
	 dwBu0fK/I4VnHEkJYBTJZKJ4MpNvnuU7f3LZMG31O/Mtuf3u41FpIhaFknU41dXv+11KK
	 tO5K2O3Q/vpULuQ2lbWQ1uXJWw9h51DQLFn3lOjD7m+XD/TKtqNGbbi+hXqPsDPPwrh++
	 XUTod88e9M+gXmk2YQYJQapeCc93F6T3DQuHTGY+P2mp4szT7jTK2ftViO3V3DPtPkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Zr8IGWIJ;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 047A4606A31F;
	Mon, 28 Dec 2026 01:43:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 047A4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Zr8IGWIJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=U4
	j9WIbPB0kdDvjsK6IpUPI3BEuIqHZn24IfzVEI9oc=; b=Zr8IGWIJYG5P110suk
	eoeCpp+txPadYiPOkXthQDUT/vzj//EiO+WmaRqmRj0vqrWM3PePWYrxLxZU9NOU
	h9zV7jjtkqYuA0EvBNOvoI76/QTlHwKrEPL3TmC3oLneMpX0cEaOlL3eTrGRPM/N
	du43GIZY+SCYghLtyExCNenjo=
Received: from rog (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDnr4TCvjFr4sZESA--.29291S2;
	Mon, 28 Dec 2026 09:43:30 +0800 (CST)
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
Subject: [PATCH v2] media: iris: only allocate the IBC buffer for AV1 decode
Date: Mon, 28 Dec 2026 09:43:23 +0800
Message-ID: <20261228014323.3586628-1-zeknes@163.com>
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
X-CM-TRANSID:_____wDnr4TCvjFr4sZESA--.29291S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cw4kJry5Xr47Jr1xAw43Wrg_yoW8KF1xpa
	1FkFWxCr48JF10yr4kGa1rAFs5tFyqgFW5uFZ29343Aw15ZFsF9rnYkF1fGFWDZFyIva45
	ZFnrXFWI9a1qvr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U9IDcUUUUU=
X-CM-SenderInfo: x2hn0vrv6rljoofrz/xtbC7gMHgmsxvsPx0wAA3t

The HFI Gen2 decoder input internal buffer table
(sm8550_dec_ip_int_buf_tbl) includes BUF_PARTIAL for every codec,
including platforms using iris_hfi_milos_data. Because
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
Changes in v2:
- Fix firmware data struct name in commit message
  (iris_hfi_gen2_no_av1_data -> iris_hfi_milos_data).
- Link to v1: https://lore.kernel.org/linux-media/20261227151023.1259410-1-zeknes@163.com/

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
2.98.0

