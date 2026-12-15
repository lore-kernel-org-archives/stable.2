Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304826;
	b=5PZfywgXJwhoXV63NiUOhawpggUCmTwIv7Bdx7MHg+2ihDgKuTNHSY2Fsm8wEFgp5/Xi
	 J4npmkhN+WOoDmRKXRtyda6Iddgpb0ZVVEnWadkRXQ0wuV0ufBB5UttBHpN6aR13o19Pj
	 UfrKSIjfzbK/wy2zEeOPhO8bjS+V4ZGpEuffggqYGLRfMr2PvDoXnicL+00vFZwrSb78T
	 fGSFi/3X8i+/JSo1DsV741jEoT9vN5e8+zuQNVJLOBkLN6tI7QQSAxPWpSXkEednLxQFs
	 rk+n+F8Z5lUDDo12M4GqwtoFq1M1GtmNAbKp3c75xwGyxbYO2oN9/WmkGWY/UsmxAIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304826;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oZv7HxF3g0RdfQBnRAKbZSaeE8zRIsSWbbUsQ6ysEjI=;
	b=pYgDhOP4+UddySvaoxPRRTIfX13SyQpo91hxtkGKKqcHZ1Cn3JpQkpcvW2KNkkwLkeDI
	 k0d5zXX6+fCvwA8zhi7lfbEHkJynt8IViNNHdjNxLEVPS6L5UIdVbi3TkBmcEPexotO04
	 R1vwuIWWlZzWfAYxy76ujIf0kDHIIT+rY74wYj0QDx7KZ6Dd0tSiMlnCMc2bUCzbDEjsr
	 t7doxean4Ke7Y19njgGMLaMdpVh23TSD8/0MewqiLTL7PTfPj+UZIBUczQnJNC0lTRGZ1
	 8QrcBlaeHX1LzWqrA5vweXXhnDlMu+3HsBCZbU2BhhnB8hxUAtLM77929quT8AUkQQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NcRka7Ic;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dUTbu88p;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3141C606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 03:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3141C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NcRka7Ic;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dUTbu88p
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3G4FJ2170139
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 03:20:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oZv7HxF3g0RdfQBnRAKbZSaeE8zRIsSWbbUsQ6ysEjI=; b=NcRka7Icpd8xGs+m
	tKB4DWAZUsK7WkLQ/+bIAquN8prU/d+cJ2OlMK3wnLXPdbaMfvdh7PT9HcbgPE92
	Mer7+jJRHpIHSnqtjXMJFHVLATDnQ6ns15W2wda9Dm9EUuskKTwnrgu9iCALKfIa
	+KQpShsNSKkzLKuy9mbwHkQXoZPK5zA/+FFcX+Z2BzhLw+IdxoXgxsI+iCD5IABp
	s/KJ2dSmiAb4Z+ysXqfT7aEokV+dhZ2ddv3+oravMjkQUuRuj3ixgLHbbCcgKFGT
	8WSpVCQXAGKxhT1nWXqeANY5TwHfBEfMXRTQUqXZkMvMJI1LdBiFrri3KunG1Vyw
	v2k/nA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvja86rw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 03:20:25 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2f375c5ecso236536b3a.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 19:20:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797304825; x=1797909625; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oZv7HxF3g0RdfQBnRAKbZSaeE8zRIsSWbbUsQ6ysEjI=;
        b=dUTbu88pry/LSjtMInOzABD+MwN8RcKDXgOO8JTj3IsUzZvh/fRv1jf3K2LePzWULC
         eOdQi0Mz8sUEfn0qagUt3FNfohll9G16ppHEoE0omGwR9YUlPn5YmaNzMOlStVUSC0Id
         tMBEWFP9GjXWw7euSbKiI5Sa53PoWX+oZkIh0ZB9nNOkNkUp37XAh+7GrpKNrSM3I+Gg
         7gevEX2WGMSqCfdd2BhSP3fDrvIWXOOZjTCausllJWub78418SfS9jMxTeBqGyup6Wak
         j3BgzE7bhj8YnIwnyrkPDX8MIKAil9pUWRn7CeDJC0izAj6BfLSF0MZvUZV8v6DUB2M+
         u8bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797304825; x=1797909625;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oZv7HxF3g0RdfQBnRAKbZSaeE8zRIsSWbbUsQ6ysEjI=;
        b=fkdTFwZa2w0X1Be3P//LYNe4PgHoO8/dBeEHwCceMNIby/OeCqCRzEK/QsEMalMuIY
         A46LJkNsaIzCRq73wpoREV7DeNldEyXmB3TtGBeSPBvSIIP5/bYcOsNPgzqv6Cmmlny6
         IW9WSJkuuZLVubyN4zfEmz5KYfni/a72FlDNHbqgJmBPeilHMtWITsiLRU4Xi7tmdkPk
         mymSKmPgSOAxVWYbR4gmYYUFAqN/bTOYBtWoOXCeI2ij/tMsbVzbjIQweA0WhmeuL0ai
         2MwIJoX4caIlH3TiaX36FK1G8iU2Vmi4ztaBVEU3AD8pjGOJisfIt/auWx1NFBB+HoIu
         fdKQ==
X-Forwarded-Encrypted: i=1; AL+hErHe3N7zJCPtKo8bvt/kzghjBaBSUdxL+A31KQN2TTRn9Mrjc+yIQBfLTz7xWmoBsWBCLvfBjCQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeEqHfjVBJCf4DSvrT21yVVfKignuigUIt3gLkfwgtaFqe830t
	H6aiXCwYT6IHdUzMGJLvqmAH1DgCQfBL5/IgZHbPrpN7QEOSDg22UyXhBebdnwgxtuNVv/mzuBo
	IFBLZP0ZI68g/vFraka5ot1FI7bWgGR0yyjb0C+nGRZnVgvh5FBx0N+U7QkY=
X-Gm-Gg: AZFdTZdCW8No3GVLyJs7LQQkc53LPgaM9qXkcEPCV1zB4CwndZkfOSrdSs/or6SOZKg
	HFuc3Z34XUbpHFLIpTPounjdNfzh7qL7xVBh97hRuFIHK2zFSVhlGzGJ8Mub42RZ0aLtJ9oHsKP
	0dgN5xNPGmUyG+TFWLn8vBWKf1whzITCKuSN+7Oceepf0J1SMEut6fqUrw0wt2CQr1ZSVFgQ8zj
	aSax6U7PKIdIE4FlTN0XG7LB+jaRT0SZjlMQBeKqr7rj3Gc5hzJ8uaiA7IZADEw/wAqYbjuuTdo
	clwtWPhKgPfHoTd6OqBniOD42DIxwGqxe7u5Y6qdVVGk+TzuElH4q5yllG01hi+cf8gfraF+1is
	lxvR+iPyEpP5D8lLq7ZZDByq79O17pQSAXCqGsSt//81RGCcAp5mf5hLn6uy9/G7qaSTGvUMtGJ
	XZJGfedw0tYm5ze27AMu/bchg=
X-Received: by 2002:a05:6a00:9086:b0:8e0:6731:e67c with SMTP id d2e1a72fcca58-8e9ebd6b6aemr6680017b3a.53.1797304824386;
        Mon, 14 Dec 2026 19:20:24 -0800 (PST)
X-Received: by 2002:a05:6a00:9086:b0:8e0:6731:e67c with SMTP id d2e1a72fcca58-8e9ebd6b6aemr6679972b3a.53.1797304823823;
        Mon, 14 Dec 2026 19:20:23 -0800 (PST)
Received: from [10.133.33.69] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9176sm323373b3a.33.2026.12.14.19.20.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 19:20:23 -0800 (PST)
Message-ID: <9b5afc39-2646-40ad-a7c6-f2b7d4ab51cc@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:20:13 +0800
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
Subject: Re: [PATCH v5 6/7] arm_mpam: Add support for memory controller MSC on
 DT platforms
To: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Ben Horgan
 <ben.horgan@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Catalin Marinas
 <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu
 <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>
Cc: Yin Li <yin.li@oss.qualcomm.com>, Andre Przywara
 <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>,
        stable@vger.kernel.org, kernel test robot <lkp@intel.com>,
        Jinjie Ruan <ruanjinjie@huawei.com>
References: <20261109-mpam-resctrl-dt-knp-support-v5-0-150335a79381@oss.qualcomm.com>
 <20261109-mpam-resctrl-dt-knp-support-v5-6-150335a79381@oss.qualcomm.com>
 <sashiko-outbox-204865@kernel.org>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-204865@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxMiBTYWx0ZWRfXwBuMrtqKjSXE
 uHuNK7NB+qqMllhpEdMYnmY2j5cx+lT1amLdhQkAlOY1ZKxckpv9CkqptXoFu9Spz+WMMvMQw4o
 S9Z0KjqE4OSaymHsXRnTsLLsYD6up4A=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b20b1f9 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=Ikd4Dj_1AAAA:8 a=TED3ti3UH-zkKlKHQGEA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: RCHZkElSbQ2bLLCz8_yUBnydJ7PUKleh
X-Proofpoint-GUID: RCHZkElSbQ2bLLCz8_yUBnydJ7PUKleh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxMiBTYWx0ZWRfX3L3bzLiscBgk
 CRmVHoelADdIPhKpldHNaQUu2glnc0JReLCzgrtUzXWXHNprcT2KgECXgY0nkVpPENZFReAxYpX
 wmJ9Nu/iW68fM1NTdGtGb589gPcoCNsSzYYuIxHvYmLGIod9z8F7cU7I4HAs5lgeelylyuQ9Qdc
 vPbIEcmRhhFiOTjbnaDO0oB0O2m4mXoqu2L4zvMe+xfAbgjgp4O7Nk4zlUt4DiJjF4wXg1R4KKA
 MIiVHeaCdl+1v8gyX46/nOwNHSHdsvxdq3pNvolffb7Cx3Dvx9atiLFoSeVghmg59v30zB1UmCa
 rLsrS3urTV9gNB8EyMgfXNgmU2xexmB3jhkXtaYWIr94JrZubnqbvx7OY2vgMJ6BLu+NU9Q5N4c
 +61SQn6Vy3RAgDGoCIV7ziaj+gCjVrFiFP2A21hAlRXRrS9ygD5jo+H1SRgvPiZYl7AAPG3suxb
 YGnWfrn+fLXRBjdBJiA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150012



On 11/9/2026 7:20 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] arm_mpam: invalid compatible memory parent check in
>    update_msc_accessibility()
> - [High] arm_mpam: vMSC collision in mpam_vmsc_find() for DT memory MSCs
> - [Medium] arm_mpam: mpam_dt_parse_resource() ignores memory phandle
>    target node
> - [Low] arm_mpam: undocumented arm,mpam-memory parsing in
>    mpam_dt_parse_resource()
> --
> 

The v6 drops the undocumented arm,mpam-memory phandle path, so the 
ignored target is no longer an issue. Memory-controller MSCs are 
supported only as direct children of the DT root, as shown in the 
binding example.

The vMSC collision will not be fixed in this series.

Thanks,
Yin

> commit 76edb90c680c1ae30161829584d4c65a841ea202
> Author: Shanker Donthineni <sdonthineni@nvidia.com>
> 
> arm_mpam: Add support for memory controller MSC on DT platforms
> 
> This commit adds Device Tree discovery support for memory-controller MSCs,
> deriving the component ID from the NUMA node and marking MSCs under a memory
> parent node as accessible from all CPUs.
> 
>> diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
>> index 78caa8ae13490..e0ac6ef83d6e7 100644
>> --- a/drivers/resctrl/mpam_devices.c
>> +++ b/drivers/resctrl/mpam_devices.c
>> @@ -365,10 +365,12 @@ static int mpam_dt_parse_resource(struct mpam_msc *msc, struct device_node *np,
>>   				  u8 ris_idx)
>>   {
>>   	int err = 0;
>> -	u32 level = 0;
>> -	u32 cache_id;
>> +	u32 class_id = 0;
>> +	u32 component_id = 0;
>>   	struct device *dev = &msc->pdev->dev;
>> +	enum mpam_class_types type = MPAM_CLASS_UNKNOWN;
>>   	struct device_node *cache __free(device_node) = NULL;
>> +	struct device_node *memory __free(device_node) = NULL;
>>   	struct device_node *parent __free(device_node) = of_get_parent(np);
>>   
>>   	if (of_device_is_compatible(np, "arm,mpam-cache")) {
>> @@ -377,27 +379,47 @@ static int mpam_dt_parse_resource(struct mpam_msc *msc, struct device_node *np,
>>   			dev_err_once(dev, "Failed to read phandle\n");
>>   			return -EINVAL;
>>   		}
>> +		type = MPAM_CLASS_CACHE;
>> +
>>   	} else if (of_device_is_compatible(parent, "cache")) {
>>   		cache = of_node_get(parent);
>> +		type = MPAM_CLASS_CACHE;
>> +	} else if (of_device_is_compatible(np, "arm,mpam-memory")) {
>> +		memory = of_parse_phandle(np, "arm,mpam-device", 0);
>> +		if (!memory) {
>> +			dev_err_once(dev, "Failed to read phandle\n");
>> +			return -EINVAL;
>> +		}
>> +		type = MPAM_CLASS_MEMORY;
> 
> [Severity: Low]
> Is this arm,mpam-memory branch dead code?
> Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml only documents the
> arm,mpam-msc and arm,mpam-memory-controller-msc compatible strings and does
> not define arm,mpam-memory or the arm,mpam-device phandle property, and there
> are no in-tree Device Tree users of memory-controller MSCs in this series.
> 
>> +	} else if (of_device_is_compatible(np, "arm,mpam-memory-controller-msc")) {
>> +		type = MPAM_CLASS_MEMORY;
>>   	} else {
>> -		/* For now, only caches are supported */
>> -		cache = NULL;
>> -		return err;
>> -	}
>> -
>> -	err = of_property_read_u32(cache, "cache-level", &level);
>> -	if (err) {
>> -		dev_err_once(dev, "Failed to read cache-level\n");
>> +		/*
>> +		 * For now, only caches and memory controllers are
>> +		 * supported.
>> +		 */
>>   		return err;
>>   	}
>>   
>> -	cache_id = cache_of_calculate_id(cache);
>> -	if (cache_id == ~0U) {
>> -		dev_err_once(dev, "Failed to calculate cache-id\n");
>> -		return -ENOENT;
>> +	/* Determine the class and component ids, based on type. */
>> +	if (type == MPAM_CLASS_CACHE) {
>> +		err = of_property_read_u32(cache, "cache-level", &class_id);
>> +		if (err) {
>> +			dev_err_once(dev, "Failed to read cache-level\n");
>> +			return err;
>> +		}
>> +		component_id = cache_of_calculate_id(cache);
>> +		if (component_id == ~0U) {
>> +			dev_err_once(dev, "Failed to calculate cache-id\n");
>> +			return -ENOENT;
>> +		}
>> +	} else if (type == MPAM_CLASS_MEMORY) {
>> +		err = of_node_to_nid(np);
>> +		component_id = (err == NUMA_NO_NODE) ? 0 : err;
>> +		class_id = MPAM_CLASS_ID_DEFAULT;
>>   	}
> 
> [Severity: Medium]
> When np is compatible with "arm,mpam-memory", does calling of_node_to_nid(np)
> ignore the target memory node resolved from the "arm,mpam-device" phandle?
> 
> The phandle target is stored in memory, but memory is never read afterwards.
> Because numa-node-id is on the referenced memory node rather than on np,
> of_node_to_nid(np) assigns the wrong component_id (falling back to 0 or to the
> parent MSC's node ID when multiple RIS child nodes point at different NUMA
> memory nodes).  Passing memory ? memory : np to of_node_to_nid() would query
> the referenced node when present.
> 
>>   
>> -	return mpam_ris_create(msc, ris_idx, MPAM_CLASS_CACHE, level, cache_id);
>> +	return mpam_ris_create(msc, ris_idx, type, class_id, component_id);
>>   }
> 
> [Severity: High]
> When a Device Tree platform has more than one memory-controller MSC on the
> same NUMA node (or when NUMA is disabled), will mpam_ris_create() attach every
> MSC's RIS to the first MSC's vMSC?
> 
> For all Device Tree platform devices, pdev->id is PLATFORM_DEVID_NONE (-1), so
> do_mpam_msc_drv_probe() sets msc->id = -1 on every MSC.  Because all
> MPAM_CLASS_MEMORY resources on the same node get class_id =
> MPAM_CLASS_ID_DEFAULT and the same component_id, they share one
> mpam_component, where mpam_vmsc_find() matches by msc->id:
> 
> drivers/resctrl/mpam_devices.c:mpam_vmsc_find() {
> 	list_for_each_entry(vmsc, &comp->vmsc, comp_list) {
> 		if (vmsc->msc->id == msc->id)
> 			return vmsc;
> 	}
> }
> 
> Since vmsc->msc->id == msc->id evaluates (-1 == -1), every subsequent memory
> MSC on that node reuses the first MSC's vMSC.  During mpam_msc_hw_probe(),
> mpam_ris_hw_probe() then resolves msc = ris->vmsc->msc to the first MSC while
> holding the second MSC's probe_lock and part_sel_lock, triggering lockdep
> assertions and performing unserialized MMIO accesses on the first MSC while
> leaving the remaining memory MSCs unprobed and unconfigured.  Matching
> vmsc->msc == msc in mpam_vmsc_find() (or assigning each DT MSC a unique ID)
> would keep each MSC in its own vMSC.
> 
>> @@ -2574,6 +2596,8 @@ static void update_msc_accessibility(struct mpam_msc *msc)
>>   	} else {
>>   		if (of_device_is_compatible(parent, "cache"))
>>   			get_cpumask_from_cache(parent, &msc->accessibility);
>> +		else if (of_device_is_compatible(parent, "memory"))
>> +			cpumask_copy(&msc->accessibility, cpu_possible_mask);
>>   		else
>>   			dev_err_once(dev, "Cannot determine accessibility of MSC.\n");
>>   	}
> 
> [Severity: High]
> Can update_msc_accessibility() ever succeed for a non-root memory-controller
> MSC with of_device_is_compatible(parent, "memory")?
> 
> Standard Device Tree memory nodes use device_type = "memory" rather than
> compatible = "memory", and MMIO memory-controller MSC nodes live under bus
> nodes (such as simple-bus) or memory-controller nodes rather than of_root.
> For those nodes, parent != of_root and of_device_is_compatible(parent,
> "memory") is false, leaving msc->accessibility empty and causing
> do_mpam_msc_drv_probe() to fail with -EINVAL.
> 
> Conversely, if an MSC node were placed under a parent with compatible =
> "memory", neither of_platform_default_populate() nor
> mpam_dt_create_foundling_msc() (which only iterates over compatible = "cache"
> nodes) would create a platform_device for it, even though mpam_dt_count_msc()
> counts it in fw_num_msc, preventing MPAM from ever enabling.  In addition,
> mpam_dt_parse_resource() only checks of_device_is_compatible(parent, "cache")
> and does not handle a memory parent.
> 

-- 
Thx and BRs,
Yin

