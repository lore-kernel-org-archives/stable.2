Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579051;
	b=04O6frV3aHKaHdP1MGjqiE8JZuSxWj1jjxCuxhZDj2fjKUZzBZAyX5M3RVfHcjfd6tco
	 E2+pkiqLdSWereRxLG334kRVwMlKBF7kh/eQh4bRO6xdhdpGOobPuG1ulEApp8YjM+K91
	 R83RARURG1cZfwjYNyffxCMAN330E1/5HznsfaUcLbI0B2RAYRFSczqdQmzVj23/K2hRT
	 cDkIjH50GwxiGggLgvmYZdBGmi2/RxB9yvJi7btTApGs6bp+wcpfO3wMzEpWN0EZwXxiH
	 R2ufKfoeuciTgDAEPpJWmJwjEHZi9ArQrDl39ufDJHRxu8I6NImXU8U26eyi2b/+AoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579051;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZyOILbJo2jYpA4jI3Hm1JnuF0kxH4zUBLFepX7P+lgI=;
	b=5P3IJ6W5RXKWqrS1zJ5TniBYl9bxwVg68L5OSnFL6W9bbzgxLh5NhbYYWocJYuCxY0Bj
	 GkhdO6qc3utfdPuh75EUN7k6Kz0tHRowh5qEV5VyTiExWKtFVZsdI7ZBl1ub/DFVd32ig
	 kvCnCjB/eLvQ5OGiktv7//9qKocaOD0T+8pXLcKBf9GvTeCtERoQeWQ3zx59o5eG92EGA
	 QPG33h+1GGw0UPm8X+avw82U9apDQYqhuaRXJ1hIjD1vd6oj/Exa4kBb5JWHxvl33tdw8
	 0kUEF3md4LhtfHa1g5BLTrN0Z/xJadp4AeogxWbxzuysyhloqx5lFHjDzn728X1s6wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kjAJxVhj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="NWWs/hcP";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED594606A32F
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 07:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED594606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kjAJxVhj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NWWs/hcP
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QBSN1837228
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 07:30:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ZyOILbJo2jYpA4jI3Hm1Jn
	uF0kxH4zUBLFepX7P+lgI=; b=kjAJxVhjAbb4gj9Al5j/Gc4KjH1CHlaAyWfZCE
	nnSxs1/zQzDmyQXsMkdIuTHia0flVRtN2/fkbzn5useeU5HK51FJ48IkQIXMZxOU
	dylaCgN+amHdQ6q9bwtg/TJd/yVYRHm2HjoFRkAS6/XxfKuIrGz+8irM7YmELcIA
	v7NoB4hAsRlmY68FYZbjlrqVZ9Ie2vxG37QMI2ZSVdZqgFTCeCwiNLUPkcKz9tgh
	vMjTHzEYF8qynQrkUs2H47AoL4BaYyZX9fOUYjT+TbsIw5WVC5pDABhRdnXYhphJ
	7VGoMUP36a7v6CA3yopxErairNdtjeMWAY/8eZnuPIL8NPAA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a1dwm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 07:30:49 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f1e7e3d078so15376815ad.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 23:30:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797579049; x=1798183849; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZyOILbJo2jYpA4jI3Hm1JnuF0kxH4zUBLFepX7P+lgI=;
        b=NWWs/hcP2wmcvAJbolkfZHtOgKgi8qJRNZae5x2WrsDHsX/OdtCMqRhL5bTnbhwmBT
         XBYAa7u5C3Qw9FWW8FWlyOV6X+mHtmgV8pYGdS5Ufcy5kUVzemYV0ECa2JnZC4NkfqZ1
         fkYk6sMzO4oPIw8kVihM1ipX8N2svT+zWBLngmQQ11blimy2kvrWw5Ae2uZ9U0vVQMly
         i9Wubr9QQkQbVVmp481Il0JcFLcsIfbpQ3Ppmr9+PwIomRDUyG9DUMFIuzBdrl6m9LO/
         eopFDICwyJQNng4b9ESO6z36LUi9b716URq0lT15sUzUg0/4hk/Og98KPEv57yAMHr1m
         6PGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797579049; x=1798183849;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZyOILbJo2jYpA4jI3Hm1JnuF0kxH4zUBLFepX7P+lgI=;
        b=WhrVLOcSyKYZI1gGbHoY1jSRl+6fGKI2UPtpAW3G97yhkEv6zuaAy+z8jqEA55etwV
         EOaAC/VtF1oEGJGEaDzElk3UdlENdoq57/KPKr4wL4NVqg8z/IUtG8Bfo7gtvPrev87W
         SP7A427iMNuupg7xngUJbB7dsVX5BkSknnTw1Gkr+fFp5GaQnAoPona+BZSmIIW1AlXe
         afP0H/V/6fOS3N5eVlKngEtBBUzdR7WIWVdOgwmv1h64GipvQpMHlW/TyYJ+6/DcUQto
         EFtPcVPPYp5p2EM8BgxLIzqyQx4d3dF86VaZUg6pnRYZ/E/MT5RPEe0T0qjwPCNl5ah7
         A8bA==
X-Forwarded-Encrypted: i=1; AL+hErEObVb9ekDnyB9Bf9UQ6ro3DZp9R+9yoOB6l74IEPq4hQuflrDMcinthHwB6C2z3a5E0oaU3Ho=@vger.kernel.org
X-Gm-Message-State: AB4q+uH80QOOQpHX+G19WjUA3+VpQTpQDDi9vqHEM5Qv9urw2C1U62U+
	QlgXZl/lThXvv+9LyNrNbQ8Kc3KtWAe2BYJkcSOwwp7fLBi7WSVSoSMIzRzam9JVkJbJFPsnCwf
	k7OrOxioCtuf+gHHhmYE5TACBJ9RcxaguXJ5L2JPFPgHpZ1IFecUFxNZngng=
X-Gm-Gg: AZFdTZfF94ZFOqCoA5cYEaHPk1SxUVZulF0GEzinkcXZevkdx771sLJl95ZEgtuykkl
	Xif0JH6APK6jboiDErEgOi7MM3jND3KUfNuRVOs9CGKc92PwhBm/9y+fwxLr1H63J8aLOry9qaV
	cQMbfq55CA6Qrtd2Wz0amAcd5uhT0uPwcEUUNphP5X5PMp6AeQSMN9lX+MXKzojJn8cv2h7cGyE
	erm5Jsvgwr6IjvAA00/TTiVw9FH9gNvTkQKT69chcTtlcSonzuFZntd5NCex3/O7oKa5VyOwqu2
	Cr+NX6y9GAdZg6SbE89BQG08pW8wNT5059eJn2jMvSqC3f+VQ3mHWAfIOf0w8Epzkb9/4Bxji8u
	YKWgguys8fh7eDLnxK8zwIjwtlartZEEivGHQiWmEz2p8my6pFriZE/+WxjGjraWAQeuThFQHxr
	mJZfijJjToPrzZfWJW4A==
X-Received: by 2002:a17:903:1a2e:b0:2f0:ea76:1a19 with SMTP id d9443c01a7336-2f549276161mr39184775ad.54.1797579049149;
        Thu, 17 Dec 2026 23:30:49 -0800 (PST)
X-Received: by 2002:a17:903:1a2e:b0:2f0:ea76:1a19 with SMTP id d9443c01a7336-2f549276161mr39184565ad.54.1797579048679;
        Thu, 17 Dec 2026 23:30:48 -0800 (PST)
Received: from hu-bvisredd-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5339e13e1sm52949905ad.25.2026.12.17.23.30.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:30:48 -0800 (PST)
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:00:33 +0530
Subject: [PATCH v3] media: iris: Fix VSP clock calculation for high bitrate
 streams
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
Message-Id: <20261218-fix-vsp-freq-calc-v3-1-6a41798f758e@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIABjhJGsC/22OQQ6DIBBFr2JYFyNDQeiq92i6QMVK04qCkjbGu
 xdsmm7cTPIzb96fBXntjPbolC3I6WC8sX0M9JChulP9TWPTxIygAE6KguHWvHDwA26dHnGtHjU
 mspK8rEqpOaB4Nzgdoc15uX6zn6u7rqckSkRn/GTdeysNJHE/P9/xB4IJZpRRaISkgsHZep+Pc
 9zZ5zOPA6WaAH8Rgb1HA0SRFMAUPzaghNgRrev6Ae/ScM8UAQAA
X-Change-ID: 20261005-fix-vsp-freq-calc-19b967b79e62
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797579044; l=3901;
 i=busanna.reddy@oss.qualcomm.com; s=20260216; h=from:subject:message-id;
 bh=oBgscqY1ZrR1y1OevMWEpwYmdxyHZVjYalMaNbnBtfc=;
 b=cCtBPDstzrx8uwcdmZqkDaUkNVnYN5jZMh80tiRj/7uhjOjTac7ZPZzAmvWLsyOsjn/rSpYoU
 h6vfp55K1LFB/0sTyDtYznbqGXwKcvNUEuQcuM7v8fuidA6+TigUnEB
X-Developer-Key: i=busanna.reddy@oss.qualcomm.com; a=ed25519;
 pk=9vmy9HahBKVAa+GBFj1yHVbz0ey/ucIs1hrlfx+qtok=
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24e129 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=F9NpsRl77teAfgbx1k0A:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyOSBTYWx0ZWRfX8Mo77VktblLH
 8le8ARnzjZ/AKARptx9zLA5GCYRwje1GV3+QrWXxJDcZq/RcJxW1JSDoRL90MwVbCDGmFqbPIYf
 g1cVvRzR0W0sK1w4CIos6WWZRnqC1FCeX6TZ3RhBSDhDw+aUJIGLlEqucCnb1cxQjV3xNN77u1X
 QeVGZrO91dH4UkTWQnzW/Ha4LX7q/3h9JGx9CMz0dniEVLHv/v5SDiyb9u5ZPI/9a9aa02lsn+s
 ktS+zu29ojcHIyas48Y/bemCWZMyDs+6docIakdBQSXWyUilK4fmIGDauYOnw3MSeYPK4rIDlqu
 /zHnGy2/x7easeUCggsX4gfJlowAfs4Kqu7kCXUyz79o0aqWIK2CdDDsMC7hxIImvit1jKSM8Xw
 dFVtt6YU2a+ADuaGIvuk6NWr5ShVqzRAkcg/EDUIPRnhf9yog6/d9GesqbKdx6r1VNULWuQnHfX
 85QvumtJmW7IcKVh5nQ==
X-Proofpoint-ORIG-GUID: chGJfREeSSuOFWgwXXuEpw1ZJE9TaAHi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyOSBTYWx0ZWRfXyi/m+xmRPjgj
 VW5pzAgaGB6gprtYJHQ/Lco7ZM9JszJ9TV/7rjXUCiByBH036xSRA8yCtg0+KndA9OfoNaj/5wm
 0dxzQAWhJ9blcr/M7mh8T3deH4CNwq0=
X-Proofpoint-GUID: chGJfREeSSuOFWgwXXuEpw1ZJE9TaAHi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180029

Frame drops were observed during high-resolution streams decoded at high
bitrates, as well as concurrent decode sessions. Analysis showed that the
Video Signal Processor (VSP) clock requirement was underestimated for
these workloads, resulting in insufficient clock scaling and reduced
processing throughput.

Update the VSP frequency calculation to more accurately reflect the
processing requirements of different codecs and bitrates, ensuring that
the requested clock frequency is sufficient to sustain the workload and
prevent frame drops.

Fixes: 82b96a8d8d6e ("media: iris: Move vpu35 specific api to common to use for vpu4")
Cc: stable@vger.kernel.org
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
---
Changes in v3:
- Replaced magic numbers in the VSP frequency calculation with macros (Vikash)
- Link to v2: https://patch.msgid.link/20261125-fix-vsp-freq-calc-v2-1-9825a64d2a88@oss.qualcomm.com

Changes in v2:
- Used the configured bitrate for the encoder VSP clock calculation (Vikash)
- Link to v1: https://patch.msgid.link/20261006-fix-vsp-freq-calc-v1-1-53532d893852@oss.qualcomm.com
---
 drivers/media/platform/qcom/iris/iris_vpu_common.c | 39 ++++++++++++++++++++--
 1 file changed, 37 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_vpu_common.c b/drivers/media/platform/qcom/iris/iris_vpu_common.c
index f277120e80ab..f077afcbd129 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_common.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_common.c
@@ -31,6 +31,12 @@
 #define UC_REGION_ADDR				(CPU_CS_BASE_OFFS + 0x64)
 #define UC_REGION_SIZE				(CPU_CS_BASE_OFFS + 0x68)
 
+#define VSP_REF_BITRATE_DEFAULT_MBPS		150
+#define VSP_REF_BITRATE_VP9_MBPS		70
+#define VSP_REF_BITRATE_AV1_MBPS		100
+#define VSP_REF_FREQ_DEFAULT_MHZ		480
+#define VSP_REF_FREQ_AV1_MHZ			533
+
 void iris_vpu_interrupt_init(struct iris_core *core)
 {
 	u32 mask_val;
@@ -454,9 +460,24 @@ u64 iris_vpu2_calculate_frequency(struct iris_inst *inst, size_t data_size)
 	return max(vpp_freq, vsp_freq);
 }
 
+static u64 iris_get_vsp_ref_bitrate(struct iris_inst *inst)
+{
+	switch (inst->codec) {
+	case V4L2_PIX_FMT_VP9:
+		return VSP_REF_BITRATE_VP9_MBPS;
+	case V4L2_PIX_FMT_AV1:
+		return VSP_REF_BITRATE_AV1_MBPS;
+	case V4L2_PIX_FMT_H264:
+	case V4L2_PIX_FMT_HEVC:
+	default:
+		return VSP_REF_BITRATE_DEFAULT_MBPS;
+	}
+}
+
 u64 iris_vpu3x_vpu4x_calculate_frequency(struct iris_inst *inst, size_t data_size)
 {
 	struct platform_inst_caps *caps = inst->core->iris_platform_data->inst_caps;
+	u64 vsp_bitrate, vsp_ref_bitrate, vsp_ref_freq;
 	struct v4l2_format *inp_f = inst->fmt_src;
 	u32 height, width, mbs_per_second, mbpf;
 	u64 fw_cycles, fw_vpp_cycles;
@@ -484,8 +505,22 @@ u64 iris_vpu3x_vpu4x_calculate_frequency(struct iris_inst *inst, size_t data_siz
 	if (inst->fw_caps[STAGE].value == STAGE_2)
 		vpp_cycles += div_u64(vpp_cycles * 5, 100);
 
-	vsp_cycles = fps * data_size * 8;
-	vsp_cycles = div_u64(vsp_cycles, 2);
+	if (inst->domain == DECODER) {
+		vsp_bitrate = fps * data_size * 8;
+	} else {
+		vsp_bitrate = inst->fw_caps[BITRATE].value;
+		if (inst->operating_rate > fps)
+			vsp_bitrate = div_u64(vsp_bitrate * inst->operating_rate, fps);
+	}
+
+	vsp_ref_bitrate = iris_get_vsp_ref_bitrate(inst);
+	vsp_ref_freq = inst->codec == V4L2_PIX_FMT_AV1 ?
+		       VSP_REF_FREQ_AV1_MHZ : VSP_REF_FREQ_DEFAULT_MHZ;
+	vsp_cycles = div_u64(vsp_ref_freq * vsp_bitrate, vsp_ref_bitrate);
+
+	/* Divide by 1.055 for VSP FW SW offset */
+	vsp_cycles = div_u64(vsp_cycles * 1000, 1055);
+
 	/* VSP FW overhead 1.05 */
 	vsp_cycles = div_u64(vsp_cycles * 21, 20);
 

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261005-fix-vsp-freq-calc-19b967b79e62

Best regards,
--  
Vishnu Reddy <busanna.reddy@oss.qualcomm.com>

