Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455646;
	b=T93KqTqybL0Arva5BKh5zxcF98gShOOU7dQ654NPlkPNxCAg2208I0R0VUhP+oScqf2l
	 ypFgVjhWFEO+YbH8vSlDGqeajkbdmwX8K0FUtsyz7ZINfZvqDaZULJmN7pHuOlGj7YqLG
	 D1YvDGDL4zVJgkvmwZ8iBAnFZpLZhIwBn3KhnEtYWwWoQKfbj1fel6hNmyLgCS6pacKFk
	 BDSx/Bg172YtMOzefyWLsgYLnXmeW90YBdYqOyfEZikmasFIzjmjuYaMRAqWZn7+JiXvc
	 9s0XFAW1KXD+NF9PTvzX0pZXovfcSzf0bG4smx9/s/UtpxwJu8bdSTJuPKft3zOT5oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455646;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=R1B03Abx8XYDFx703RaofyvqnxJg1HHxd/pIQ3oEKj4=;
	b=xuHgeelnzNi8KJBPXds9Zu2vviFfJFZWfKXamKm+aXumSSHTAhC0I9S7gzGV5yYtcSp7
	 v+hYtz5CHFxCPB47t7+HEOXB1RKf/oqq4CGDf9JSipOy4/cwx9tXQUSyXPxAZrJ4mxyq3
	 Xdtukc5ztAO9+4cpgEZyk2CydEWi5CjbPBhLBVfQopya9WtyoCUGU8Pkf9zkl/UR/pudz
	 KwZqiEM0GwOm12ryInw3KVubxd1ssZNY8t0nEO9oMmFytdZtKgs1kFBf2xbS1cjXg2u8C
	 gnwDqFeVjkyKl78g5KX0Gy1ePa6pSt0gQ0dM2R6KpxVNxk8CXtHnDKIdgXsOlKkd1ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cbizKO7h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bm8FM5lV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 373C0606A683
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 11:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 373C0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cbizKO7h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bm8FM5lV
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pN8T571514
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 11:00:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	R1B03Abx8XYDFx703RaofyvqnxJg1HHxd/pIQ3oEKj4=; b=cbizKO7hirOWb+2S
	wo1oc3r8e2aoHroo7oPs1E4nElpanl7+5zmxZMpVcYIs4YWC+kCMgwUgZnllDVfe
	k/vlkW6VFpAsaliTvRirlXew6aYaTKYDmq7IcbyZyi4Px3z2Uoaod2dgQa+V02Mo
	yFcAem8pA/fYLgNavwywzVIWt3lS40kqsO5XgEVgUBJ8xlbtehJj5RbR6DcZfUgO
	+oQCP9i2gnf0GQQcJifWFrmJvFyawXWryDeq3DSQ1vXXB9Rzo70xpl9eVYT46awg
	zNP5GdEkXXQ6jYffjLPTpOBDnFnOJkEsvLn1UouHIJTcKRkKPu6S0O30M7UiOkmb
	zJcF7Q==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6rjvtmq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 11:00:44 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f716ab12f6so66829205ad.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 03:00:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798455644; x=1799060444; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R1B03Abx8XYDFx703RaofyvqnxJg1HHxd/pIQ3oEKj4=;
        b=Bm8FM5lVCAYkZFoRta6Fp67Sd69UqRs1ftPBkJJYM8RDOmGUvtA1CAUSq7v3nmOkv8
         gmKu++iUYMJOgGNITFAglHkV6goBzdM/GIQi9PxPsVvs6rr09mpjtVbgx08hnnfFagNz
         JL0+T7JWogZEy1DfIFJz1H3DjSk5yND1zJpzzllrmQofkVtkiz71clqZsUTt6hJM0SqY
         AVkQz3l76VOLJkyCfJSV0vtSuvyYZRfRhY1r46GsuVDaS0FHTfSJPNs1WztawgTx5Z9u
         NJW9I8wH9WraOP7Mx5l2B1K73gHtD1chm2H+fFNNQ9eHIX1PnRVgLQfevZMaTUwumObM
         a3Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455644; x=1799060444;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R1B03Abx8XYDFx703RaofyvqnxJg1HHxd/pIQ3oEKj4=;
        b=BqNGIIrF9nxh4qsxA1y13j/zXnnev9z62WG4jJVfADQHJZ9usRfPVkd+0j+GBHhZ0H
         sCU5EA5cX8JrE9P2YnHy9qj5zZauYDLjCtEo+KWw0P63zi6Wo3W9ay3bRgYxstF2J0hj
         hwu5sZJ+a6ko4ltadKzBA0ummhdcuIoHAbJWM9ak1epM2QwNVzXhvYRUPH/QTGBoXxHz
         ZZQ6SGRCPG8JnznauBkP+BuN15inZyjSAOySLctNgzcP31qS4nKYfKujIuNmPwA85gS4
         IHqroFEmyE5mdWZcuH/apEya86m+BT1j6wGu+kny3fLaysyrWKR/YSmDtAvNYlo5hljo
         prlw==
X-Forwarded-Encrypted: i=1; AL+hErG+QPk7Y5e2xcS4YFdXnbKmXzWzYxK6pvJZptzBN5o3K01fr0Yvhs2QA6BcFwSVZutMLAY7aYA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmOc028VtwKV6IdzDF5fD2Ndn7xvzuu0fnrpbHpn3MAAX73MIz
	XKJzo9Dp54fgWR7EPQd9yBVlmPsc40Ma3W3A/vvykyUft6/OTsBek18ScOmYJIDEnyLKEaJNdSX
	fv4WN6be97OHVGRxs98Bvsbx9KoX4eNmIkhqPpcjN5DLe1LkbP60k4b3uInkPwDbAOII=
X-Gm-Gg: AZFdTZeYnEZE6r83SeQDgXXMYqVaLIvbRirjBpikQEnwCQ2dab4QQV9Qne/m+gARvQx
	Zyo3GP4MG1QbZdwsqopbl3vOwKmxyh4gFGyvGHE4LeF2P1ZXWeMHeEAzLl+4LHpqYcUH1y0yX5F
	XuMaAbBzI5pKzCiQ5vmRyqtZNuJpYhMpGlmW+sOZ1j9kAQz49OSaxkYtv8jgfXTTRMf4TFAvtxo
	k5CHGxmLj/RNB8VQKsdCQkcP3edjnfMpe2sgApF3CbE6AEGGOUEQA+TLx2xC5F8mO4OCS4Ozf1y
	Baruei94ibQoiKv9Hqq7++TjJEow8tybDp2qCEq2jt59Lts6wgWNx9UElV5DNxo0XPCmS8rB3zz
	yP/Eq1eqAzXtg9dagp6/FfcpFTH06iaThgmj1B2lFYfriwUh2FlPrF4+/ojP/cnicLJzN9Q9AU/
	fEAnEfOrmEtPIG8K08
X-Received: by 2002:a17:902:e943:b0:2ed:15af:d38c with SMTP id d9443c01a7336-2f771d4a9f2mr164922505ad.4.1798455643661;
        Mon, 28 Dec 2026 03:00:43 -0800 (PST)
X-Received: by 2002:a17:902:e943:b0:2ed:15af:d38c with SMTP id d9443c01a7336-2f771d4a9f2mr164921935ad.4.1798455643139;
        Mon, 28 Dec 2026 03:00:43 -0800 (PST)
Received: from [10.204.100.88] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7457db1b6sm150473055ad.74.2026.12.28.03.00.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 03:00:42 -0800 (PST)
Message-ID: <9b15c52b-d8cc-4717-ab7b-a8dbb2d91784@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 16:30:31 +0530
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
Subject: Re: [PATCH v8 0/4] of_iommu: add support for "iommu-ranges"
To: "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Vasant Hegde <vasant.hegde@amd.com>,
        Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        David Woodhouse <dwmw2@infradead.org>,
        Lu Baolu <baolu.lu@linux.intel.com>,
        Jean-Philippe Brucker <jpb@kernel.org>, Rob Herring <robh@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        Tomasz Nowicki <tomasz.nowicki@caviumnetworks.com>,
        Eric Auger <eric.auger@redhat.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Joerg Roedel
 <jroedel@suse.de>,
        Srinath Mannam <srinath.mannam@broadcom.com>,
        Oza Pawandeep <quic_poza@quicinc.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Alex Williamson <alex@shazbot.org>
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        virtualization@lists.linux.dev, devicetree@vger.kernel.org,
        kvm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-media@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
        stable@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
References: <20261120-add_iommu_ranges-v8-0-d90486973b73@oss.qualcomm.com>
Content-Language: en-US
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
In-Reply-To: <20261120-add_iommu_ranges-v8-0-d90486973b73@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX8zvz0558ifHc
 2Pt/U0RqV+GhYoCg316F+BNmFDLS83AcbJBCA+4LDKkSdn2yCadQUpF21RWuTZDmRU2NzV+zKWW
 a1XNsdXnNPmtG2xJrs94lOBrRky/hsc=
X-Proofpoint-ORIG-GUID: ipPdFGf_Du1S1Ej3jNEkkcQhF12Wdjod
X-Proofpoint-GUID: ipPdFGf_Du1S1Ej3jNEkkcQhF12Wdjod
X-Authority-Analysis: v=2.4 cv=DYGCOftW c=1 sm=1 tr=0 ts=6b32415c cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=0P34rZEz5xlu6CPbOlUA:9 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX2cvltFnRz4fW
 LRaMY9kJaEpNdp5DW/SHsmesTS2AXaFzXfoT66+HjKKqKEU6/jX3RvfDVsYe6qyRN3Ku+K2huMZ
 pQvM3kx0U1TH8Frx6p0BBDUiFi7xX3w1g68FpJLJrp6TjWwX3SPxJ/tLGba0RSFZYUMIKcodO/Y
 jN4g3vELwzIMMyX1Wa9GUHl+PTzydXYxKfvzf0jd8OIXKMwA+Bt119LeZ7PmxsBs10e/JGBBSwd
 bHbYpltlKqY3SRUcKqHCoyWcZDS8VhIu8NeaHs5Frv/mpwhPe8u4S/z+V5IIFVxeEZagDAHQv4Q
 c2eISsOfKPAP28/B+ayy2NLFCQVMQEkCG3MktHFa2F87bO5hYBaBSvXizagVHer9dD8kZncsvoC
 yuERyV/WGdYpwp7Joc9W+OW+zz/ZDSxhG563Zy2gMihMTIqrpKYiPMLiAQb/lQRRvrFU5S1nuUU
 R2ODvje1JUEtXvJlLmA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042

Hello Will,

On 11/20/2026 4:05 PM, Vikash Garodia wrote:
> Vikash Garodia (4):
>        iommu/dma: Keep reserved regions below the IOVA rbtree anchor
>        iommu: Use resource_size_t for reserved region length
>        iommu/of: Make OF_IOMMU depend on OF_ADDRESS
>        iommu/of: Add support for "iommu-ranges" on a device node
> 
>   drivers/iommu/Kconfig           |   2 +-
>   drivers/iommu/amd/iommu.c       |   2 +-
>   drivers/iommu/dma-iommu.c       |  32 ++++++-----
>   drivers/iommu/intel/iommu.c     |   2 +-
>   drivers/iommu/iommu.c           |   2 +-
>   drivers/iommu/of_iommu.c        | 115 ++++++++++++++++++++++++++++++++++++++--
>   drivers/iommu/virtio-iommu.c    |   2 +-
>   drivers/of/address.c            |   2 +-
>   drivers/vfio/vfio_iommu_type1.c |   2 +-
>   include/linux/iommu.h           |   4 +-
>   include/linux/of_address.h      |   2 +-
>   11 files changed, 140 insertions(+), 27 deletions(-)

I have addressed your review comments from v8 and posted v9. Could you 
please review and provide your comment/RB tag if good to go.

There are multiple media patch series which are waiting/blocked on this, 
and this has been there for a while now.

Regards,
Vikash
