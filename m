Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441429;
	b=dupoHSifOxFfmz9xBck/COamRriwwx9FcNBWUo7G+BVMf5fLzj4BnOiHIETsqSeZnCET
	 KHQxcJeHCPJuvTy+O30HnRZq4jN8YMaaxUgVRRhpXjyMVM2aSYxeFAyvx6vIC/5x+xvDX
	 QrHh2NsbygFwacs9C2Qb6lWdTEzFSEe4YSqHWpKdSD4Ojiox232n7yT9SC0j5BVL2+Qo+
	 nrcpQzc/T1CJXdo5pZuHMsJCYJtlz3l12oBotBNV5Ct306f5AGLYuVAYdY/zxlO9YwKTM
	 du00Y9l1c3MFS+kPci1p/KL3D83ccb7giuc3V649vMGw8c0T0FMzXNmRomlPiXarRTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441429;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=y1OQl30QjRCDtd2DxcdFZuf9EG6/pQR+XgDo3pLvPXE=;
	b=1Y7TiSKq73RuLadjB9dKJXr1CoBCOYks7j6xhRWKjOYHH5nIhMtxbk5DJXsNG9tGy305
	 17G6dmJyoLxAiiSuo+MShVA9icnb7QyMzGueA1UU286/O9NqBq4CMnUkTLIVHzo9EIsP3
	 Mptb5QfX77LWilaQzaevVyCQxOG8oyRVuqsa6+879P4eatEYn7Z0oqs4Q9Ack1avJbyYw
	 oxQrg9lQfAUSyssOVWJn7WnMhWtoufJaFFCyhDhm9bcoEHYFCo+s0SuikLCK/9aI3KTxr
	 YseRZwZ2sNiSOiiJ5d9j3XCf06ZuDlhicrDnbv/aui1D++Md/Pb9Xgpv0wcnerxpULw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ix95rwiP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U1sgvw5J;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C4C8606A321
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C4C8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ix95rwiP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U1sgvw5J
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpnND1467461
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:17:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	y1OQl30QjRCDtd2DxcdFZuf9EG6/pQR+XgDo3pLvPXE=; b=Ix95rwiPjDrCgpTh
	b5aowUQAgeOU7LJPToIc8MHNHtQsKXQbOys3i69yYqiAaQiumhPJ1GKQqAYDtw1o
	ukH2TNZO9S6eCE7RUVbg8fE3I8E5g+5z5m2kUeHnPzLyGHRMJhVNyAyqP0XQlXWG
	h3ZssFlmNZvz9BdFB/X0nQThpVt4lAp285NLViZR+GU/N5W76xa5Yg1GsmMUfjU5
	8fKuPfZNAg/eKdGgh0Quc465TfWb+Kt+wBARW0fGt1vynPB/Wtsr7/2ZAiSytcjN
	eXyMQqQM2POzQ46Ikzft44LLkMsbzaNyqJi1SBEYjCocX4bXOvRRBR9UoTba1mc2
	A1mjVQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1u06u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:17:07 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b58410c467so2935242a91.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:17:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797441426; x=1798046226; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y1OQl30QjRCDtd2DxcdFZuf9EG6/pQR+XgDo3pLvPXE=;
        b=U1sgvw5J24Jq78kih4F/DlXzoV1IjimUWShSu2WpsQAmL7kbSZQdlIQz1+qU/mzktm
         5Zv96Q/kVtFHJ+fugGvfYub1EbbNWc6OOvVRWMuVnJ7ojbFdoP1BmEfcXM8sv1BDyRdj
         LnQqwcWvFiVGBr3EM3Am+pvlFh20+iKGeEu8qJ01ouD54ZC/JW8ELgpLm4GWr6IU8NMT
         RtM242yet/4hEzVl32do5M6dy29ZNW/LhKaOlsbRTgWfdynxi3ExPFuGJ0uQv3kXMVPn
         8phDlAmnuckyHqWROPWupmNdv04oHK5YwvKtW1+6gK9VWD6nHuDvWQ1FJHJs+CjHwRw7
         wE0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441426; x=1798046226;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y1OQl30QjRCDtd2DxcdFZuf9EG6/pQR+XgDo3pLvPXE=;
        b=NA39usrmV/Rm2J9wgX2RIkBubpficjr/AX+YUpQIQo6f6fg+y7LU28CmMBOmXdamNe
         M4WHJGwPu4YHQptgB++X/hTeFNagMa3ZBgZVMpb+q4mNNwPk1jIgTy/XJnzu72ZAP2+f
         MNWUx7EYePR/mwruJ0PNxDQgQNU81u1hCs01nTB7kYMP22vRYWUDa7P9TYiQFGTpIzrC
         i9KaR5wq0jhWLr+hrSaaFuBUpaEXCrJ5F6RnnlPdKZiokJfo+SFSXhEG0O5cdztPj6cz
         N5SrlXYCErp4p64+qWwqGTsIPPtVCCoCPKFtDuIpuOXIOosFfMyggJyyCM/GP57l5U/V
         8oUg==
X-Forwarded-Encrypted: i=1; AL+hErGZj2834QzEqHlOmefBuXEjiKyzRxHKyALnZM1Rua/kK5iJeGbhJ/75iqEE/dXRfvBn89HBmxk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFy0BKWy5yPQUBumLWWTlhGGpbOIXB9zu64D7g1d6A8QDub9ZXg
	qfH6xcnhkeoiOGPYRQl3L76ydEyWRxn/JaNw0EWFXYi1e6nYve65qsamm0e+ST6FAB/ar9CYne7
	Q4dBYgm9jvL2BW52AeW9NeT0MiNmXEhJYgcE38cGf894pnmYsKRBGHyqa9KA=
X-Gm-Gg: AZFdTZcajbi61OgmNF9dGhHbBfa63lpD/sH0vUQ8zn0fdrwQ4J/Fz1R8cjJ7G23bna6
	Nk/2j+q9eShi7M4Tcz7CK/3HP8YFK/fa9a3rb/hqX8dKLYhC0EBcrPwzrB7OeOY+h4f1OGC+x9d
	0y6yVmYZFGuFXiL+LXgKM4mZXdjZM6uy6PSlYwqAIStTvh7KX1RCbsweG6/KwFjQuQ3UVqjfXZb
	3XpmJ6498wVi0C9j5MsiAmVSQuMBr/8NA11+Jo+vghtUiV6s69A6vzvMXRI44SnXFQ8RbFjhdEM
	K86T6A41OKsT0GNep3IX6CzKgaAPZQciUv8E9dc6/pqjKbl9Lz6QY2LAU74RMgwm6O7v1qs/OXo
	ANp27cKHzfghOh3q4X3WosopetcpZpEmV/hEnESxKhnk/jpkzkc6o16ivflS8k8+NaKLZ8wbmHZ
	OQt4I2lNRTIOBAM7clxQ==
X-Received: by 2002:a17:90b:3c84:b0:3b0:9a0d:b825 with SMTP id 98e67ed59e1d1-3b94ca261c2mr2779778a91.45.1797441426339;
        Wed, 16 Dec 2026 09:17:06 -0800 (PST)
X-Received: by 2002:a17:90b:3c84:b0:3b0:9a0d:b825 with SMTP id 98e67ed59e1d1-3b94ca261c2mr2779740a91.45.1797441425745;
        Wed, 16 Dec 2026 09:17:05 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm11806311a91.9.2026.12.16.09.16.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:17:05 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 22:46:12 +0530
Subject: [PATCH v4 4/7] mmc: sdhci-msm: Unwind resources when ICE resume
 fails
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
Message-Id: <20261216-qcom_ice_pm_enable-v4-4-2c5ffbbcb1a0@oss.qualcomm.com>
References: <20261216-qcom_ice_pm_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com>
In-Reply-To: <20261216-qcom_ice_pm_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Satya Tangirala <satyat@google.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        Avri Altman <avri.altman@sandisk.com>,
        Anjana Hari <anjana.hari@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>,
        Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org,
        stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX2L7djUk6IMsJ
 u+A5RQuotYvz0Q30DYFQ6E67CXmMomYrh05oKWO+hH8YOmlcpGd4bf60pWFMW+D2BOF77KB28Gp
 At7WXwVfU0lJxZHs4kxfCo8ln9R3FfwB+leHowl/fwpkls1G8a/DtF56rjTqUWatbpGNKzSM/t8
 icH3PKGgIWBOisQfL5TGswXL6O3ane+rPJzoZ1LFcBzzr3jnxS42Z2/DyVaEtN+sTKNxO5tsth0
 1MMsDFcfHk54lOolhyB7FSS3sSJpjSRQVxB4LBM86PkN7AJ+6hmvX3laDOOSDfPz43yH6Qm/0gX
 RyhU5wMV0EXUiaGwo08gc6H03tBzQBYCbEF/xuivNHrNDX0px3Wh2jM0rq1KHbpS0bqvuKMA1w2
 b91CWZ4BVd1SWekajV15qcRHrUg1cgxN7A9M4bIp2aB6CsgXlnFAU+MwVP5X1xqos5EaqDIzXWV
 hzKu+/GbDG8V3Z8M69A==
X-Proofpoint-ORIG-GUID: tKzkD8YabWzUGqRUU3qK1s7-exKrsUEn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX0n8KL+DxSUAY
 qSWEOxbaeUyPhKiiO9/L6yZJwsN/TxaCzSjw1eetue66plPz4SAdUu4lErVskYXT0qLnqMD5ywL
 s6N30ofreyHPo/o2F1TRhyUB4iC428Y=
X-Proofpoint-GUID: tKzkD8YabWzUGqRUU3qK1s7-exKrsUEn
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b22c793 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=YQgLZjDbzEmy5HfURNkA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160068

sdhci-msm runtime resume enables the bulk clocks and increase clocks
performance vote before resuming ICE. If ICE resume fails, the callback
returns with both resources held while the controller remains runtime
suspended.

Drop the performance vote and disable the bulk clocks on this error path
so that a failed resume does not retain clocks or performance votes.

Fixes: c93767cf64eb ("mmc: sdhci-msm: add Inline Crypto Engine support")
Cc: stable@vger.kernel.org
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/mmc/host/sdhci-msm.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
index d4957d41760b..2ad9212c6125 100644
--- a/drivers/mmc/host/sdhci-msm.c
+++ b/drivers/mmc/host/sdhci-msm.c
@@ -2978,19 +2978,26 @@ static int sdhci_msm_runtime_resume(struct device *dev)
 	if (msm_host->restore_dll_config && msm_host->clk_rate) {
 		ret = sdhci_msm_restore_sdr_dll_config(host);
 		if (ret)
-			return ret;
+			goto disable_clks;
 	}
 
 	dev_pm_opp_set_rate(dev, msm_host->clk_rate);
 
 	ret = sdhci_msm_ice_resume(msm_host);
 	if (ret)
-		return ret;
+		goto disable_opp;
 
 	spin_lock_irqsave(&host->lock, flags);
 	host->runtime_suspended = false;
 	spin_unlock_irqrestore(&host->lock, flags);
 
+	return 0;
+
+disable_opp:
+	dev_pm_opp_set_rate(dev, 0);
+disable_clks:
+	clk_bulk_disable_unprepare(ARRAY_SIZE(msm_host->bulk_clks),
+				   msm_host->bulk_clks);
 	return ret;
 }
 

-- 
2.34.1

