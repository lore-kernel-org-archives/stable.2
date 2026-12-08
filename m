Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720217;
	b=1h1xDdUbsLJ0oQslTWGnoTBsye9f+DvxHniW4RCD9BINhhQqnRq9t6br9iPOZ9+NT/MH
	 AN9HgPaoVDhE+Jeae3zfgRg+LwmAsyc5v2prsKuJreZydWeClmcu+hVAmPX7M+/TnkxF5
	 VasZhvRSun0UbvRnEkYkCHjSO2kQ2cqzyTQfM7lGL/GtMT8HcwRPTNKPZxMNV597IZ2dY
	 YFkTZEbAEjRce9i2Nmc8hS044e+MfgFc2zcdNBkcWjvtQtDqMHdd49x+tC6YC9kEsT7GU
	 1pKqxFybf6kUBOGzMSEyxVD1IyNpZ2RVRL7rf3RTmIH6S+R8cFIWMICO3CPznZlCFdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720217;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MpnWMAv92PHQTVxwvDiyb2SMy3Oaa6dQy+pVEe7KIBU=;
	b=fMIk18Hv2GPQQ/mDeGfmGFSNjemwlUSyOnrCTWTQQLMH2bYcNjYGWpz83y8T4XchVYVr
	 ydI5RrNmhjiAiLbV17kbMvj5s9VzgE1yqrRS6mDCVRXlMmQn1xGEjCyHXj1TKJ/6L1aOD
	 5o0nNYJTT3WVqogavhcNsz2LJTwrpE35yD74St8kY6UUBuQBLUTnionzo86YvJpZI35l3
	 +ux8cIeSxh7BxfhQlLyufb7VtkWNiQc3Jfu6ddIo2rPJ7Vbx5QfboMNWhR4ascq2t6d+A
	 S8NQyDWSJ+ZdC7ORhGZuezhg/NKjEBWtpaIxXTb7Wfwh4vDRlEjgEQ7XYvelS23GyuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WJ9KhHGf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I8SyGVJK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12D9A606A334
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 08:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12D9A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WJ9KhHGf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I8SyGVJK
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88Gbq1135829
	for <stable@vger.kernel.org>; Tue, 8 Dec 2026 08:56:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MpnWMAv92PHQTVxwvDiyb2SMy3Oaa6dQy+pVEe7KIBU=; b=WJ9KhHGff2EGeLcl
	Pl11qQr3sqLnC6cXqLLZXRFu5uq5X4SgFyw3haIUQcwVtaMTws1C/H4+t1HyOJyo
	NSg9LrbaKaDg9cEJmKqP7zSTyVjxlDqgMTRCBgjjGJ8uf/L1IgV7M5XfqECu7Sqr
	bCtlYf1TRyiWI7kiMZPtjmOlsDhdIgW4Q3hVtley+FMjX6LLmlL6JkcjQIoLICcc
	wlzUq9w1/oWpvNhDErX8srM2uia72ekIJI94jJFYhhPzuHjb2DknNeFIfZlpJstl
	HOnVzEz7aMUYQAxmpppOek0sFOB5unoU4iYu5rI/pi4M91MqWxB9ZmgXttg2EkSu
	2K92mA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee8904qm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 08 Dec 2026 08:56:56 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so56090955ad.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 00:56:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796720214; x=1797325014; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MpnWMAv92PHQTVxwvDiyb2SMy3Oaa6dQy+pVEe7KIBU=;
        b=I8SyGVJK1NqFM1b141V2i9+P0nf7MmHxmdEsNJyd6A3v1lIh6n+mNSPTXDLT0TTGQ2
         10TUJEz7IRN1aDgQloSGvri/wRNFlkHksgetKgs7JnmsPhDz/ReMetz9cTjLgHS1P3o7
         o4I4Q7RUZNnUC6GTj1wwjhjRfdO3cWoRUpIst6gwr0Nu6sTsKqoahdsePFu7UcOx0r6y
         OCdpkUZ5ZukCyqRUYUcjiJKmWILSrHd/lJ4XQSm+Z3qnJxFcj8J52cG0eN+2xQ92C9hC
         szvUNpxU9IRB0QmZcbWEZMesFDPvcn99l4gpG2wduR2HnMKwOVHQc3CNXz0/qzYofsWJ
         oHJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720214; x=1797325014;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MpnWMAv92PHQTVxwvDiyb2SMy3Oaa6dQy+pVEe7KIBU=;
        b=bcqXp9WfHJ7NHkRBl57/xNVr/A/xlsGZUbsFcn0ixgNmLoALylzYZaI3WuScpXkUb8
         eP6FByB+sc8iIoW9wetvgqTjS+XlS8sLy4ptleFGgdiLswOOT+jSkLsJj4ixUFLLUjoi
         E9gtc2j+3sDx+qyCrVe4Lv3HFvP3MSn4eSfiB9uhQcI4zag3iAGRXcYF5t+ZfqcbMSQ1
         OYYYsUvpr7SVJ9E0crjPIfjikeaXKfkIosA6pZetVkPybioVXVT86gNqIKRXAutVt+SC
         ZybFw9OJYOq2bxHKQiKQWrF+r9ecqn+5WK8crVWYepxW5/5rRdkbRqjClmlaQ9X3PeTx
         mBXg==
X-Forwarded-Encrypted: i=1; AL+hErHaOEKTjRPx7WxZMGf6qyktMzVnxHdkHdsB82hRR+qhYpXZhpcpG1gItJskGSUwmT8//0Jcc5o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlZ31Hv1FnHg0Ls2cm0MWbH6ZXSK6Bf18pwTPmKrlwmzmZDPho
	bacOVn/LD2vZ9H245r8vHuqgVIO/OQHeaeQTXZwSEnic/FmbS+ZhIyzLDGFkZPdPX/OJXdsrbI/
	RSaF3z6G4VIZ26iYoM2zqvkdhA/YyBT7Lnft3ZoImINiokcrjL4AJ7eZwevw=
X-Gm-Gg: AZFdTZdvgbvIEC1plp2aahOzykNCoX+CH1fiIA6tlDAU1LvqSoZdtLOChqNWPM9QHHJ
	zqxTrgvH0eeJqab3RmVvhh8Y5m2wNAMjoL3prrAeN5dGLGMjpPKZjJVbNC1DC4Hy5zasWgKov1l
	biGX/CewiHbBYRW9iD4TelNpmHbx1Lx3wgsTKkQKzYpO33vEEHaAMLv9wP3W2t7lvS+3itdd5Pr
	R/OX1CdkW20j/s92fdJpEAfgU7F3X7hjSiEk5iNgrXHJkCDXAAE4ft+uoapSvO4WMtuvGZwBZ2V
	AiPVdXSmL5pNUqXQLWWDPENfItU0OZgN12sZOcsM12FEgMK/5kF+Ie3eRj8v//DP4swCz8q4w3P
	39iFej8GBqddboPg2YMdqygLGQH6wf5XHK8D9qvxnosXVRpj9l1G36FOMLucjKiYj9xAdjcuPoP
	oU
X-Received: by 2002:a17:902:fd8b:b0:2f1:906c:23af with SMTP id d9443c01a7336-2f1ba1a8805mr117674665ad.43.1796720213741;
        Tue, 08 Dec 2026 00:56:53 -0800 (PST)
X-Received: by 2002:a17:902:fd8b:b0:2f1:906c:23af with SMTP id d9443c01a7336-2f1ba1a8805mr117674435ad.43.1796720213276;
        Tue, 08 Dec 2026 00:56:53 -0800 (PST)
Received: from [10.218.7.34] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c609sm64007695ad.34.2026.12.08.00.56.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 00:56:52 -0800 (PST)
Message-ID: <246415da-3c83-40c5-ab7d-90f74c1bb47c@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 14:26:48 +0530
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/3] iio: adc: qcom-spmi-adc5-gen3: Free TM auxiliary
 device wrapper in release callback
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andriy.shevchenko@intel.com>,
        David Lechner <dlechner@baylibre.com>,
        Jonathan Cameron <jic23@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-iio@vger.kernel.org
References: <cover.1796242847.git.lee@kernel.org>
 <f3d2f3071221d2f6f2c36019b8bf5a516af1b2a2.1796242847.git.lee@kernel.org>
Content-Language: en-US
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
In-Reply-To: <f3d2f3071221d2f6f2c36019b8bf5a516af1b2a2.1796242847.git.lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 84leE5p_u-uctb3NVQTs9ypuGEQHMaAs
X-Proofpoint-ORIG-GUID: 84leE5p_u-uctb3NVQTs9ypuGEQHMaAs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX1RqbGBSI0lXC
 dXDf4mazKCsw2wkhy+HeC82MKeZDdPsE9w30q+tGQKwsDlTJ41jYABJ67ViuzxfCq+6njpo2FJn
 aGu2+9OeKGzZfE6fCe9qbCeGWGQRwtmu7ENX2iweF1AwKbzmOyZqk8K8SNyCqmsqndjuQYDouLX
 3rRAdoFEyD0P4dCMGWFGkonhSfq9v+rsUKdUdmdcISt6CszB8G8j+y5Y2skIwaDmr2XKjQTRKYS
 wm1Jjl2j/pHGSBfpwvHAnxBXevyEXUYS3ou3avDO9iQKXr9Xx/ei6Jt+eGpxLuQYxaC7luaxEHu
 cDfkbayGSGnUKHP/xujT2KMFOqOIsmb/Mdk+ZTHAxBgOgAYsn1cncx4kVRJZK9p95mITQ4wT/3k
 yc/WfIguuchfiBnmnYmvDTznZ3vcds2o+cky/6BQs59+pSU/+bM+MKUbAUDurSyGkMGA0QtVARz
 0//K2v+STDu5lFGML4Q==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b17c658 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=jDxGEC37IVxvce6SKtsA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfXwVGClHk12DWW
 z62uI4vMLwuDEOeVcEGJ25ua2AJiqZN6aOTrRRVTIh+Q0IOVO1DkNrgOulO/kPz5DVPaIcle3RS
 eoP5E6MPwfEs1v9uQSKvamwdfLOM/Nc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1011
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080030

On 12/3/2026 1:51 AM, Lee Jones wrote:
> struct tm5_aux_dev_wrapper embeds a reference-counted struct
> auxiliary_device, whose memory must be released from its dev.release
> callback once the final device reference is dropped.
> 
> Allocating the wrapper and its tm_props array with parent-managed
> devm_*() helpers and providing an empty adc5_gen3_aux_device_release()
> causes parent devres teardown to free both allocations immediately when
> the parent unbinds, even if external references to the embedded struct
> device are still held.  It also leaks the OF node reference taken by
> device_set_of_node_from_dev().
> 
> Allocate the wrapper and tm_props array without devm, release them
> together with the OF node reference in adc5_gen3_aux_device_release(),
> and register auxiliary_device_destroy() via devm_add_action_or_reset()
> once the auxiliary device has been added.
> 


Thanks, the change looks good to me.

Reviewed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>

> Fixes: baff45179e90 ("iio: adc: Add support for QCOM PMIC5 Gen3 ADC")
> Closes: https://sashiko.dev/#/bug/linux-b738d116-f32b-4edf-aa73-77827b79a407
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
> 
> v2 => v3:
>  - Rebase onto fixes-togreg (resolving devm_kzalloc_obj() conversion)
> 
> v1 => v2:
>  - Include linux/container_of.h (Andy)
>  - Move auxiliary_device_init() earlier and drop devm_release_action()
>    unwinding in favour of a single auxiliary_device_destroy() devm
>    action (Jonathan, Andy)
>  - Move tm_props allocation out of devm and free it alongside the
