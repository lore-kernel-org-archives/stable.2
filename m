Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457698;
	b=bYtKlyvI9QPrp/AUA/lOqn+C7cOt5No2XvF0FqTahc4c/V6BiUAViiEYBhfmAFF6hMHU
	 MSFStcNqZdxKTC7NoEKhcwBugu6Z/AdJ1T1Vh/vN/UGmqshK2kW9uK5xoKPWCopQVANkS
	 Db74ye4+u4/H3ivv7OGAD2GwbJO/lV/3J/Mqas2niXxIT1N71nrePCfY4VbBUzs+/5vOs
	 ITggIzhHl/M9zr8PiWnxDAbrRI5ljYZVRNAIiI56dQsVRBeaoPlgbSD8IuWyGLmCBvdDt
	 0yShPl1OHQzX1HkxfVqkRV+KoogLhIQWr2alANlD0e00EXXIUhSs4QEEiT/lyxQ/bOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457698;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=X9vJWWPEYSZPCo+vMzTagZoadHS7yd0cgJz5yQIAxck=;
	b=BrNyna08yezpLH2XMRD9mt3otoPfWbmFHbf0ZMOFKVsMWOSHAmt5mq+SDEzUOdeEP4cT
	 vDeWZvgrX8fhUGvlJoMnk5IGUDB1qBEYIu0ay41fCcQVd8e/CpGWe1kYVjEd4rbKRQOWE
	 sSP54i20upOWrk5/u3G4fCgYX1Pj4s4yxUpBw9ZdBO8Fd/MIs1SYtV0CKwKcYJi+m4LPU
	 nunn+BZP7VT7FOti0kAPJFo+Q2umNCaXpfIApaAefRAUtZqEh/e8YhKaiQf3J1uKN2n3Q
	 xR0+QDkaeq8Jyg5V0zYvmHFkZWnhZBN26XEvlrk4WjaakYOK54kpX8M/c9FwlZqiAmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fh4MyT12;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="aU1Pv6/7";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 605F0606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 21:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 605F0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fh4MyT12;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aU1Pv6/7
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6ftg325212
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 21:48:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	X9vJWWPEYSZPCo+vMzTagZoadHS7yd0cgJz5yQIAxck=; b=fh4MyT12ypLVickr
	uRaetDQU99bj5DcgchJ51ytN4ycCWG+NCTubzfauzEiWDLHNaMIhU9l4kiy4fa07
	bANCHNWcfo7M5/Kc+rWiniRlWfctkZNN3QCvU5mQXtgQLuuqQ5UAVPGEAQDZmFs7
	zcq/znouJ/NtUD2soEDbbY/3CaQmDm4l/shAfQziC8oj/sMVZABDPrbSljd1dHQq
	V4navQkrGJU7VfTesKmEMUgAMsypyTaJZT6SzjSrl0csJOhHbEJUAuZozGSAQUNF
	Juo14zfhp7azRKtn0UYLT8K9RSkUdBulktd6h9KW8Ff4YEOpRwcC9J2L2g1QrpM/
	083YYQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9abc7c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 21:48:17 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-544019b1831so2534051cf.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 13:48:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797457697; x=1798062497; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X9vJWWPEYSZPCo+vMzTagZoadHS7yd0cgJz5yQIAxck=;
        b=aU1Pv6/7Ud4Qkzd1AboVhlzne9Say2ka+PcIZhSgA+sD3Nub21xMlbvSJBmnsTWYT/
         v7WR9LrlLpCZrtGPHh4yNfGoCoa1kJN81ivzHJJUWljUS/paieSptOZkEaEK77xpP0SS
         Z+Vn/lE1hb6TxEsv0pTGBCAcKWKSS2TQBk9gCyk9Ys2jQYggXHWcaEkoS+6eHPnqS1sg
         //Aj8LH16zRziBkcgYoGeT/zMoLjGtRGrrPohmogKROZPRyeXVoMZbs9JHEwuKfLtIbv
         N+nFM7rylwp2f+gZnbaPmTaMM9mXmUR1ihudS0o1KxW7uueneCBO2CWTMvnOTXEJNiJG
         6kYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457697; x=1798062497;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X9vJWWPEYSZPCo+vMzTagZoadHS7yd0cgJz5yQIAxck=;
        b=lIrk6cFovI5HacP4BqO6rUZj+NPZKJa4kCKWv6mIELR/Lgy75PuhPu01nGcT7npjN6
         JAtaWHPqCPnRYfruUQ4u66pyr4dvkXYqQd5aLDYN3q260TraCiISzhTO6rqiSANAOPFL
         q667KNKClt9NftizV1MktlyWsSHAhPqSRdXqk9Fksk7suanTpuF6VEj7hc7KeG3RD55T
         CZkIkq1IX7UO2eaHJxAXT8jWfogUEpbErJ3Qux8kSBD0dXsr3rXgblQbXoZBif4CPQdB
         eArja+wZbIf1p/d+tCYYL9GpD9N30kXCInaoEWhU5M/xGjfUJrtNLnet8P3TETwAXibq
         rTSw==
X-Forwarded-Encrypted: i=1; AL+hErEMHpCLyI71kqD1QZQevFpnEYmvKborwNoCtQW+RY1ItkPire5ipt06BXGhkeqFZH2Klx1Gq+w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEe2FUSccyD+3l6NZx/IBzCa24q05XBk44+fIFnXYKbCkLFvx2D
	DnvwF03NPLwGmoH9BbqFYt+VccRxfyhEBQ6sHkMOfFR7aIdeHmUK8NmvyOTiGzIrPcECMvVq6Yt
	QF4jZ0dJpxKj66XoaSpeH3UXZJxZ24Kc/Iu10sefLOhMIkfdnKtCDG7uQQOU=
X-Gm-Gg: AZFdTZd3+zy7YUsRlw2yJbsGEFs1mcRwa1yd3bOKhnyQtTpCRx91o5RuRe2SS0fdcZ+
	Nhy+kMw1Axu+HLjfFDhz2eL4pISnsyRgz2aXm5q8H08iZRNuvMNfd26ic4BIU7HfU+FZq3+fJ9/
	NckauR0L6Qm/ZBnCJvdRaaUlbU7kS35PNYoW7ElxSM4efriKoPfMnCPe4lM19A4/edCdzyqrp+R
	pW35uRWbg/EoCp5XRGWWe7wJbDp+Z77HyLBrnwMkLTz/ai/Ih1rxYN42a26UblO6zOgnBWR0W1X
	ONHG8IRuQooTzlXJuxpqmraza9erivk5tB8E1nhmsoRTbiFftEw/edxrsDXNLMeRmaJIGpdor4H
	6gTMW9U1zRcJ9X2jCZrEf75RRwvjiMtYs5jLrb2DbuGWRvmLdmgdA6sNFzonnDlNZ9fpKAS3qcB
	kDVrGbo8vIt3YPJHgvhib/SuOPahshoW94/MV4fw30U0IILjy6+PQUtmGbTsJtopigWXTB/+Rvs
	bPxZ4qRKF+oxxGJ2Q3ZwOI508U/ZF1x//tw2+zkiD573cd6okfWEsE=
X-Received: by 2002:a05:622a:8c6:b0:55f:e4d8:5b1a with SMTP id d75a77b69052e-5603ddb2f40mr74297661cf.28.1797457696585;
        Wed, 16 Dec 2026 13:48:16 -0800 (PST)
X-Received: by 2002:a05:622a:8c6:b0:55f:e4d8:5b1a with SMTP id d75a77b69052e-5603ddb2f40mr74297251cf.28.1797457696034;
        Wed, 16 Dec 2026 13:48:16 -0800 (PST)
Received: from ?IPV6:2001:1c00:c1f:2c00:fa97:33f5:8404:56d6? (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064da863sm2130372a12.35.2026.12.16.13.48.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 13:48:14 -0800 (PST)
Message-ID: <991101a5-68a8-4513-8f78-505b621db0ee@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 22:48:12 +0100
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
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
Subject: Re: [PATCH 3/5] media: ov8856: Define system suspend and resume
 pm-ops
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org, stable@vger.kernel.org,
        Babis Danias <b.danias@tutamail.com>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Charles Drolet <linux@cdrolet.dev>
References: <20261216213611.417299-1-johannes.goede@oss.qualcomm.com>
 <20261216213611.417299-4-johannes.goede@oss.qualcomm.com>
Content-Language: en-US, nl
In-Reply-To: <20261216213611.417299-4-johannes.goede@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b230721 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=opkI-JdcAAAA:8 a=P1BnusSwAAAA:8 a=EUspDBNiAAAA:8 a=xPxvtHpGmEoG7l1Bo8IA:9
 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22 a=Ww8VKtPN2Pdc02dhIGwG:22
 a=D0XLA9XvdZm18NrgonBM:22
X-Proofpoint-ORIG-GUID: u4hj-vVHlNa8XHTKFHvcvEOQabExlpcx
X-Proofpoint-GUID: u4hj-vVHlNa8XHTKFHvcvEOQabExlpcx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX9vwj2GRC0zqL
 S+A3GACpOfQNQgjvDvf3BTHb6KKbL9cSGv7aseOHz8rpi7lAX1mRJncG1HbvVQq+Sdyq6VVS/Zd
 Grqm9HjgeWYbdcG9TCK5CKYYiQaKDQY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX1yC8udBrnbyq
 7WDkn+mqef9i4l18R22ixwp5MmBcegsHwxlEuaWZ63ev/Yras1UFy/gJZfyzPi0xLCL4ZO7X/6F
 vTeThaRhXbLTwXvlA2QmwIm3qUh0RNH2EwvHqZs9bT0UC+dnzGtLIv7yLIzNzKqdDb4NKKDD8xW
 FCOwQlP4HNBcsETa4/QF7GZMuVt4MgQZj9e0dHTJnzd/tqH9trYsRoOSufu2HW0DNzn7D7M6MZq
 PP1rSk5oxmgE5OEtQXQEf4yBnecxyU29DI0GgvuQo3XyrhW9olIJYaOPWZs+kVg87RgxX0qMeDm
 eN20RezTFYiLcB25WRK2GIchWNe4e4T/9Xs2SvSMgkRP7qFjn+1hb6bO+3ikpqgN6TyPYNPLFMH
 0cFnVE6jZNoXDPZWBJYeA9tYGoj60w6xuyb/WOXtnLbMCTGzpgRY4rkCaD707B0X9drlyysMntr
 +r5QViCwTtMrE/FZrvQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160086

Hi,

On 16-Dec-26 22:36, Hans de Goede wrote:
> Currently the ov8856 driver assumes that the sensor will always be runtime
> suspended before a system suspend.
> 
> But the sensor is not always (left) runtime suspended during system
> suspend:
> 
> a) On a x86/ACPI system with a VCM the VCM will have a runtime-pm link to
> the sensor device since the ACPI power-domain which also control the VCM to
> handled by the sensor. This leads to the following sequence on suspend:
> 
> 1. The VCM does not have a power-domain itself, nor a prepare pm-op
> so after prepare() its power.direct_complete flag is 0
> 
> 2. device_suspend() calls dpm_clear_superiors_direct_complete() for the VCM
> this clears power.direct_complete for the sensor
> 
> 3. The sensor's ACPI-power-domain suspend() method gets called because
> power.direct_complete is 0, this method runtime-resumes the sensor before
> calling the non-existing system suspend handler.
> 
> 4. The sensor is now left unsuspended (runtime-resumed) during the entire
> system suspend duration.
> 
> b) The sensor is runtime-resumed at system-suspend because the autosuspend
> timeout has not expired yet. In this case the sensor is kept powered-on
> during the system suspend due to there being no system suspend handler.
> This has been reproduced with a modified autosuspend timeout of 10 seconds.

This whole alinea starting with "b) ..." is a left over from me copy and
pasting the commit message from the similar ov5693 change. The ov5693 driver
actually uses auto-suspend while as this driver does not so this alinea
needs to be dropped.

> 
> Change to using DEFINE_RUNTIME_DEV_PM_OPS() so that there is a system
> suspend pm-op defined and the sensor is always suspended during system
> suspend. Note that in scenario a) the sensor is still briefly
> runtime-resumed before being system-suspended.
> 
> Note that if autosuspend support is ever added, the sensor being idle, but
> not yet auto-suspended at system-suspend time is another scenario where
> the missing system suspend pm-op is a problem.

And this was intended to replace it, this can be kept :)

Regards,

Hans


> Using DEFINE_RUNTIME_DEV_PM_OPS() should be paired with using pm_ptr() when
> setting driver.pm, this makes the compiler optimize out the pm_ops struct
> when CONFIG_PM is not set.
> 
> Fixes: 19ae6ba57f88 ("media: i2c: ov8856: Drop system suspend and resume handlers")
> Cc: stable@vger.kernel.org
> Reported-by: Babis Danias <b.danias@tutamail.com>
> Closes: https://lore.kernel.org/all/20261104-ov8856-pm-fixes-v1-3-1958b730ce66@tutamail.com/
> Cc: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
> Cc: Charles Drolet <linux@cdrolet.dev>
> Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
> ---
>  drivers/media/i2c/ov8856.c | 7 +++----
>  1 file changed, 3 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/media/i2c/ov8856.c b/drivers/media/i2c/ov8856.c
> index 8e5fe1af47bb..f7a36c295c83 100644
> --- a/drivers/media/i2c/ov8856.c
> +++ b/drivers/media/i2c/ov8856.c
> @@ -2458,9 +2458,8 @@ static int ov8856_probe(struct i2c_client *client)
>  	return ret;
>  }
>  
> -static const struct dev_pm_ops ov8856_pm_ops = {
> -	SET_RUNTIME_PM_OPS(ov8856_power_off, ov8856_power_on, NULL)
> -};
> +static DEFINE_RUNTIME_DEV_PM_OPS(ov8856_pm_ops, ov8856_power_off,
> +				 ov8856_power_on, NULL);
>  
>  #ifdef CONFIG_ACPI
>  static const struct acpi_device_id ov8856_acpi_ids[] = {
> @@ -2480,7 +2479,7 @@ MODULE_DEVICE_TABLE(of, ov8856_of_match);
>  static struct i2c_driver ov8856_i2c_driver = {
>  	.driver = {
>  		.name = "ov8856",
> -		.pm = &ov8856_pm_ops,
> +		.pm = pm_ptr(&ov8856_pm_ops),
>  		.acpi_match_table = ACPI_PTR(ov8856_acpi_ids),
>  		.of_match_table = ov8856_of_match,
>  	},

