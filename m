Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946916;
	b=4WhOxkbzL7wt6n60hB4Q09esJEw5iZVyiGA2LSwgoAUV5S9ezOgr5T9buw0/Vob/tWIC
	 9C9zNTBfJ0d4b9rH/ZT0VxUavWaPBSsSJdWjjIuQoNV7zKBVEf6JHYvGbvywUpxlWPzcT
	 6To4QcHOYawo2afl+YSWXmItOBQ4e4wXrmgo1Z2Y4bvvvUDaKsDUfUn/EpkGnBpdo0xvm
	 Ot83rH9oo2OCbgyPMCq/wJj/MyJcazsJjPaBSkXq0kxbL7APkNtzWP+pAx/wfOiCdv7Vl
	 9Joz+s8o6MVz1sXkxHQxBpH2At3ypypMba1FAJf28AJvv9a2zwiLvLODax5CjnR/sEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946916;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=At+W/MdrsaNEDRFbXqVaVfG9nBRqXfkHXBTjBY2wmII=;
	b=vZL/9vsw3t2vpkeG5+m5/7lnZvDMov4jyyeTjIkqpSbxqbW+p9p8H9sT9bHdcRI3u76C
	 UhKkA/oJbjtw6u33+fdhjrpV34125P0m349AW10wZu0o8xQMnvv/49Xaxo5YD4PWLMyHa
	 PKYFb36JGnBgvd44QnH+AthA3g4HCK8LdrL6cnyarnJD2TDhhDjKautrgbbcGMztZ+YQT
	 jnlCBaPMOt3IT74w30dn7zKusjyoPb73JCdvoVtCVTtg8EJxxEwcAQ7FbZk+ySS06fcVC
	 diRHpVQkPtfwEgAJM7pJVJT/Eum7r+Qb6wSuXlyyDfq2U6vvz/VeXtSBamqeycI3Oqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UhCcFAeW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V4qEmJuE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E300606A68C
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 13:41:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E300606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UhCcFAeW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V4qEmJuE
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDXT3d600548
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 13:41:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	At+W/MdrsaNEDRFbXqVaVfG9nBRqXfkHXBTjBY2wmII=; b=UhCcFAeWesm8VJA+
	78zqmFwdvrdyh4qlxKg9oBUk066r1evMbhNFwVX9HvM6k6L7WRtWP5xU3dRnbged
	Yx1t5bcHbHjvyDSronwshZheEQ10i5L+0oGMbzRNS97btvxOAVV+BDAvLEoZl3Bt
	ENjGHjSBmpNRnMzY1bFIaxoguf0Uz+GUyiPgOcfXIH6Qzsl6fpsiu+sFMuXAkNev
	82KQL6Bp2E2W5WygOoX04VLBIYMLL5XmZO8MpkIm2FAdm1BBv64yEJAjE2FGu1W5
	4uvKRnPqzRFq7pEHEjIEfMSDVocJN43w0XfoiSpxP5dwE6o1enedCbr//rOdRkTP
	H6tKtA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr0drf8m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 13:41:54 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93cb7f9bb86so132818985a.2
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 05:41:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797946914; x=1798551714; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=At+W/MdrsaNEDRFbXqVaVfG9nBRqXfkHXBTjBY2wmII=;
        b=V4qEmJuEQDeutXuo0F1jhnSoFV9GXpuOMMp1+al0m43ZY/tB9aMhcOw3ORjod9fIxN
         CkEgGqYQgkuKF4Gab7wPpPVgCa+LrH1AZMoQBairYE6eN1zfsYOGSQ1f88/8XlJJ4g8H
         8RGegbn/ETEhks5JbmOgIReMN896WuLfwqgR6noTtp70AcguqMGr3C4G2EPXyzD74xQa
         86CzA08f9bwfyH3moSFa76CiPszbX4xQGuRhDnlRqVPWo0FMNKlffnz/EQiAAK8ipHe+
         0paT1ARLLCPagLf2HTSYxt0cIfd/+k9DHdnWEwRKOmUJVa3rpc68f3JGbXBEzwSQ222O
         khvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797946914; x=1798551714;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=At+W/MdrsaNEDRFbXqVaVfG9nBRqXfkHXBTjBY2wmII=;
        b=j6HgFmdIGSBCtM/g3HDjGbiXl7/E6uODKAgDVTvIV7S+tZBW8lzpwrh24CXrkwj/h3
         tsTv8Ssrq+d5ZfDQJVclcbR+xMJn+uPD9y0K8/LEU75ZjsHf4o7QH3atmH7C4n33Npd+
         vSRCE++WuPyrcSLMrTnkd1eBkS0aDwTJyGeqC1tTO67lGi+VSNdAQ0gAtE8WOh1cZxYO
         hFnzLqO+5OUBQx4zkibROHXQcnxsFafYk0XDqxKir5YW7HioYq4DFaMnnJ84NoT00ori
         w04Tqydk7gwdQSAeTrj1H7WcbZWYbdA859+QiS+E/FX9BESDHYy3/BvVCF6Xl2vj1RI9
         K5ow==
X-Forwarded-Encrypted: i=1; AL+hErFefLDiU0zsieJWbReFb3aCu9VzdaNVqcmxJ9Hb1+DZJ1rCBommEeRkIZydReKfrOZJyhhhico=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkS/nMQQSZPe8eQK0D7+SXpTdxJQ+rjOOjiBjCrk+0pbN6ub+5
	Lgp60BuXfqtr+lUHxjtAFVQe9tMLmi8oLjXo77mwNq68/Tf2vGCWvmHBYfB/eIGl748mm27ap+N
	pqKIuhV9HOkww1yN090PF/auMX6+KlfVzgkg2yXkiozULyFVEOP7zLrOO+cA=
X-Gm-Gg: AZFdTZdypuDn3nSYRa8y1yZ+DgXZod6TFzHNw9fyjjhSgn4AZ3AXYJ4wqVjjKH/sz9K
	k4uOi+apfmEWsf8coESiJSbD1X55z3pbLIwCcSq1Sj+k2dq9L9bJBG+oNhNCw13sN1bvwdOUcqw
	RhbOBLgS3oHpldJYnhqSlB1VDBDsRo6/0DMjxO0XjdJPxD4p1Wj2OvIcG51gs1uin4E5Ch7/wN8
	S3u0k0Rlh2lS6jIgZJBhbbeasF9FgYIKqZgBWhwb1BXJUFHB92Xxz4k7bvt5w3BlmREotFIpZkr
	tazshtnUrbagxamVsnUwBgGAgK/n4vS/3IFpsDuhExS+tjDCyp5y7PVVXyIIckOfvYz5K3Oq75O
	9zp4NQ4Xfjp4FTdKlmflRuG8/IqBk5PxGjnkE8KIczPLIduxrtKcsAIJDn3rg3vaEegZe7mBq/S
	eXCQNMHAJCIPLXvEmNKGOjVE6+9LcTLFgBiL7JWdth9g4hUD1A+B4PPZFR1x6VjeLgl4xJK1B1T
	D23CYGW26pGiw==
X-Received: by 2002:a05:620a:a8d6:10b0:94c:b58f:1cc0 with SMTP id af79cd13be357-9562c8c0356mr223655785a.80.1797946913411;
        Tue, 22 Dec 2026 05:41:53 -0800 (PST)
X-Received: by 2002:a05:620a:a8d6:10b0:94c:b58f:1cc0 with SMTP id af79cd13be357-9562c8c0356mr223650185a.80.1797946912754;
        Tue, 22 Dec 2026 05:41:52 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm4944283f8f.15.2026.12.22.05.41.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:41:52 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 14:41:44 +0100
Subject: [PATCH v2 2/2] media: qcom: camss: Fix plane size computation for
 line-based video nodes
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-fix-camss-height-clamping-v2-2-0cf6d4c118f2@oss.qualcomm.com>
References: <20261222-fix-camss-height-clamping-v2-0-0cf6d4c118f2@oss.qualcomm.com>
In-Reply-To: <20261222-fix-camss-height-clamping-v2-0-0cf6d4c118f2@oss.qualcomm.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>
Cc: vijay.tumati@oss.qualcomm.com, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Proofpoint-GUID: tmT5HgfU3PH7e_yii1LGNBvsOqHt2yrt
X-Authority-Analysis: v=2.4 cv=Lq0HWXdc c=1 sm=1 tr=0 ts=6b2a7e22 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=KE34YsN6uZTWQxg_K-kA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: tmT5HgfU3PH7e_yii1LGNBvsOqHt2yrt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX8KM9t7jvb75K
 kmYgTpIGH6okFewbWfFxTtOxCbPvXNJHJI/MB5ny3zrawnitoc9iC7nPMVz2n2DQLlZlv8XiSUO
 qIedKtILFxtM4dn/14mx75+SwQHErL0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX8JouJ8viU7q5
 /O2WCabHPXQiRl+pXPEaQO8N7w93cTuY+XOjPlxOMaq5IRoJsm1F5bFxgD3enMqDmSbD2Cuq6vK
 HVCDBj1lFStvuCwpOpDGyqxrDV8hT2vGdl8qUiZL/1EE1SO7YR97cRrMv/bnGJJZMWQVTLDe+/1
 QFcIc2UQAzlcFdrNrTc5lkS2g0m9ofqNwlsLpB4MrgN9iyHbu4x9qZJxrNR5S0bnhnP3r/JSjMU
 9iSSmTnCQcQFTU61UFS0uDpjROHKMJcIkaHgiwnYcii0EzfMl+1sw9Y+6Lwil8bHBcDzYv0DlTX
 +7/9eHz8sWvmykd9USr5d1oL4/zVrKNqkQb2TJ7Iok4hWKchqZzPqufVIdHtn+aQ09Pcw2Scmla
 7KNDWvdfjN+IDK0DgoJMII97xtKS8A+ErVntvs8neXj7bPIMmABdeC2aZGKDz48KuCGfjmNHLNh
 TuTqWNDzgZVOjzIqA2g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220037

On line-based video nodes, sizeimage is capped to 4096 lines, but for
semi-planar formats the memory plane holds both luma and chroma lines
(3/2 * height for NV12, 2 * height for NV16). Tall NV12/NV16 frames
therefore get a truncated buffer, and the VFE writes the chroma plane
past its end.

Two other issues exist in the same computation:
- The number of plane lines is rounded down, so for NV12 frames with an
  odd height the buffer is one line too short, and sizeimage is 0 for a
  1 row frame.
- The requested bytesperline is clamped to 65528 before being rounded
  up to the alignment, which can result in 65536 and overflow the 16-bit
  write master stride.

Fix this by introducing camss_format_get_plane_bpl() and
camss_format_get_plane_lines() helpers, and by reworking the line-based
path so that bytesperline is clamped to an aligned maximum and
sizeimage is bounded by the number of memory plane lines rather than
the image height.

Fixes: 7b4aff6f8104 ("media: camss: vfe: Support for frame padding")
Cc: stable@vger.kernel.org
Suggested-by: Vijay Tumati <vijay.tumati@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-format.c | 34 ++++++++++
 drivers/media/platform/qcom/camss/camss-format.h |  5 ++
 drivers/media/platform/qcom/camss/camss-video.c  | 84 +++++++++---------------
 3 files changed, 70 insertions(+), 53 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-format.c b/drivers/media/platform/qcom/camss/camss-format.c
index 52cb01306ee0..a21dd185f5b8 100644
--- a/drivers/media/platform/qcom/camss/camss-format.c
+++ b/drivers/media/platform/qcom/camss/camss-format.c
@@ -11,6 +11,7 @@
 #include <linux/bug.h>
 #include <linux/errno.h>
 #include <linux/lcm.h>
+#include <linux/math.h>
 
 #include "camss-format.h"
 
@@ -47,6 +48,39 @@ unsigned int camss_format_get_bpl_alignment(const struct camss_format_info *form
 	return lcm_not_zero(format->mbus_bpp, BITS_PER_BYTE) / BITS_PER_BYTE;
 }
 
+/*
+ * camss_format_get_plane_bpl - Bytes per line of a memory plane
+ * @format: a pointer to the format
+ * @plane: memory plane index
+ * @width: image width in pixels
+ * @alignment: bytes per line alignment
+ */
+u32 camss_format_get_plane_bpl(const struct camss_format_info *format,
+			       unsigned int plane, u32 width,
+			       unsigned int alignment)
+{
+	u32 bpl = width / format->hsub[plane].numerator *
+		  format->hsub[plane].denominator * format->bpp[plane] / 8;
+
+	return roundup(bpl, alignment);
+}
+
+/*
+ * camss_format_get_plane_lines - Number of lines of a memory plane
+ * @format: a pointer to the format
+ * @plane: memory plane index
+ * @height: image height in rows
+ *
+ * Semi-planar formats store luma and chroma in the same memory plane, so
+ * this can exceed @height (e.g. 3/2 * @height for NV12).
+ */
+u32 camss_format_get_plane_lines(const struct camss_format_info *format,
+				 unsigned int plane, u32 height)
+{
+	return DIV_ROUND_UP(height * format->vsub[plane].denominator,
+			    format->vsub[plane].numerator);
+}
+
 /*
  * camss_format_find_code - Find a format code in an array
  * @code: a pointer to media bus format codes array
diff --git a/drivers/media/platform/qcom/camss/camss-format.h b/drivers/media/platform/qcom/camss/camss-format.h
index 4f87ac8c4975..f0bf947f0433 100644
--- a/drivers/media/platform/qcom/camss/camss-format.h
+++ b/drivers/media/platform/qcom/camss/camss-format.h
@@ -56,6 +56,11 @@ struct camss_formats {
 
 u8 camss_format_get_bpp(const struct camss_format_info *formats, unsigned int nformats, u32 code);
 unsigned int camss_format_get_bpl_alignment(const struct camss_format_info *f);
+u32 camss_format_get_plane_bpl(const struct camss_format_info *format,
+			       unsigned int plane, u32 width,
+			       unsigned int alignment);
+u32 camss_format_get_plane_lines(const struct camss_format_info *format,
+				 unsigned int plane, u32 height);
 u32 camss_format_find_code(u32 *code, unsigned int n_code, unsigned int index, u32 req_code);
 int camss_format_find_format(u32 code, u32 pixelformat, const struct camss_format_info *formats,
 			     unsigned int nformats);
diff --git a/drivers/media/platform/qcom/camss/camss-video.c b/drivers/media/platform/qcom/camss/camss-video.c
index 02f339ace4a3..9c4817634bf0 100644
--- a/drivers/media/platform/qcom/camss/camss-video.c
+++ b/drivers/media/platform/qcom/camss/camss-video.c
@@ -23,6 +23,8 @@
 #define CAMSS_FRAME_MIN_HEIGHT		1
 #define CAMSS_FRAME_MAX_HEIGHT_RDI	8191
 #define CAMSS_FRAME_MAX_HEIGHT_PIX	4096
+/* Max bytesperline for line-based WMs: 16-bit stride in 8-byte words */
+#define CAMSS_FRAME_MAX_BPL_PIX		65528
 
 /* -----------------------------------------------------------------------------
  * Helper functions
@@ -55,13 +57,10 @@ static int video_mbus_to_pix_mp(const struct v4l2_mbus_framefmt *mbus,
 	pix->pixelformat = f->pixelformat;
 	pix->num_planes = f->planes;
 	for (i = 0; i < pix->num_planes; i++) {
-		bytesperline = pix->width / f->hsub[i].numerator *
-			f->hsub[i].denominator * f->bpp[i] / 8;
-		bytesperline = roundup(bytesperline, alignment);
+		bytesperline = camss_format_get_plane_bpl(f, i, pix->width, alignment);
 		pix->plane_fmt[i].bytesperline = bytesperline;
-		pix->plane_fmt[i].sizeimage = pix->height /
-				f->vsub[i].numerator * f->vsub[i].denominator *
-				bytesperline;
+		pix->plane_fmt[i].sizeimage = bytesperline *
+				camss_format_get_plane_lines(f, i, pix->height);
 	}
 
 	return 0;
@@ -475,29 +474,12 @@ static int video_g_fmt(struct file *file, void *fh, struct v4l2_format *f)
 
 static int __video_try_fmt(struct camss_video *video, struct v4l2_format *f)
 {
+	struct v4l2_plane_pix_format req[VIDEO_MAX_PLANES] = { };
+	struct v4l2_pix_format_mplane *pix_mp = &f->fmt.pix_mp;
 	unsigned int alignment = video->bpl_alignment;
-	u32 max_height = video->line_based ? CAMSS_FRAME_MAX_HEIGHT_PIX :
-					     CAMSS_FRAME_MAX_HEIGHT_RDI;
-	struct v4l2_pix_format_mplane *pix_mp;
 	const struct camss_format_info *fi;
-	struct v4l2_plane_pix_format *p;
-	u32 bytesperline[3] = { 0 };
-	u32 sizeimage[3] = { 0 };
-	u32 width, height;
-	u32 bpl, lines;
-	int i, j;
-
-	pix_mp = &f->fmt.pix_mp;
-
-	if (video->line_based)
-		for (i = 0; i < pix_mp->num_planes && i < 3; i++) {
-			p = &pix_mp->plane_fmt[i];
-			bytesperline[i] = clamp_t(u32, p->bytesperline,
-						  1, 65528);
-			sizeimage[i] = clamp_t(u32, p->sizeimage,
-					       bytesperline[i],
-					       bytesperline[i] * max_height);
-		}
+	u32 width, height, max_height, max_bpl;
+	unsigned int i, j;
 
 	for (j = 0; j < video->nformats; j++)
 		if (pix_mp->pixelformat == video->formats[j].pixelformat)
@@ -507,12 +489,20 @@ static int __video_try_fmt(struct camss_video *video, struct v4l2_format *f)
 		j = 0; /* default format */
 
 	fi = &video->formats[j];
+
+	/* Save the request, pix_mp is rebuilt below */
 	width = pix_mp->width;
 	height = pix_mp->height;
+	memcpy(req, pix_mp->plane_fmt,
+	       min_t(u8, pix_mp->num_planes, VIDEO_MAX_PLANES) * sizeof(req[0]));
 
 	if (!alignment)
 		alignment = camss_format_get_bpl_alignment(fi);
 
+	max_height = video->line_based ? CAMSS_FRAME_MAX_HEIGHT_PIX :
+					 CAMSS_FRAME_MAX_HEIGHT_RDI;
+	max_bpl = rounddown(CAMSS_FRAME_MAX_BPL_PIX, alignment);
+
 	memset(pix_mp, 0, sizeof(*pix_mp));
 
 	pix_mp->pixelformat = fi->pixelformat;
@@ -520,12 +510,20 @@ static int __video_try_fmt(struct camss_video *video, struct v4l2_format *f)
 	pix_mp->height = clamp_t(u32, height, 1, max_height);
 	pix_mp->num_planes = fi->planes;
 	for (i = 0; i < pix_mp->num_planes; i++) {
-		bpl = pix_mp->width / fi->hsub[i].numerator *
-			fi->hsub[i].denominator * fi->bpp[i] / 8;
-		bpl = roundup(bpl, alignment);
-		pix_mp->plane_fmt[i].bytesperline = bpl;
-		pix_mp->plane_fmt[i].sizeimage = pix_mp->height /
-			fi->vsub[i].numerator * fi->vsub[i].denominator * bpl;
+		struct v4l2_plane_pix_format *p = &pix_mp->plane_fmt[i];
+		u32 lines = camss_format_get_plane_lines(fi, i, pix_mp->height);
+		u32 bpl = camss_format_get_plane_bpl(fi, i, pix_mp->width, alignment);
+
+		/* Line-based outputs support userspace-requested padding */
+		if (video->line_based) {
+			u32 max_lines = camss_format_get_plane_lines(fi, i, max_height);
+
+			bpl = max(bpl, roundup(min(req[i].bytesperline, max_bpl), alignment));
+			p->sizeimage = clamp(req[i].sizeimage, bpl * lines, bpl * max_lines);
+		} else {
+			p->sizeimage = bpl * lines;
+		}
+		p->bytesperline = bpl;
 	}
 
 	pix_mp->field = V4L2_FIELD_NONE;
@@ -536,26 +534,6 @@ static int __video_try_fmt(struct camss_video *video, struct v4l2_format *f)
 					pix_mp->colorspace, pix_mp->ycbcr_enc);
 	pix_mp->xfer_func = V4L2_MAP_XFER_FUNC_DEFAULT(pix_mp->colorspace);
 
-	if (video->line_based)
-		for (i = 0; i < pix_mp->num_planes; i++) {
-			p = &pix_mp->plane_fmt[i];
-			p->bytesperline = clamp_t(u32, p->bytesperline,
-						  1, 65528);
-			p->sizeimage = clamp_t(u32, p->sizeimage,
-					       p->bytesperline,
-					       p->bytesperline * max_height);
-			lines = p->sizeimage / p->bytesperline;
-
-			if (p->bytesperline < bytesperline[i])
-				p->bytesperline = roundup(bytesperline[i], alignment);
-
-			if (p->sizeimage < p->bytesperline * lines)
-				p->sizeimage = p->bytesperline * lines;
-
-			if (p->sizeimage < sizeimage[i])
-				p->sizeimage = sizeimage[i];
-		}
-
 	return 0;
 }
 

-- 
2.53.0

