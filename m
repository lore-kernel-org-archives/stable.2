Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718300;
	b=1nMmeMsJP1+QC6mzROF9oapDTPEIYf2GZxXrFHklDSePboIDwGOguYWmVZCLJDX6Aq/z
	 7DNrJny/5M/PKnXEpejTphCIbFlltYrFAPc1d1fH3VkmcZQcX/5R949snLxS48lRJUCjP
	 XFXxm8LZlNEhOrpx4IGnh6XDYckly9LiM6QHgMSxWdDbdwq7X07kFjbxMF2zWi79vsPzm
	 LIO/ofQDe/+BsJrZvmSSmQ/JGbxJAbjzJpN6ofM1eNu8SjqZK/B+a8nrDcCSCYbl8NPEI
	 o56ERWjcNPBp3TCBdqDeb2iE7Tj+RsknhIfiK+9IyG1EoTbasPI64gQtrggPsiw+W/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718300;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LD9BQyo/fLy/X4wFV0Bm9VCzfMlpmB21E3Oh4ns7SYM=;
	b=PMS8PQgA9qPUEvt/E5HOm3MWN86zS2nMm6gNOpUZ0/6y4xfxCn0+XiR85qqBuEL4q3/N
	 R6BnAQsYq/6aUPgBQucM5fBwILOwHige7Cqqsq6amYpx9hLKzZhK4rLG1AyXttms2kdWM
	 DHW0dnK4gThZHnL5XJoH3+M7f6VPSrxvWSxuOJqbiwCMy5mpSIOKItS93FE1xUbu1pXli
	 Ba2p+Gu33ZDRiEjNXUuO62HX5XvmksSWjlOkhrGrQmLy/PiUbQWSQKHsUxz7eLSTzMyGx
	 XJ8SbwrpOfJ5O0tcs46gTNZ/VSndxjyh2/ouAjkANbtD+e0xgWKFebcqIUtwKbDm3Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OoFckAHH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cG6nx9WT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72622606A333
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 08:24:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72622606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OoFckAHH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cG6nx9WT
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B854jA41189270
	for <stable@vger.kernel.org>; Tue, 8 Dec 2026 08:24:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LD9BQyo/fLy/X4wFV0Bm9VCzfMlpmB21E3Oh4ns7SYM=; b=OoFckAHHvn3Dpqk/
	8kN41w8nMjPdj38wcGEYlylyc8a5EA3z6/NTjfgq1kx+2eMqpzGotLxdxd97yxJg
	qyyjxCiAS/GhWSLU5+JaWJ80XukDxdWLTDBtkWkFyfUdziREa+MJMlEjR2f+zhhX
	hBw90T5Z5263gVAIRBNK4E4GdC7QZd6BTuhDkrRAMRICA6SjaTDVQ9OITAN0CNdX
	IqSKfcIRBl2MJ0ifBesvr+y4MvJWWGSbkysSU46fRl+v8kZ6v76SZx3zj8wz+w/K
	bW+iTFOQcYj2dXGuJ29vBupWC/CxMnVZs+2D6YAI/G6MWFb6nxigTLMR4qYameR/
	v21nzA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jebea8qh3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 08 Dec 2026 08:24:58 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-387568f8f14so4399669eec.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 00:24:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796718297; x=1797323097; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LD9BQyo/fLy/X4wFV0Bm9VCzfMlpmB21E3Oh4ns7SYM=;
        b=cG6nx9WTzoNNgVkkG7j7av2fnk740mYUjiSYEw98san5B/HCBkC9sWq24Qy94oP1iG
         uQv7iT2cVUZFincXW/nNfXlustoakQPGFe++EEen0KRq6ffTq9Om0H7brO6DzYMYFXfA
         GLi8ttql/4zx4AusKmTlEIyxBakBVfFQEw4NUQhiOri7ywMLI3p6Vwtp2b9cqS4If5Xr
         7Cz2H4MP2KSFfLbY66xphRG4/BlP/0hlButAJHyDofBK/kMaj4jMpjWQItaLxf1n4vsa
         3YzlUtb0WNkI3YGeSPwq7mcW8OGQQDcwvRrpOvzsojh3Me3Bm6ytx/rvVBhi77OOl5Q2
         FZPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796718297; x=1797323097;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LD9BQyo/fLy/X4wFV0Bm9VCzfMlpmB21E3Oh4ns7SYM=;
        b=mJ3YrtjpaPM5qgPfS4IsA43S4MGMkrH+sRR9yDAORmWZ90+yWuc0MXqg2lgrteR9cS
         twYjnAqbnqpaf1PLxqToceyyE9LQ4EcODB/jEYWThWeOKPAjrP8H/0LjX0VoXZmxZJva
         olq3bvA3l3l6H4mwL7b+NtwRZ5RtFwZVh0Ix5jsK+PheeWfLeYz1rXvjX/eNvvdSxEwx
         Hl4E890YPnoraq+3UCpwtG4fdZ2tb873NXXojiP9EUG9JwPY57iGnr7w9tL0+kkCLvIh
         dE5SqJc5YzwzEbe1Lo0RfOfj7EG6ilfysW1pqfw9K0/nHBRmTEmWyOVlxBFoDh8G/GAM
         8eew==
X-Forwarded-Encrypted: i=1; AL+hErF0NL/3hxOIgOWo1E26soE9Wi5xns361sINOtgguldQyhPBt0PtmXnt0kVis+7YpBrNM2kk6PQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH77jXNrQpf/UhOdDlR0NkHvnDHQ6tXEnWthKRbhJlgjNvsFsbc
	mqZfmTojriLklS9Acc2/CDi4ePjrIM6QuDu9LvkeXxWSkLTXDINyaEeBr/AKlf5Arat3GcH4BwO
	ThxqvgeYfPb/SA2prrfmNUVYxbzstVTE0P0U8U1kOtzFHpVEQ7KevvUqWrNQ=
X-Gm-Gg: AZFdTZdAS87gci4MdrAp7lAJZMn/M2QXDBPcNm/tRDkI3qG6YBj6MDGOqYTN7qX5XRj
	et37c4e91x7NmCQiCaLUmBLs1mQjPRqqAVgd5pXYrlR4ougv9DXzmFbBfaMDpVR/mUo8ABeHRD9
	Q5YzN0BB73X3hGtQigy90F9djCeoMChOjBLDcCebao4fu5s4ghNP9TSXcaEym13c6LJsW4xHBNS
	9XS/oDjoQQU6wHOG8zW1ZkBYlsYhV5j8g/NqedFuhMIkYYZ9eeCsbUdqv+8yu10fbsGeWiJdgoz
	J2qP6U22mDKk3vli2DzSh5Z0GYKPbUN58dxDgutQFCMj65zXxM09MjSn07my2VlqCUcHFCoiWdG
	yPvRc4NtGZK/EqmmJcyacpQkk7vOHNagk4+bcB2KXMtp1oXtBwX7YhOCdPFM02zHO12H+TNdyaM
	43lIQC
X-Received: by 2002:a05:7300:fb8a:b0:36c:b7b4:407e with SMTP id 5a478bee46e88-387521455e9mr18298424eec.22.1796718297022;
        Tue, 08 Dec 2026 00:24:57 -0800 (PST)
X-Received: by 2002:a05:7300:fb8a:b0:36c:b7b4:407e with SMTP id 5a478bee46e88-387521455e9mr18298385eec.22.1796718296258;
        Tue, 08 Dec 2026 00:24:56 -0800 (PST)
Received: from [192.168.29.100] ([49.43.193.75])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm47983447eec.6.2026.12.08.00.24.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 00:24:55 -0800 (PST)
Message-ID: <2e0b77fb-bd25-e149-2633-c5e6d2a8e8df@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 13:54:48 +0530
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:102.0) Gecko/20100101
 Thunderbird/102.8.0
Subject: Re: [PATCH v4 3/3] media: qcom: iris: Skip register access in IRQ
 handler after power-off
To: Bryan O'Donoghue <bod@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, Wangao Wang <wangao.wang@oss.qualcomm.com>
References: <20261203-fix-disable-irq-safely-v4-0-2774a9e036b2@oss.qualcomm.com>
 <sAO5m9xSAbBpzFer2WHmcf_c5hxmR-DhJE04u0kxX62DYUWLCES8Zs38XdT1RQ84pAc21C4DHKlcegQm10wYVQ==@protonmail.internalid>
 <20261203-fix-disable-irq-safely-v4-3-2774a9e036b2@oss.qualcomm.com>
 <1c36bdee-a3ca-4830-a652-ba669e5eb7f9@kernel.org>
Content-Language: en-US
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
In-Reply-To: <1c36bdee-a3ca-4830-a652-ba669e5eb7f9@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfXzuDPNZtoHJ6p
 M/xEcY6dQWWnDdaqC1qrvm1Cmu1w66WsYEpO8Ie1sO68gurycmjmwQpGVRwPjSvqfHf2asPiv/a
 IUjxIddwencGmV6zE2r+ye5AU3NlG/n46tf0PEIQk31Jry1mEl6/Hmggs6TLkOZLBzNSBs9nx+g
 eXlMbIlDoaGHDuGW2LIAfgZ++tXMvHt6tcLucQm+sORt1I0FUwxm5ht1kOgfb/Lb1AfI7ZPzYNm
 vCfWQQzSveI/iv+77U+EGp2n1ncp1sMoIvofHAQU/sAZwzWvCre+YdSv5rKCeUGTCumFYlEP4yI
 6EIFWbSqAMfAbJKzRbYN//oMBTmUFnZZcqfGAzyK4gRFLZcfsCzTMaKEq5djxgrm9YfOINbQ/W8
 uv0OwRFgOkqqI//rS8kmbE+C6TASjnI9cwqoINeqHcSoJmouoc7LM0IL5UbYGYGaHkFlFv96eRJ
 TkdJeAvlzlmwlRG+Bgg==
X-Authority-Analysis: v=2.4 cv=UePE26SN c=1 sm=1 tr=0 ts=6b17beda cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ea1isw1uPX/JrK11RVs4hw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=mKarnd__498ananSBrgA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfX/oW0yHzPiyk/
 lRovcL6PnyPIq6X3n7R0FpUd5h+a5Ag10xppOHqNDBxOSFfAqYXJW3K34RZWGtO6tTiRsGUmUCY
 edwDQxyQTlSSt432F14yTHkELYp5bD8=
X-Proofpoint-ORIG-GUID: r6LjdlEj4s6otxE5WZeVe2JaksOYkyiC
X-Proofpoint-GUID: r6LjdlEj4s6otxE5WZeVe2JaksOYkyiC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 priorityscore=1501 phishscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080029


On 12/3/2026 3:07 PM, Bryan O'Donoghue wrote:
> On 03/12/2026 06:59, Vishnu Reddy wrote:
>> The threaded IRQ handler reads and clears the interrupt registers
>> under core->lock. Power-off disables the IRQ without waiting for a
>> queued handler. If the handler is woken and queued around the same
>> time power-off is entered, it runs after the VPU is powered down and
>> accesses the registers of powered-off hardware.
>>
>> disable_irq() cannot be used to wait for the handler. The caller of
>> power-off holds core->lock and blocks in disable_irq() waiting for the
>> handler, while the handler blocks waiting for core->lock.
>>
>> The IRQ is enabled only in power-on and disabled only in power-off,
>> both under core->lock, and it starts disabled due to IRQF_NO_AUTOEN.
>> So the IRQ disabled state tells whether the VPU is powered on. In the
>> threaded handler, check it after taking core->lock. If the IRQ is
>> already disabled, the handler was queued before power-off and the VPU
>> is already powered off, so return without accessing the hardware.
>>
>> Fixes: bb8a95aa038e ("media: iris: implement power management")
>> Cc: stable@vger.kernel.org
>> Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
>> Tested-by: Wangao Wang <wangao.wang@oss.qualcomm.com>
>> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
>> ---
>>   drivers/media/platform/qcom/iris/iris_hfi_common.c | 13 +++++++++++++
>>   1 file changed, 13 insertions(+)
>>
>> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_common.c
>> b/drivers/media/platform/qcom/iris/iris_hfi_common.c
>> index ed8d6e0368b4..bbc5d632473d 100644
>> --- a/drivers/media/platform/qcom/iris/iris_hfi_common.c
>> +++ b/drivers/media/platform/qcom/iris/iris_hfi_common.c
>> @@ -3,6 +3,7 @@
>>    * Copyright (c) 2022-2024 Qualcomm Innovation Center, Inc. All rights
>> reserved.
>>    */
>>
>> +#include <linux/irq.h>
>>   #include <linux/pm_runtime.h>
>>
>>   #include "iris_firmware.h"
>> @@ -98,6 +99,18 @@ irqreturn_t iris_hfi_isr_handler(int irq, void *data)
>>           return IRQ_NONE;
>>
>>       mutex_lock(&core->lock);
>> +    /*
>> +     * Power-on enables the IRQ and power-off disables it, both under
>> +     * core->lock, so with core->lock held the IRQ is disabled only when
>> +     * the VPU is powered off. This happens when the threaded handler was
>> +     * queued and then blocked on core->lock while power-off was running.
>> +     * Bail out without touching the registers of the powered-off VPU.
>> +     */
>> +    if (irqd_irq_disabled(irq_get_irq_data(irq))) {
>> +        mutex_unlock(&core->lock);
>> +        return IRQ_HANDLED;
>> +    }
>> +
> This is a horrible hack.
>
> Just do disable_irq_sync() in your power-off routine before taking a critical
> section ... ?
>
> diff --git a/drivers/media/platform/qcom/iris/iris_core.c
> b/drivers/media/platform/qcom/iris/iris_core.c
> index d558475986ff0..7ebe513658c64 100644
> --- a/drivers/media/platform/qcom/iris/iris_core.c
> +++ b/drivers/media/platform/qcom/iris/iris_core.c
> @@ -17,6 +17,8 @@ void iris_core_deinit(struct iris_core *core)
>
>         ret = pm_runtime_resume_and_get(core->dev);
>
> +       disable_irq_sync(core->irq);
> +

It doesn't work out here. iris_vpu_power_off() is called from
iris_core_deinit(), runtime suspend, and the iris_core_init() and
iris_hfi_pm_resume() error paths, all with core->lock held. Moving
disable_irq() into iris_core_deinit() alone leaves the other paths
powering off the VPU with the IRQ still enabled, and the next
iris_vpu_power_on() hits "Unbalanced enable for IRQ".

Moving disable_irq() before the lock in each caller doesn't work
either. iris_pm_suspend() only knows whether it will power off after
taking core->lock. In the init error path, dropping core->lock for
disable_irq() lets a concurrent iris_core_init() see IRIS_CORE_INIT
and return success for a core whose init has failed and which is
about to be powered off.

>         mutex_lock(&core->lock);
>         if (core->state != IRIS_CORE_DEINIT) {
>                 iris_fw_unload(core);
> diff --git a/drivers/media/platform/qcom/iris/iris_vpu_common.c
> b/drivers/media/platform/qcom/iris/iris_vpu_common.c
> index 243bd845349fe..dfe2a737b7576 100644
> --- a/drivers/media/platform/qcom/iris/iris_vpu_common.c
> +++ b/drivers/media/platform/qcom/iris/iris_vpu_common.c
> @@ -238,9 +238,6 @@ void iris_vpu_power_off(struct iris_core *core)
>         core->iris_platform_data->vpu_ops->power_off_hw(core);
>         core->iris_platform_data->vpu_ops->power_off_controller(core);
>         iris_unset_icc_bw(core);
> -
> -       if (!iris_vpu_watchdog(core, core->intr_status))
> -               disable_irq(core->irq);
>  }
>
>  int iris_vpu_power_on_controller(struct iris_core *core)
>
> ---
> bod
