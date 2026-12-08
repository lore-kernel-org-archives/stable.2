Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727948;
	b=jF+2CPdCw0cDz6PVFjE0BapfykxDNBaNKnRgXbXqCFIme+2L4hVFbrrlJs/HsnYClFKT
	 DOluYB7KY70PW4tCzWQiocXd4Reb7h8i9jvC/BNIKhFEmyacazOe/5NSEfWl2HL5qUjLw
	 1hmlYCpF+6J9ZZY8s1IwTldJqvooohpaFtFZ+7ygAGVsQTq3cn1BnWFGkBtH9U8c5BtXN
	 B79dplK/pgw7hlIfqbWTf51l2uZzcfJIx7oS9MYrqtF20RbbVJWn5t6da+83mrpRhPxPh
	 VcFvfEB/K6BSvjaA85rUC1fXpZDmM1gsXRqdjO5cvsmtXLSx27uxo1kqngc9nc4IzZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727948;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UKJkNSd+xtRHoBAZQYZYI3CWZ4SzdPNZ2ZgJRGLWBn8=;
	b=1VHH7M4+VMtbaRVrNGGOG7T5gEyHpz7gr2To91imZg72T8rNj2vxN0VPtMQ2BTdThAA0
	 ApnXer2nbOfxfEy4fe56Ls5/FVFt7g307B2VUxcGz/IOEIPUK/QmCiZOGf45VlvscIiQW
	 dNAvtL/9t8l0qyE8P27Z5Cmlrkipl0okoe5nxv1frfOqR+/WBspVHU38nSDLZbx696M9U
	 p7cUBZqbRp3BIxoxVZf7cTdbuMerNiD/6ThYzycu6BP7NkUuR/YhdDZei9Jk2rO5q9B7N
	 y2bGc3+/K1Vd0vn3jaRvbnV2U0bhdRm+hk3EizD1eh2xHfBjnJQ1quIEFl+39mGTkVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dCyGemaO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f52d2yB0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FEAE606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 11:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FEAE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dCyGemaO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f52d2yB0
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8AUG3X1189726
	for <stable@vger.kernel.org>; Tue, 8 Dec 2026 11:05:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UKJkNSd+xtRHoBAZQYZYI3CWZ4SzdPNZ2ZgJRGLWBn8=; b=dCyGemaOjgz1MFzV
	AJN0+lP7RZ4DVhDFW2YCaU5SVWror3y9vGFCSjH0zMvaCLN7Mf9Om4XG03VAc1bD
	OWv+Z7ofG9tH50aqieK3+WirXe68D2sIjfo68IfVIa45iXCor0Semo3TO24KlMim
	hyqwFm+iuMarHN6ZchiztdCHflVrNO2xDn/e3Tqu2FNcVsyAum3kw3yccLtiZIvm
	WmsySSpRJ/GPv1Z0eE8/69yCQQ4XsIHLK5XT6jPbNGH+joxKI8UBRzBVGlLTu+ZD
	jySnxH1LkDb54KUIhY7JSDfqG5gu37BjbKNcCHpTH4GDAHr9hB+ghkhvVj9ZEa6t
	0mwyUg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jebea99de-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 08 Dec 2026 11:05:46 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a7d3639e1so729055685a.2
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 03:05:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796727946; x=1797332746; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UKJkNSd+xtRHoBAZQYZYI3CWZ4SzdPNZ2ZgJRGLWBn8=;
        b=f52d2yB03Iun5XGVnf1JmITrhjFW70MyOhB1EO4JUhskFJBZyk8i2LtZYAf/AeFOPF
         eS84QJMr+o1RH1qdTgwC9hBfGpOOH479oHmAbe0TRl4oZ/5DLbAFXfY+Z+4fy3JDnxaS
         hFYZ2TIf+Mqrv0sRWrt7NlmIkgkQC3I6ILl4+FlqeIUXRvpoueBH9r4VKAAZTL4NfFaz
         B7+pSOqJIeAsCENMALVI/inZC+JkS1NHlsmRL6Z06L1Tq/aeIiZzUDsMJy4Mf9SdQu3H
         PfUqvxTumbyK8hVwuLi1u4rw5wQECJlsdfmqLBL1unMVCRFnZ6KN/aFTRF8luAb4IBNR
         hAtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727946; x=1797332746;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UKJkNSd+xtRHoBAZQYZYI3CWZ4SzdPNZ2ZgJRGLWBn8=;
        b=bVvPsuu8Tqh9rEVR6Vugn0DFTur+EKSHPGbkAUm1V4n4CJTnJ383dEorKAuEtIAxu4
         TZKCv9XxX/95IA7sQlMolBNVIRVK5j8QF+7pfk/jipoUAGc/YE3QSqdgiBJT6ONVaCM6
         BdgiublWUy0S+JY+I0f+RZt9Tsk5sHVGPFHE5kyMqdQCaRqVhIMx9+EXqkr98QPkKXju
         d4h8B6FCFX3zwiOBI2PJcxl6m/NQeAGATY92DFWuJScfl6MbXooNPLRdiRLc5T96/ga+
         qpSISggR8hcI0GPyYbJxLr3cbuKD9jmBffq1jdTDHBJyt4ItV+RZs1mIeWB/LlZ2bCxG
         2+7w==
X-Forwarded-Encrypted: i=1; AL+hErGzOqjAfvEUmMMrtXn+FW/HnsT6aOHeDqNfq2Kiz4Xg+vZ20Su+HokWyKLxEVkRj9dPcGzOpWM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/OxfejsQ7uDK3DWPcLnTuUkEvjK9o1OyAHvWRFlLLDIFP6Ro1X
	adcuju5TI3xdnM0pdfMe4QL2sj3le7BPUzXUH+Q8M4WY6eVMwxsbQvTmatmFRU/TBgYgm2lDXPJ
	6TDzYxLKh+yXldcT0f2Reua5EaiY1V0bgmX3MNtmsY8EtnuYRDa5/t8jty2s=
X-Gm-Gg: AZFdTZdXbjEwIpv6wenmjn1QjsSGyPWTnq4kXnfVNt8h6/ctXym3BXmqfjRVuX2aw/9
	WN+QgLylDAWM1e2w+sVf4SoCY22WbGFwtsFrEuz72u1o9JlAwhvpytGxd4HJ81GzoT/4lOtlLSl
	naeAUk9smO0Lv63yYjCAkgtNa8mqGlefRz5TPw2PV2yMql2k+/koyq4k4xlZmC3wYYUExi8K/i7
	LlrkV4Leo0fZv6wmGib4M6DFeYKxfio7iYAFTCRPIyvCL8JYJtniuzDcGFVkBMcvcBSPoSSiqvJ
	7TkG5EV52OH0RpzydSUt2Lf79hSs5j59IGiqoKTsG0QFo869fx6NKJtmsx8CprUYoY0U/uOIx/j
	JyGxc/SdJOQIG5Lk5Tue9eNkO9tg85mKZzd1A0YvcYg0+p3nR3KEArF7Ks5+z+xkNO6GyxPvhAz
	K3qtAnlaNx2xo5CgGs+fE13NabwSakRBqegFBY
X-Received: by 2002:a05:620a:390e:b0:93f:31bb:e3c with SMTP id af79cd13be357-94a82f145c2mr2016069885a.68.1796727946340;
        Tue, 08 Dec 2026 03:05:46 -0800 (PST)
X-Received: by 2002:a05:620a:390e:b0:93f:31bb:e3c with SMTP id af79cd13be357-94a82f145c2mr2016064485a.68.1796727945701;
        Tue, 08 Dec 2026 03:05:45 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.05.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:05:45 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:25 +0800
Subject: [PATCH v10 01/31] drm/msm/dp: skip sink requests while the
 mainlink clocks are off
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
Message-Id: <20261208-msm-dp-mst-v10-1-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
In-Reply-To: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        Joonhoe Kim <26rote@gmail.com>, stable@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=3144;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=LQnqzH0tLV0sgt1vAxEBmNUHm5eloboTA7/9vvi4mzE=;
 b=1CDaR2cpddhdvfxMF3VIf+tcbMjRFl5enb+fBQF5Gn8R3sSsN6TP+67ACWNvEKUw3wQbB5M4a
 lrF8Sv3yfInDKdIvkWX4FhPyExZGUlCT4AWxYl3AmmzlXqSZwWVCmPi
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfX33/m7Jpugb7T
 qqr0BmjDgEkR7CP8Vsj9hRnYheU4eOcnfpi/rRVRVuyDfXpnsUUSgDDPzHss6TBmsRhqzxn6aBq
 qdrXeugaTJUMEfPlnoOD5k4lki2DpCjaQrjIiD+sRpVptAD+dZj+DVolVOTR9M5e6F/VtoW5GFs
 +OSnXA4G7euZcDSTb+9464vtHYcDS+jZZlo79a+wan6FJo8/itr0yukJeqfMpCWnL0bKoimONCE
 e51Oh9cSG8BRwmiX+mMnAdFQPAtJamHbKgdnhOjGgaorPgrDxQ0MInVPjhIcjpxVEPYdmdnMWKL
 gb/zybSXdBfrd6p/eu51nzgrqOY9S/FWMJuiKmUaom36C/0wX/QJHBpjHlupiVcScHe6wVYUkqN
 F/dD+OwzUzIrSKbO3fbZKPa3zkD6EJytC5enlmP9P5v4iqqz18h8g5G57vb2VDY2d8mSrVh1yAq
 iKIz+rer6fTmcX9tWQQ==
X-Authority-Analysis: v=2.4 cv=UePE26SN c=1 sm=1 tr=0 ts=6b17e48b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=gFHGZmHKE-3D3zYqEJ4A:9
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfX66HM+hkS0NfM
 HehMzuaFmtg0xpjcVzHLZIoeTjXH+IRghA1/g5yeKnjx+VaDkFnyPNABGyCPhbxRK9pm6YWZiIZ
 /gqQnw48fw8PtoxAvKi2Zq6yUtC80Xg=
X-Proofpoint-ORIG-GUID: _s7VECVpvfy5G2Dnh8EkBKnoeDtVMWZk
X-Proofpoint-GUID: _s7VECVpvfy5G2Dnh8EkBKnoeDtVMWZk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 priorityscore=1501 phishscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080036

msm_dp_ctrl_handle_sink_request() programs REG_DP_STATE_CTRL from all
three of its branches:

  DP_TEST_LINK_PHY_TEST_PATTERN -> msm_dp_ctrl_process_phy_test_request()
                                   -> msm_dp_ctrl_off_link()
  DP_LINK_STATUS_UPDATED        -> msm_dp_ctrl_link_maintenance()
                                   -> msm_dp_ctrl_push_idle()
  DP_TEST_LINK_TRAINING         -> msm_dp_ctrl_link_maintenance()
                                   -> msm_dp_ctrl_push_idle()

That register lives in the mainlink clock domain, and nothing on the
IRQ_HPD path guarantees those clocks are running. Disabling the
boot-time mode for the first modeset from userspace turns the link
clocks off. The sink answers the link going down with an IRQ_HPD
carrying DP_LINK_STATUS_UPDATED (DPCD 0x204 = 0x80), and handling it
walks straight into a write to an unclocked register block:

  [    4.572532] [drm:msm_dp_ctrl_off_link] disable
  [    4.573756] [drm:msm_dp_ctrl_link_clk_disable] disabled link clocks
  [    4.823194] [drm:msm_dp_link_process_request] sink request=0x80
  [    4.823199] [drm:msm_dp_bridge_hpd_notify] 128

The board hung on 3 of 3 boots with a 5120x2160 SST sink attached over
USB-C. On the hung boot captured with drm.debug=0x100 the printk ring
ends at that last line, the drm_dbg_dp() immediately before
msm_dp_ctrl_handle_sink_request(). In the RAM dumps CPU0 is still
running pmic_glink_altmode_worker, holding the bridge chain mutex taken
by drm_bridge_connector_hpd_notify(), and ctrl->link_clks_on is false.

Bail out when the mainlink clocks are off. All three branches need them
running to do anything useful, so gating the function entry costs
nothing: the first one resets the controller, which its own comment
notes "will need DP link related clocks to be running", and the other
two retrain the link.

Everything else reachable from the IRQ_HPD path - the MST ESI handling,
msm_dp_display_process_hpd_high() and the video pattern test response -
only talks to the sink over AUX and keeps working as before.

Reported-by: Joonhoe Kim <26rote@gmail.com>
Closes: https://lore.kernel.org/all/20261108011501.4466-1-26rote@gmail.com/
Fixes: c943b4948b58 ("drm/msm/dp: add displayPort driver support")
Cc: stable@vger.kernel.org
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 47647fdec9de..185d2dd55feb 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -2321,6 +2321,12 @@ void msm_dp_ctrl_handle_sink_request(struct msm_dp_ctrl *msm_dp_ctrl,
 	}
 
 	ctrl = container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
+
+	if (!ctrl->link_clks_on) {
+		drm_dbg_dp(ctrl->drm_dev, "link clocks off, skipping sink request\n");
+		return;
+	}
+
 	sink_request = ctrl->link->sink_request;
 
 	if (sink_request & DP_TEST_LINK_PHY_TEST_PATTERN) {

-- 
2.43.0

