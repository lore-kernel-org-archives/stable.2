Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149067;
	b=3oLctM1xgTJf5vmbdH5BhUX56gpLF2PwNvrsFqQggQoG6/eN1571xOYvo+1+rEurKgtr
	 Yt8BiP1a+p8NpJdqQ3oaocfDRJwkBaBfJzEuE8RR7lP5QjZiDglFcDE7UTRIwnOiZg9kZ
	 8Bu+tACV4K2RQijovNXH6N8XwPfLo+3LdIgolEupQJRnQL0Dz0gZloc9fDejL5QvFob2k
	 A+ol5sY43FSHpe0NeZ/+Dh0YMJ5fm4f9mO3r35ka0e/f5TLLZsUWSEBVbNa2FCY4SwWYu
	 xOrCioQ8v9Y4fX1ZHxSnpQKOU7r0hL5cOs0/G5ALSxR9MWp0EIa0TFSJKs0e2xM6ZMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149067;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6Q0sR3mIG3a3CWA1rtOtAJTI+QTQVO5MCLbh2yzZ6FA=;
	b=m02xOOhOfu1+I15zS0J7PyUEBmFd+FWe+7133Qi8LUJQY+x9H49iewMJ/qJP/GiBmq6b
	 X5vb8RSE5QHhXgVp8elNH3H2BK+y6WyCG3yp7X6QuwLa6BJXaFcFKp4a5/wCLmLAn+4Qx
	 DQYD5DoUiKOe3pYebwNwX5rz1cGgFQk63H16+rGaOCq+daOJszWu3gnN5hv1nl67mVOG3
	 OXBpDxQDMhjKlqPRaK90HFxSPs0Q5NShp1tEDbo3I1eqyK8p4cLbNjGxS0qkRPufTCRF1
	 PHmurFUVxab1YgkswykWgodToaXGB71cixHAIUdZqcW0Tra52oT1LzKhfsmt4X7jA9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LYaO8NZv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jNImG46A;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1770606A329
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 18:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1770606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LYaO8NZv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jNImG46A
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F75311719331
	for <stable@vger.kernel.org>; Tue, 1 Dec 2026 18:17:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6Q0sR3mIG3a3CWA1rtOtAJTI+QTQVO5MCLbh2yzZ6FA=; b=LYaO8NZv3Eu0PMub
	pvFdydQGVCJHSXXMxq9JvrK1UcZKKu4NLR5jLrTT4R4mN6ev+mCA9Pg02+BRlXbj
	ZjYGTK74sK1cPWjzasBfy4DNudTkjF2zE6akvMIGku28oU8A0KSWjikb9AoYDPSn
	qoYxHXlNU9jwEYIJPq4OlCbE6v517jOdtshGE2eZAP8h+jbSUlzEqRwrwCt6FF3i
	tu5q4H1S5RO7KJWLDTbG50Thi7pnqpQY9LYBXJ89LfJ6UiMprpeVUt+2RPEzCjcE
	6rnubJzX44DBbW8gFA8OhywPdUkVg33SkthVAq8VpEhrYCB7sR8Tq7rwTexOJynb
	ztGNwg==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvgah37-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 01 Dec 2026 18:17:44 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b588f6fc0bso115673c88.0
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 10:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796149064; x=1796753864; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6Q0sR3mIG3a3CWA1rtOtAJTI+QTQVO5MCLbh2yzZ6FA=;
        b=jNImG46AAucq+CpFmyuPypLt984E5Bvq+21lBfV9Py2WzQRl9v9R6fD27EFYgyLzil
         r92wCKdxY8vT2QcEBxWcFXsuVHlWkB09kxMylja1K8JM+yqa8Op3bX41ATB6/Wl1MRIe
         6JPv7Oo89Oa6VBvukCYmrgjKcQfsMqS3iXczo2ohn5i+EUlxOhsf1MzrAUgmvYTzefwj
         P/dbcJCWSMp40hVOdnO2SCvxpzjaCzx1Tvf3FdqRE35NXgWSPeWZ0EbIAYF3s4pmRCnZ
         LZlhsQxX0pe5MikQv6WehourCobfZ1HM6CfOsSGg3+pPUcwnL3i3zWTFxVZ7Be9T0K2m
         3dmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796149064; x=1796753864;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Q0sR3mIG3a3CWA1rtOtAJTI+QTQVO5MCLbh2yzZ6FA=;
        b=DnuMP5r0RdHceyb2dDPBnVt05hZN9sw7MGyVj/kX60eyJ/pZkcSjLpgqzp5lHsJ24Y
         t7FMVzGB1Chiaelj73IOqEDyuBhIB3dxCFYKdeB5sWBac5kCe/qg9pdj7V4NDyj5eI8m
         ecnFwEauY2Al5an9ggaAQ0TgDoBunT0Xmrm4Extov0clBlUFF5krRquZWV1kEEmEmOb1
         xP3AUX/sQuxpRC1qHzLd5e3EwdVYuXbzqKl9bv83GwG4HaoFeeLbHPFG0NM3pN6pGOQl
         A3QU5jqQ5PloI0J1YiKZ9lOY/u7cvxMLollWBPZuRAL9KyJPbLUQDum/+hfWgh4YnZeE
         Cs7A==
X-Forwarded-Encrypted: i=1; AL+hErF3FSygl+VhOeoTbuZEzhsqgRLkfSw8JIVQnboE3mxawSJlm6nFKqVIaghKZbIS2+VbPtoTQvg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bDSxPOPBAjz2+v9a8SAiVpuoptO5o9OIaDiFVwMHh6Pl4Hy8R
	NP3q/xNBuc7CpHRN4JDMkSZf6iCLtaomo3KI2i3lvFDgvl9wP0bvymfDbUHbblDpxj76KtBrs6C
	Ira29wZ5QBrKJV4gmHgH3LsVz7jFiU6kJGGi3c6HAs4fsd3GwwXOIzK0fPuE=
X-Gm-Gg: AZFdTZesnZeTHTQ1Dw4yvLffLW0znR7GChKHc4CDJpUbTTigQXsKBvGvWDJDL3i0hA0
	+zSvLJKk/r5PqFGtwcFRQFxutrwb7NtexVEQgZ8lvBmlRMJy8gFpkgKC8BZ423J7X92xu3uuh2O
	mgFc3RmDzCKirkLunnqcviznFedz/EjcO/mAhbQ2FsxpmXVuWQL0zISw9zdhnlB0xxMJRHHBDM+
	MWk4IqXolCtCqBKmP1zLyK4cOKExVo1PZPKW5zeybqzGsscEcoPhNFH0n6r7lWaZNG1X9GvdOb2
	9a68Y8o6ZpiBB8Z9S3onvSLcXYzaZCO9F7FsmcE7y/a8DhZnvYI5ECXTG0940YnHG51FbQWvBAE
	ujxwyWYXM7ko2MhvfwYDAh+VRnMeXlfniwVQaggZyHHgXJp5U9l7cxgtJO9u4okN2h7GWwpqU+W
	ugxvMG0aWgJu4Ltk76zOEa90Ut0zIBLc8sWc0=
X-Received: by 2002:a05:701b:4554:10b0:1b5:4596:8371 with SMTP id a92af1059eb24-1b5566e72c7mr53515898c88.0.1796149063454;
        Tue, 01 Dec 2026 10:17:43 -0800 (PST)
X-Received: by 2002:a05:701b:4554:10b0:1b5:4596:8371 with SMTP id a92af1059eb24-1b5566e72c7mr53515846c88.0.1796149062779;
        Tue, 01 Dec 2026 10:17:42 -0800 (PST)
Received: from [10.110.62.177] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm136182668c88.14.2026.12.01.10.17.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 10:17:42 -0800 (PST)
Message-ID: <1fafc346-d7a0-4fcb-b5f8-1aea9ddd29d1@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:17:40 -0800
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
Subject: Re: [PATCH v3 1/3] media: iris: Skip redundant decoder input config
 params
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>, stable@vger.kernel.org
References: <20261125-fix_dec_seek-v3-0-66c9889def2a@oss.qualcomm.com>
 <20261125-fix_dec_seek-v3-1-66c9889def2a@oss.qualcomm.com>
 <c87618ea-a42d-4daa-80a4-26280477b0fd@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <c87618ea-a42d-4daa-80a4-26280477b0fd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: oYO_YevO_UBT_q0luwq6uld_ARiYg0FC
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0f0f48 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Epc6dumJ1TQJ2_HeESsA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MiBTYWx0ZWRfX11ZcIsca5Fl+
 Cjfqen1MFJ1drKuwOP+V1a/i6JGgovfIwEo6QG/3Px3PnPLe6K+HrBSFegP+nQQokn9o8bf1TD/
 LvecaNU58sdaMSoGMjl09X61fhnOiyGoe7LddmRgZy/21gT3pRVuQsi20rtdytDNICe7NkbpNmI
 Mm9f2MwjXdo5SnTklxIdnVnmmJkT+9q1Hjy8AVVmiNfd4IjArcmUQDdbBuV2kiDrfvQneqppbzI
 7uDtwg2W9oXtfsBZWREo8UY4AQH35FDrHYM+CptZ849JsCSQM/Gj6jcOQ5P+YrDIyReN+xOQ6hN
 bAwdRtcR9fhttqBuIRqKG4LYLNtbYjq0Qqm+CPoRe/irn4g57OVGg1BtOTOkBd3HgSZIay/sAkz
 qwhGp+WMu9TKUvAdp5tyQNujYq+gp5kieMYZ7IOoGXW+gtVUa8VyWM++UkswKQZGSDcIegu1yWu
 XXybLbPQ3JuXflx8AVg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MiBTYWx0ZWRfX0aXv4ocfnGRp
 s3AIMZc8KrplwLjgnNbJ/GsqK9FTOUXOycuxSwqq1zCiqaIq+Rk2is20g6/O72/UmQU8TYlKn2s
 VbQuSGSNRVaYGSd0deWIbBqu0O4z6Fo=
X-Proofpoint-GUID: oYO_YevO_UBT_q0luwq6uld_ARiYg0FC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010072


On 11/30/2026 11:06 PM, Deepa Guthyappa Madivalara wrote:
>
> On 11/24/2026 9:40 PM, Vishnu Reddy wrote:
>> When a decoder session starts, the driver sends the input configuration
>> to the firmware on streamon of the output plane. This includes the
>> aligned frame size and the default property settings. The firmware
>> parses the frames and raises an input port settings change (IPSC) event
>> if the stream properties differ from the programmed values. The capture
>> port is not started at this stage. The driver forwards the event to the
>> client as V4L2_EVENT_SOURCE_CHANGE. When the client then streams on the
>> capture port, the driver resumes the input port, starts the capture port
>> and decoding begins.
>>
>> On a seek, the client stops and restarts the output plane. The driver
>> sends the same aligned input configuration and the other input
>> properties again on the same session, and the firmware raises another
>> IPSC event. No PSC last flag is sent after this, as the stream
>> properties are the same as the ones already running. The client keeps
>> waiting for the last flag and hangs.
>>
>> As per the firmware, the input configuration parameters must be set only
>> once per session, and not on every stop and start of the input port. 
>> Skip
>> sending the decoder input configuration once the input port properties
>> have been programmed, reusing the existing ipsc_properties_set state.
>>
>> Fixes: 025398e9121c ("media: iris: subscribe parameters and 
>> properties to firmware for hfi_gen2")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
>> ---
>>   drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c | 5 +++++
>>   1 file changed, 5 insertions(+)
>>
>> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c 
>> b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
>> index 388a36ff2b07b..fac61ece177e9 100644
>> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
>> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
>> @@ -668,6 +668,7 @@ static int iris_hfi_gen2_set_super_block(struct 
>> iris_inst *inst, u32 plane)
>>   static int iris_hfi_gen2_session_set_config_params(struct iris_inst 
>> *inst, u32 plane)
>>   {
>>       const struct iris_firmware_data *fdata = 
>> inst->core->iris_firmware_data;
>> +    struct iris_inst_hfi_gen2 *inst_hfi_gen2 = 
>> to_iris_inst_hfi_gen2(inst);
>>       u32 config_params_size = 0, i, j;
>>       const u32 *config_params = NULL;
>>       int ret;
>> @@ -693,6 +694,10 @@ static int 
>> iris_hfi_gen2_session_set_config_params(struct iris_inst *inst, u32 p
>>           {HFI_PROP_AV1_SUPER_BLOCK_ENABLED, 
>> iris_hfi_gen2_set_super_block            },
>>       };
>>   +    if (inst->domain == DECODER && V4L2_TYPE_IS_OUTPUT(plane) &&
>> +        inst_hfi_gen2->ipsc_properties_set)
>> +        return 0;
>> +
>>       if (inst->domain == DECODER) {
>>           if (V4L2_TYPE_IS_OUTPUT(plane)) {
>>               if (inst->codec == V4L2_PIX_FMT_H264) {
>
> Reviewed-by: Deepa Guthyappa Madivalara 
> <deepa.madivalara@oss.qualcomm.com>
