Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116544;
	b=GhNIF3kNK03fZ/WZctPrCLA9gdxUUAs76CPHp/Rw/1kR8FEWHbO9Q6q+Vzd/EpbtTmYx
	 Nv0lmiHnHHTj7iCmA0obhJIZWPi0gmPkfePmAc0eGTkMdmUwKRjMghmcPSDpSLVPkTMz3
	 WS44yq23+XYesTW3qLsR/nzYl1c6IEMURf/6BiqmrCFY4ReIM6iRCXNrdgouNo89kc5mh
	 6nUzH5GBkuJHM0NmexNARG1kioV4S0OP+Gnh2LCcgTd29JZs4Hw0DKljmKB06P7c88JG3
	 RqovSQHsWY8qmThn4pni2bsoFgpyliO8QOt9u1HDhe5FKX/ECAhGXBV02KwCanAMkiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116544;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ERV88ipZ860seBrLDnUOnvqfHOqWyx+ABSzD9CJXGDY=;
	b=WHVU98355InN0l3E0strN5K8CPtOEK+lFETy7dIc96eRCewaJOuzAsMD5Z8gYkP85rDk
	 rUzaohJz/UqswT20HRusGU1kem6K1xnjnsJWarf4RhEzyzYzxXZdnMMRxLaB4OymxRt+O
	 e3ZYs/+xejCQ4Co0yeYPC2N8pjHCT3HejyXK3a23z4IpcqhBZuQiim6S98+ckKEXWkFSb
	 O2FjBD7NaEQRXBuDI/E1D6eTQ/EUwJzpLKoQ1uuV82R4X/sVyDcbFMZ1QV1OQe4QCxgtJ
	 Jg9P3ZO6q2vxl288OFCSdOkkAo069ZW/JWq8tfVjAf93rHtm+/GmKHpdLmF5ZS0+YtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iHAtcgFv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XxEI38H0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2263606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 09:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2263606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iHAtcgFv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XxEI38H0
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B188xUM1239073
	for <stable@vger.kernel.org>; Tue, 1 Dec 2026 09:15:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ERV88ipZ860seBrLDnUOnvqfHOqWyx+ABSzD9CJXGDY=; b=iHAtcgFvd2JSqvsf
	ylQFn5KMKAlNamhg1XBD3/Fnv+/RqurXjqENLcUtoviz7TyQCcDehLjst/c7+TED
	4SkBX1UEAFExQQ7TgOEpg5TZNlZd6YqqSaT8apbVevbMXM3wA6B1NugAOA9gIojD
	o6KB+foAK4aufVnZ7l4X+LeDPnxJCpBrkrSDqUjCHL361KwczNY3InG3Zd4ixTbU
	Kgpy8R0THo7Uzt9pxmxO1N5q9y8OhIX5qXos5slouM0cSwtp/kbFyQl2exNeJjdv
	9FT5BhzhLSWrp961a0Lv9IfTFyUJKWjU5x8VfSVnxD6kZTOjjaHJ7ixnSktkr0++
	es6Uew==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb61grt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 01 Dec 2026 09:15:43 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-92100ea3296so22714646d6.2
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 01:15:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796116542; x=1796721342; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ERV88ipZ860seBrLDnUOnvqfHOqWyx+ABSzD9CJXGDY=;
        b=XxEI38H0adpxi0UFfOwQagQSAMRnO5I4HlkXFFp1ka2f2CGkaakbbIpx19EkEQzD4V
         TkeSTFxGUHfohLQXGKWx3YQrdJx50aNuNO4DlmHJ620JidF0VRxUYqPtKN57d350Ha0H
         05wIVwXwOPqXtgwjEoBih6VU6+cMCaCeaLohFIerSpgnoFlnRqUyUTK2fXjkbDJx0v0e
         AqOnNZ6HS2SL31ye3KBG45FX9/XNvZv6fPEHgHaqXg7ONF8sV46xTwocbwTzApUM0r1e
         a0z3WnYlvkwM9KIIzGdACgWOUOCtpT/oKQ2PQo0nSTCU0yrApTvjmZnTv334WNObY+rx
         /1lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116542; x=1796721342;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ERV88ipZ860seBrLDnUOnvqfHOqWyx+ABSzD9CJXGDY=;
        b=A25DEP3fs8IBILvD2CuizgtBcNM1c20xErg7jWYpqlzhiWHOMhLaBRzrvrRimeC7eZ
         ziL51e4bq7xvqpZLf/xoGH4iwWTdyDYgThQmum23CBSr55OWhNVXX1zb9Gj0bKSD2ceG
         6scXxmjly5naQsBhVYotxe3cKIa7H6TYqzcK7zPe5J8Ak/c7p/naPEptP6PMkDf/cao+
         Try0gV1wVbsk6CRjVBOWQyErmFmmqhnn4TwbuJblAKJL65UskrzufLGd7Ca//YBUhfZW
         kw8m4rs3nxIvBIKZCe1jr1Dx3qO8vSgTDR/eMDsKMJQN+jLrShYo2xJ8kwcXrK9NUqVF
         gpfA==
X-Forwarded-Encrypted: i=1; AL+hErEotm1BELr8V+eWk5nsZfSmXA2DkCkpIE57FrnDOdyEuzVrBpfAGCx80JSBj/DM2sg2RAbbrMo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9j8Bwle4d8wRlFWvP7P7D0YujW0rwoXjfcfFpvQ8wRbn45ea9L
	5EvD0+KZZMzn5v4Uis4E76VwslyaQj+I+zZkkWl6ZkjAUQYxmK4BobCjbab7XqJgtwra/IDhnTo
	1CqNXYsI/qtQzFykoxkLGMdmiZyKIDiARhMczOV1oc9BkUbBVTVq75TQonGY=
X-Gm-Gg: AZFdTZfsweuC5TfK0CZCQiQWyGrgSkeqPgRSAP7O0vkz+rFOIlhz8P7PJG/XbLxPia9
	vrzXjxqObKblFylE3HyeFhEBrgrxY76zCuL+73r8AV40vpFdssexCZSnZ8I1FGW9fnlyfTBUAj+
	EY7rk3Hik5bFhk9FHSq/4dbG7CC5rtJfAHBElEk0060mrQamLUoA6fAPZN8j2/AlfBZP6x9iqMV
	4KA7YRojc98+d63ix4ATaXw4RnKhdrRqmuN/EqYU2mszzxb0RJh2JmuhuKhKjsv6mkfxDgoEhJt
	2QG8VMe96g5pW80tj2gJ0RsP7QbhkRIEb8T1iQBKvGlkUsxrtrjk1+g743guudWxWG3iJzrE+Hd
	wevWztW0w0/GKevM4zhMgaNC7+U8U/nAM2yTtsYHgO13Exg+imWPplDIbl7mlgjvq4j+ZGw==
X-Received: by 2002:a05:620a:8f0e:b0:949:95d6:4038 with SMTP id af79cd13be357-949bab34d21mr5685158085a.5.1796116542104;
        Tue, 01 Dec 2026 01:15:42 -0800 (PST)
X-Received: by 2002:a05:620a:8f0e:b0:949:95d6:4038 with SMTP id af79cd13be357-949bab34d21mr5685151885a.5.1796116541509;
        Tue, 01 Dec 2026 01:15:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef91efsm602010666b.14.2026.12.01.01.15.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 01:15:40 -0800 (PST)
Message-ID: <8def4a25-da94-4de9-a75f-7a0380954f61@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:15:37 +0100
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
To: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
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
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <c87618ea-a42d-4daa-80a4-26280477b0fd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfX1Qb1VvzfTGxd
 vRHtdIkCQsS2m/NiVBGguyF8RiELHQ5yeQNESEHAEl/3H5Ph1sGs+8nsNsGqPCLj+AJWnNWsFFe
 SBlGlne2f+kQfvHg+pUZP7twknBfdKg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfXx9QWjSLseegu
 afHN6D7dI/kSmONlC1Sl2963jsQBn80QpERZCj3H9WkChXqHZqLRx9dVPGqA2Cr2hGxNYW2Vjzn
 VGdwPGCFA3RW5fPNtStiZ4VzFT95t5h6joczgzLeHl569JYhnWLw4scXyvw/yaWB8L7HKr711ud
 /4GAjzadTSV4da4PrxQ+9JnwllHuJrW8HaU0E+rT8sGoERcZ3N9IzoMJuQJsjytAbggsmKbNlKK
 RGPcGWJjNGI4rZ+mI3ctwDd5QSqS6OEuW8Kcn7rukpEqid4VxYjAkfbT6Edi1DLRI0m/CDGm9Bo
 0Ej9oEGCHHxGrDU3cyi14J7eNkytMY9F7Cs2P1lz7qSOnmnp7wGUUJ2weM6KQqw9GldQVyExOmV
 FDea6TT5mVptkC5JZRHIXbKa9RfBNQnZQWjZD/+I0tXh5Ma055D15nntvioNN6S9UxyB9MQvBOU
 NKhuzBWVftEEtV+sXxw==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0e903f cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=m7crKbNxQj6qPXEp_eoA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: HxQsrYRXe8tJfRPqscoelV8GydjnBPtU
X-Proofpoint-GUID: HxQsrYRXe8tJfRPqscoelV8GydjnBPtU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010036

On 12/1/26 8:06 AM, Deepa Guthyappa Madivalara wrote:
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
>> once per session, and not on every stop and start of the input port. Skip
>> sending the decoder input configuration once the input port properties
>> have been programmed, reusing the existing ipsc_properties_set state.
>>
>> Fixes: 025398e9121c ("media: iris: subscribe parameters and properties to firmware for hfi_gen2")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
>> ---
>>   drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c | 5 +++++
>>   1 file changed, 5 insertions(+)
>>
>> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
>> index 388a36ff2b07b..fac61ece177e9 100644
>> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
>> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
>> @@ -668,6 +668,7 @@ static int iris_hfi_gen2_set_super_block(struct iris_inst *inst, u32 plane)
>>   static int iris_hfi_gen2_session_set_config_params(struct iris_inst *inst, u32 plane)
>>   {
>>       const struct iris_firmware_data *fdata = inst->core->iris_firmware_data;
>> +    struct iris_inst_hfi_gen2 *inst_hfi_gen2 = to_iris_inst_hfi_gen2(inst);
>>       u32 config_params_size = 0, i, j;
>>       const u32 *config_params = NULL;
>>       int ret;
>> @@ -693,6 +694,10 @@ static int iris_hfi_gen2_session_set_config_params(struct iris_inst *inst, u32 p
>>           {HFI_PROP_AV1_SUPER_BLOCK_ENABLED,    iris_hfi_gen2_set_super_block            },
>>       };
>>   +    if (inst->domain == DECODER && V4L2_TYPE_IS_OUTPUT(plane) &&
>> +        inst_hfi_gen2->ipsc_properties_set)
>> +        return 0;
>> +
>>       if (inst->domain == DECODER) {
>>           if (V4L2_TYPE_IS_OUTPUT(plane)) {
>>               if (inst->codec == V4L2_PIX_FMT_H264) {
> 
> Reviewed-by:Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com@oss.qualcomm.com>

Please fix up your copy-paste - missing space after the colon and
two instances of @oss.q

Konrad
