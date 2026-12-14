Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272436;
	b=qPUNM6kyFxwLShcl5BCzZe74aAPem1alMb4ML9WO/HBVhmQRRaHJuxQF02acF17kaX/K
	 48ieg/lIONpCn4O6rwmCdoddy6L7PTuMvxxATGPI3naw7u+sRlOoO3MgpsAe54l9Bkkkt
	 ktHQVQhNQf0O4Ux/hhhi2WgqIKLVF1/mqf08xpY3bxp0S2xQyK4biG48r61azPJ3WSh+w
	 aRQDpJoilhZlavYOCFy3kmr5bx9U0NSYqdD+tyUQNGNqtreDT44GlzDLL7HRQQKNxQb44
	 b/8pi6xSmiJSzIjiQdkzCBV01zNDVAmo2H0MP0EyW26SSrSV8eIJO43SujKgU32DNAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272436;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aqG0UFCIKAfcwem/dkmDosHQrEM9zyz307K6+V74YVk=;
	b=4ZMV8NilNiBtJJex8nvzYx9pa4nDsu6eQOT45g7FH/VXa7orIUBjvAbQ/e9v2byeYSyr
	 0oO6axSI0AbV5I2VeHOQslExBPIT7TqKeogfCc77p+ynCUDp6nV5nXQrj0dM6jpwHGk2S
	 hB+99nmC7i4gAq+1z2jGuGVIY11vbh9Noo1ed+ENfQbuFXpAavLUgEAG0hG/576Ea8JBd
	 nzD8+p0PrC8ybDPS/ncb7W/cVWcbqqgnICvPF16QOiBC/wHrRXJt7Et94ZU5CODZELh6f
	 BGsSI6NXFd+E0xBvqn03UV4ONcRW2xwxt2Bv5pTXcHmYK+IEIYlKDDYDMDep8UohiGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D7elxexY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jZUMx7h0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F5C606A321
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 18:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6F5C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D7elxexY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jZUMx7h0
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGBCde1748251
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 18:20:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aqG0UFCIKAfcwem/dkmDosHQrEM9zyz307K6+V74YVk=; b=D7elxexYW0dwLBdR
	h722ecVuhoaFi5X/oSgx2jsxsU1HnWYkf6DZVsKyK1Lc0cEuJoM0GA0SsVC+zlMl
	OI42cRYrSnQsBOyOPKdO1ai+5gAhSYDOOg0Wgk/3tu9PgMrDXOM2LUgvsPhycVCo
	+F59+S0PEX8HlQ4ymak5p/TssUA/YQ+sk1QAYGtSEGOTJoUNEKo7Br8yDLPsBDwv
	/xjLlZ8xVBKglTjhUvloTnzeyhInc/qpl2cwvyrQvJzU5agSHyEbkCxjouPYVQLU
	CD1J7sfmC7CXWorCA2VQaKr4WLmFUPQu2KmXY4HxipdKeJN8zFUyqpMU8UifgQx8
	9qKxPw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gsr4g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 18:20:35 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a3ad5fcb9so169878eec.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:20:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797272434; x=1797877234; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aqG0UFCIKAfcwem/dkmDosHQrEM9zyz307K6+V74YVk=;
        b=jZUMx7h00HZKLrMeX0LWdzB5f8u/MK8MPwvu4vUUP2Z8GGTaYDEP7QKCiebrbfzHru
         NSDvZ8KloRjMkUMOjE30fVg/vSATQj/f/FQgX6dONKt1hzjZqrNUOkO1YNCW0jTxKbYo
         esceFJUDYtzygOeqMglhlHpI0iZE+YsMCK2ltzSe6mSw9XGwy65/7Uhg3S2vL7Xbbm5C
         JM+CMdDZkMZfHHagJv0R0O4oEiY/tMfujJ2IP6O0XW3h/9MMWB2LMqKEoYHjMb6/tR5K
         ObiFVpEOeIKfdt6eIAP6SOe7J3Lu0m9txz3O5/lTNzXmOD9TmZkV56vxf1tlyv3DrTSD
         rNgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272434; x=1797877234;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aqG0UFCIKAfcwem/dkmDosHQrEM9zyz307K6+V74YVk=;
        b=jzl8Bfwl14518cIHwxhoYAqXcJ+o0BMdPZMQZZC5150MTvlEAbqPl54foD/Ik1rZLs
         sfubySUXbYX2yQWewC+gjh5tZJrWE93FBlZFcUhoZMcoXaYJm5ZvejY6dEEpKxKlhZeF
         jblmcnyDDKStxmEYNEaK/IWxX1vK/kSg+3US+HNVYndgBnK0qKNXgGBYtimQBBErRfRa
         v9IUQDqP58Wtg91DhHf88yfXT12X13NVsR3AgtawiWb231o2PYL7lkLpQ1n/NwvlYg+z
         g5VfaEpSjuGVX2txpZXjqq0HszdNYk+YwPejV3/x1gfqRTecBN+t8P8My+/Wps6S+nHm
         TY4A==
X-Forwarded-Encrypted: i=1; AL+hErE4ZKrzU5Yj7VYzISgXFT6VqAIcgnPlyg5n5OwUI6WUU9hbBMbpdKW5fQu7WOlHroYnxqoWmTU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOG+sOlejvwjxwkW/UrK/BK1NSSACX4Y2Ee9iRY1dVyyuGoltm
	FBytWG8JFGO1hbLJBj5USYfScogAO2fTu/fhbSLQFWjutMS3ifAj0TBRlNM3YLhM1BKfRO6/6no
	cs28b8bUkXpVpA+gK1+si6KUWLbcMC1uCb61td+eRJb2RXaGwViDd812N/2I=
X-Gm-Gg: AZFdTZdOORrqltSRGh5/jYOm5wCscQbeoB+/Lk/REWv+MDzBoRFUOv8zx6KWMGRtlOJ
	o/EF1PBYZjc0fQKLVwgv8OfRF4QTorq4crDTh8jNklQEt0Er73fVLMzMozxhDIWXV2x9F3QuyBP
	2UmGQtAclOm4/sDPNCFI9Cz98P1mFEBR/ARSP+pn34YLEkZnM1CN56mDhbXpcvWXFpcX402fb4N
	FWYYEVUhkuDxwQ3h9zEtoorKrXixAW165b0XkKpYoMxKo/KegdgLczz4QxAkMTPiP0+deEeLxDq
	SktkXnZnvNyyWa5zrzYjCzbhYhDaznULBgWo/QiOJdzsf/YsuIm/Y/nE/6ssw5X1BWOQDN+T0bq
	sv41MolnrRTAwstQ73fHX5Yc4i6OphvDjs7LPFl3za9WihxfmYG8RzuFnLzAOuf7cjzgfhNDyw+
	BzaVNRaW6poOsdFOH/qnFI5j5RaQiK
X-Received: by 2002:a05:693c:3942:b0:389:abd8:9f87 with SMTP id 5a478bee46e88-389fc956fc1mr8663051eec.29.1797272433800;
        Mon, 14 Dec 2026 10:20:33 -0800 (PST)
X-Received: by 2002:a05:693c:3942:b0:389:abd8:9f87 with SMTP id 5a478bee46e88-389fc956fc1mr8662987eec.29.1797272432994;
        Mon, 14 Dec 2026 10:20:32 -0800 (PST)
Received: from [10.62.37.63] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7736b59sm28915401eec.29.2026.12.14.10.20.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 10:20:32 -0800 (PST)
Message-ID: <0857c91d-6145-4feb-8df8-b9d87e9fdbac@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:20:32 -0800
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
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
References: <20261211-cci-rpm-fixes-v2-0-e8a9a20df636@oss.qualcomm.com>
 <20261211-cci-rpm-fixes-v2-1-e8a9a20df636@oss.qualcomm.com>
 <867b195c-81f4-4abd-b8c0-ab33704f77d1@oss.qualcomm.com>
 <CAFEp6-0sj6W-vgyTL4jJ-1FPe+D-kzFhYgCR_=fUr_KEBJvFTg@mail.gmail.com>
Content-Language: en-US
From: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
In-Reply-To: <CAFEp6-0sj6W-vgyTL4jJ-1FPe+D-kzFhYgCR_=fUr_KEBJvFTg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MiBTYWx0ZWRfX0l6n2t1dROeF
 4b3xm+yxJ+KOLf8dXeaJbr0ydWczEAm2YlIyL1Ry9AyZbdsfZBt4HqttN7Rsu5OnennpW3YfE86
 Ktz9F0LEdUvRCxU/KX0O6nY/wCAaPTcT/EAeKRFCKetbzn3sgvnjj1Z6Cz/qgc3q9GuA/Oiw3w5
 gBkzZzDpQxNJ5jdzisyAAU99g6cIFUYMXNNzFF3ZVN9z99B4aKFnyBnFgtgDZY/0Bi4lPIiuXmR
 oxaklx8Kd9S2CV4ji2JAZWyA9H7FpVXmeJ72/Dq91cOQyb7e7fGCaQEESHaK0f4I6CftxuyDLHE
 EDgzanqPqSZ8IT0+8uK/i4j/ERGps5ED0gP9vKUuMQJARJE9UtUGN5r1ou8BgRzkt/yvMs2Ck8k
 KEQdWTWmSwmWOiJd40/+/N4/NpWfQzu3NHm4+WDA+BSASJgAHpkjCPMNTmvCNZZYtkId8HJpbLp
 u5O2fnrO6+xiUjuuleA==
X-Proofpoint-GUID: FBSvXrkyNcJ75dYFltc6z5YG02hBmty-
X-Proofpoint-ORIG-GUID: FBSvXrkyNcJ75dYFltc6z5YG02hBmty-
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b203373 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=d1TnXSn1CYf8arEYB08A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MiBTYWx0ZWRfX/4/UD8tQy7d6
 O0PX67II+NbWpHtw+qIppRwgp5S48AZY0GwiVO3Dr9Sfcv9R+N8gf+ki91oQvhXZvXUtukZs/tM
 EvXQPOnchJSY/BDHR5w8ZAbOo3tOpSI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140072

Hi Loic,

On 12/14/2026 7:07 AM, Loic Poulain wrote:
> Hi Vijay,
> 
> On Mon, Dec 14, 2026 at 2:52 PM Vijay Kumar Tumati
> <vijay.tumati@oss.qualcomm.com> wrote:
>>
>> Hi Loic,
>>
>> On 12/11/2026 6:16 AM, Loic Poulain wrote:
>>> __device_release_driver() drops the runtime PM reference it holds for the
>>> device before calling into the driver's remove() callback, so by the time
>>> cci_remove() runs the controller may already be runtime suspended with
>>> the CCI clocks gated. cci_halt() then does an unclocked write to
>>> CCI_HALT_REQ and waits for an acknowledge interrupt that cannot arrive.
>>>
>>> Resume the device for the teardown and drop the reference once it is
>>> done, skipping the halt altogether if the device cannot be resumed.
>>>
>>> Fixes: e517526195de ("i2c: Add Qualcomm CCI I2C driver")
>>> Cc: stable@vger.kernel.org
>>> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
>>> ---
>>>    drivers/i2c/busses/i2c-qcom-cci.c | 10 ++++++++--
>>>    1 file changed, 8 insertions(+), 2 deletions(-)
>>>
>>> diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
>>> index 476526b099c3504243fb5c9ee2031a68b8acc02c..9f6d5c3a28e59df6d206d599a71b9c60f678c2a6 100644
>>> --- a/drivers/i2c/busses/i2c-qcom-cci.c
>>> +++ b/drivers/i2c/busses/i2c-qcom-cci.c
>>> @@ -814,14 +814,20 @@ static int cci_probe(struct platform_device *pdev)
>>>    static void cci_remove(struct platform_device *pdev)
>>>    {
>>>        struct cci *cci = platform_get_drvdata(pdev);
>>> -     int i;
>>> +     int i, ret;
>>> +
>>> +     /* Ensure the device is clocked before issuing the halt requests */
>>> +     ret = pm_runtime_get_sync(cci->dev);
>> Just to understand the history here, was this path never functional, or
>> were we simply relying on the autosuspend delay keeping the controller
>> powered until cci_halt() wrote CCI_HALT_REQ?
>>
>> The commit message describes the outcome as a halt timeout, but on some
>> Qualcomm SoCs an unclocked register access raises a NoC error rather
>> than being silently dropped, which can bring the system down. Did you
>> observe only the "CCI halt timeout" message on unbind, or also a NOC
>> error/crash?
> 
> It's because of autosuspend, if you set the delay to 0 you'll hit the
> issue. If you look at generic __device_release_driver() function
> you'll see that there is some runtime-pm toggling/logic happening
> before device removal, with large enough autosuspend, this means that
> the device is still non-suspended during cci_remove.
> 
> And correct, it causes a platform hang, and watchdog timeout for me.
> 
Thank you for the clarification. Is it worth updating the commit
message to mention the possible platform hang? It currently reads
like a harmless timeout. Feel free to ignore if you think it's not
needed.
>>>
>>>        for (i = 0; i < cci->data->num_masters; i++) {
>>>                if (cci->master[i].cci) {
>>>                        i2c_del_adapter(&cci->master[i].adap);
>>> -                     cci_halt(cci, i);
>>> +                     if (ret >= 0)
>>> +                             cci_halt(cci, i);
>>>                }
>>>        }
>>> +
>>> +     pm_runtime_put_sync(cci->dev);
>>>    }
>>>
>>>    static const struct cci_data cci_v1_data = {
>>>
>> Thanks,
>> Vijay.
Thanks,
Vijay.

