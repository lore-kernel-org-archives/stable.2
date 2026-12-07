Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648196;
	b=JShOMcJW6aCCA12iTUd4wCjqQS4pU2bNfH0wDVeydbMHxSiEQ8wu4lDAtm6KBI1z0gAI
	 WjpZ6rMpfdTFlwRZSM3iheqFgVPn5VCOzNDcBtcEJp+BJCsvmvSwUKVzlIT1Vk3M7QI46
	 /s8ZIwK19MfXRT1EX49TUSUpWKOopkH7nFTl1sZKzyaU2ZVBsis3AxXgh0ePhzI14u/yh
	 Ts5kuTrFrVTgpeKRHifMiQOONyr5eo+ryfhyLD3Uo9ch1ki0K2Hu0OfmcfjMfKvZ+0/l+
	 sQ1jOIz78NocQU2dDH73ngQACnacErtrj0DmNYvvnSDkeeNMMwslf0lXbUWY3OqKVMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648196;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NL4dDTb3nXBMni44EGS2+r4oErzNtX88AM/EiGOrH9w=;
	b=r584eQxPQoLyWcg9ndbpS/wsMfuOvzDOq+clynoYkOd04KfVzx9hLfTOPBxdsPnivFGA
	 AvwBe6qErD7UzPNdIEIoc5aB8SjVi8XSdPixwNCOMY+YKa87UI6VUmtFq4NP2jgGU1fRr
	 msTDQ44dweJ3iLrp2Mc6Um40wyO97x1Y4pLf9YP7smuvFAv5a3wJ9W6iTMhnUYHW5e52b
	 GR3651SpBI99ssFYDMvOK5riNC+/+TxCS7UwkPzBi83mltJ13X8+wCSR0afFeQnX1zhFJ
	 8YKvOovSvuKgbXipIfZywrB/oI7fEpuQgj/uqo26VpaWPchrcK7UYqSTq+dMC1Ayu0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P0Oe9pID;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TsvjBUHR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9593D606A33A
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 12:56:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9593D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P0Oe9pID;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TsvjBUHR
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AjbTg3091218
	for <stable@vger.kernel.org>; Mon, 7 Dec 2026 12:56:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NL4dDTb3nXBMni44EGS2+r4oErzNtX88AM/EiGOrH9w=; b=P0Oe9pIDxS68z8MZ
	THf4KlAotKEQLB4QVsXGT6sVSQ5bJrBr3854hE92VVeF/F1AVRKNcYuJEvZJzsMA
	gIrvbDtf5ekOXipj/14HEsuEnMqiz4juJaANwLrOdufzjDW5LHHPnaz2CVMB5le5
	kCOmx2EZcVpYxr0nHGkGp+vobwPdYMbUvGdaseZrO0faxNFtYwcPU1k1qQhG6eXv
	NkyQljwCTDDSYEMa+u3bBjq1igXDTLm8n7c8aw+xgu9FlRBN0Ax+cYOVhCx6oYrh
	uI3HH0TxTVH6XfHpZ1tQel+KXTtVU1g/zd++yBdqhB/Qq3Tl9UwSoGs+MH+VAZgj
	CnFQRA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduayghjx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 07 Dec 2026 12:56:34 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3875029077eso10244911eec.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 04:56:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796648193; x=1797252993; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NL4dDTb3nXBMni44EGS2+r4oErzNtX88AM/EiGOrH9w=;
        b=TsvjBUHR17gTExu19mabmERNT64J5tFQgPQmRyZNyKWccx8fFXBV1bvj4gbZSIsHJN
         6M1NN55QbpskWWvGQekpKH7z573yph6KPWtsACr3NmR/E8uaoMcFMkkJSmTBVnuFZ2pD
         AU5eBzwRYcD5poqUc38U+dvDE+T+hSRWZTjM2FQrLQMOxRzjXZ+8PsETMeeR2LqoYW7O
         06I1P6SHs90xp+8/QyMv2yxJa9sk10kSa5QO7UAmHgEKiQ14FlzX8G4Y1Ba8H5bskQ1J
         HPULSPzZgNklF7/cVlXhwFSNFc5sgNUo74/LobRycgKmLGWX7a1CumorxTaU1gcIx1vJ
         qRJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648193; x=1797252993;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NL4dDTb3nXBMni44EGS2+r4oErzNtX88AM/EiGOrH9w=;
        b=cQdZds95SBEjX/3NnADlKtqDkehGhjIXBHvGxqvID+CbyrHbKudGNWEFj79Zwj9Fic
         zuWVF5dbpW5jT5rKM6v52J6Y5OVPzjvdBFwD7n/aFPCOxYSzytAWfRQm1kttFl2cH67y
         tDYoEEp+z+uTfU2CTOnvKXlmg0PxNovp2dRKUSkOyBgDpHJD5HKLK+QNBmkJ8ioROktG
         6GriZILvd6iX02b1Wc8EXgb+3q0sbppYupMS/uf3bf+JM81o5HOsKHowbhlw5RgnyyXO
         +UBEwpwm3rQAVoPAn6bdTObAYyCL536O3qJdQ3zDocBpxFRzqa3x5XO7sUSr3kAvYWPJ
         cK9A==
X-Forwarded-Encrypted: i=1; AL+hErGCcN1G20PO06OTDkys0RkFx0XmtioGRG7luVDJmX3Dp18XG/ddw/qDmUrwyQ5TrRRKXLqX8S0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEN/mjanarnUQ5CbRimCq2wPeEqc0InTL3dnU1NcNYktKZKoPz/
	RBsnBqHhjc0waAk1Rig81sP+aeYa6HtaMUzyubKPxi5tnL+tadHt7KJjItKP6FodTuclsEdNAFn
	K3eTceeyKsv1vFua+c2RsVrx7X09cmE/2CRE483HYT2p4odjBk53niOptUzE=
X-Gm-Gg: AZFdTZcfJQOmF+cHONX59YLYdGBMUDd9rQmMEUh8CMbOoMRk/9+/k83zOuyAcYvFraL
	VSJhmzgcR6haiqDc5BadiSb2UZ/vbIbETFuptLKpzNoCwORSDF49SyK0UmdtlP1SzAQJQd5Sdkp
	5No4QvWE4HpkEgq0VMmnc8YksMr7DODY7PxQ/WdcedMxfWz5n7e09g8yBSGTa9NXS5uLAnan7bO
	JH88rPUjkO3G0Ybm3Fh4Uygxw5/67U043Cvet1FRFrxNr8/9coDShHq+qHL3cFUJjCZFGLJwms3
	FQqD8mzNK+Um8GokNLAe+68wfOs8pIzmj/Rs1J43QKkkbFRo1LY1ScjdA503bP4JDdMVzoTuBG1
	ZmeU6VmNzGBRjUN0K/kBkRNVcDC0aP92odsfZSSM4vIDydGjucNSCHeuHZqv7WetMMX3G4GA3wt
	y7+R7W
X-Received: by 2002:a05:7300:d084:b0:369:21a:dcca with SMTP id 5a478bee46e88-387520dbfe2mr10287768eec.10.1796648193255;
        Mon, 07 Dec 2026 04:56:33 -0800 (PST)
X-Received: by 2002:a05:7300:d084:b0:369:21a:dcca with SMTP id 5a478bee46e88-387520dbfe2mr10287741eec.10.1796648192689;
        Mon, 07 Dec 2026 04:56:32 -0800 (PST)
Received: from [10.204.101.12] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm40352612eec.6.2026.12.07.04.56.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:56:32 -0800 (PST)
Message-ID: <f8e6940b-21b8-41a3-8412-7a7521e56d04@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 18:26:22 +0530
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
Subject: Re: [PATCH v8 1/4] iommu/dma: Keep reserved regions below the IOVA
 rbtree anchor
To: Will Deacon <will@kernel.org>
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Vasant Hegde <vasant.hegde@amd.com>,
        Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
        Robin Murphy <robin.murphy@arm.com>,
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
        Alex Williamson <alex@shazbot.org>, iommu@lists.linux.dev,
        linux-kernel@vger.kernel.org, virtualization@lists.linux.dev,
        devicetree@vger.kernel.org, kvm@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org,
        Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
References: <20261120-add_iommu_ranges-v8-0-d90486973b73@oss.qualcomm.com>
 <20261120-add_iommu_ranges-v8-1-d90486973b73@oss.qualcomm.com>
 <axLKody1BAlHudmx@willie-the-truck>
Content-Language: en-US
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
In-Reply-To: <axLKody1BAlHudmx@willie-the-truck>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfX8+NEPLDzAz2n
 QBZzoZr+NqjoJSmYcqOpSeJekclKvrtMlRMwEPhip6b3G/VdsMBDlW/d9zCErp/PX1xD/6W2Z1H
 JbOZ3jcVXcu4zbRSIyApGAWuw/DpbUM+zXiqIqgGNjYwrVAYa6vtWazuRNcbmcmq7e1Pl7ncPuM
 rcSQ/Qi4kJaOnjGMekqe++HG6puARDfJWs+oqaKoMHLrNFtcFECFeM8f2rbeYJNz6PtJuCgCYCW
 KrHiQxxWiiqzHtDgHRoBJv70dMx95gheIVNH75J/45Csb4SDZ+wmn/5HUe/7mGol4/Y9wrFW3AT
 6Yy+QJFkWRwhVMELEpeENgJvv9U5US+5HcUhbMAytteaqNykSZ9jZK7lxOPuRrsDNte0mLlelfs
 FefSQPL1hnkkIXD2S+NDjOk0cYMLhqAVmkxGwO50OE6O5avRqw2z+VssaEtCB2o7AE5U1/RLWha
 fCK486h28GVGGdIDoSw==
X-Proofpoint-GUID: d2sfk-cwI189QbY9Aib8fFfPJvZ4KESj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfX6x2nFdNh7ShP
 iwRETBeWJsVaWiWOgIrR2zpAGZ2RcSfIsWssBWW1Bd9rzsVB7ngAhkvWU2eKTGSfuKjwUkej+6w
 OU1VlRQjoMJKHW/gQeN8aFxP2ZOEzp0=
X-Proofpoint-ORIG-GUID: d2sfk-cwI189QbY9Aib8fFfPJvZ4KESj
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16ad02 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=DYWWu7-YpYfHopp4FysA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070041

Hi Will,

On 12/4/2026 7:43 PM, Will Deacon wrote:
> On Fri, Nov 20, 2026 at 04:05:13PM +0530, Vikash Garodia wrote:
>> The IOVA allocator tracks address ranges by page frame number (PFN).
>> The highest node in its rbtree is a fixed anchor at PFN ~0UL, which is
>> embedded in the DMA cookie. dma-iommu converts reserved regions to PFNs
>> with iova_pfn(), which returns unsigned long. On x86-32 with PAE,
>> addresses are 64-bit but unsigned long is 32-bit, so the upper bits of
>> the PFN are lost.
>> A reserved region that ends at the top of the address space then gets
>> the anchor's PFN. reserve_iova() merges it into the anchor and lowers
>> the anchor's pfn_lo. At teardown, free_iova_mem() no longer recognises
>> the anchor and frees it to iova_cache, which corrupts the slab. PCI host
>> bridge windows above 16TiB and the reservation after the last PCI DMA
>> window hit the same problem.
>> Compute the PFNs in u64. Skip ranges that start above the PFN space and
>> clamp the end one PFN below the anchor. The allocator never hands out
>> those IOVAs, so nothing is lost. On 64-bit, PFNs never reach ~0UL, so
>> nothing changes there.
> 
> Do you have a crash log you could include here?

There is no crash logs, the patch was raised to address sashiko comments.

> 
> There is some driver code doing similar things, does that need fixing
> too? (see e.g. ipu7_get_fw_code_region()).
> 

ipu7_get_fw_code_region() and ipu7_dma_map_sg() are 2 such apis and they 
both operates on fixed addresses within 32bit range. Truncation is not 
possible in those cases, hence they don't need fixing.

>> Fixes: fade1ec055dc ("iommu/dma: Avoid PCI host bridge windows")
>> Fixes: 7c1b058c8b5a ("iommu/dma: Handle IOMMU API reserved regions")
>> Fixes: aadad097cd46 ("iommu/dma: Reserve IOVA for PCIe inaccessible DMA address")
>> Reported-by: Sashiko <sashiko-bot@kernel.org>
>> Closes: https://lore.kernel.org/all/sashiko-outbox-195658@kernel.org/
>> Cc: stable@vger.kernel.org
>> Reviewed-by: Krzysztof Kozlowski <krzk@kernel.org>
>> Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>> Co-developed-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
>> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
>> Signed-off-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
>> ---
>>   drivers/iommu/dma-iommu.c | 32 ++++++++++++++++++++------------
>>   1 file changed, 20 insertions(+), 12 deletions(-)
>>
>> diff --git a/drivers/iommu/dma-iommu.c b/drivers/iommu/dma-iommu.c
>> index b66e83cfbc5f195a46d286d376068fcc13148611..2ee30df470730fd03b5dc46b46e3eaba2df130d6 100644
>> --- a/drivers/iommu/dma-iommu.c
>> +++ b/drivers/iommu/dma-iommu.c
>> @@ -505,21 +505,34 @@ static int iommu_dma_ranges_sort(void *priv, const struct list_head *a,
>>   	return res_a->res->start > res_b->res->start;
>>   }
>>   
>> +/*
>> + * IOVA PFNs are unsigned long, and ~0UL is the rbtree anchor. On 32-bit
>> + * with a 64-bit dma_addr_t, iova_pfn() would truncate the range. Compute
>> + * the PFNs in u64 instead, skip a range that starts beyond the PFN space
>> + * and clamp its end below the anchor. Such IOVAs cannot be allocated.
>> + */
>> +static void iova_reserve_range(struct iova_domain *iovad, u64 start, u64 end)
>> +{
>> +	u64 lo = start >> iova_shift(iovad);
>> +	u64 hi = end >> iova_shift(iovad);
>> +
>> +	if (lo < ULONG_MAX)
>> +		reserve_iova(iovad, lo, min(hi, ULONG_MAX - 1));
>> +}
> 
> I appreciate that you're trying to fix an existing issue here, but the
> terminology used in the IOVA code is really confusing to me. iova_pfn()
> shifts a virtual address (the "va" in "iova" to get a pfn, which is
> completely different to how we think about this on the CPU side where
> the pfn is the shifted _physical_ address (e.g. compare with virt_to_pfn()).
> It would be good to remove iova_pfn() altogether, if we can.
> 

Agreed, the "pfn" naming is misleading. What the allocator stores in
pfn_lo/pfn_hi is really a granule index into the IOVA space, not a
page frame in the CPU sense.
Removing iova_pfn() completely would also mean converting the other
users that set up their own iova_domain: host1x, tegra-drm, amdxdna,
ipu3, ipu6 and ipu7, etc. These sit in gpu, accel and media trees, so 
I'd prefer to do that as a separate cleanup series instead of holding up 
this stable fix.

> Is there a good reason why IOVAs aren't dma_addr_t instead of unsigned
> long? I suppose it doesn't help that iommu_map() takes an unsigned long,
> so poor old dma-iommu.c gets caught in the middle a bit here.
> 
> Anyway, I think what you have here is fine, I just think that we could
> probably do more.

Thank you. I'll keep this patch as the minimal stable fix and take up 
the iova_pfn() cleanup as a follow-up series. Would you be OK to give 
your Acked-by/Reviewed-by on this one?

Regards,
Vikash

> 
> Will

