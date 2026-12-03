Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293354;
	b=i9hzPXs3nakVQIya3cWee1+x15x9Qm3pDvPlpl4sGdQ7ausv7QRKp5aAG6WvstbWJdB/
	 yyrhfp3E3rpcq0QeBUzfByYX4F3Hkx+rIQv8a+6b+26CWyAY9zQLoIX9sF3J0dWz/sMOh
	 l9htFtOafPgSN0h2eoz1cshF1GIISuFd32yVv2y286cM6Ua8Lgwt4P+tIFuRI7s5scnPy
	 wjCd9DoEvLsITMuBjS4Fjxj50sAmH7OQ9olwHWQ4D3vt6LiQBShVfX5WfGAc9N8VE6wRG
	 xoBty+KeyeAVQo3zWBet3zIQffVclXHFTza5uIU2tLcGp29hHFUyK4ZoCH+dZGQQjeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293354;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Y1/OSCPbYrkT/DPqGbLug4S56yr9lmSmWzrPZ5/0RW0=;
	b=Kq0i2aCEyEwjgwkwgZ9Zw7FICVNtkSFUXipkakto+nlzj73W4f4cxx3wCNqKD6nV01dD
	 VCa5ROYb3bbNa18QD88yDAi8XKuS28N6Yj68wh0xBIHv8l0zAn9jahsjG8vHdYe+se5oi
	 YixjswCKxGHGqDSwYeThBV56DT67rPc9rrzN2120e1n2245qCO3ctAM38fxP/BVw9nkGC
	 k95WvZ7U1IBIbkdzCX7hy1cWHpNYbX9NqbzBa9GM+cjZ8Spj1PPcfInvZf5UbR2ZTe7Ds
	 pQNIp4xwgg1SjjAdPX92o1UjHQodUQO3O9yBFXO+xZo7yjqEN8GPmBfYDvI+Y9Ox7vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RPdXaFOU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TEFDZEkQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E797E606A32F
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 10:22:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E797E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RPdXaFOU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TEFDZEkQ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGFTI3707428
	for <stable@vger.kernel.org>; Thu, 3 Dec 2026 10:22:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y1/OSCPbYrkT/DPqGbLug4S56yr9lmSmWzrPZ5/0RW0=; b=RPdXaFOUT+234MBl
	AxpdScRaEHaQb7KTTQzypgvTd2+oWyrt/BcGQzDlEvW1ZRlWl5Wgl5yUHbzujCTq
	3SOH0qcOne6QPaOHI2jk9OjKvTUn4KuCKydvp1j/fcFpbZBxPMoOfw3WqKc41iCi
	+yAXg0k80Th6DW3FryfBj9OaOUGJS6l0Bx1AJWL8CWHzg5tYLJnvx7t4Rpt6j6OD
	Uf54+Mgxl8PC4XVjXqbyWHSMlQS0ocKzZyBm9c7bX39fTvzE1X3o5Hj8VvNGto/t
	YL+UmEY/ihL8ZVXUYA5t7rktf2infyTehx9m0giGd+A/oqGQMpQqr1rVOKQ3Baw8
	DwU3tg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb5q5r9q2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 03 Dec 2026 10:22:32 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2efe8f2bdc0so120035145ad.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 02:22:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796293352; x=1796898152; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y1/OSCPbYrkT/DPqGbLug4S56yr9lmSmWzrPZ5/0RW0=;
        b=TEFDZEkQSUK7gYJsYsFD6wuuJkLGjvnFKVHdhJu/xuRQjmruPqRgZHL/uo+hLG6Z3r
         W6QQxmyTBN41s5hgMTayjM3B1PXCsotjJFb4JdG3Z/oZ99LkznUajdiAGVA/sovcclsC
         u4lf1Um7Lhu02tAnXDUxLGK02upojm4DT7+8drH8ZaoT5RPccIi1R7ZPEKuCNmKE699n
         PH+HLDk5PoMZbUThWvLbhaPYaOmaOXUWc8Yb/BvWuFzpxuaCp8FmrdvJYwyBYLk6IbUA
         e+fsTwr3MhrzQUoDPEoDjZHgc7wN3/an0DKzc32dPmLAkYs75FtS/n04I3TjlsTTZblE
         7HlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293352; x=1796898152;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y1/OSCPbYrkT/DPqGbLug4S56yr9lmSmWzrPZ5/0RW0=;
        b=yxua3fQHe1Ac/gFY/EZUc1M1JpN35sInblkcBlZ1utfmVnKxuSR6woocvg5PDyx7+j
         Ciega8XhFEBPW6JoiWxiGDmEy9MlDQM7atzWQVx4lg27nMKVmdQkIJ+MW4xpv2YPwUIw
         ojqN95jmuExKzc16iay7pn27qM9g0dWr3JcvZOxzxlsTepnQ3yyNJGrOKB5P676rZzo+
         lUHtT4nCh9XLnh5o7GZYqqbsPtyRKeynExb9idfIGI9ilU1pN9cEuRDo2SV0y930U1Iw
         CGu/OnY5ziaGwgVBqgM85ntzX5g+Rsg2lrcD9jvhkp5LuH/aoBDTRxmatT+y0BAqG9y7
         3iiw==
X-Forwarded-Encrypted: i=1; AL+hErHBz6/npeCp2CJ5d3YN7562Iiy8aeHy7TCvpUB7ldG9SvpDk8fSFccz8Y48nVcPfze0x1xBJjA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KiZhCp8dmxsuz8JO586CeCdxMbYbnU3Vs3rpl30dgN+Dluj6i
	A1HUxjbeyXF55bZSSZyT+kUWNrkQuJN87wO0mspsbOS3INJTPgmQerUiExDDo4BrE3UzXiYbkuc
	slKd7tsnjCmkhsSHPowxWZj6xYBs+TLYneqaNt6ADT5mNg/lKD+ZXje5+4N0=
X-Gm-Gg: AZFdTZcmxCk7JfQu5ly+gGeEmHXzSvB8M/aoLz74mnOAmJz/OiODAMyFWnliqwZbbIf
	cUr+UozcyvA6GXPpT5klgVd4fvxV5Q9DSkmFH+Ki5yZDMSp3EVP/D5bZgYowttfVgg7RAKijD0j
	yqLMCfa9DHzSMmFBsDOTzdk4p2eu5Tt8oA98ibMypnK3Z8WpvqeZSRFtWXe3LxCb5bqos4CxAMd
	jycAT6SERSTV98t7h142gVHs60UGJtOxKzsgvY/1NdW+hjVVKXiAlVVbIeXCp04+o2bc7RtVRip
	SI5F35IVI/r2kf+nSfZ7UXrQ32Wqr8ODDreCXJcSdUHhjt8YVPLFwTFXT1EjnHjcNTgJv2n/791
	xQ8sPA518DmHpkR/6dZLGZXZCpVtTFEg9ACs4S9Hwp2rjwP7NgJ07zh/1l3VcG4S2HtBuKKQQ29
	reSxO4
X-Received: by 2002:a17:902:d48a:b0:2f0:7e65:bf0b with SMTP id d9443c01a7336-2f07e65c19fmr414632725ad.24.1796293351761;
        Thu, 03 Dec 2026 02:22:31 -0800 (PST)
X-Received: by 2002:a17:902:d48a:b0:2f0:7e65:bf0b with SMTP id d9443c01a7336-2f07e65c19fmr414632425ad.24.1796293351311;
        Thu, 03 Dec 2026 02:22:31 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f17040cc30sm37274135ad.16.2026.12.03.02.22.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:22:31 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 15:52:05 +0530
Subject: [PATCH 1/4] media: iris: Tear the core down when the firmware does
 not become ready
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
Message-Id: <20261203-iris-core-open-error-fixes-v1-1-c932ddcee73a@oss.qualcomm.com>
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
In-Reply-To: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796293340; l=1402;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=vfFHKrx5q2F3K3BQHpmOLKXRVmK2o+T5Tqde7d2+h5s=;
 b=Y75BPLJU/d2gfv+HwmutxEDyrxeYMUmUfiB1H52e0CXQ7F3T7fxHKcGntTNAcyzJNQXYviWRB
 +R1bbV1lTS4A4KSzcdb2ZUuHb7gVRZ488Epc/LcZgceNJKjl4gg694a
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Proofpoint-GUID: XkV-4_J4I6GBqz8PrVTkFBqtxokCzbd2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfX22C1qQb39jHW
 ACBE4f4cY6WjUdCvHxsTVQR9+Lg5NojyIjV2XhsSW+o0noI+x76asouO0KAuu/x0xlF4A15dAXN
 c862SbIjfuCPOMU3Wlof9qNRdnvi9pOr4kCY3A0oVld/++aA65yLpZYTCxRyG5XpiULFrugT1TL
 I+uN+u5nInLjHAy1B1Zu8xUwTqJD/c65lHKYUW2Dw9QE9pv/1tG+JxTbHIABIGx/m7ttZAjjBuz
 Jfqc2sqvRq5ThBgHe8NzGUn+JWRxXnJEucJOnD6+L/8igOTCYxfA2ZXgcrOfHqV3NsIzUlXsgcn
 nKlnuLN2e17Rd2trowng5knxzUalCi+kPxwjwx1pdAwQXCXvjCat7qcWgnX/xJLzxj3hQcnHEQn
 di8DTJ4sO75gaAP8QxZHBYoct+hdjyImwnwVo4alD9dkFYq7Jc1kofxAPeTWujmwHkAEF7x4/Fx
 WyQxM3dku8ZAblV5qqQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfXxLRiHI9MD3jz
 rZmHJg9URiCs7VAkN/ikLkMnDfCWH29U+je4/3GjqF6VCs35p/PTeWq7CGplYGS3xtJVyolK6xu
 wUwih2Lny7/x1vspAjuCYiffnBtF19g=
X-Proofpoint-ORIG-GUID: XkV-4_J4I6GBqz8PrVTkFBqtxokCzbd2
X-Authority-Analysis: v=2.4 cv=Sa5i5fRu c=1 sm=1 tr=0 ts=6b1142e8 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=XJtRj4mt7WzImJDa:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=hDhgF2QBNJwIqAGDDbcA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030041

If the firmware does not report ready in time, core init returns an
error but leaves the core powered, with the firmware loaded and the
queues allocated, and the state set to error. The next open only resets
the state, and the one after that repeats the whole initialisation on
top of the old one. The queue DMA buffers are leaked, clocks and power
domains are enabled twice, and the firmware is loaded again while it is
still running.

Deinitialise the core when the wait fails, so that the next open starts
from a clean state.

Cc: stable@vger.kernel.org
Fixes: fb583a214337 ("media: iris: introduce host firmware interface with necessary hooks")
Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_core.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_core.c b/drivers/media/platform/qcom/iris/iris_core.c
index d558475986ff0..e9b2c11f255ff 100644
--- a/drivers/media/platform/qcom/iris/iris_core.c
+++ b/drivers/media/platform/qcom/iris/iris_core.c
@@ -98,7 +98,11 @@ int iris_core_init(struct iris_core *core)
 
 	mutex_unlock(&core->lock);
 
-	return iris_wait_for_system_response(core);
+	ret = iris_wait_for_system_response(core);
+	if (ret)
+		iris_core_deinit(core);
+
+	return ret;
 
 error_unload_fw:
 	iris_fw_unload(core);

-- 
2.34.1

