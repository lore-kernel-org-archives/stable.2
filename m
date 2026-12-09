Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808410;
	b=1hGcm0F7yvsnDjRCMZBvfcOyCwS9G7YdcYKA7YTiFzm/aYWzjsoTECq0md6OWPpW1km0
	 pyxyqWRt00XbX4cF1Fdhb3YYJTfQ9SHXpPZx82tWDBlw4J4Tevpn12TrUEnJ+4cwyn2jd
	 9yPC1XBdUKKh6JMnJao/PLyHrF79noi6zkxitzeevu6/ee6cm3qHbz5NYl+gMYOOcCPWb
	 a0k08PJjtA8HreflmpFsgZf6bmQ0mmbMkqBAW2sKJsCrTicOyqNdQocqbQ7fr41i60Zj2
	 qxivSCdbkfAs10r33H+sstm7jTqvMN9/4udrdXB2E/+CBUGU2csCIsAYa4lZeabLqrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808410;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GzeL02bLhTdF6ulo0Iz53lZV9OQ/FGo87rIRhCKJALk=;
	b=YLPBiXQBkDg1eiy0bKu6K/z7u480ErVjrTx4zAczmm3EhpTza7DWBH0hmOyEyOLJHQx+
	 P/gboLC9DGSe6/ZZgLrds3hVjqQ5b3Ryb2IcDLr2Bw2YNYZQwA/x8RnnpPGXQo7rQ6FKd
	 jNTl2tparqUrLTfpp3/G3rg1kbGdRWr5yMJL+6nVT3wchtbrngX7r2xE+t9BRVw24Wyvf
	 5A3SDOVeiTx8rFipBfI7P294kv6jfA3/r8GB0/iSKpdyf13O7J4cLaVXaQTsovrcQIzLA
	 CATPlyZ8Z9xXiWkVsiYq4A/PDvgxHKGCj5C6OKGUE4WvG4lncHnlbY32C9NEJX08spg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rrj3VuCL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JL5bsdfZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B893F606A33A
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 09:26:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B893F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rrj3VuCL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JL5bsdfZ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aqgg2697842
	for <stable@vger.kernel.org>; Wed, 9 Dec 2026 09:26:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GzeL02bLhTdF6ulo0Iz53lZV9OQ/FGo87rIRhCKJALk=; b=Rrj3VuCL9ml5rCpj
	pJo1h/yxt7bbsyNW3niUqUIZoNX5oqdnbvGb4R53CRmS4cQW2aHYrJ/fRTRWLBcE
	iJn6EmBQCepm88FBb4UlEldrYSh2gpTVfCj0+zMAgJrPSnglP9FLrYIfBdyVshtk
	w4iEt7CQisfloH5VQfqJ3N1wvqHMVSW85wPP082CEcXyOwsq9/TgQ11PChdmq8cw
	pePa2XDSLwchM3YKvISkBtr7PBltPtFsda41DZSa/BJGT6GhLr+XkWAHn3/VI8KH
	Oj2Kq1gF0ECWa58TVUnie8IQzCa9j5Ojlyjjn66nG/+jJ306DxAzTmwTi2m2g9Jl
	3y338A==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173rrm1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 09 Dec 2026 09:26:48 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f052777c7cso12696325ad.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 01:26:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808407; x=1797413207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GzeL02bLhTdF6ulo0Iz53lZV9OQ/FGo87rIRhCKJALk=;
        b=JL5bsdfZGxXscI30V90G5nNCj9BbQ27wusI5Nd0TEQBjnPmMsEIbIjSDQZff/lplKS
         JpaefLJRBNVd8AskaipwR2/17LoSc0OGbYdDkz7m/uQ5v/GdHpii2bUZ18TOenzGKFHW
         R3qC0OT3TS5TcpyWFdVwODig5CNUT+CNTygbmqucJfh4fjX3iTPihMP/QILlEyfMGQbs
         65kS2oexRZdbeSYnLi/fFkkh3v2xmipj3T2HczAi2PssUABTGYaSJKovF3zmr+kIUvM2
         VpQoUQADY2q2VVIlFqVh1LlIPbkq02XJyS/oo8LBUJjXQSnZYWn8NyxxzNskclt14j+7
         OqsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808407; x=1797413207;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GzeL02bLhTdF6ulo0Iz53lZV9OQ/FGo87rIRhCKJALk=;
        b=rap7GowK3A0czHLquDQ5CxSqMe77rnRt1eJd3bYwZFrYLMqsCCCgTMB/OuTXtmvwbF
         24NEhjVnvfirVNGiO1pgCg+jMeaDQNMiUA94ZwNrd9f8x+NqaNOvGplRp0UVpOrgml2L
         j9QjjSzhjRJXpLp9v9b6R0/yjQxBSE0xBaYS4TaPXwaia7DXtnU7mGIIazq9I84sxXtC
         25zXFiiStdV3ML3NovFXeoDhLP5qHLPB97BGn9KdDRqOSPAAVn4NrosIqL8AIhKYB7bi
         kz7fyYCGUws2h/ZDHKRm1U+OyAA4cgfeaMW8KJsXVHi7amAfCNV+v8u9Kma5/x2yHNTG
         WWXA==
X-Forwarded-Encrypted: i=1; AL+hErEQF5OhJ7SbUiEKdokzzq0cQEUcbClp45jtGMNGOzIWdY1U7uKU3maXS52Byfpk3W0eJNI8jkY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHf5/+el9+oPUYsRwxJSogDA/9uisGzd+RsmXielGVGZ1H1/gZ
	PJn4I8GtzPp4cXMfmpVGdoEf7T4ReTebM++ZXQQXgoL15C7+J9nJrGTj72q2RwgEZM9aI9cZAx9
	XPWuXoGwjl35T0WJ+HXwArtPdG/dVutPT5EXW+rrR8HMaZ7AcPanBnvBIGvo=
X-Gm-Gg: AZFdTZffVyU5NYGw6hHq02jtFOkeqO5O2Csn/TR93iCqW8VNEPfVcWLgnZnyPrsf2tg
	GmiE8u0p4TouatY1JXpKIDbXT279I5BFUXfyyjuw2pm70Z2wV3uD0/hCI8fvlDWrJkZ9+pOZi0l
	MdTlLHlDAxogcuoXQAvSkaM558yoLM2iigbQWxl+OMSVlriud4WHEuzET/ba2OWoEvIyeAZ0gO0
	aHo7PwNGcWg+oj+1u0lMElD+1jvNKSwzVIDeggozZX6whWTJBkvWMCGFQcHYvQ2uU3s6Get3HUI
	lwmUs4iAl60stmHKZaygxwaZjftkh4EoP5ppiD2Lb11WqqYTc9AP8C9N8tc2ieiws8FPQ/KRMSH
	UzmotVjZxf2WUj3MnJUj9jePg9+WSt7WJhuImYABbRjsKD71Kaon4aKUaQ2IfQ2Iz3HU=
X-Received: by 2002:a17:903:2f0c:b0:2e9:660a:7944 with SMTP id d9443c01a7336-2f42c5565f4mr22130075ad.58.1796808407435;
        Wed, 09 Dec 2026 01:26:47 -0800 (PST)
X-Received: by 2002:a17:903:2f0c:b0:2e9:660a:7944 with SMTP id d9443c01a7336-2f42c5565f4mr22129695ad.58.1796808406917;
        Wed, 09 Dec 2026 01:26:46 -0800 (PST)
Received: from [10.64.69.165] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f3b31sm12062455ad.60.2026.12.09.01.26.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:26:46 -0800 (PST)
Message-ID: <d5bf1890-1b43-4008-a9d9-b646b01ca8c9@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:26:35 +0800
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
Subject: Re: [PATCH v5 1/7] arm_mpam: Fix the RIS index range check in
 mpam_ris_create_locked
To: Ben Horgan <ben.horgan@arm.com>, James Morse <james.morse@arm.com>,
        Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu
 <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>
Cc: Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini
 <fustini@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>,
        stable@vger.kernel.org
References: <20261109-mpam-resctrl-dt-knp-support-v5-0-150335a79381@oss.qualcomm.com>
 <20261109-mpam-resctrl-dt-knp-support-v5-1-150335a79381@oss.qualcomm.com>
 <1b7cbefe-9b93-465d-a116-ea91649747ca@arm.com>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <1b7cbefe-9b93-465d-a116-ea91649747ca@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: FFpoMmqwUZw5V8nZ4J2EASt6vJoURq40
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b191ed8 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=-jf5B0n1RJ56b120GPgA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfXy2BY9LMmK87y
 hkrSidrZPLDUr9ZlzkMlhAl4O/mJ2pqUt9NiWYMGyNIkgtxCCH0nOU1mX288Q2tuo2w9W1n5MrF
 7YFAYcwwZUS7Noou8H5Jef7u8plILkc=
X-Proofpoint-ORIG-GUID: FFpoMmqwUZw5V8nZ4J2EASt6vJoURq40
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX9sg4bZEtT+bd
 glHcqZFkRmwyD+8yG6VaY4x623Ho122nOahd4MCbHwYN40iFM8VQybbJ6uTDig1nBkUJF4751PZ
 FssdK591Xz39/SDOkuEVZKT+ICZggfY20DRdz3sKm4O2xagMGX8DehtX0hv09L65ySkePX8bSxI
 0iA7E2nB2By0VJYm7g42H326bnrUo4ga48M7SfMWv3n8MFy+dfMpD0M1CJhI+fe2akzagkP0EmP
 s9h57nraklSmTgU0Ss1lLtmLLmK6apGP2Xr4UGUo+XwH4egLnJZjnL1cg67oRcQJy6a4TTbjVc0
 xFifWaTWMN0biY3x8lnkdXAzjq9VBXjMEqJ6jTV5hR/DWjQqtj1RUKNpv7QWYnCPVz8Rt7RuYzv
 ba0+x/NTyZOHqKidC7LjaJHcP2Zx/zullOzkRRBW4BOOOL3VrylOkN6c10VhbrrqFuETojnmlVK
 QA/43xOVFyud0BPoXvA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090034



On 12/9/2026 12:39 AM, Ben Horgan wrote:
> Hi Yin,
> 
> On 09/11/2026 10:05, Yin Li wrote:
>> The RIS selector field is defined as MPAMCFG_PART_SEL_RIS (bits 27:24),
>> which is 4 bits wide and gives valid indices 0..15. MPAM_MSC_MAX_NUM_RIS
>> is defined as 16, so the check should use >= to reject index 16 and
>> above. The previous > check incorrectly accepted index 16 as valid.
>>
>> Fixes: 01fb4b822472 ("arm_mpam: Add the class and component structures for firmware described ris")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
>> Reviewed-by: Andre Przywara <andre.przywara@arm.com>
>> Reviewed-by: Ben Horgan <ben.horgan@arm.com>
>> Reviewed-by: Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>
> 
> I've passed this patch on to the arm64 maintainers and asked them to pick it up. [1]
> 
> [1] https://lore.kernel.org/linux-arm-kernel/20261208163130.1840164-1-ben.horgan@arm.com/
> 

Hi Ben,

Thank you for picking up the two fixes!
Looking forward to the remaining patches being reviewed.

Thanks,
Yin

> Thanks,
> 
> Ben
> 

-- 
Thx and BRs,
Yin

