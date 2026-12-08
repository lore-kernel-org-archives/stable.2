Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728080;
	b=073xEbTB86RYfSlVNJ6YnTV2Hlzi17cNPq7hR0oWAdTedDDIFTegTiD8f+q+ERrCs/bV
	 TD8wbAWUy8AWaBUZKBXTPABgduiISbRZ5VwnHf6PLY23Ps6Bgljg9dVuAN+sBx4CqVgGf
	 kZ80pYxZxSfP7LnPyqjwP3wkWbz4+IvBeXMGGiyMYCkLFHeKH9nRLeTUapVrAtWLGLkCt
	 JT8OZW6oEhJmqoq/k45x92aGfzpaw6dFM+EHVZA4ovNeYuxNucBEb7u8sAcYs6eEIEJJ8
	 pbdYma+LOSqxWwFRdVGg/xT+AU4Zr9L7q+UzywkMrqtc4Iw0D8MRbNFJBUqQsS1wmbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728080;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZnyY8lBCij+hd5icaz+QXlJSaNzgPF/czIq7aK80th0=;
	b=JnuiFCUzn/aCGbAl2wtoGqEM9bnjExPDhcwPq4SwDiHj1DnnJJyzbxbW1Wi1/Fs8ToMP
	 voTsHizsVwJVoSeO0oqVM66DQwUOsgNa40fnnHVoTT0nrLfTYL8/7SF1VkDsjL8uEd3QD
	 mE/0v102cl8F/BmVCT54gJlWCCBj9fjSo8s3iXBVyYoLKpgacL31p264yFweLn6cWsqUQ
	 mQHh/lkqeMpea8DAjsnaBzKQd9WECEy4teLh+iTo+TWtW6LEe58h4D5WGkKFUJZGD2yjS
	 AK0B8ZedVU2epnIhLLjyiBnolZQeLdTdxgJCTR6PSBIDy4znWJUENfOaCMV4rLX1iCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mdRa1jxZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N+8tpgHs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D21606A334
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 11:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73D21606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mdRa1jxZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N+8tpgHs
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87OQ7m1432557
	for <stable@vger.kernel.org>; Tue, 8 Dec 2026 11:07:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZnyY8lBCij+hd5icaz+QXlJSaNzgPF/czIq7aK80th0=; b=mdRa1jxZKUf3F0wl
	raJ5707Sfbhg6pNcZOZoE7QA3LpKttBE1uy29ROQjVjTZ6tWNbuDGid8JK+pl+eQ
	tPEglyz+bfHKrDSgR2D4xyrRVW/wkyg8/sVeByEd/+CQscrhGTMB6CbM/M+QaiKL
	HXH0DsUTEMDjwtcgUNRXOoUzG88luwizGzaJZFsWen/5xDpGYqEpa2z460WiqxF/
	EWGA6dAoTmqyMDNptqV8wusDz2R/OU//2pSaHZ4XBBE7AyzVIB3KFhlYZt6Xhsi6
	VyM54VQ2DSosNugnuAENCmjD/mL4eeCm5SZk0SM3U6/eRqCb61zMtiUoc4lNOZLe
	jNgWHA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp8sk8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 08 Dec 2026 11:07:59 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-947a607ec40so435004685a.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 03:07:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728078; x=1797332878; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZnyY8lBCij+hd5icaz+QXlJSaNzgPF/czIq7aK80th0=;
        b=N+8tpgHsTIrCSV+Ii6iahYIcy0nue6efeu0jaYhW0tyxSo38ZlvZ5Md7d4THKP0OxO
         FTYvgp31/kfSwNY3Q6R+8Iwll96uA5BQB7GQfwC40hDorJr9+EfGFQK/UDVvtP/GNuZl
         st4kD25DmzPrVaM1INNT0/wILQkqiZSdsq9xqb+mg6OahmsrW5/braFi5fqNSSOlN/XN
         +E+lMfHHSZo/Lqm9iIjIOPHV7oqHErWxSxEeygze1Mtp4iKXagrqL6Y20t8Sp+xnxaU3
         u5ETJ/YmTg4VYOrOr2BSA0EXGwlkxsJY7MAgX5zpzN510du8W0IXs8lopa3cM5L4P6OJ
         IccQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728078; x=1797332878;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZnyY8lBCij+hd5icaz+QXlJSaNzgPF/czIq7aK80th0=;
        b=N4Jye/OPakNZoFZVeRtrlzGhtgFG/s1ILl861aW+7dGMOAKjTin4Xdq3WfOTNYx/RP
         c/mhE55ADE+wZhyMsukTKUXrUVXqU16E81r+KzYLnsF+GhzJ/OhFCHumBmSTEQrx5TdV
         7DDoYJlR1NbPZTPhUDJk2HAB7iBkJvuXyK9Lw2Zm4yhu9qNEhNeSxvLAjEL16vRBacRE
         ar1MbwdP2kJuEau2H2D9sCGuGBM0tarfRemvTV5SLsk6nsCwEPo64kkYjdZjobaoSrwI
         sb6cG1jWERK4UzK5sPY9m01TZHVl1nRysgtCihhY7gKnVB7tdQHu06EAa7/Ed9Jwcipn
         curg==
X-Forwarded-Encrypted: i=1; AL+hErGL90svfMmS3/Nrzgq0PcZBgaOZqHszKb1LYoL4yv/sRtOyqXMJmOcmylmsltsoFQENWpTifxI=@vger.kernel.org
X-Gm-Message-State: APuU4Z83pLTEYueF3ir0SfKUz13mi3fmErLPWEtMINNagbAN2NxMvAl+
	YAOQBt5n4vVLzZ+l014h8AWAuD0s+lsedIMUvxbPNSyEOISFp3+loArOOZYNJEfNa+1tutIqA8D
	BsEEzRK6BvlMFoIhLFzMbJM5PiHxQxyC2SUKS2gXcYUZZqfuY7VGVS5bhpCM=
X-Gm-Gg: AZFdTZezahuvJGvWbm/BfgYQCWr0VzWHDSsXLm7wAmj9qKnB7S75bqSLRUu50uBb60Q
	Sbluut60KNZc7Ds/D8gWxKr0GbKQdXKBoG4jD/HfsKeaZ+bG5mQlu5JTsI4ngsEYgkfcc7HrX/E
	oaWZTRgEPPll3OpbGBSycKsOa16xg4B0lJtx4GuqPhPFg+VU+cEa+c6K6ngj0ZkU9oFWay7zu4R
	xzBGZgm8ZIAIr/xtqXxI1pwG/YBG/quGeYknW1Un5eBdlG58n1wuqDD6PlQu9gbJ9iF8ldAFQsk
	sZppwEJHdoLBr3QfduKiCplNTflH5xE3iLKT7aY6VzvTtkr6LOZblhFi4aWStMhVU+roiX19OaD
	0CGYlMGeyH4+FT3fQhd1FF/sEZfdHUhFaF146mrGkomrTdwdbR26rUH3n06M02N2gmFNnpa7Y3j
	E8wZnTblED3BHBFl2/r1n1fYqEZJYu2/+LvGNN
X-Received: by 2002:a05:620a:46a0:b0:93f:232f:658c with SMTP id af79cd13be357-94a82dfe63fmr2121566285a.71.1796728078390;
        Tue, 08 Dec 2026 03:07:58 -0800 (PST)
X-Received: by 2002:a05:620a:46a0:b0:93f:232f:658c with SMTP id af79cd13be357-94a82dfe63fmr2121560685a.71.1796728077724;
        Tue, 08 Dec 2026 03:07:57 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.07.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:07:57 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:50 +0800
Subject: [PATCH v10 26/31] drm/msm/dp: wake threaded handler for HPD IRQs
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
Message-Id: <20261208-msm-dp-mst-v10-26-22c4606f51ac@oss.qualcomm.com>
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
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=3017;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=sLCxGoYqZb34RUEawl6jSxw21azMQB54W5uuYkrgzk4=;
 b=sUhmBRDObFvEjACoFgajG52i9BiYFyWPUXfow7gkSQQn5x3pnJgUlXxIoAIfJeetyQF12aw3K
 b64el71YE4hAtbzefB2zusByeJ9wiy7wGplJ8CpyOjJS4kBmHy+oTq5
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX8PsXYs2p9VIf
 jpo54rjYd8NYBkOzaa+dc9MVOZiZmLGqbfBiGEIk2VrQ49nuKd49uCdkShGEzECdIFbZdMyiUh4
 bJq4zOeBt/J2xc/Nclz0pjhZZaDWL8g=
X-Proofpoint-GUID: usd8dy_DobMuSkBQIjb1fkiB3r-f3k40
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXwR1Q4pcz9ryG
 pzxZx92FOhEYqZoIhRY5BDbZrTgtTYtcH2fz6tLz/dd4lQQR+z+vk5OFr1EP/Ivre0DyKtnepF4
 87QMWRIviSHRZEAcQZrCYtGiPdksyQB634lXtcjiVN/gbul7r2vILqzVucg1//kfo9uKzbZvf4Y
 4AIQf1VTFPH0HAzolyD85tCtZrmNr0/BOiOkUhbUsMfa6psnAxXhmILfgsjDlSGEpoKAlPQNcX0
 cQHbp53CJLPes8e7A42DL8JB/ri/zvhtF4KDgpv6nlQLGj1HLSJ0IzrwYMNtBd1bJen6Kqq9m10
 gZkxSzoBaKiH/P9mQ6SDVXxq2ncndt2HkrNZdixGEvkNyjhe2PryAHaLfuJamG1KaW7nwuvW6mX
 OwIjZLl1bYwCvpl84kEhAOKD9GtJZwZWq7c1fanhdtsao89xmiZDt9LCYEEkWW7C1gQmGOwGka7
 oP1DEeBbHe6QqQtQI6A==
X-Proofpoint-ORIG-GUID: usd8dy_DobMuSkBQIjb1fkiB3r-f3k40
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b17e50f cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=rr3H4PImTD0NAioKu5AA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

The primary IRQ handler latches HPD status for the threaded handler
before servicing DP controller interrupts.

When an HPD interrupt was pending, the handler set its return value to
IRQ_WAKE_THREAD and then ORed it with msm_dp_ctrl_isr()'s return value.
If the controller ISR returned IRQ_HANDLED, the primary handler returned
IRQ_HANDLED | IRQ_WAKE_THREAD instead.

The IRQ core wakes an action's thread only when its primary handler
returns IRQ_WAKE_THREAD exactly. In that case, the HPD status was latched
for the threaded handler, but the handler itself was not woken.

Return IRQ_WAKE_THREAD directly whenever an unmasked HPD interrupt is
pending, after servicing controller interrupts in hardirq context, while
retaining the existing IRQ_HANDLED fallback for non-HPD interrupts.

Also report STATUS2 interrupts as handled. msm_dp_ctrl_get_interrupt()
acknowledges every pending STATUS2 source, including sources that need no
additional action, so they must not be reported as IRQ_NONE.

Fixes: 5043357e75ba ("drm/msm/dp: rework HPD handling")
Cc: stable@vger.kernel.org # v7.2+
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c    | 3 +++
 drivers/gpu/drm/msm/dp/dp_display.c | 7 ++++---
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index e301e54e86c4..1989000592e1 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -3021,6 +3021,9 @@ irqreturn_t msm_dp_ctrl_isr(struct msm_dp_ctrl *msm_dp_ctrl,
 	}
 
 	isr = msm_dp_ctrl_get_interrupt(ctrl);
+	/* All status2 sources are ACKed by msm_dp_ctrl_get_interrupt(). */
+	if (isr & DP_INTERRUPT_STATUS2)
+		ret = IRQ_HANDLED;
 
 	if (isr & DP_CTRL_INTR_READY_FOR_VIDEO) {
 		drm_dbg_dp(ctrl->drm_dev, "dp_video_ready\n");
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index cb37ad968435..ab6f4ed239c8 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -1095,23 +1095,24 @@ static irqreturn_t msm_dp_display_irq_handler(int irq, void *dev_id)
 	u32 hpd_isr_status;
 	unsigned long flags;
 	irqreturn_t ret = IRQ_HANDLED;
+	bool hpd_irq_pending;
 
 	hpd_isr_status = msm_dp_aux_get_hpd_intr_status(dp->aux);
+	hpd_irq_pending = hpd_isr_status & DP_DP_HPD_INT_MASK;
 
-	if (hpd_isr_status & 0x0F) {
+	if (hpd_irq_pending) {
 		drm_dbg_dp(dp->drm_dev, "type=%d isr=0x%x\n",
 			dp->msm_dp_display.connector_type, hpd_isr_status);
 
 		spin_lock_irqsave(&dp->irq_thread_lock, flags);
 		dp->hpd_isr_status |= hpd_isr_status;
-		ret = IRQ_WAKE_THREAD;
 		spin_unlock_irqrestore(&dp->irq_thread_lock, flags);
 	}
 
 	/* DP controller isr */
 	ret |= msm_dp_ctrl_isr(dp->ctrl, dp->panel);
 
-	return ret;
+	return hpd_irq_pending ? IRQ_WAKE_THREAD : ret;
 }
 
 static irqreturn_t msm_dp_display_irq_thread(int irq, void *dev_id)

-- 
2.43.0

