Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303494;
	b=B5qZuSDE236+UmN/qhVWMy1YnJ8tn68422C6MSkm4uqRtnHK0EInrir+XvVRXbpXrctS
	 KIt89Q62XcfDdLnI3/lfVooEceqatxtnw+KXlc3bdhb1J9AUzaHwE5oXXtCXgWJR/nJ5E
	 htxETgu+WpwYTz+57vqG2AyLsgY59P1S3Ktk/Mm34+1nt0KTc+PUbJSQmByqJQhYrslXM
	 s0aGG3AQqyGzm+pE0FW9C46EFlYH6hk2sIk3biuWb5w3dsO37KcOCIYzm8PlFZ3v8Rm77
	 jrRoMqZc7F4QMv2acY5RMPtPb2vvPmjJunnAWxX5KkhGw1l14EUyCJfCP9m7l50f83w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303494;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=u2hFMmH4EiDJcQN9a1kiHRke7YyE7mpYJlwPsb08Lcs=;
	b=Ndb28/nOxAuc9xxeUVpe9Qn2x1QhlTrAwZEjVTqYDDkBJDroyYKPZ8SMSUWU1bp8cPa1
	 JsP8AHFGnzD+Am2FZ+XVnTNxKb8KiphQb8tOUfv+QzIipNpNiRKkS1tv201ld4W6BuiSS
	 n+ktlMgPANDHvVGPFULe4YIOB2VcLQWGoHqQM4rtQtIuP/1Rg4zgb9vgmNWc8PAemLCKq
	 VA7FTTpR0pM19u8vpRaWuRR/2Y0O4Q6ucwl9hKeiFhbi144GIxe16MdkvwPO0gWyWBl3m
	 5dPdy3yf2EHrUKr7OJHbYqha3PAfvZ2Mch2FH5WDpgiJwBYNv0lO8D6JiDwYBOLKWgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ta8ubXcg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PNR9CFQu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9639C606A324
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 02:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9639C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ta8ubXcg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PNR9CFQu
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6bB43555101
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 02:58:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	u2hFMmH4EiDJcQN9a1kiHRke7YyE7mpYJlwPsb08Lcs=; b=Ta8ubXcgvvJTdj6Z
	4riaWf/SJW1McCGjNAn8ECsMJW9AzrOTZLrkOuFiLgeecw0BCOYxUqPiboOuhDkj
	ckAN2b3/9BfNV41PepZNImcJg44/QxAbF+awDeOAOiSo5JBjTqLfePtmVcarIyzA
	emSELK3dl9CmGzx9MvTtmuGKxoVFF42GlYNsLmXfIbr7YvznGDwsI2D3YTxSljuF
	0GBpYB/ZmTHj1hlt4+kzcCnHMgW6LLD1sXyN7c/WlITCBp0QO6D2h4hVxRgN286U
	8TGyJtDnkuprUK8qPzOAALVUvlSSEkd6f/npBzhPOy90OBC3/0cu6eSkq48zog0h
	w9rRNA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnubw98-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 02:58:12 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce1b58617ecso507335a12.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 18:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797303491; x=1797908291; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u2hFMmH4EiDJcQN9a1kiHRke7YyE7mpYJlwPsb08Lcs=;
        b=PNR9CFQuUjoW/JVF9C00l0m/VQ9jnH7Qv0OZ/duiPY3CU8YHZVwAtpgrFKzuRttdx1
         jPhLMR9iBAuKpPFrzHNdN5uTkYj+FzdrygObx5IyehI/WdxIQBNIQz6zEJPwjw4Ni3Eb
         J3HFL2UW5zO4Fa1BaTLcUmXiwNCRDqgxuGoqtUH31xwbXmd/KmQvWGOV4IOg3KaZfbIz
         Ip6bgANBEEzv32N10CErkaZQp67oXdPD6HKfd7AiFDb4ixqIc2VOrti9cNb58/IKOqH9
         u20XdZcMB3Zlf5XXWO55KwDjpCaPubtpGbjUpIdWPNbWtcNhyCAwaG4pLxGlqQ7qe0lj
         UTyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797303491; x=1797908291;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u2hFMmH4EiDJcQN9a1kiHRke7YyE7mpYJlwPsb08Lcs=;
        b=txsrX8hE4lamrwl876vZzmEikvvV1B7EFfRm9WaFNlhokYFShbveEqOplkrObfiIVU
         CY33FRO2PORrm7IKC40uG4x0FhWS3QNWuCRsy1/cdv9oovU70ykUa5UH8koUpz8yyXQO
         4i3PDIYTv+Jedau1me6Wb/q37cR/OBUeEt0FFPb72evC1O99jQshcnEwmoxTbGKFleeL
         nLL0ojVKD45HbWG5CzFQ7/Vov/M/Yw/0yRhIN3tqToXvDdy/PoTcMMJYuQE6cGjn3adI
         4stAP31UPQpffuJ77u82qGn4FTFSIpixXnFaUBQ8TL4XzH+YRBtA+VB3nwutqPhfTiC/
         sjhQ==
X-Forwarded-Encrypted: i=1; AL+hErHrKppjzky3gNmdbfk2mDT3mUsdX4QWaz3jry2XVMO2v127xTfj5cu7zud6bgHsw/9nYTa+LzQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/90oqV04bEpWZLRKCRl6ppXheFrUk7c1B52OlC9RQGmyz9SAaU
	fbCxmu6ohT7Irw+glA/nyqe/ZGEDZvsoWdec5ZbdriIPIRDMw+hRY7hqPTYsZ872eOEocBOMGeB
	UdOeGeC0BslvDklMEqsl/FHQiMSEBLp9ZJfli96OETOZD5W/+5zDYCmMW8yQ=
X-Gm-Gg: AZFdTZfPmr51c9xd2lYlpucMwgjQLnQyDDI/0rYcquzQ5dBz1nLz4Wl8YD65nEJzH0m
	831XyWjE9QQo+a6cC/i6THNI/L781V5Dpkcz3uLhPDcgacR+Lsh7TEcHovYikwJ4ZcOWjXwuq7w
	MJK+gf+/iYCb1LKzlbjO1Aw+GF2cz1rBtM3TP12J6NP7M66dqT0dWFYJaRaOTjqiPFHnvN0AJmh
	vqNNGpRdFeTdPu/FnntMsmyg9O0nb8rD6rj/0UadT3kqK/iS8JAZRqdzOATyXL64zKF18bJ2O/i
	uyeBVMNEvROr7ua8vAEiy7yNptguCIMeFfiAJ2o7Fn2g7uu11dODaGiJnlmfpJeoovGsYp4yNtj
	L0Y8T9vhfZQieEtE6GT2aSM4fGIIERW3J0rp91esjtd6Vb6H6UtCF970OXGAsIbA9bRxlBBGp31
	R4MIIjen8Vc81fcSzSinaj+js=
X-Received: by 2002:a05:6a21:1b8a:b0:3fa:5301:d6d with SMTP id adf61e73a8af0-426e5e2e465mr676539637.44.1797303491169;
        Mon, 14 Dec 2026 18:58:11 -0800 (PST)
X-Received: by 2002:a05:6a21:1b8a:b0:3fa:5301:d6d with SMTP id adf61e73a8af0-426e5e2e465mr676499637.44.1797303490610;
        Mon, 14 Dec 2026 18:58:10 -0800 (PST)
Received: from [10.133.33.69] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3c83c89c7sm117339a12.3.2026.12.14.18.58.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 18:58:10 -0800 (PST)
Message-ID: <953e5312-6003-4a55-8e7a-17619e989299@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:58:01 +0800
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
Subject: Re: [PATCH v5 3/7] dt-bindings: arm: Add MPAM MSC binding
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
 <20261109-mpam-resctrl-dt-knp-support-v5-3-150335a79381@oss.qualcomm.com>
 <sashiko-outbox-204830@kernel.org>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-204830@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxMSBTYWx0ZWRfX4SAwiH4eCZP5
 Cm8piMAxnZLwnVkhuJozA/3G/67C//OztMZ6ZE5ydMjsNzpVgkHcXKM015GzZShXD2Vtl8dc1WH
 aOMJ9OjypFg8wIshAoL0x6SLWsu+ZiECsvQaH+aj2uOcBfTRRAJXmMp3BlicPiIsSWLHSLggj3F
 zlsbQxhpTAmm8563tUWeAgDlCoNzUZ32y0OjShkFUe0BkcG3Q9dYM6eZBalOS3WyAETCEaPh2sC
 hnJUXK6iba0nP8yPyM0B1fDLmo+ocAJN1d9wyhuHj3u7uZR1culGlwnjyCGyI5c5iX5YNmphL6i
 IeiZNkGao3FJoneBG0b4iRWwStlMoCcFMmiRDwQg3gfl0LoVOLLi4K4KbzsETX/VCYRBq46do2a
 eWpL8NkVrP2hedj/UnGVeP7Gh8+zpZDCE0Zu8XFtwhRwN91Aq5DDywBUIdcallcbVC9cwfW//OH
 UD4btzcXFEFEABuPzBQ==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b20acc4 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=WCqZPDOcVxPz0aitJ0wA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: 8N2us6h9ooS8A3xZI3BAdlDgemVvcBZe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxMSBTYWx0ZWRfX11ZIWLM7XlXo
 UFEyKo0Brm0HUSkhVUKpVWQZLbfhDHJjh6lBkkRvwc5GcSsqkpz8j1j8QeAWz1efwCSI8UbuA9V
 Qr1mJwj7KhCUJXhJn2dz50sNjh7+fuU=
X-Proofpoint-GUID: 8N2us6h9ooS8A3xZI3BAdlDgemVvcBZe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150011



On 11/9/2026 6:38 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Low] dt-bindings: arm: arm,mpam-msc: 4-cell reg on 1-cell bus in
>    example
> - [Low] dt-bindings: arm: arm,mpam-msc: missing top-level required
>    property list
> - [Low] dt-bindings: arm: arm,mpam-msc: property order and unused labels
>    in example
> --
> 

The v6 addresses all points:

- Add a top-level required list for compatible and reg, since the
   driver needs the MMIO resource at probe time.
- Change the cache controller's reg to <0x30000000 0x2000> to match
   the example bus's one address cell and one size cell.
- Move reg and ranges immediately after compatible and remove the
   unused L3 and ddr_msc labels.

Thanks,
Yin

> commit fcdcd9b567c42204dbc32cc6d1155a3dddba1926
> Author: Rob Herring <robh@kernel.org>
> 
> dt-bindings: arm: Add MPAM MSC binding
> 
> This commit adds the Devicetree binding schema for Arm Memory System
> Resource Partitioning and Monitoring (MPAM) Memory System Component (MSC)
> nodes.
> 
>> diff --git a/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml b/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml
>> new file mode 100644
>> index 0000000000000..b52599b47a1cd
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml
>> @@ -0,0 +1,62 @@
> [ ... ]
>> +properties:
>> +  compatible:
>> +    oneOf:
>> +      - const: arm,mpam-msc                   # Further details are discoverable
>> +      - items:
>> +          - const: arm,mpam-memory-controller-msc
>> +          - const: arm,mpam-msc
>> +
>> +  reg:
>> +    maxItems: 1
>> +    description: A memory region containing registers as defined in the MPAM
>> +      specification.
>> +
>> +  arm,not-ready-us:
>> +    description: The maximum time in microseconds for monitoring data to be
>> +      accurate after a settings change. For more information, see the
>> +      Not-Ready (NRDY) bit description in the MPAM specification.
>> +
>> +additionalProperties: false
> 
> [Severity: Low]
> Should this schema include a required section listing compatible and reg?
> do_mpam_msc_drv_probe() unconditionally maps MMIO resource 0 when probing
> DT MSC nodes, so nodes omitting reg will pass dtbs_check and then fail to
> probe at runtime.
> 
>> +
>> +examples:
>> +  - |
>> +    L3: cache-controller@30000000 {
>> +        compatible = "foo,a-l3-cache", "cache";
>> +        cache-level = <3>;
>> +        cache-unified;
>> +        reg = <0x0 0x30000000 0x0 0x2000>;
>> +        ranges = <0x0 0x30000000 0x2000>;
>> +        #address-cells = <1>;
>> +        #size-cells = <1>;
> 
> [Severity: Low]
> Should reg in cache-controller@30000000 be <0x30000000 0x2000>?  The
> default example bus uses #address-cells = <1> and #size-cells = <1> (as
> used by ranges here and by msc@40000000 below), so a 4-cell reg is parsed
> as two regions starting at 0x0 and triggers a dtc simple_bus_reg unit
> address mismatch warning during dt_binding_check.
> 
>> +
>> +        msc@0 {
>> +            compatible = "arm,mpam-msc";
>> +            reg = <0x0 0x2000>;
>> +            arm,not-ready-us = <1>;
>> +            /* CPU affinity implied by parent cache node  */
>> +        };
>> +    };
>> +
>> +    ddr_msc: msc@40000000 {
>> +        compatible = "arm,mpam-memory-controller-msc", "arm,mpam-msc";
>> +        reg = <0x40000000 0x1000>;
>> +        arm,not-ready-us = <10>;
>> +    };
> 
> [Severity: Low]
> This isn't a bug, but scripts/dtc/dt-check-style reports two style issues
> in this example: in cache-controller@30000000, reg and ranges should come
> immediately after compatible before cache-level and cache-unified, and the
> unused labels L3 and ddr_msc should be dropped.
> 

-- 
Thx and BRs,
Yin

