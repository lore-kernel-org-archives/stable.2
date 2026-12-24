Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099928;
	b=RDawBNQnLK2gckOyrucvII1fLU4ia2nElBE4u7yOjjxFSe1uDIdBK3WiVUPRTG4Vkkr6
	 czyIbgyKUsSiGJvQCYP3LGfF8/AbaC86rscVE28KFqh0GFQLZdBFphBOdfsHWEImzZZse
	 M4ObArhg0Mn6R1vUa5wiQNxd2zIODWP+bSg0JyOxPwBJ7P2eG/jm2VSa/e0C8oAFXT2/A
	 pmKjFEYqq5Uya2sb/07WNh25BZG6UFOcFWxMxEN6tWJVTGuba/HDXONJ3JEb3NtboDTkj
	 t0zZC+yN78113X4s3MGrBGHyTHrpwQr9nlpQMu3vUBYPotuu3jyZWQYISkNWdcS6DKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099928;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PfAPS1RqOb5xWYUReqzGG3BwZHRviF5u28Pd215x8p8=;
	b=WkdfnhkuQMXdv9LCqTxkMlizs0r3BZfEL4+9xfUSIciAxn8PAfJ3KZ41OHh7X+F6qO8T
	 dilDCWD9G6PJuFokAA2srBSwmpBhb4G33Rs8kNOZWES/qowyTmDSvY1yrG9mBfZHCM+EW
	 Ifw7FWe/9UxhKBpOmQTIXu9HDFvIa9IKqBlwnZKK2xAVbGg0PMk0x2lsQWPBV7oKumfkf
	 ziK5ajeViIqUwCvR3VKhXSRycF14OvAWs8jebH0RPLP9NRzA6X1aYwvi2U7aaGaLSkShS
	 bmQG6xTpoJ2YT/BqZXrn9dIuveuVMmMMBvUNYGIgv3748Fwgb/HWYydy+GFPS5lVSGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fFEroQ6l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A1nO4Q35;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E71606A326
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 08:12:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1E71606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fFEroQ6l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A1nO4Q35
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SWBh2278801
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 08:12:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PfAPS1RqOb5xWYUReqzGG3BwZHRviF5u28Pd215x8p8=; b=fFEroQ6lVjjndqrC
	3nmcycBtSbCt7r1henrxKevHHBBhxSlPSQ+TlA+d3LuKkXrqoNqipw+dJS9mcJ88
	d8IYuhhLhue3pJP6JDzwoGE6dCxlVQTmwsIS3E7mJVch/BPVZACX74qOPJwQkJiD
	01UfkIKJes6B/N+Zz2uGqIcnD5T9rdv8EUnHLprLuzE+T5hfkE8ovX8h5KMCIqxL
	qc/x5KuVFwfMaK/psrMOuP9XVqYVlbuaStURaryBsZA2kXZK19EEpL6R7sRG5/Dv
	eqgcFJuQBHkJ6iOw8tsR/FWT3tOnl7BnIN5s7G7dMBR7Ly50qb5xHS3/6ei1CID8
	Oh7HoQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw71mfy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 08:12:06 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bbf18761e5so1052782a91.3
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 00:12:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798099925; x=1798704725; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PfAPS1RqOb5xWYUReqzGG3BwZHRviF5u28Pd215x8p8=;
        b=A1nO4Q35fA1M9kyX4mHF5YXCwY5cWAb7G/h7ABsx+Za8vivfei+nuT62Uym0E58Q+T
         /7Dv0xRYyxTiTndN4ETX6fqodUV4muaQI55rfX2SPTssrkW10PtbBI/IjiXPvfjiEMdg
         Fz1pIXUehnYXtbdc2GEvF0zlywNl6NIDczCvQvL1v4tVl9qiN8SzCSJCWvB8LiwyItNo
         36NvOHxS/8cDfTnLrSGS90XgIln2EuzDWwiHqbbdVcV0r9t6OVMzBRHHM4fizhN/7Uwu
         X/EHNo5iOQZzFdI1ElRYxKZme0kd1L61CX81QphZOla5U1IIz4wEEVyvcklXgIcl21zR
         UEkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798099925; x=1798704725;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PfAPS1RqOb5xWYUReqzGG3BwZHRviF5u28Pd215x8p8=;
        b=JdQ9lMv3dx3Wj+bb7WRZI7jbuHKtMMmcb+VyXLWdT1K8anWMXccWDSUs7hyZwzYG+T
         4T/xeJHrQ6l+D9jHUP3+b7zMXcM/ZqtjE6qFEamfC50YFZCv/X+je08HH0umZetupSdP
         R8wYxeMzULT/b+6VHCRRz6LpQ1lbjN3qPZ4AZIx8EvMt+W4b1lX91g9N8gONHAzeUHFy
         4P+2IpT3f1ck8yK53vuGRfRGUwTI+l7sNpIYIt/9qe6n16baJybrvCAw0g/6CQIxBfMl
         V0bqFRXsLygAYxnqE5PXCKTE1bis6Cr4cN0GrPpO7NgKbPX01RjAAVLGdwPKfRjSeKMk
         8xkg==
X-Forwarded-Encrypted: i=1; AL+hErHRDAuiiNMkMr8SXLBFNWdJPr2oXQiBzMvsXbz3pDFfbOd6o1U9oxUYqKYLUiEA6a/spHMb23o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhNIatfUgucDYRYu3Onm0rq5RhqLUGGkHHt24+1z7A/DUt/8eH
	Ql9imh1WcuuNBfK50dwHGUM/UgWpb5QGfnXTTBmis0vqvpYHd2clQ0hnsP5KMzJ1epY/RxdHzeJ
	lOYKCcnjtrt7vAnqSEg8fvEalhSN6Fg8JavLxFwOzxaAmgxYcwNo+yaH+aw4=
X-Gm-Gg: AZFdTZe+iTRnnzec9WrmlhOhTY16gsTcRph2bdZHSRNQDyh/Z1yXIMkIJSSaSN0oW5C
	1W1wJ0sq6w5wA63WTfF2Gsodkka30KoAvRC2yA6FJ7Ig0EPAAAsy8g8fWgdjNoYWT9OLELcNRRk
	5u/WVrP7n48YQe1rIGvwmWrzfoy/wgoVq4gDD0zShzHhR+nRF99Tno5/d7yiDXkjuZ3qR3m3tMc
	oAsuNGmKczHCHBi3o2VMPhia6ZqOljGC14XkxyN7s6/htCl23+ifA4Xf7oTb17F9wl11ezZeKqc
	ljhEQC9pkGUFMMgWQwkJYUQebK0tm/dHR4u1p09qV0gRhNE9uVbLTsvz71UEruqQ3KBUdqzqgxX
	LC+Wlniw19efSgb1EApHgHnx8LfUscJVXvFZPfIAQE8KGl4AbZFhQQ9anIggWbnvHGM6S+DgElw
	2SaR5QxiNRcVhM
X-Received: by 2002:a17:90b:4c48:b0:3bb:2cd2:8ca8 with SMTP id 98e67ed59e1d1-3bbbb436914mr5912410a91.28.1798099925407;
        Thu, 24 Dec 2026 00:12:05 -0800 (PST)
X-Received: by 2002:a17:90b:4c48:b0:3bb:2cd2:8ca8 with SMTP id 98e67ed59e1d1-3bbbb436914mr5912369a91.28.1798099924773;
        Thu, 24 Dec 2026 00:12:04 -0800 (PST)
Received: from [192.168.0.6] ([183.82.187.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c27e43c6sm25550342a91.12.2026.12.24.00.11.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 00:12:04 -0800 (PST)
Message-ID: <6ef6fa97-b6bf-4859-a13c-a192f4f5e8a4@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 13:41:57 +0530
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
Subject: Re: [PATCH v4 1/3] media: iris: Skip redundant decoder input config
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
        Hans Verkuil <hverkuil+cisco@kernel.org>,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>, stable@vger.kernel.org,
        Shigeaki Asai <asai.6265@gmail.com>
References: <20261218-fix_dec_seek-v4-0-e05542fc5440@oss.qualcomm.com>
 <20261218-fix_dec_seek-v4-1-e05542fc5440@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261218-fix_dec_seek-v4-1-e05542fc5440@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: rcWRem89tQE4oepbD2cWOS2YC4chGh3K
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzMiBTYWx0ZWRfX771+zB2xCzSw
 NzlaIYv1nP2wis7bWR01nSgkXacEF0QibEoJk9s3hZtQPdi2IjQ4TmMdIDCh9akGsOXQTGXSh7u
 LcaVVMtdVZxjuCvGp5VpTtzwZOzaiG92wDoQJw5n6hS0zf6ebFmb06pBfWLtDdjSJn0koktB9tv
 sg8ybdu7Ft/KHtrmvaCQT80v5a/lzl1QIDCxomRTxFOb0LqHuXsJh4ZZgl73mKg37nrnnny6RAB
 +rleIsfASD3ptdiYTkry89bCBgo0K0mmm20ykRHM+YDNV2rucXrm5VV5Em6Z7X1Ecy0H4SIAS8/
 wWb20xKlTNHVJDuhL4iTuSc8NpVZmv8MclQ8/rgx492BqUj30WzSX5FD0C8t9DX9CMKtUWn1vUw
 RQcYN32RKwc1kfYyiHvzA7Iz+jKFD3lkMCgccvby3SpxPAwSndoJnWrmHcqMDFpmB1bX/CQHQ4G
 h+7O3dxU2RGIeoVyPMw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzMiBTYWx0ZWRfX1WsweLLUMqKR
 2fu0KgJRK4UNMw7O1uUQcp32iE3mWTyH+fMFlAjujV6Pd5usM3V28quZboQmg7L7AvN4/ChYgLq
 fZWvr2ulaIYG4tNHDlxeyzTG8rrBxTg=
X-Proofpoint-ORIG-GUID: rcWRem89tQE4oepbD2cWOS2YC4chGh3K
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2cd3d6 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Kw8OHdQ2vmpEK0yXMDyT3g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8
 a=GBgq5WZLQ0m--CLJaDkA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240032

On 12/18/2026 3:27 PM, Vishnu Reddy wrote:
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
> Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> Reviewed-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
> Tested-by: Shigeaki Asai <asai.6265@gmail.com>
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
> index a43a9d7687ad..638324f5fc8a 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
> @@ -668,6 +668,7 @@ static int iris_hfi_gen2_set_super_block(struct iris_inst *inst, u32 plane)
>  static int iris_hfi_gen2_session_set_config_params(struct iris_inst *inst, u32 plane)
>  {
>  	const struct iris_firmware_data *fdata = inst->core->iris_firmware_data;
> +	struct iris_inst_hfi_gen2 *inst_hfi_gen2 = to_iris_inst_hfi_gen2(inst);
>  	u32 config_params_size = 0, i, j;
>  	const u32 *config_params = NULL;
>  	int ret;
> @@ -693,6 +694,10 @@ static int iris_hfi_gen2_session_set_config_params(struct iris_inst *inst, u32 p
>  		{HFI_PROP_AV1_SUPER_BLOCK_ENABLED,    iris_hfi_gen2_set_super_block            },
>  	};
>  
> +	if (inst->domain == DECODER && V4L2_TYPE_IS_OUTPUT(plane) &&
> +	    inst_hfi_gen2->ipsc_properties_set)
> +		return 0;

After this return, a new OUTPUT format (size,crop,colour) set by client
between two GOPs is not sent to firmware anymore. For a seek in same
stream that is fine, but relying on firmware to find new values from
stream is not enough for rewind-seek case. Driver should retain new values.

> +
>  	if (inst->domain == DECODER) {
>  		if (V4L2_TYPE_IS_OUTPUT(plane)) {
>  			if (inst->codec == V4L2_PIX_FMT_H264) {
> 

