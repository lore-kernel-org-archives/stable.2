Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797645019;
	b=kBw0cbz0Ppp6nHLkZRuFSzJsAIguk6DFn1DVMAIZFIa2zyGLTM70bfnraJKRLmLfYWn6
	 jC0SMKHc0WxzrvAzaj9keVX8DQWMdMEn48DcgW2lSOIqmceQdhI/VT8tmrjufC6yf9lAz
	 aNarqLt2eZ4Bax8PrrqsPAgcewarA/fLpBFsIBIEejrEz6wDo3/eMXNfa+QvbQqCOJvAD
	 eqFaLFEcqWTU7tGTeAwqJEsFlDPdtaYIHaeQJIfi14Wq/NTPQO4/i3QMckKYlm8fgar/v
	 mTbc+VEWnOX9dQvhelufTJX5SQdDApilC0SP5SETgyFRJeBVINkWFjuqR5LxY83+cMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797645019;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2x8x34+yShXs1Cf8lEcN+YO3/pHJHlHOESNAwhHGDt0=;
	b=aekLtDT36fSNHhZp6MJPzyWnLMo0A3iahXjjpTnaEZmzEQEytF2PERHG37jUeCEt1wyo
	 SVyaHFJtnt9+ETa24m4n5KuqLSU6VhCYaGceD0ROAGcxEKhlnl8KT+LC1yDvTYGAnxVk4
	 cvv2rHDF13t3YEsbgCSHMiUR3Y7s4O+QKjrkF1vnpsSNsC3qk3f27k0jdw/HLjVDTG3Vi
	 i8//4cOWqUn0/Hv1fpH19Yd9U4B+EHgzho0zU+VHrZdSF+L/nkGcrJVCnXNSbHpwho0gO
	 yy15puENHwpsv6vX4Bh2ioXnPiya4/VUFfcw8NnW9yxKx+C0JHaWqwFfKhCAkW6TsfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I4mmCQlz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jzh38p5T;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D77A2606A32E
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 01:50:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D77A2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I4mmCQlz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jzh38p5T
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQu4T1129481
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 01:50:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2x8x34+yShXs1Cf8lEcN+YO3/pHJHlHOESNAwhHGDt0=; b=I4mmCQlzqW62EoJt
	O30A2Iu65JsI0QRp9ZhWWWgLyNHVExLJp/+UfNFFpF3V5b3Fn3lrDU5ml9VwxDi+
	pU4gnRtfj4yEyCO0EC2mof/K5IysD8ranX2T1yLZgToe/zY/oHReqaDEcHRVwVZg
	ODC6Nz0xRQxyi/kWBVTO5hvHY7f3/wFloBJX77B6ho8FCWxlOKos5x81NVhPDC5s
	zM83sEs+AGOENuPHnEzpPQWrtZbUjknD51NoQ0bF21fX0CtYl9p8JCGUNjXKs3n8
	vfrKUDaVAMN5aZ4hlzWY1tIalopzyhFqC/qIZ8TPfgHJ9aeKpHac9WJdsDcNR3Jl
	WZPK8w==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnc8m0rw9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 01:50:18 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a3b2cd6aaso7343839eec.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 17:50:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797645017; x=1798249817; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2x8x34+yShXs1Cf8lEcN+YO3/pHJHlHOESNAwhHGDt0=;
        b=jzh38p5Tcngo6qJwcfiHD9+jvw7oFLC4eSzNQgYoCBoQrAbMCXjhTyzAtnkzaFzZ5R
         miZPdC2yVhytS/UGO+Pp4lrMKioQMcfk98xT8+5PpgmHR+ORLbI6cgxtN3VvUMcB6IxX
         Zyhi/hrWxtzaJNk8V9UT1cEBy9CAh5xw+xkiQD4F+xwXnzhKemFADhv2/mlGnC7TE+Ue
         XyBbdtqLp9tVVDftpS1jwIe23G9Nw//jZCoVlnIIhde0dZY+YB0/zH8wNqA2I15st17P
         FwRzCiq9HzH7uEBeSMyfQQAhUpAyLzsfxdTmYHX22sD5OmNjgiwfiW9LXILZoVh0MbBo
         OcMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797645017; x=1798249817;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2x8x34+yShXs1Cf8lEcN+YO3/pHJHlHOESNAwhHGDt0=;
        b=2CSk4NuczuNMnuxoKMrwNJ7BHzblej/NtUdYrFh3fwyqnljAeDfySCqGX15Bnboxc+
         YVQZM/nSDLvhRDVaNgeaJPjbdaRBg3jWHt7XVLkpraZm5vr4cP663jW9oB52obdCk9wl
         Fw6+L3bWT9N2ORVYMY06za0fssXHXrqFZDOoCkwUIAWBBOAz2ZCzVD3NxFlSggmn1T0Q
         BS9yvKiS1ehZ6E6LsBybU4jJTY0I7S3CwTltElFO/SlmwHS+gc7L5iI7RNPXdd3mJ7ET
         BAzdvUHjZ2bKIl/3s7sW2sL/FR04pgFOrJCSiPgTBuSVpQPGE+AhUpwxdJTLvpE/hQTx
         Z8Bw==
X-Forwarded-Encrypted: i=1; AL+hErE7Gg2MdnjpMERpDmHlRnusYT+Ncue3EZCDFUFleAaPjPSg9ybKzwLybFebyHCC4aJk3h9PCXU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHienYMPY46P9kYeukvcbAFFFLJr9p9Dv2Hv5lBAbMWdOoINmVQ
	DP4JfgE6QhZwRdMKYBx+XNJxWO3T67ATd6Kq0GyfEw94XPoAmG+tZ04sRh8Z5lEPbXuc/F5TGH/
	T3+8vBgex7dxiGEI8K13vjVBoCkmOyrpm/vVqaGicfeTDpcuu3lE+67HSeyw=
X-Gm-Gg: AZFdTZdulvT8T+6LMC83pmDEESL8Xe1V0jq/jgyd89m2PXiMq1p1ksjHngcRSD8yyCe
	4aSK2S0a+IbywNGCmy5btm78p5lHi9n7CTWzQgnvY69t/2Xvs7S0jiZf7jnedGdXg9pERLFrXh3
	n0rR3HFVILctOvjqtKeO0aslnmciNQJaH9UOPcVRtfhy6iQklSsO/KMomGEH8gIeatRvq5SeF34
	uMpUdXR1RXymHDBrQbAbWYmaPrRPTWJIb7s9DDHV0fmaOQRgDS9WWnON1iB6AFt95RURUFML0m5
	eLAsH+0yk3OrzgePvyMmSD2qrVamUrmDrNZbmRda+bYzSSIZNB2DZMw5W2Cve8R9NV4sReqkLfX
	SdSxDXbuF3+Ovhp2CL8bjvY048Z3GuVK1nRbu2zg0S1OljCx4ikdN6FSMxPKCZY6Gkg3PUMjFUR
	rN6bIiU1OQm7g=
X-Received: by 2002:a05:7301:2f9b:b0:387:1be3:2c1b with SMTP id 5a478bee46e88-38a9a04596dmr580772eec.15.1797645017416;
        Fri, 18 Dec 2026 17:50:17 -0800 (PST)
X-Received: by 2002:a05:7301:2f9b:b0:387:1be3:2c1b with SMTP id 5a478bee46e88-38a9a04596dmr580730eec.15.1797645016896;
        Fri, 18 Dec 2026 17:50:16 -0800 (PST)
Received: from [192.168.1.57] ([76.86.21.108])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c3413sm992331eec.29.2026.12.18.17.50.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 17:50:16 -0800 (PST)
Message-ID: <774b9178-4b73-4d42-a10c-2d7c3bac052b@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:50:15 -0800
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
Subject: Re: [PATCH 1/2] media: qcom: camss: vfe: Fix out-of-bounds line
 lookup in buf_done
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Depeng Shao <quic_depengs@quicinc.com>, Robert Foss <rfoss@kernel.org>,
        Andrey Konovalov <andrey.konovalov@linaro.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
        stable@vger.kernel.org
References: <20261218-vfe-fix-v1-0-fc08a3869f4c@oss.qualcomm.com>
 <20261218-vfe-fix-v1-1-fc08a3869f4c@oss.qualcomm.com>
Content-Language: en-US
From: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
In-Reply-To: <20261218-vfe-fix-v1-1-fc08a3869f4c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Pp8G/AM3 c=1 sm=1 tr=0 ts=6b25e2da cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=0jxUCcn++d1AQalQnBt6jA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=iyxAlyikbCgDGXpnnHYA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: qhetwZN7vyG6iMBHbhdGSYY8Hij4hlen
X-Proofpoint-ORIG-GUID: qhetwZN7vyG6iMBHbhdGSYY8Hij4hlen
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX2yc60MKQh/62
 4+yEI1ISbKnZZJQulUqH7mFBe4oGVzBR423HhbMaqLCcX4a4UwkEwY/yMyWaf6b10sKLrLtm0/7
 dDzgXcNggd81eDlHU9w23Fb1sMovY78BNhu1FhlTaBbyAlibonsIli4pd5zaXBeCRuakTumE6zU
 QZ+GSfaTnOPoOo7KF3zS6nBZ82Smr+0pPptBllkJ2zZ87NAw9AHtrrqQkNixFBa4IASEbesD6P6
 D0pHwWRXbrlHcwzPJkU8oCn/Cia2psCjUPZZMVY23bwTWJnc16PPcbcv/YNh8fJXl7kHOUqnTCi
 j+HozxGjcXlqaV43OfyIa49AKKyWoA/qR67rZu9UHBJPmtFwdxpfdYkSujEQpGUEIDzoOYWGvvm
 HhLIErBxY1DzyqXNP5fNSxH2A5xIvUh3Tt0lAHt07qHY4ZJpQnk8h1M3Q/EqN3Dt+JIe3pWqVgr
 Nrr75kEVTkaxZIlW3Xw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX27nIEGIrbIiC
 /EAxk8GA2GRahwkXo1UqcFjypgB3S6bnZyqHbr7U2HBjXzBIsKSc2eJ/HxvaJmtXGD+ZH+dBWin
 IEwGkezp1kBf45D90jOg0BZnHdIrLvE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 suspectscore=0 clxscore=1015 impostorscore=0
 spamscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190006

Hi Wenmeng,

On 12/18/2026 1:14 AM, Wenmeng Liu wrote:
> Hit the following crash during stream-off:
> 
> Call trace:
>   vfe_buf_done+0x238/0x270 [qcom_camss] (P)
>   camss_buf_done+0x48/0x60 [qcom_camss]
>   csid_isr+0x230/0x4e8 [qcom_camss]
>   __handle_irq_event_percpu+0x68/0x2a0
>   handle_irq_event+0x4c/0xc0
>   handle_fasteoi_irq+0xfc/0x1a8
>   handle_irq_desc+0x3c/0x68
>   generic_handle_domain_irq+0x24/0x40
>   gic_handle_irq+0x54/0x140
>   call_on_irq_stack+0x30/0x48
>   do_interrupt_handler+0x88/0x98
>   el1_interrupt+0x38/0x60
>   el1h_64_irq_handler+0x18/0x30
>   el1h_64_irq+0x70/0x78
>   cpuidle_enter_state+0x294/0x518 (P)
>   cpuidle_enter+0x3c/0x60
>   do_idle+0x158/0x2c0
>   cpu_startup_entry+0x3c/0x50
>   rest_init+0xf0/0x100
>   start_kernel+0x7c4/0x7d0
>   __primary_switched+0x88/0x98
> 
> vfe_buf_done() reads wm_output_map[wm] into "line" before taking
> vfe->output_lock, while vfe_put_output() clears wm_output_map[wm] to
> VFE_LINE_NONE under that lock on stream-off. The two aren't actually
> synchronized on this field, so a buf_done IRQ racing a stream-off can
> see -1 and index vfe->line[-1].
While the fix looks correct, the scenario described here
seems inconsistent. vfe_buf_done() already checks
wm_output_map[wm] == VFE_LINE_NONE under output_lock and bails out
before line is used. So I am just wondering how a race with stream-off 
end up dereferencing line[-1]? Perhaps, an immediate stream_on is 
happening before that check?
> 
> Move the lookup below the existing VFE_LINE_NONE check, under the lock.
> 
> Fixes: 10693fed125d ("media: qcom: camss: vfe: Move common code into vfe core")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/camss/camss-vfe.c | 5 +++--
>   1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/media/platform/qcom/camss/camss-vfe.c
> index 3225174c063eb1b351d00d6f369c0c5c80a0b587..58fecb33fffccfde92c7459a0b569aea615b3e9c 100644
> --- a/drivers/media/platform/qcom/camss/camss-vfe.c
> +++ b/drivers/media/platform/qcom/camss/camss-vfe.c
> @@ -432,7 +432,7 @@ u32 vfe_hw_version(struct vfe_device *vfe)
>    */
>   void vfe_buf_done(struct vfe_device *vfe, int wm)
>   {
> -	struct vfe_line *line = &vfe->line[vfe->wm_output_map[wm]];
> +	struct vfe_line *line;
>   	const struct vfe_hw_ops *ops = vfe->res->hw_ops;
>   	struct camss_buffer *ready_buf;
>   	struct vfe_output *output;
> @@ -447,7 +447,8 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
>   				    "Received wm done for unmapped index\n");
>   		goto out_unlock;
>   	}
> -	output = &vfe->line[vfe->wm_output_map[wm]].output;
> +	line = &vfe->line[vfe->wm_output_map[wm]];
> +	output = &line->output;
>   
>   	ready_buf = output->buf[0];
>   	if (!ready_buf) {
> 
Thanks,
Vijay.
