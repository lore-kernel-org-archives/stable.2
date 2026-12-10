Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899053;
	b=H6ZX1bnPYbaegHDeGQvginNsC/IVFzajC6Kz6bVgheZ/Ue3iHWBQ+/8FgD2ESVcEchus
	 KVcS19nAYfN47Iyuo55e622btTNt6QnXt3odflWdrL9taHiFDicXqx0O1D5fMWbAPlNz5
	 tNs9QuLg+sYkneXn01blHZdTbv+Nz+gGgoFV1VSsnqkRzjvslvoxMNYjeW1wUpFINLEr+
	 P3JjIkL35eZjK6cRZj6PM8rdpmHN+AXLy9erONIO5suWNRGsfuFIpr96n8ENhrUMiZZ44
	 Uxee27FFTN8fA5I9+zYFtZhpPvi6GlwLK52+SULYMXFugKOB/Kh9Ua+d5N/v5SciOww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899053;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zmf9qqjFgp5UZ2AtjY+2AKW6YH8ZKsz+YoQd64bGypo=;
	b=mOYZbZCLcm1Dtc4zY5JvEKBmQLTHmbIUiZxE9DO72+OPOBxRpAFga7OpJb4A1CWii9YN
	 h/cbMumAipkJlCgraaubIn/AdjWdNJUCWgSdBfXhDuJTBW9id5413XJnTTyoj8ijfFggy
	 eMie+JFqB/AyrNU+smq3hKdV02JvEqYzIZ1ABn79bSWi5rtY43h1l+ij/cALoVJYFkmJE
	 hEn2reyH0RS1j3SMt4TrWnnbnQ+DTig7l+VW3lkbJKWltmGKS812w46Ihb04b24bffwQ3
	 HHeu9pYOP21qgiQZd4dHmPAsQMWbNQmws3YMJpJz3DG7ufu+2mtBI2fmUvHEQnWZn+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pqmvz8hP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HV6VPn0A;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E54D606A697
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:37:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E54D606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pqmvz8hP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HV6VPn0A
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6Agrw2749118
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:37:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zmf9qqjFgp5UZ2AtjY+2AKW6
	YH8ZKsz+YoQd64bGypo=; b=Pqmvz8hPEE5z6JQ9Ym4MEmmzUQnM9y/ZxEmOMlVN
	ttpmFsU3hEhltkMr2txS0BWLgYcmt7DGHN6Ukxgp5e0iaE6fBN0fGX2y4dgkfRbL
	pjwl3wxvUpGRVhv/+PDYMxWumkZV0iRB/Eosfgs4dGA18yDOOHdhvv9kxPC8HOr6
	saZsAgybEAvlCHXoA1lJlKHdDLqF4PHYFeI6f+bIHGCcoEAzgw0S4R6qGhGPusIZ
	sbbkToYNIMy9cZNXnKfa2+UG6+sprrHEYNneCpnUiN4siGRhJ0cyoSzdIXVA0/gB
	3GPwp6WZLomG6K2LVc8xEEZizLndpH/Z84ocs6vfgqjR5A==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3bbsau-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:37:31 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e93ada888so580675241.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 02:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796899050; x=1797503850; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zmf9qqjFgp5UZ2AtjY+2AKW6YH8ZKsz+YoQd64bGypo=;
        b=HV6VPn0AhepvZAA81/G7Ga3S/PnCTESQNTkFPII/glyozfhOSJeUZeRoJkU/8rw3/c
         EdFYHNJvnoJ6MgX21HziUwyYRYKoA4YdNRzS9SEbvuCbwp1HZdppC1g785jkWpaSJvUX
         TFbwJOwYYNg2pcYzH3seHqo7LBlsYYpH3QZj0k94tY+6WLNKTBQ+wDjJXOcN1bNuUYig
         aGjsUbv0sunXacAum8GVLv+hYMRnCYMbPjb7W2Vat72z0+z1uyX9NTQ060EpakApSHil
         qYcEc/U4wbmeaEeS2ZXefko1VhtF9nZJMv5+Q/63jeSpn9VksB/lDAJ7w2bIpLM2LzN1
         BRSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899050; x=1797503850;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zmf9qqjFgp5UZ2AtjY+2AKW6YH8ZKsz+YoQd64bGypo=;
        b=eZCE2y56JCd1mMsYBeR34jrOxYQneRp9CEX6BDaAnRadODdRAga2yU4ylRKKd0th8e
         aBG8lcq3SFkidZk4ROi3blkqc+/bwOgRwfafkHxNSEjomPkIgCF/cJlX/C9F3bcnOAd9
         FTpgqybebAcun2olvNUi1wicmFeELyvc12stbAfwmrAr8o+ONUD19rjqeM9QtdoQiUWn
         bR4r8MJmI121hfB98TShOK7DH0z+Clzd52T6BgKB2lJlWHtvq+1AwpvVNeKFKIR5Q2XB
         swh10eKczXryp3HgLxjdXhCVtjzLTHGyM6ccThoQy2MwFOwrK7WnPb7tUc95hcHzMDdY
         kjBg==
X-Forwarded-Encrypted: i=1; AL+hErHnxa43ekyGHXB5Vfi0pEmKCRRASrk3fVJSM5NhvHKRKM9oioqwhBuZICH3MoIWIKN1h0Tsz98=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuqwxzsBo1JzBLPFJonFBp3FcnNShnM8tJAynXeQQfwTkkgIt3
	5jkgFL7mmNFQ24AAKF0JChPmfvLrtjykWU0tHhnxjbslgZzMDV84tj6DkabALdVGE1YMSdTLJte
	pYI5lrGeAlYBL/AEnQUE6Ta1GBwUECecIaUgYQ9C/iBICj1lc8RruYKjVS00=
X-Gm-Gg: AZFdTZfssE96ME+Joqt/fGCeNzLqygbSPSoPSbJCofqnDUxBrxaO0gEpm5IggBV0Pe3
	TDwWf33+M/Lokf9x3Cg8AEUpLZX4alZOQn+MJG5iQQie3o6ICpu2rZJ4DBz7QlUfgwkWdMmKSos
	udVxEPYfYaYkCT9U9fn++T+Hy8ZNDXQlWk93LhSgGK2sA4WJLOOTzVBsmSwwXQsmRhILoDcnYZG
	Ms2iFeBbdBYWtQkPSBEzH/nekxgfOVjFFwqYykYLPjZ8N9QNDI1PO9yE2hOZlFMlc8bdgW+5nAk
	v12oxV5+Hd7UK8+TOn8bygOmqghIpplWLNKPlqL+ozQp9NGAXlj8GKBPA0MSPBamdzTwPC9XtZG
	pi77BqUTRnYC2+I5FVq2GFCfJ/HdOpvfB2xP7zfGCKezm1CL+lyDpS+exeNy/xYipIzKDrQ==
X-Received: by 2002:a05:6102:14aa:b0:7d2:ed1c:da62 with SMTP id ada2fe7eead31-7db5ba3bc65mr1093721137.28.1796899050207;
        Thu, 10 Dec 2026 02:37:30 -0800 (PST)
X-Received: by 2002:a05:6102:14aa:b0:7d2:ed1c:da62 with SMTP id ada2fe7eead31-7db5ba3bc65mr1093702137.28.1796899049752;
        Thu, 10 Dec 2026 02:37:29 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:7d20:e20f:a77f:4ef7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5a66sm12751186f8f.10.2026.12.10.02.37.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:37:29 -0800 (PST)
Date: Thu, 10 Dec 2026 11:37:27 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>
Cc: Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>, Eduardo Valentin <edubezval@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH 05/10] thermal/drivers/qcom/tsens: Bound sensor
 initialisation by num_sensors
Message-ID: <axqA5yT2ik7M4qk-@mai.linaro.org>
References: <20261203195529.3063246-1-lee@kernel.org>
 <20261203195529.3063246-6-lee@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203195529.3063246-6-lee@kernel.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MiBTYWx0ZWRfX9fOeKlnz8LT7
 dmnmgy7TRa/mlp41L6KoMxXgwKtwhRamGs+X1r/aqCFaLuM+EPtAFakGi+0X6EIGUUI9zWdDKju
 4QZV0xeOce8dIC47mowAphsaW+5jDVI=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b1a80eb cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=c92rfblmAAAA:8
 a=VwQbUJbxAAAA:8 a=kNgu-x6N-_1K-_LttJUA:9 a=CjuIK1q_8ugA:10
 a=o1xkdb1NAhiiM49bd1HK:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: 3J5F868aiM30akowlWRKmbKVuPmWSpIe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MiBTYWx0ZWRfX4nb8+8Vz5zS5
 YUoCn4m+cqDgpDcW3P+cz95wppGnwQJnJwWoveYHHilFAncNjaXAOv5eEsMH45LUXxLrly2LhTK
 9Hzzli5w2auXP28BLgW9t5GQonAJrVQAfSdYV+GVXJHYdSL99LB8tnCL44OLvWWZQ1s6XhzEyj6
 YuH3esMMYWFNEycs6KVOouxfL33M8HY4XWuH1iqofKBxl/5OWQnlwPkxGtu4ccmCHibrbD8HiYV
 /AkvFVepiembx1aPwGckwsxcMkytt/ZpX6DlPbmkxAn4WpmTlzuXTEdBxPsuvaifs4cr0cCIjOm
 K0a5SL3pdfTUDHB96frtMY0ghDN9tho+UmIBrUduyq5us4qMqgbUuC4T+KdFP3gzO72A2ZJoCrq
 W9mCkRXLabYmKidDwpjzb4oIB0vH6yoPo+M/L+LatFTyXIcHRkMbPRpV6cGzj1RhJiapFXhp0bD
 W6mXc68W+RsFQgVPRnA==
X-Proofpoint-ORIG-GUID: 3J5F868aiM30akowlWRKmbKVuPmWSpIe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100042

On Thu, Dec 03, 2026 at 07:54:16PM +0000, Lee Jones wrote:
> tsens_probe() allocates priv->sensor[] with priv->num_sensors entries,
> which may be smaller than the SoC default when #qcom,sensors is set in
> Device Tree.  The per-SoC init helpers for 8226, 8909, 8939, 9607,
> 8952, and 8956 index priv->sensor[] with hardcoded constants up to the
> SoC maximum, writing past the end of the heap allocation when fewer
> sensors are configured.
> 
> Replace the hardcoded assignments with static lookup tables and bound
> each loop by priv->num_sensors.
> 
> Fixes: 6d7c70d1cd65 ("thermal: qcom: tsens: Allow number of sensors to come from DT")
> Closes: https://sashiko.dev/#/bug/linux-f4750172-f8d0-40d4-94de-1c800cb4cc51
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/thermal/qcom/tsens-v0_1.c | 67 ++++++++++++-------------------
>  drivers/thermal/qcom/tsens-v1.c   | 49 +++++++---------------
>  2 files changed, 41 insertions(+), 75 deletions(-)
> 
> diff --git a/drivers/thermal/qcom/tsens-v0_1.c b/drivers/thermal/qcom/tsens-v0_1.c
> index 32d2d3e33287..468da9e513e2 100644
> --- a/drivers/thermal/qcom/tsens-v0_1.c
> +++ b/drivers/thermal/qcom/tsens-v0_1.c
> @@ -209,69 +209,54 @@ static int calibrate_8974(struct tsens_priv *priv)
>  
>  static int __init init_8226(struct tsens_priv *priv)
>  {
> -	priv->sensor[0].slope = 2901;
> -	priv->sensor[1].slope = 2846;
> -	priv->sensor[2].slope = 3038;
> -	priv->sensor[3].slope = 2955;
> -	priv->sensor[4].slope = 2901;
> -	priv->sensor[5].slope = 2846;
> +	static const u32 slopes[] = { 2901, 2846, 3038, 2955, 2901, 2846 };

Why static ?

