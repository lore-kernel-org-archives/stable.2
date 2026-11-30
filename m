Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042462;
	b=BOKOjkPPlDExDj72+g1FNnP05KXy0wqBxH0Nt0Wz7w7B4XUUFmd6ydDki1Ne2H2R3oia
	 MCcQ2N4GyMCXcqyE+JnzPz/aPTrJ/pZiCy1SfP+0g10nKQeGtyqO40LcNElQ89aa1Hfe0
	 rgzKZNJ98p2Sgu0/gPvr+EOsMEZbPImzOWKvyn+WiUHou3hUS/mlmuFn6FqNBX90rXORv
	 33Sz/xBRUoBEVXB8k5T5qGfEQfvJWHlyGdlQ6og5UdauSZHBHDd9nRXBymhkzTy+nJZUC
	 ZKG7unOPinh9HCvuraAcKV7uTaKUmm/XP5mrAkKa1KXbTycro7LuvN9iXLUVxfMBdag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042462;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bVQEFHRpr2rCdBV6w/xJPRpN1m2NvjgCO3uoJYf1Ddo=;
	b=a8zyqkLZkYWoHpzQSKtIE7vKjoM9LNulVLJdxP11l/60LDhdiaQX6wbmyd/aOmL139G7
	 Z7jVql0JJfww+zvi6VYRx4nex3laZ9suQl6n50Uk/hVDvmqRAQY395p7uaEd5nMgDD2VX
	 uh1fvIfBWRt7v91wiFff4JWBbY87KFABGWgVQSwjUse/VLY0ctbJU+OvjnrssD5eAloLP
	 0RhxaoFZkCWvby4tmYN2EaCeSXw8+hdupwaBbRIGvK/qY/T8h9KwVX9Qffnp4IflzPAks
	 CHIuRFvWoXio4ro/N6g8Mu9ljiHTGexVB6tdjzpq43bfP5Fc904yTreraDtet/DVypQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="XmTO4/Gu";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YSmADzzy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F35F606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 12:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F35F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XmTO4/Gu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YSmADzzy
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUA3j8d1431405
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 12:41:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bVQEFHRpr2rCdBV6w/xJPRpN1m2NvjgCO3uoJYf1Ddo=; b=XmTO4/Guta1u1bc7
	QCWVBrA4Z64htft2OfoRSffWa8CaCkfBIYPjC0hAEHWPX84QecsPTrHSYD1550EO
	XNMfbp0lHunk1MARyZ+ObyfX4J6vlPJ0dy3HPg/clq96GscMfzYd0z/7MBdFvSgP
	Ma36yLUbW/AkxI6FMbESanQLP9LImOyz7uVqTZ0s9VIVWEkRoxq21P7gzXr4N2g+
	PmDO041GCiUhOlVlbSFNApYTaPSHf+Kv26ATky1aQbOxSUjs0/vvy5GJkqlJcLzH
	z/2GEwY9x9+FomQkVdwW8d545+X4+6cnmvr8VzShvJsrPaYqilD0NF6PedBRWZa7
	ld+lMQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972drk18-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 12:41:01 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso23650691cf.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 04:41:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796042460; x=1796647260; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bVQEFHRpr2rCdBV6w/xJPRpN1m2NvjgCO3uoJYf1Ddo=;
        b=YSmADzzy7X3vijiQA4r4wCOt7e0ZiEQW/kVKQRDKRiPT+p1vo0hqOf14WgvrEGRKoW
         GhaWjaCm7FsxYIeMHPxyDQo4iYLO/czzYWCxmk/7zht9bU6TsF0/dmKz2157fzCz0p95
         COEdWTFYowoy19Wog5mNmWXPjmWTDCSyAE794PQQwkH4Z/dfu3hbrp0SmtJtWYQeeS9L
         rwchWDO4lLd1ksl7jS5ht0zUIN7n9KUeLNiU5VNshyclt60VCHvcmgh5XUqju9jbSJ4J
         v+MHdIhJZ5nYtofI6N5Xgz6fhGHDGyBu2JLwrTXQXjht5ifSJdGr/iiTw2mYuRTdhHLQ
         2ORg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042460; x=1796647260;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bVQEFHRpr2rCdBV6w/xJPRpN1m2NvjgCO3uoJYf1Ddo=;
        b=R5O90agnELAcMQRuRTTDDFtDj/mKmONbX0Jmqz+n+P66y51rbH9iZR9+lRuFqKv3sB
         i1fl/wpsoy61nQIixMp4hrBolmkD5/LHPPOcLOpMId+Jb+Zqo6cR+2luNPITNMUMIOal
         emb1FhZH82Ys9jkJINiupc3XRuJd12w3jG6d1iqUzykPMss2NTsEiHN+OR7pATyuPZad
         nGeFrs4XH8GVLo8PicO6p3O5ORiIdvkTF7pBY7vx9UBVI4TL9btKumBie29hV/f4GY2s
         IL7knaAnXLVFwTmOe+2CJHzLxYxyHjHjyzIQ6d1JXS35PEDjIvxjdfqw+7fn6qXwv5Az
         vPoA==
X-Forwarded-Encrypted: i=1; AL+hErGnOuC0q+Ps6vSKpl3vaxG62pyru1tTayzp3vVajimNQ/6mq7p2EYE0kOksqW18svbukDz/bgY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+gu75ux5K5B7wkM+MoxJxjGviXe7x1ID4/jvWxNqATjUtvUHWa
	/lB5p0fDaCvLTkZiAcyMGFVLozy6TJcD82Nxw5mqRunSlVI6mE+Z/PcUpMuzTuE4sFjBLzK5ge/
	6DQsjaKsLopYpYndVteKSVRssGRwMmlHqUB8PkM+Aj6MY6YGqz2o/zcna0uI=
X-Gm-Gg: AZFdTZf1gid8GxRTu1SdRtSFIOarS9l9mOstN0pPA/O+gVP9IuVBowKRMvty6cE31ye
	Cis0pHCJWBde76+OIEi2Xf1O+4weulXdXELpBOeDmCs+kwxNeRJpJk4bsIB4ZrV1RDfgOxA6IdV
	5Re8E+sMxXFxWQYJHlqh9FoJbnM7a6N7mUIZrgnC4nTk9poNedSypQbIQSywlLF5bJmeLZmg5ti
	ZZWi64Pe+duslzwgufo1qsQIuA3StPkBiPDQ9G3f///D3Vc3UjSrN7m1IoNhiv4+2/m6LAKgwGP
	PnDscwSyD1i4i27A5femdXT+lz3R44wFDlAiOoBA5Q18ll17oYCGcsdMaI4zYZKiKIbuSIoqkWw
	Qc22bNqinkCPqz6fBHMkfCCvPROMfZFJV/DzZ2TIVR4IE8YIQe3gzOXuML5OnMSoXsrOm7II=
X-Received: by 2002:ac8:7488:0:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55d76aba659mr665308491cf.5.1796042460256;
        Mon, 30 Nov 2026 04:41:00 -0800 (PST)
X-Received: by 2002:ac8:7488:0:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55d76aba659mr665307981cf.5.1796042459720;
        Mon, 30 Nov 2026 04:40:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd07b242sm8076534e87.79.2026.11.30.04.40.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:40:58 -0800 (PST)
Message-ID: <57807191-484e-4835-8c20-bd56c50c43e8@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:40:56 +0100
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
Subject: Re: [PATCH 1/2] i2c: qcom-cci: Hold a runtime PM reference while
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
References: <20261130-cci-rpm-fixes-v1-0-45d80c6d6548@oss.qualcomm.com>
 <20261130-cci-rpm-fixes-v1-1-45d80c6d6548@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-cci-rpm-fixes-v1-1-45d80c6d6548@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: _4VHtVCHbaXTzsehIxD4CipuHfkGf7bb
X-Proofpoint-GUID: _4VHtVCHbaXTzsehIxD4CipuHfkGf7bb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX1gcUrBL6W7mi
 Z6CC83SroC/EboCMXPn5HIEHsjjZuOL3cd91iRHYVtgz5Q+WboTRbpVLYgL5yM+x7lGrDiQ/s2+
 QmSab4nbsdQ5yUNsHAGcsFyZj9ypFhRnPv8w4DJ7ptmgBgxv8UuhaB6dEQnEEx12PI5eOiv+ieG
 6wiVxYtseUAGI8s89v7eg+HWQYz4/XVHlCQ3KW6pcDex33CXbZifszKBf4U6PZne2K7mp5uOyfF
 EYYec4kVdXXV+l8+d+R24jfBWh3WxO24xS9ThJq+pydULzYg3w1O3ea1ii728DwAP9ED1tVqGyM
 EKvz8nqPuZatPDQNDOGuP9YeJc8AMKfyPRS28PdDjJHzJQK2KfduYvWSZINyrY3oTSaY2oVtG8b
 TgLMYZPQM3Ar3WaoX8t0T8Vc0kY9n/yKXpDgO5AJ2JfGx3TaztyLODsuRcoUFWWgvcrCq+iGJlK
 eU37YszTBRpkmhiLWMg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfXxLeTLJiBTqur
 GvZlhyNyHTOKoPv6fKIRJrlgFxp/F+eZ25MQczClMRFyRXIPbUC+AXQdUNXxGI2y5jfnuxljQMs
 p2ZrPwZrtA9ivAiCBxCAil50+nCTQ48=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0d6edd cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Qs5JWBi5AS5GbOw7t0EA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300050

On 11/30/26 1:32 PM, Loic Poulain wrote:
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
>  drivers/i2c/busses/i2c-qcom-cci.c | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
> index 476526b099c3504243fb5c9ee2031a68b8acc02c..9f6d5c3a28e59df6d206d599a71b9c60f678c2a6 100644
> --- a/drivers/i2c/busses/i2c-qcom-cci.c
> +++ b/drivers/i2c/busses/i2c-qcom-cci.c
> @@ -814,14 +814,20 @@ static int cci_probe(struct platform_device *pdev)
>  static void cci_remove(struct platform_device *pdev)
>  {
>  	struct cci *cci = platform_get_drvdata(pdev);
> -	int i;
> +	int i, ret;
> +
> +	/* Ensure the device is clocked before issuing the halt requests */
> +	ret = pm_runtime_get_sync(cci->dev);

You may want to call resume_and_get() instead to make sure the
device is accessible and bail out if it can't be. If you want to
be hyper-modern, there's even cleanup.h macros for runpm now

Konrad
>  
>  	for (i = 0; i < cci->data->num_masters; i++) {
>  		if (cci->master[i].cci) {
>  			i2c_del_adapter(&cci->master[i].adap);
> -			cci_halt(cci, i);
> +			if (ret >= 0)
> +				cci_halt(cci, i);
>  		}
>  	}
> +
> +	pm_runtime_put_sync(cci->dev);
>  }
>  
>  static const struct cci_data cci_v1_data = {
> 
