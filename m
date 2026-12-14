Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256370;
	b=TU7/i5yRvdmGUvl+gC1mMSQTfrPsek/QdaZGwmY9sasr8HNcrLArdsQc/i5A+RD4MVtc
	 b821j3or1lVkgSUOdgicrZhZsMvPWGMT81u8lOskAYiS3R3X4QZD8m0wn7vUxJwJy+Fco
	 YZxaozX0U1wJmoJEqwrAYuG/BqGdsEuDogOkyDmFfx8y0CdPS3Zjg4nc8MNvQWdCcaaJb
	 GHcMbh9ac546IVyA4MSh8dh1blBT7mZZ6aKSlFAtCBtSEzwvLFGIEcyx/cZyoZ8LhZ/zV
	 VdQ3DR8JuKpEwFSlQp+biH3uDzy1dcSAzvvo00DOuPSD0XaK66MjzbN/il0+AN2XLxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256370;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xjZtR+9sCNkZ+53OjNOvtBh+IzieyyxcvmBW3dOXWm8=;
	b=IgvCM1yCHKTUjgPb+CJs6fxwGwwi9Es0GhlXv2Qx3f4uDhizO6qD/U2gqPl2bvvrPa7N
	 BLRM84OP435vIM0QvLwQwcpAKFjcrPTPs3s5m/4rF8jLj/1svDHUeQs2UMCLZMm3ZLbiz
	 lcm0YLL9Z/NXGuHpX8HGkrPq9IEs7zylCkLqoLSAQo8su/4bWELGfj9Doc78H2RPusnqM
	 XYyMVIiYOTmUGRNNgCWu+U2y/8Cld0zWabFXAMvP/Uy7T5yFMnJMwoaQLlIP+/RCXvXi9
	 5oK7TuuFSOBKeNeSaGe0bUn/YJx/Vnu0z4F32k5djLDCJYbLFiUKSIwFUi2pFrpBISA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hStwf8k5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f2zowpQh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD495606A329
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 13:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD495606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hStwf8k5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f2zowpQh
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk9Wq963857
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 13:52:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xjZtR+9sCNkZ+53OjNOvtBh+IzieyyxcvmBW3dOXWm8=; b=hStwf8k5w8bQixla
	J8AmySUK03xU3y9oLuJXapFIsQtj+cFc7Ei+jrOLnfzb5h3OTtDYAHkbL2/15+Ei
	zKV/7FRg4ZoSYz01ffE3pQegcIrBxgLqn/jaX8ctLxv4xujaEFYNPCB3Us6SKCcw
	ObC/FsdUdkevkNuH56mxl942Ay+qY9lViBnbATy3UchaQ4FVuEx0q1pMjUEOphS9
	96r9znJFXo0rZ7DoYNriUogFmnBEehaB6y4AUq5V+1mG5DCEGCdVPE5U4ccyr3SO
	CxxurA4oTvXX90WuYMggKrrLaRTHMRK9CG+pWVD+siLi9uO0lIDD8z8Styr78vsI
	mYEJqQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsjf66-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 13:52:42 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-389f9f0bdaaso4113177eec.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 05:52:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797256361; x=1797861161; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xjZtR+9sCNkZ+53OjNOvtBh+IzieyyxcvmBW3dOXWm8=;
        b=f2zowpQhLV9wh+o+McT8PfFUNbOcm1RKoPklBv42bdTe55TJIUB4n7A5GwmjbqIprE
         zGl3Edd0heZEiVuBKKhpUBzl8lF09wmhqQmVI45AZOayaEdBk28Ruw/wtW0d9WmNh1Qz
         TGS2B2v3tMVSmuOBS71mmURYQaKa3kCrQRLApJW7jolIfqleSkwubIcIJhlw4TYHQnXt
         YyVwZStgDM1W47BS4LZkFv8sqqUkDTaRZOH2ZzP9E8mMMNYfaT8DuI7Jxpa3NQI9wyd+
         ll9Vjb/oeCH5efwayTbHvp9bQsvJhm+T0DZHKjmqO6lmp9hFH/P9w+x9Komi2mFln0sw
         CnOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256361; x=1797861161;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xjZtR+9sCNkZ+53OjNOvtBh+IzieyyxcvmBW3dOXWm8=;
        b=u3B2k+lvIHA/9woMZOTaVzmolwtMMCzPwi8x5BVn4s/NkARgg3Fkp7Qgy8A7GZAN9Q
         BGoLePoluOTNsvi8IARYwxeBQ7oVp+UPCdJ5JiV9RcwqKH0uA0DruTD4qwg4gfgRma8u
         fFNm3zHoXPOArjU8Kphgz0NjBtgIDcUBvzovS1t2yXo5HLhTM58tygF+6SYO2rDBoUak
         /r0FZu2nmqdcD5U1EutQS/TBR1XQgmkx//CVIANrHiCyeS8ox2tGmEOhmWA/aknKsVEr
         KGwk0fcSwCUERSq2Jh+/D522QkDyhBDbN/b5p8BWK/0Kra+U4Kw8ts/D8Sg0llRnztz5
         htGA==
X-Forwarded-Encrypted: i=1; AL+hErG/B/xNTNXdx5/QnkRfHuwmGrw3nc5EKJ6zEmHopHVctQGI/3mgdzGiu04CJTCgAUNRQQ31aBM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6EDr/EWRlEv601/iv//oKzlVvUf6+NS7PtQVGs5qNJUpyoSyf
	Kr4GxzVShl8qQ/4UfbTWEp+Z6qEoqagXKWYxOg38NdUjFSbfu4oSkstg1cafyogM4c38m4ti7dP
	SPEq12QEAxSNwSxJtTucnTIZwfIN8YXL+UWLvhKeQgNxpHf0K/wmH12+nGnc=
X-Gm-Gg: AZFdTZepW80jLuCVFnU8Wc7hY4Ej5KndgQHnaZj6wiy0V6FR6rBcty1dU+jpZDhblLW
	1ZPaPzsAKCwHushJtGfg3LrNpZo8jliJMdU1luVSN810HUBUjDY0Ag8hXYxJDt8qYhzTsGRrvvP
	3SI8Z22tzkWJh+DAos1qhJbi+GB45umco7qtebpDgCJKsmN/jU7EMRk6nvnyFe2/dWq+6Gqu3Nb
	xN8zphDDgB81TtL+cxvdZv8+VNIBi6Lwj+tPT5aUrmDZJE7u541y3TWgpWAbPSM04+6PgwGMrbs
	w+kT1/Duasan9cutm7tIKsRAl6qdWUfyD08G7YAHl5fFgpxnUyQPUsY8bu87p6HHnNYp7RQotBd
	91zQVpELMhRbfMGbnWtohTOtoETV7aSqTcnFregF4mvN9GzpWP/WjiMp1K7krseED9IAoM7rbw8
	Y9
X-Received: by 2002:a05:7300:4305:b0:386:ebc5:4747 with SMTP id 5a478bee46e88-389fc912bbemr7457438eec.11.1797256361255;
        Mon, 14 Dec 2026 05:52:41 -0800 (PST)
X-Received: by 2002:a05:7300:4305:b0:386:ebc5:4747 with SMTP id 5a478bee46e88-389fc912bbemr7457419eec.11.1797256360736;
        Mon, 14 Dec 2026 05:52:40 -0800 (PST)
Received: from [192.168.1.57] ([76.86.21.108])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f6b3385bsm28020649eec.0.2026.12.14.05.52.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:52:40 -0800 (PST)
Message-ID: <867b195c-81f4-4abd-b8c0-ab33704f77d1@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 05:52:38 -0800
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
Subject: Re: [PATCH v2 1/2] i2c: qcom-cci: Hold a runtime PM reference while
 halting in remove()
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
References: <20261211-cci-rpm-fixes-v2-0-e8a9a20df636@oss.qualcomm.com>
 <20261211-cci-rpm-fixes-v2-1-e8a9a20df636@oss.qualcomm.com>
Content-Language: en-US
From: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
In-Reply-To: <20261211-cci-rpm-fixes-v2-1-e8a9a20df636@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1NSBTYWx0ZWRfXzx1KxuzP7QCn
 ne/l0Ly8gp8dcMLLcnA2iVyGk8laGR72uOR/d/cmpJTlNMFV7DWVnhwCHY08RDHu4zYl+1Eh7N2
 /HoB+ykWlkh0n9Pzt1L3vQ4thmaANIY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1NSBTYWx0ZWRfX/0ZNDUyMRr0O
 UGov8RirEIuCrFJbVgP36VIy65Cfpf5HQmxmZI4VT2EkTtvF6SYc6UB749Hux1chYpOmItQcSiF
 ThjWyLNzG0C1oEj2GM5Vel3eVPFkVRYgt6PEF9fXJsjFC5KICSR4LsP0uVH0AI3Nly19vPb1E5Q
 i5IaH8tcBdPINd2uCP/3in2cDxX2b+kWZtbgcSXhWKwZ4iT4yk/BXl56vGZuvRIC3KUsou57Ys0
 xLWcEcc1o+/Yi3InB7cUA08KOAzOPbjJcdPy7XaTfcsot7OTVgnXIb6+LLjJy/94gtvylkii9KU
 sK/FwxoKa9YwWjObRS4MWnl+2ST02lrZ1i2iJRyQ5rCB5GlV4pf5aqyYFq4I4/rHnbLym/q2xys
 It8BHfS6hmYP+/d35+SjHcxseBly6HKwQGQfTt3oWiXwGUQx2BTG1u6ayeRgFUBOrfY8hAJ5TpX
 Qu9xyrvDb/oTpj2Rv8g==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1ff4aa cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=0jxUCcn++d1AQalQnBt6jA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=swfMZrLO7I5t4-b4YYIA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: Iv53Ef61KcTLlIN0QJCgfxB92EZUmhL7
X-Proofpoint-GUID: Iv53Ef61KcTLlIN0QJCgfxB92EZUmhL7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1011 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140055

Hi Loic,

On 12/11/2026 6:16 AM, Loic Poulain wrote:
> __device_release_driver() drops the runtime PM reference it holds for the
> device before calling into the driver's remove() callback, so by the time
> cci_remove() runs the controller may already be runtime suspended with
> the CCI clocks gated. cci_halt() then does an unclocked write to
> CCI_HALT_REQ and waits for an acknowledge interrupt that cannot arrive.
> 
> Resume the device for the teardown and drop the reference once it is
> done, skipping the halt altogether if the device cannot be resumed.
> 
> Fixes: e517526195de ("i2c: Add Qualcomm CCI I2C driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>   drivers/i2c/busses/i2c-qcom-cci.c | 10 ++++++++--
>   1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
> index 476526b099c3504243fb5c9ee2031a68b8acc02c..9f6d5c3a28e59df6d206d599a71b9c60f678c2a6 100644
> --- a/drivers/i2c/busses/i2c-qcom-cci.c
> +++ b/drivers/i2c/busses/i2c-qcom-cci.c
> @@ -814,14 +814,20 @@ static int cci_probe(struct platform_device *pdev)
>   static void cci_remove(struct platform_device *pdev)
>   {
>   	struct cci *cci = platform_get_drvdata(pdev);
> -	int i;
> +	int i, ret;
> +
> +	/* Ensure the device is clocked before issuing the halt requests */
> +	ret = pm_runtime_get_sync(cci->dev);
Just to understand the history here, was this path never functional, or
were we simply relying on the autosuspend delay keeping the controller
powered until cci_halt() wrote CCI_HALT_REQ?

The commit message describes the outcome as a halt timeout, but on some
Qualcomm SoCs an unclocked register access raises a NoC error rather
than being silently dropped, which can bring the system down. Did you
observe only the "CCI halt timeout" message on unbind, or also a NOC
error/crash?
>   
>   	for (i = 0; i < cci->data->num_masters; i++) {
>   		if (cci->master[i].cci) {
>   			i2c_del_adapter(&cci->master[i].adap);
> -			cci_halt(cci, i);
> +			if (ret >= 0)
> +				cci_halt(cci, i);
>   		}
>   	}
> +
> +	pm_runtime_put_sync(cci->dev);
>   }
>   
>   static const struct cci_data cci_v1_data = {
> 
Thanks,
Vijay.
