Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108802;
	b=NRew21sx18O+/yUSCEGzU53Pf2Ej+RRvaLKWn6OPdzBNS1kU9dug6sUNf0GAr8jGzM41
	 HaG6cxgNROClapQG0EedVJ5wvhp+QW5VqG7AMsFYwWLwk7KwkPdKy2XGwH0PP/c2is7rN
	 T0MAAtHKaiTAbHSAaJxpKl0WDJbODiYMjoQJbd0cgGpmlUmn+clU2eTAtg9QJKUaAIZJU
	 H/lWQwLoXU2ruFKCdEmaXgtMUHUZeRYeMVAvoDUtN899OTVnBtZgkS2sosUQSG3XQ+KnM
	 VInVaAm5qDEOIICV6w+G/hh5UnasKKC6EdRcLLENvNQmgAnjePjnz2tZvePnHLaXBOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108802;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fczJVoObOFnqRMZPMwAbSSN3CxNCiebFoISYH5iNnkQ=;
	b=rzao004hfyY8o1+OheofF4m/kjJ4LUoJ+gM3qrw4UhT8X0O6Rv/+FVtdk6CXsZUYnhF+
	 fNgQ7hMciAvvvwm8P2i4mKQ/Oe+Objc28JEWjKNhDUxjED2nP8VIYD/s11K3fO78ncOHH
	 AxZCq7SwZrjV9xB2byWem0rcXv05AGEyKjAPtoH6RynRSqn3jAibmWb5Z9YQlPSIxmnCD
	 HSx19GPv60LTGiqoddh0RovVnkDBEPgjfsWF3w3XqMCiwFZckS1XXCA096jHML/zh6SK/
	 fh+gApOrVx9Jh3WHVUgGqH2A9FRal4BeW3jPBfnBGozT+IelzZ/lQ04RR6AZEP5j94g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C5+bbkGY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="SPX/K9HV";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A18606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 07:06:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4A18606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C5+bbkGY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SPX/K9HV
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L91n024667
	for <stable@vger.kernel.org>; Tue, 1 Dec 2026 07:06:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fczJVoObOFnqRMZPMwAbSSN3CxNCiebFoISYH5iNnkQ=; b=C5+bbkGYAUNQlb2e
	fNYh46uU0jm/lH2G826fzczVTtUTq8zc0C3h5YRr/r1F1L3c0XouFN6crVzielWH
	3qafnrxjtjcqpEW34hpzY3Cm0Y8gTtlTVjQeXUQDVNcRAuPGb/BbvSQiU1VV9ElK
	ZKg9oMAGpO/8FF0UHo6r+ErwGHIkGqNqRzGMagLWjJZkHR99nng5Eql45xYT7QuU
	MhxjyoyPtlB2i3HkLeHcOGB7PsGDQvgO2YUw2s0MDkmMJpZ+wADIR8qy0I32HzRS
	0SOE1WockBwzsQoCxoEewKi0Vpvd2B2VZqvdRJNDZa77OeysOCQYFyPHXswxPBX4
	7hLA8g==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ffgt77w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 01 Dec 2026 07:06:39 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3869ab689c6so1003703eec.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 23:06:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796108799; x=1796713599; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fczJVoObOFnqRMZPMwAbSSN3CxNCiebFoISYH5iNnkQ=;
        b=SPX/K9HV0lrOoODnJAHxltOWxUrW5gpkFglllffp5ytzgGeJi2zvd+WdQ+fdupMdyv
         cXGV3yDgI9kjk0IfyvMaqNE1ZkA2nMtFSBgw08buRXzsoLrg5Y9fkjy+ddRsq1w07omn
         XPD4X+KApfCGoWNCZoDeMuVXqQLgbMkGYRqMT01rpWzVnTQTXWA7oWJQWle9aimvTHbT
         EpQPm6n7wcdcjoGel8SUHDmcZtlsUL+mCveycqznKdgph9ff4Dfoy/LCyUmCKFMqeK5e
         cbX2qg7uzQ7bGvfiEfL6rxbXMk4D/5tb4yzGTTeICLv3eZor/OLeENiQ6Lbh7B+ZwNTP
         MWeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108799; x=1796713599;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fczJVoObOFnqRMZPMwAbSSN3CxNCiebFoISYH5iNnkQ=;
        b=aP8zyogCs/wUGauFQfj8mwV0tUIapFUg5u52u+xaRGM3LUXd/yZKfEHOzfdZM+/YxI
         pBS+PwoWB1JVaPrkfdHvSym0MYoAJjSP2ctQlw4ZgJgvqweaeK66xMlNdna4Vzg5ru4Q
         k0PZGiLe+GPeQcdJ3v54iOOm8Sxn25BMDpbIuyI/0HzWU01NdJNsIz5MmN2f/FjGaO0G
         OEd0tzTDlrdHV//S82K9dr9G6L3KZfmG8Bb/6v6uk/G4a8oaWLRA5SzGE6Q23Gh+fKID
         Y+fNb9xique1L2NQjzk5grEGRKQA5dUy9WT85nm0CaMlLMLHAg6/W7dS9G/ruDatDd/c
         ZcAQ==
X-Forwarded-Encrypted: i=1; AL+hErFLROw7J3dBVfZS4NfQwdz1k43hWAg1KSIjbyPGY3WXSA9DOOxX8iPTlxGBUrJIiKbiMEJC6jU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+VA9w//GEZ8Zeh7NIl7TDiyDRcDTwJYkUYJ9fmL9ynWhpJlIe
	T0PUz6ZQ4TeVvcBM43jh+509VuI8x6zIDVDka0Slt+Iv5TVIFkgzKWw/jGdm/+D4OtBezgybYna
	EbtWKZd2Mfi6R8oWNxXXgb+wfQcm1/1EmW/cdY3pRJS55f7gBGPZjkE1jYjA=
X-Gm-Gg: AZFdTZd3MTHdvSOmpLsa1ULcFka+xskf+m/CdqBMY8IQTRWKir8lpTBk63pzeUMPVSw
	qofFoPtK0dSTMXbmrCatme+VofbWBJAipqjfbqC3XvL9kBc4RCOSVf2qEhlwtXVzBO97UoEviLM
	V0X+pLSFb7qdIX8BrYdFgYs2itGKAJneqoYpW7TAltAHD7Q5IRPNXkE1l274e0fc3lOS9Wc54tj
	yujOBCXGvJSgWsjxsz66/Ij49CSwe/ZNhBsKbIPfdCtGgnsEg4RQKRSr0MJg9Ao7TDI7BmC64Jc
	18YGNh3miecIOVagwUzY1+pW+4NQLZpf1JszDaroYHAbfePLqcu8O78kRsiIPanGz4Sp0Cy7em2
	ySUzwCgfIUxKgOLAaubDfKEuxWkLwx+lnCi4Wre2Y2DatgsNC9GoBAvA9spsRkKl5CydceMwXNj
	AufPpy9J49hl3wcJ2azeUWPACoWawnJQ4poNb8
X-Received: by 2002:a05:7300:16a3:b0:36d:5fbc:8c8d with SMTP id 5a478bee46e88-3856ef457b6mr51331510eec.2.1796108798570;
        Mon, 30 Nov 2026 23:06:38 -0800 (PST)
X-Received: by 2002:a05:7300:16a3:b0:36d:5fbc:8c8d with SMTP id 5a478bee46e88-3856ef457b6mr51331290eec.2.1796108794451;
        Mon, 30 Nov 2026 23:06:34 -0800 (PST)
Received: from [10.110.62.177] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7fc3sm94146367eec.8.2026.11.30.23.06.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 23:06:33 -0800 (PST)
Message-ID: <c87618ea-a42d-4daa-80a4-26280477b0fd@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 23:06:31 -0800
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
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <20261125-fix_dec_seek-v3-1-66c9889def2a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyOCBTYWx0ZWRfX0mzVe2Gue149
 RABJne7i968V3tGGcPzSHJaON3bZy3TW9wPoS7e9xsQnXcPBH3+KJSnQczDgo7zeKfnfiFZC2Fr
 TXtED273UfCcYwy7vmK+2Z0XALyJL+qw7VTYXSelsH3stvZxJ8lVr97q0cciflOdUr36QLOGy1d
 N/aL01jzOuzZmTGpRnP0hsgEtRVT6ti4CRWR4XAwvJheDspjoS4YqJY4rLyA1P+iGrQMhBYwi1F
 GbFaspNHQ4h7TzNhO8f5DA0tEhWxS13r3BPNrpK1Ro7gaHvfsO2bhLOWkTX8Pds1Qw6bRocNXQM
 M4W6oNFuq+znO+D5w6g7luPSyNwNL5C8lKZqzX+TIf8cfYrU9BvnAG5z7YZtlNRtAUmzfJLRe9O
 W8XpaZ2c8jzZjsdt3LUZ+JM8mKtlncI97n0NzyzrAvRH8uTJlFq+HHxqkMxQ2kNArjUwXMaBsHA
 w5wy4k3XbKblPMBqI4A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyOCBTYWx0ZWRfX7JbCHVIy7HKk
 ex6OTTADDfKxOgwZJ9nM/7y4G+WWeOnFozeUSM+cWWFBAB1NUZW6vpRs66i8X8pa97Sm20SP+hM
 uiAZwoozVE+k8rYKsehbkDuCD4oighw=
X-Proofpoint-GUID: 9RG3-UrF1WygFd4GAqPkkM4-hyvRLvFn
X-Authority-Analysis: v=2.4 cv=dvpOmFg4 c=1 sm=1 tr=0 ts=6b0e71ff cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=mlXsRdEEtOUYqRu7wIQA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: 9RG3-UrF1WygFd4GAqPkkM4-hyvRLvFn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 adultscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010028


On 11/24/2026 9:40 PM, Vishnu Reddy wrote:
> When a decoder session starts, the driver sends the input configuration
> to the firmware on streamon of the output plane. This includes the
> aligned frame size and the default property settings. The firmware
> parses the frames and raises an input port settings change (IPSC) event
> if the stream properties differ from the programmed values. The capture
> port is not started at this stage. The driver forwards the event to the
> client as V4L2_EVENT_SOURCE_CHANGE. When the client then streams on the
> capture port, the driver resumes the input port, starts the capture port
> and decoding begins.
>
> On a seek, the client stops and restarts the output plane. The driver
> sends the same aligned input configuration and the other input
> properties again on the same session, and the firmware raises another
> IPSC event. No PSC last flag is sent after this, as the stream
> properties are the same as the ones already running. The client keeps
> waiting for the last flag and hangs.
>
> As per the firmware, the input configuration parameters must be set only
> once per session, and not on every stop and start of the input port. Skip
> sending the decoder input configuration once the input port properties
> have been programmed, reusing the existing ipsc_properties_set state.
>
> Fixes: 025398e9121c ("media: iris: subscribe parameters and properties to firmware for hfi_gen2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c | 5 +++++
>   1 file changed, 5 insertions(+)
>
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
> index 388a36ff2b07b..fac61ece177e9 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
> @@ -668,6 +668,7 @@ static int iris_hfi_gen2_set_super_block(struct iris_inst *inst, u32 plane)
>   static int iris_hfi_gen2_session_set_config_params(struct iris_inst *inst, u32 plane)
>   {
>   	const struct iris_firmware_data *fdata = inst->core->iris_firmware_data;
> +	struct iris_inst_hfi_gen2 *inst_hfi_gen2 = to_iris_inst_hfi_gen2(inst);
>   	u32 config_params_size = 0, i, j;
>   	const u32 *config_params = NULL;
>   	int ret;
> @@ -693,6 +694,10 @@ static int iris_hfi_gen2_session_set_config_params(struct iris_inst *inst, u32 p
>   		{HFI_PROP_AV1_SUPER_BLOCK_ENABLED,    iris_hfi_gen2_set_super_block            },
>   	};
>   
> +	if (inst->domain == DECODER && V4L2_TYPE_IS_OUTPUT(plane) &&
> +	    inst_hfi_gen2->ipsc_properties_set)
> +		return 0;
> +
>   	if (inst->domain == DECODER) {
>   		if (V4L2_TYPE_IS_OUTPUT(plane)) {
>   			if (inst->codec == V4L2_PIX_FMT_H264) {

Reviewed-by:Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com@oss.qualcomm.com>

