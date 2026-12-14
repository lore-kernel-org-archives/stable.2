Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259681;
	b=hkVRnPnDxMLsviQ8mYKZPjsIh/Qn1rqdQ4IFau9M6LgQazs42awGsJjx7hQ4n4VNknzX
	 tKvl1rgV1AxjpPmZTD66TcnJ+xL8SU+XuHTxNXEfyD12+8F/PHt6o9AvkhGfrcgT9qLgp
	 ONlb1SVTRv5PwJ99IhTXaLTpsPh1/9O3yEIzhdKIdyZedGFXTLlLEUslBmffjdhSn1ZyT
	 dFYi38dCwNpFhy4VJctpBxNNcMFRXuhFR2MxKOMqljBtKx2FbWR4KP21u8des4CuGLkDR
	 7o++Ru59EK+RCrulafBQO5uhYcRyX/xGo86fuw9QzH7oTtGTOuM+eZMz9MqGM4YAwtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259681;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ccrS2B0gF7MQk1U5MsgFaYlnZRYyIzH6QdT+ydQD5uU=;
	b=PVkiHhhySldLff6QEsk6A1Na8Fkf1n02hw3bvPN8jkrFNHlfjzCBzEVMN2luxwA8vS+Z
	 Lx/CeMSwa0+cLpaqHzYf388Yb9CpsS0twk1fvK2Rb9KPA8KCJeULkuPwPQJgmyqtWDZ2y
	 A38CdaM4D2hGBnVU6fN91bTo/vLUHwqT+q5icuGv8KBqsDcI+2ECdwYE+1D39R2nHLzmk
	 hj5U7fGkSlWtGibqCsvbke7VpGg/OufrKwVuMERxokAjdYbQ2p+zvgkbBkeJhd4wP1G24
	 sgVhPZzS2ruH8ZLrKq47fU1sCOHT8lhR6C6nDvSz05LXv7lwilIu1F/7I2+IBHqTHGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=be8LzBUj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CFM1cQSo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 101B1606B8B4
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:48:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 101B1606B8B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=be8LzBUj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CFM1cQSo
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDkAme963869
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:48:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ccrS2B0gF7MQk1U5MsgFaYlnZRYyIzH6QdT+ydQD5uU=; b=be8LzBUj3dPyr4qq
	nmz6wwBQArN87j8yRLXmMjL4VPoV7Mxb74rCiUAJCyFECjh8dcGfZukXE8AM99yz
	PaY8TY5+joe3O31G2FCCdLsRLApSyF8XuBCfZyf7ZLc0HEEEfVSWK/yapiBmpZQW
	X9JGd4zBTp1ZCUdrAaLBuwfVhzIRHD4ceqqxzbPbGpfdXMwBRrJtgoH5thJPlBMz
	AIeYuz6LJAZYNZ6jWxQKN1R1kvgmn0w6vngxkEiIzvMhY9YgArH3E6zT34soe4fA
	ATyh7H4x/ud9IVQ0PWU/hgkN38ukGU9QMFFD00J3FbqO/UFayFcgDcTvhdQEWWS/
	fZiy8Q==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsjpc0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:47:59 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f4d184de76so3234265ad.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 06:47:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797259679; x=1797864479; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ccrS2B0gF7MQk1U5MsgFaYlnZRYyIzH6QdT+ydQD5uU=;
        b=CFM1cQSo7Rs2UAjeBKQn1wMfH2dW/PXPZr+lbQ+gfEXmcjSAlVmqGRpt8bBfrzCvxY
         wqNpPnKodLG1tfVH3tDRC579LqNvLMiy9EbJpee3wEtewCEAFD2o22y/OU2SpQShmaUY
         5kCwyJ5Z6n2nATxRka9dkCA9Cs3vndet1w8Z/RlqkfTY4cjYGWP2X1fnAsQXbKLjmyFX
         c5Y7+EzqEkf7udN1cEbCW+vyEdjengY39OdNnx0jz1ttK2jry4sLJybVM9480D+Kng8v
         Rl4qRieMrlRa6bWVO6HYIM2+Zmx/3Yy9KpEWv6Z4S7Vn/yB4KDcd5MCeWq//W0l8m7Sl
         n5lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259679; x=1797864479;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ccrS2B0gF7MQk1U5MsgFaYlnZRYyIzH6QdT+ydQD5uU=;
        b=CzEpieilj0ElfGvJVnMS1q43h33ktl/7TmhHyGpRrMu28IA/xGfU6ymjG6oLbSMMTk
         WNT+Rsii6C9+UcmUGwDrSihisA6TlOfn7s0RWOgjVU+5BABC2HeVMXYDnG0UIVrr2vbb
         8ca4IXAkXJzmxf/i+5lKYLmH05a7AgtWF4Q82c093Y3UThPAnNunt/neBsxkTRmwu9XM
         PUp5PuAsz++GIdC8o0wEXuZPr2yMIOpYUopCrzdqlsxMAlwt5ckiz6DyqJvDr/ti2SR5
         4sFmthXZOwieES4/NkE2FbYg9oP0Ukwvrrh6IrP8HFQGkQHNI+a2y1GAboGHpz+gNJ4D
         mUAA==
X-Forwarded-Encrypted: i=1; AL+hErEIEVRR1lyb8AkzO4y72dHhqEEYUhj8xIGKwhHPLrq6jMypXxAwgixCedDYLAWmFVh5Nh46PCQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiazuk0eYP6x61QQ46qrtEWmNdTylPMyMEIXaUzhtcpaAf+n+B
	F8ahgIOBLpqDW4oaY+dbFO3NJeTx1L4bominkgpAE4j/j+IBwzU1QGy7ffittfCNNtB0lrU1fHv
	GLcoYCinuvdgRARTl9bvhMfU4EC4UvsxYMBvACiiIFnXB/9xSgb2yWZbRXR8=
X-Gm-Gg: AZFdTZc5B9ql7Y4yxGZqwDMQ8JLnstewZNe9N+u6rxXCeQYT5N47dxNcCOMSSo9vMxI
	e6osGXXIFsSxg2+f/1ZfBShT/qDn0dyqwnOaRv0wirXRNQK+njJoAURPXKadIw3QS8/F4vtCBf4
	lr5tz7Xn7wh6NjxvNY4wqzXq/5XbIqeuiQgQp6QZ9EflbKrZdf/qAeNoozs6J8CV6I55vFIgGKf
	8Di3+8hfcjGu8FxkdruAEHxaRu0MOka1Elc7acVqyAOj9pIC8bAbgYTOJ4csjEgNY6n/JKwOn/C
	YlyMMJvwW4bhnDHbAJdQ11LZN3I8nM9HGo4MLVazDVxaEa8TdfyATtf/6464nTPem3OBm1sUQww
	M9dgh6sKMuWMOB8zwU/jk0A3v7BZeFtMEYcEGxyjGBm0OuqhPXQnSxkstfZVeRJJ3l7ObuC8SUh
	Ww4tDbaOB4WC5eLy7WfR+hIto=
X-Received: by 2002:a17:902:db02:b0:2ed:d1ff:fa8a with SMTP id d9443c01a7336-2f49f53fcf1mr53059175ad.36.1797259678791;
        Mon, 14 Dec 2026 06:47:58 -0800 (PST)
X-Received: by 2002:a17:902:db02:b0:2ed:d1ff:fa8a with SMTP id d9443c01a7336-2f49f53fcf1mr53058775ad.36.1797259678108;
        Mon, 14 Dec 2026 06:47:58 -0800 (PST)
Received: from [10.133.33.53] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9cf91sm46373415ad.66.2026.12.14.06.47.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 06:47:57 -0800 (PST)
Message-ID: <84ee1d2f-43e0-49c3-8485-665fcf750a7f@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:47:47 +0800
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
Subject: Re: [PATCH v5 0/7] arm-mpam: Add basic device tree support for
 resctrl
To: Rob Herring <robh@kernel.org>
Cc: James Morse <james.morse@arm.com>,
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
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Andre Przywara <andre.przywara@arm.com>,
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
 <911c4c79-2b93-4a1e-85cc-ff2a6dc558bf@oss.qualcomm.com>
 <20261210160615.GA3224857-robh@kernel.org>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <20261210160615.GA3224857-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX1VkOAqEwdxqC
 as1CL5ik8J/pz0g+JBdzrQb1yLXkZ2a3kkQjtiLebGjRVWxoxba25QXNhcVAfvG+CUpRA32pgYQ
 rz0kmtCmUiAu5HAHiA/XpfzdlVjrwWY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX0N5wbCPPzxgZ
 iaBk+pu1YXHSRRqjZ62u3plVR2IFl0QG+dOGyqjLVIU3gcFiwjZLqpd8OZLqRsG16TZ8ko2XNAA
 iEGEkunfSNeeXogVWWE5pDml5TLV4E1IRrRw4GaB93Yo6fN/cg0AZPFZ7YjOxq6N/v0q9BsiTPB
 w5dWuBD0t+doL452TCSjbp8Y0IK/tVz/CygNjkAyEjMldImGb+1rwoiLtjyC3fNjBQNHxxC/PQb
 Cm8wEXSFJKnjF9+f6srlZSA+ledFMnGJRiUx3c6GCRIcQbrWlDLZPgUvwqmEhbjMeeX0gpBGXiZ
 1GUZoBOtRON/acFlcJeTlP45X7dw8p5dzB+javE2A28myEEBWcWdtyddjapAAJ8q4La+IgojaG6
 E6w6hLyHU1r/s5pKR6ek+AGt4IrsZ9vutpPhVEx3orYJ4h9Qr0BYxIsmKDXQpLnw3tbOlTEsfJi
 zkchsTtfHkvUmilIagA==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b20019f cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8
 a=Ikd4Dj_1AAAA:8 a=ag1SF4gXAAAA:8 a=QyXUC8HyAAAA:8 a=20KFwNOVAAAA:8
 a=omOdbC7AAAAA:8 a=JfrnYn6hAAAA:8 a=pGLkceISAAAA:8 a=jJ73cxiKWNav6IFYtBYA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
 a=FO4_E8m0qiDe52t0p3_H:22 a=a-qgeE7W1pNrGK8U0ZQC:22 a=Yupwre4RP9_Eg_Bd0iYG:22
 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-ORIG-GUID: _efuFMNM7_Atxt6ABPPOa_6VSvkY5WSC
X-Proofpoint-GUID: _efuFMNM7_Atxt6ABPPOa_6VSvkY5WSC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140058



On 12/11/2026 12:06 AM, Rob Herring wrote:
> On Tue, Dec 08, 2026 at 02:03:20PM +0800, Yin Li wrote:
>>
>> Hi Rob, Ben,
>>
>> Gentle reminder for this change.
>> Please let us know if you have any concerns or need additional information.
> 
> Please answer sashiko comments.
> 

Hi Rob,

Thanks for pointing me to the Sashiko review. I've prepared v6 with 
updates to the MPAM MSC binding and its examples. I'll respond to the 
Sashiko comments individually on the v5 thread.

Thanks,
Yin


>>
>> On 11/9/2026 6:05 PM, Yin Li wrote:
>>> Arm Memory System Resource Partitioning and Monitoring (MPAM) with
>>> resctrl requires device tree (DT) support before it can be enabled on
>>> DT-based platforms. This series provides the foundational DT binding and
>>> parsing support for MPAM.
>>>
>>> The verification platform has been updated from Kaanapali to Nord.
>>>
>>> The patches are based on earlier work by James Morse, Shanker Donthineni
>>> and Rob Herring, with fixes and additions on top.
>>>
>>> Standalone fixes to existing mainline code (placed first, independent
>>> of the DT work):
>>> - arm_mpam: fix the RIS index range check
>>> - arm_mpam: fix the MSC MMIO window size (off-by-one)
>>>
>>> Inherited (authorship preserved, with fixes noted in each patch):
>>> - dt-bindings: MPAM MSC binding [1]
>>> - cacheinfo: expose cache-id generation from a device_node [2]
>>> - arm_mpam: device tree support for MSC probing [3]
>>> - arm_mpam: memory controller MSC support on DT platforms [4]
>>>
>>> [1] https://git.kernel.org/pub/scm/linux/kernel/git/morse/linux.git/commit/?h=mpam/snapshot+extras/v6.18-rc1&id=b38bed339681
>>> [2] https://git.kernel.org/pub/scm/linux/kernel/git/morse/linux.git/commit/?h=mpam/snapshot+extras/v6.18-rc1&id=2af39084438c
>>> [3] https://git.kernel.org/pub/scm/linux/kernel/git/morse/linux.git/commit/?h=mpam/snapshot+extras/v6.18-rc1&id=a6ab8b6c77cb
>>> [4] https://git.kernel.org/pub/scm/linux/kernel/git/morse/linux.git/commit/?h=mpam/snapshot+extras/v6.18-rc1&id=c1be40782ace
>>>
>>> The verification platform has been updated from Kaanapali to Nord. The
>>> Nord DTS patch adds MSC nodes for the L2 caches as a local verification
>>> example. The MSC register size is 0x2000, as the Nord platform implements
>>> MPAM registers up to offset 0x1FFF (permitted when MPAMCFG_MBW_PBM is
>>> not implemented).
>>>
>>> Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
>>> ---
>>> Changes in v5:
>>>     - Restore memory controller MSC support: a concrete platform user
>>>       (DDR egress MSC) has been confirmed and verified on hardware.
>>>     - Update binding: restore 'arm,mpam-memory-controller-msc' compatible
>>>       and add a top-level memory controller MSC example.
>>>     - Switch platform DTS from Kaanapali to Nord.
>>>     - Rebase onto next-20261014.
>>>     - Link to v4: https://patch.msgid.link/20261028-mpam-resctrl-dt-knp-support-v4-0-bdda1e445cba@oss.qualcomm.com
>>>
>>> Changes in v4:
>>>     - Reduce binding to minimal set covering only properties in current
>>>       use: remove RIS child node support, memory controller support,
>>>       arm,mpam-device, cpus and interrupt-names.
>>>     - Drop memory controller MSC patch (no concrete platform user).
>>>     - Drop RIS accessibility patch (no concrete platform user).
>>>     - Update DNM Kaanapali DTS: fix node names, compatible, ranges/reg
>>>       format; use 0x2000 register size reflecting platform implementation.
>>>     - Rebase onto next-20261014.
>>>     - Link to v3: https://patch.msgid.link/20261008-mpam-resctrl-dt-knp-support-v3-0-35196c2b43bf@oss.qualcomm.com
>>>
>>> Changes since RFC v2:
>>>     - Fold the binding schema/example fixes into the binding patch.
>>>     - Fold the foundling MSC fix into the DT support patch; remove the
>>>       unnecessary parent cache availability check from
>>>       mpam_dt_create_foundling_msc() to keep it consistent with
>>>       mpam_dt_count_msc().
>>>     - Remove the #ifdef CONFIG_OF guard around the cache_of_calculate_id()
>>>       prototype in cacheinfo.h.
>>>     - Remove the [Yin Li:] annotation from the cacheinfo patch.
>>>     - Rebase onto next-20260918.
>>>
>>> Changes since RFC v1:
>>>     - Fold fixes to inherited patches into their respective patches with
>>>       [Yin Li: ...] annotations, as requested by Ben and Andre.
>>>     - Move the RIS index range-check and MSC MMIO window size fixes to the
>>>       front as standalone fixes with Fixes: tags.
>>>     - MSC MMIO window size: genuine off-by-one fix; the ">" bounds checks
>>>       include the access width and are kept as-is.
>>>     - ris_idx: validate range after of_property_read_reg() and keep u8
>>>       downstream, instead of widening the call chain to u64.
>>>     - cache-id sentinel: keep ~0U notation, leave cacheinfo.c unchanged,
>>>       replace unsigned long with u32.
>>>     - Convert mpam_get_cpumask_from_cache_id() and the cache/component-id
>>>       variables from unsigned long to u32.
>>>     - Fold the device_node refcount fix (of_node_get()), reviewed by Andre
>>>       Przywara in RFC v1, into the DT support and memory-controller MSC
>>>       patches.
>>>     - Drop the "clear mask on error" patch.
>>>
>>> Previous versions:
>>>     v4: https://lore.kernel.org/all/20261028-mpam-resctrl-dt-knp-support-v4-0-bdda1e445cba@oss.qualcomm.com/
>>>     v3: https://lore.kernel.org/all/20261008-mpam-resctrl-dt-knp-support-v3-0-35196c2b43bf@oss.qualcomm.com/
>>>     RFC v2: https://lore.kernel.org/all/20260914-mpam-resctrl-dt-knp-support-v2-0-bf6645bb2f65@oss.qualcomm.com/
>>>     RFC v1: https://lore.kernel.org/all/20260811-mpam-resctrl-dt-knp-support-v1-0-ea6397bead59@oss.qualcomm.com/
>>>
>>> To: James Morse <james.morse@arm.com>
>>> To: Rob Herring <robh@kernel.org>
>>> To: Shanker Donthineni <sdonthineni@nvidia.com>
>>> To: Ben Horgan <ben.horgan@arm.com>
>>> To: Krzysztof Kozlowski <krzk+dt@kernel.org>
>>> To: Conor Dooley <conor+dt@kernel.org>
>>> To: Catalin Marinas <catalin.marinas@arm.com>
>>> To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
>>> To: "Rafael J. Wysocki" <rafael@kernel.org>
>>> To: Danilo Krummrich <dakr@kernel.org>
>>> To: Reinette Chatre <reinette.chatre@intel.com>
>>> To: Fenghua Yu <fenghuay@nvidia.com>
>>> To: Jonathan Cameron <jic23@kernel.org>
>>> To: Bjorn Andersson <andersson@kernel.org>
>>> To: Konrad Dybcio <konradybcio@kernel.org>
>>> To: Gavin Shan <gshan@redhat.com>
>>> Cc: Andre Przywara <andre.przywara@arm.com>
>>> Cc: Drew Fustini <fustini@kernel.org>
>>> Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
>>> Cc: Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>
>>> Cc: trilok.soni@oss.qualcomm.com
>>> Cc: aiqun.yu@oss.qualcomm.com
>>> Cc: ganapatrao.kulkarni@oss.qualcomm.com
>>> Cc: Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>
>>> Cc: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
>>> Cc: linux-arm-kernel@lists.infradead.org
>>> Cc: linux-arm-msm@vger.kernel.org
>>> Cc: linux-kernel@vger.kernel.org
>>> Cc: driver-core@lists.linux.dev
>>> Cc: devicetree@vger.kernel.org
>>> Cc: Ping Li <leeonion.muyu@gmail.com>
>>>
>>> ---
>>> James Morse (2):
>>>         cacheinfo: Expose the code to generate a cache-id from a device_node
>>>         arm_mpam: Add device tree support for MSC probing
>>>
>>> Rob Herring (1):
>>>         dt-bindings: arm: Add MPAM MSC binding
>>>
>>> Shanker Donthineni (1):
>>>         arm_mpam: Add support for memory controller MSC on DT platforms
>>>
>>> Yin Li (3):
>>>         arm_mpam: Fix the RIS index range check in mpam_ris_create_locked
>>>         arm_mpam: Fix MSC MMIO window size off-by-one with resource_size()
>>>         arm64: dts: qcom: nord: Add MPAM MSC nodes for the L2 caches
>>>
>>>    .../devicetree/bindings/arm/arm,mpam-msc.yaml      |  62 +++++
>>>    arch/arm64/boot/dts/qcom/nord.dtsi                 |  72 ++++--
>>>    drivers/base/cacheinfo.c                           |  17 +-
>>>    drivers/resctrl/mpam_devices.c                     | 278 +++++++++++++++++++--
>>>    drivers/resctrl/mpam_internal.h                    |   2 +-
>>>    include/linux/cacheinfo.h                          |   1 +
>>>    6 files changed, 389 insertions(+), 43 deletions(-)
>>> ---
>>> base-commit: ddfe51b0a0f5dc9e415cc2c8ad8db17532dd426b
>>> change-id: 20260731-mpam-resctrl-dt-knp-support-c15dcc3a4a98
>>>
>>> Best regards,
>>> --
>>> Yin Li <yin.li@oss.qualcomm.com>
>>>
>>
>> -- 
>> Thx and BRs,
>> Yin
>>

-- 
Thx and BRs,
Yin

