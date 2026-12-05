Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796444960;
	b=ftDpld6c74+dc8qtQz7g5WX5dapS591JAsZNkSNVLZKsw/lKZwW5X4aMkE0UseiuFOP4
	 Dj54qvuKP4eV+hpOf9SOAmbzwo19qVNlsTYQ/mjaLJwVjwIueKTXD8mAxt9cddErgMLUr
	 xRxmx1jFQ2L5CJTKZGA73Z+B5JESXMhABL5fUkVxbpdktc6y6KYoYijh8NVyLiZoU2dJ3
	 V77uI/Cn1zKHinvxzwiSAA3ik85QwLPWbkHuUaflvdcmbgzKLKE90kAm5oRL+bZ9pfVPu
	 +OnvGRwTBBhoXGNJai9BDg+SKus0O/2oCE65fE0sgPHBWDU+NaJK3UIIMUyB7wF7Bpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796444960;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=71hxDeT5A8FICTZWybQupaaINUu6TcE6yaOA2OxtSlg=;
	b=fiMOuAcxmjQJyhSc6h66tKG1pU3QNwqtCuE6NA5ngqtCOpOR55VxN30nUz9BKE+OtMXM
	 JUnNUlO1subGdil7pqtLnAnSJ7Aw970RDMV6ABj3ibQaZ8dOss8fhcK7aicZwtx1rVmc1
	 mmD7HQ/iRF+apwYCnypBSfwxFsz3b9Hn0cjJ/M/r+/rJSfplwlfhNEI6PjjxvHxDxSHE9
	 xTDTcKnjpZt5zkCfCPszu67AlTWnisUCyZqNAY3Zz+h6BenYGSELDlst9waZu9qyUyYTi
	 L4FWv/6Q2V6t1QZpt/5PYszRiTcEs06HiQdIgyuHbYX+zZgnRYjqh73xdo3kIPqk8Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=F5pmzTIO;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D65606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 04:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4D65606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=F5pmzTIO
Received: from eig-obgw-6007b.ext.cloudfilter.net ([10.0.30.166])
	by cmsmtp with ESMTPS
	id ZdC7xsk6TV16IZhObxVeZZ; Sat, 05 Dec 2026 04:29:13 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ZhOaxhPoQxnYNZhOaxJ41I; Sat, 05 Dec 2026 04:29:12 +0000
X-Authority-Analysis: v=2.4 cv=UuVjN/wB c=1 sm=1 tr=0 ts=6b139318
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=Byx-y9mGAAAA:8 a=KK3QgkOxQ4VGV97zsvEA:9 a=QEXdDO2ut3YA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=71hxDeT5A8FICTZWybQupaaINUu6TcE6yaOA2OxtSlg=; b=F5pmzTIO+LsC
	awF469NVY7OCBBEO7KMxbcAcujECHO1cJFcsAGXVM+8T8kMsweCg0R5J5j+4FCiQH0WNTgSDaUzls
	qq47BOnMP9Gyfz2oHHj2coDSDT2991NpYl1C3pbwpT3CGjab4M943K4C1DmyN+Qv4SJ3iGNz+NCI9
	8ZGXeVyT48Lp4DrldjF7stXwuzYMelKiBmpbpSffSJthJPnWu2zGX+c3snBs81ACHto1gbTtTzboi
	5wwzSrC36xAdURSUEgGXUmkHUgMiaqItcySHSzASHVgr+JXr0kMqrRSfFCAurOVw+UxG5lQuqXqRB
	SLnytO8uTt+Onx0A3eGshg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:37296)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xZhOZ-00000003025-3ZzO;
	Sat, 05 Dec 2026 09:59:11 +0530
Message-ID: <55ac8c31-e0d6-46ed-b87d-a26386c915c3@roeck-us.net>
Date: Fri, 4 Dec 2026 20:29:10 -0800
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
Subject: Re: [PATCH v2] hwmon: (tmp513) avoid divide by zero from rounded-down
 current LSB
To: Shirong Zhao <shxzhaosr@163.com>
Cc: Eric Tremblay <etremblay@distech-controls.com>,
 linux-hwmon@vger.kernel.org, stable@vger.kernel.org
References: <20261205012428.120-1-shxzhaosr@163.com>
 <20261205014552.39-1-shxzhaosr@163.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <20261205014552.39-1-shxzhaosr@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xZhOZ-00000003025-3ZzO
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:37296
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 1
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfLyuFwzGKInurSHm188Ow20vqSlAFkWr7bLacKdiyXGgpWPS+dqPlC7/TcdhhsX6Zciwp1m35MMEWd2UF11ay2tsvhMfxwdwoi17Ts0iOOdPiQzDaCPo
 V8Mm+Ej3jbWS68xVmAOBvHylB8bhi5rFzUmf94GGC0V39l9ptlvks8mTJ3jFXGxLaBgbW5rUbvGyMRCwEAyDENLuzTfmwQb0MuQk1PPSPa3FAWf4TVOH/aM4

On 12/4/26 17:45, Shirong Zhao wrote:
> tmp51x_calibrate() computes the current LSB as
> 
> 	curr_lsb_ua = DIV_ROUND_CLOSEST_ULL(max_curr_ma * MILLI, 32767);
> 
> and then derives pwr_lsb_uw = 20 * curr_lsb_ua and
> 
> 	div = DIV_ROUND_CLOSEST_ULL(curr_lsb_ua * shunt_uohms, MICRO);
> 
> so the calibration register write is DIV_ROUND_CLOSEST(40960, div).
> curr_lsb_ua decreasing with a larger shunt means that for large shunt
> resistors DIV_ROUND_CLOSEST_ULL() rounds it to 0.  Both div and
> pwr_lsb_uw then become 0: the calibration division traps, and a later
> write to power1_crit (tmp51x_set_value(), DIV_ROUND_CLOSEST(val,
> pwr_lsb_uw)) traps as well, because tmp51x_is_visible() only hides the
> attributes when shunt_uohms is exactly 0.
> 
> curr_lsb_ua is a minimum resolution that only needs to be >= 1 uA; round
> it up with DIV_ROUND_UP_ULL() instead of to the nearest.  This keeps
> curr_lsb_ua, pwr_lsb_uw and div >= 1 for the entire valid shunt range and
> lets large (but valid) shunts calibrate normally instead of being
> disabled.
> 
> Fixes: 59dfa75e5d82 ("hwmon: Add driver for Texas Instruments TMP512/513 sensor chips.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
> ---

Change log goes here.

Guenter

>   drivers/hwmon/tmp513.c | 9 ++++++++-
>   1 file changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/hwmon/tmp513.c b/drivers/hwmon/tmp513.c
> index a3a4772..6059c78 100644
> --- a/drivers/hwmon/tmp513.c
> +++ b/drivers/hwmon/tmp513.c
> @@ -560,7 +560,14 @@ static int tmp51x_calibrate(struct tmp51x_data *data)
>   	 * Calculate the minimal bit resolution for the current and the power.
>   	 * Those values will be used during register interpretation.
>   	 */
> -	data->curr_lsb_ua = DIV_ROUND_CLOSEST_ULL(max_curr_ma * MILLI, 32767);
> +	/*
> +	 * Round up so curr_lsb_ua (and thus pwr_lsb_uw and div) never become 0
> +	 * for any valid shunt.  Rounding to nearest can round this down to 0
> +	 * for large shunt resistors (large max_curr_ma denominator), which would
> +	 * make the calibration division below and the pwr_lsb_uw division in
> +	 * tmp51x_set_value() divide by zero.
> +	 */
> +	data->curr_lsb_ua = DIV_ROUND_UP_ULL(max_curr_ma * MILLI, 32767);
>   	data->pwr_lsb_uw = 20 * data->curr_lsb_ua;
>   
>   	div = DIV_ROUND_CLOSEST_ULL(data->curr_lsb_ua * data->shunt_uohms, MICRO);

