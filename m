Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797823772;
	b=NhwmSFpbMGRxgv3X3uAiiuWHyYMNK+ALHys9wM6g96MFaBO2Vgs3/7YrminC/E1aC3aU
	 Vwk1TzW33ORbIptl+L5r+A6k66woEcTYKwuAztEIhpoGqOuaYceR1khimrBe4EU4VQkFR
	 usicX26dFmUs2Ylof+l/4Pgfmp7hcR3mY8L7CsrBXD1TKL7HpmH62wvPobo1pMteDI6Rr
	 USM4hRT2OnwDD5c6URMAFSlpSBnnX8ryRN5ZQYp9JvsBr8Z3ieK/ndWvhmYIPdUfiKGWA
	 uYyFKah775g4nVYsjc/pTBxOZkxJEpW9NBtFtgc10UJLj/FpycrMpW8/5GHmvC+J+qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823772;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YfAH9meHTe2RZFl80fhK1fJixnDDOGOJ4+c1qplW3Ss=;
	b=CPDfLzGY5I5HNo9nivRTFBhe0HeXDWA12bpeUhSZlGPOMOOTu2Rd4e9e0EEzplQUjeIG
	 EtRyn2nn9PNmcqwdADOY2MPwWbxP+9uswQnpLqQZ1tp6HtWuZaHrRONGgxSnpPL5OEi/r
	 R2/hf1LXltBu0abBlmOF5tInhqirbtVDY3/NJOjieTuYKrkXk70uHU5Zjd7s7Maz2NpR9
	 qiQF7/JQJb0Ygd/tHlJq37SQoOL8qd2nKCeDrzGadpTtLk2BPRD8EcIVFc/kVrRBL2Tix
	 2LM0On6UT6fYztRP0sb4XYqotaF7n4e984wZUb3One3CwfalX7mtIgGjYWAw8HpV28Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lf1FEDj+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SNHB5FIl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF4D7606A335
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 03:29:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF4D7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lf1FEDj+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SNHB5FIl
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0v2g22874278
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 03:29:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YfAH9meHTe2RZFl80fhK1fJixnDDOGOJ4+c1qplW3Ss=; b=Lf1FEDj+2qclMp0K
	52KMLKXOCXR86swf+7ncyL+bts64ZYimfvAyd0NggIbB7HgC/36Ohci9RhhVmPU3
	YPB3XPh+lGMa8OAwg3rMUgC4Rn4EWpf0lSPFZkHY8gTFa2mhBxgEJjK/ABt4EEVH
	F7C4zab2kWHiw3CFbwJkh7dwSMlzmgHuB6h8Od+kf8/8+DbV5Ak/LieREztgtSd5
	QxKt8kzWUB8lMGbC9MkvpMKtJPEHYWr/nTwMiTTTdilMr0fYSqdOlDcaBwbnhrVV
	bX15vtshnCaHBQexjiBLyh7PjlpUD69eX2tfKRp0Sh5gX2vz5XQpRc4QPsS8Z2rf
	DaTg5g==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0umgg3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 03:29:30 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b9618804bdso3672742a91.3
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 19:29:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797823769; x=1798428569; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YfAH9meHTe2RZFl80fhK1fJixnDDOGOJ4+c1qplW3Ss=;
        b=SNHB5FIl95b0dnIX+VlOUeTCokVqIcAMmAoqbCwPzTJCHXpPkCVMDcr4i7cehRPGNs
         Zu6YTT2tUxCGE8Mn7g80KhfpOLmfIDdPxBWmGsKVzpfNSYeGmmurhdTwsZxzEJi9GQra
         DiQ0EZY81XGNStENpndasgSesdCq4x8uBDneTLMepF2mNa7/x0tDcduYyxz8g1sAlJAS
         tr7RxiD43+K7EqK+O2Hyu/v2WRuMOorCF5V3jHOokTwFTj/hyPokOBxPS6cMbxqlNa/V
         AvtqRE8D2TEs+sxyNXzDkzbf8Ct8jnvaSyLBJpFT51eMQE0s6Ig7jpxK9+8jDCQQrWli
         j0/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797823769; x=1798428569;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YfAH9meHTe2RZFl80fhK1fJixnDDOGOJ4+c1qplW3Ss=;
        b=crjwBidOGufeiPznhe1Im/1XT9bi6n4NuVrqQYC3SdBVz6jMlVCOAJ8xoMVwAPMhJ8
         u2Pogs7s/JL8qf50AXFOAn+0KO07AxYkKN+Rm///k/cOZU8DhXEc3rbGBtxYEN6K+HYg
         rv/v1J6O+vS9XzY8/gooE4BBSuDw7JSZzUIdTxVz1BVQQeWntbxbDFfkptuVPjZolzcR
         DxonXfiSyot8CnKuGMxppBiSG6X/lhFhsBdSV3JyNdwvxb/046SPYxYa5M19QYS/CBdf
         jn66p43f3bysFx1xQqBgseJJTY65P0juXZx5uQgZ9jbNC7d6gomduSaRUmiusOxnE9av
         XO9A==
X-Forwarded-Encrypted: i=1; AL+hErGpgt6nFrOzWgLf6NFVydChp1gO82jKqADBPSgZpDT9FJxMAE9cxhPMkRA55p4Fe9MLI6oVsfs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHX4OSPv9swC5g67vdj44TZDweiPbANFf7ExnUUCHDTd8LVVxUC
	U5sbn/beCkX/1MElm5WfSa7LwisSPA/UGW+6vDRL+G+h3dVf3ZTxFNoIBfCKHii985JkFGjauXO
	TF/5/xq/tl7kr8aHIy924R8n37+Myb01YWhadCyL1uFCMDPvlPZwUWI8heV8=
X-Gm-Gg: AZFdTZdScgnSP4dlrRKMXMpwXBO03ja5d5h/wUYKNxPkulGVEL/Stn/zHaj3Bj0J9o/
	EVseZc4bAgloj2vXShHXdq+zEoFyoFQWj+AOwtJ5HDkFrQO8v908lceF3N7608L/IChTc43Pz6n
	AzDDpmJWUqFP6hzoIJUjcnxwK+dARyRlOZ+ZAUpvWD96zFKcaf3ALcxlEEDlmhQkD3hnj/iQxV0
	FG5psrhuHleisSp3iJzvryFVCRKGb+sFrYO66vher27jzQaSpfbcE9ar3R4w78nS5/y174LBz30
	52ljCdXlPQb4a2wrEuyA0Q0gml1SPjij4vwf1M/LGU5Q2xwdndROcbjjeZeLeBZhoZ8sX48EzdL
	O24KJszXbkqzfGVKlyFQHvNE39iH31cYOiAbHiVA7uB9mc2NO+kDWH0QYz41liUPO4sHM8gIk8C
	OT/RVe7WTBe3NsuNGYCA==
X-Received: by 2002:a17:90b:5107:b0:3b5:32db:12d with SMTP id 98e67ed59e1d1-3b9b3a97c09mr4021523a91.16.1797823769392;
        Sun, 20 Dec 2026 19:29:29 -0800 (PST)
X-Received: by 2002:a17:90b:5107:b0:3b5:32db:12d with SMTP id 98e67ed59e1d1-3b9b3a97c09mr4021496a91.16.1797823768884;
        Sun, 20 Dec 2026 19:29:28 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb8c08bab0sm1136009a91.3.2026.12.20.19.29.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 19:29:28 -0800 (PST)
Message-ID: <35fcb7ae-a480-4f6e-af10-d6a0838f9df4@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 08:59:21 +0530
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
Subject: Re: [PATCH v2] PCI/PME: Clear stale Root Port PME on runtime resume
To: Ryan Brue <ryanbrue.dev@gmail.com>, Bjorn Helgaas <bhelgaas@google.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Priyank Rathod <rathodpriyank@google.com>
Cc: Lukas Wunner <lukas@wunner.de>, Mika Westerberg <westeri@kernel.org>,
        Lyude Paul <lyude.paul@maintainer.cc>,
        "Derek J. Clark" <derekjohn.clark@gmail.com>,
        Mark Pearson <mpearson-lenovo@squebb.ca>,
        Timur Tabi <ttabi@nvidia.com>, John Hubbard <jhubbard@nvidia.com>,
        linux-pci@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
        stable@vger.kernel.org
References: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
 <c5817930-2cad-450a-a7dc-48889b9f5eb9@gmail.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <c5817930-2cad-450a-a7dc-48889b9f5eb9@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAwOSBTYWx0ZWRfX3MkZxMr8U0Y3
 ZfwtyFRlmAoKJ+SJbf7RAT34vuUF0rE84HJ2839VZTASfLr6HxbZP4Z6Rbnp+uNpkAQCMc9JBBs
 yzFEAr74WfWDJo2EWYxon2mGZrmPAcP4G5zKsXxaPPo9chN6dlJfGK0jNk6oMuPED6r50WcQBOE
 2o7CSHp/ifX1JVxoT5A94+QkiYUM2pxxwVO/6hv5KeWnPRroDPQk75tcCE++PsxKrBhiZdljLkb
 a0HzLTrGgkGkbJF5d2EqCU98fu+utuiKZDor5Jg0I5ffOBUh6kPZiv02uDcaUpWX/6YxjO+ZkSC
 Rfdy0mLVFh8hRL7iIt8BkumxE6mlrJ19UVQ9hiqnmrvViqARt2XIYkFmIRFhTkrA/gDArgfTHMe
 mOHlzHnKhjLOPpsq3Cq5IQhfNLhUR+b78dYILZMz7GRX18HWJvG3LKT+2xuVfTAMXCofPhw3oyx
 ESCLu8v3PZGN6Zeg2tA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAwOSBTYWx0ZWRfX79y98ofaW+mk
 5S5Z8JnlVYYbUgja+jjzsUBSF2B5LhhkWxIAa+I3dXDapC75tzyqyjsYakhlAbVjF1fJdeM64Xu
 ZLWWaR6xeS4Odb5UpKmRjUEKmrmmrg8=
X-Proofpoint-ORIG-GUID: EVEMg5ZZVbFVHxbSjRVAp2HdhLDC60Uk
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b289d1a cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=yoSAFr9Fk3RZ6z5cpnEA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: EVEMg5ZZVbFVHxbSjRVAp2HdhLDC60Uk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210009



On 12/18/2026 11:07 PM, Ryan Brue wrote:
> Hi Krishna and Priyank,
>
> Thank you both for the reviews. Since you're suggesting different
> directions, I'm not sure which one to take. I'd like to hear the
> maintainers' preference before sending a v3.
>
> I tried Krishna's suggestion, and added a DECLARE_PCI_FIXUP_RESUME quirk for
> the AMD Phoenix GPP Bridge [1022:14ed]. It clears PMEs that have the port's
> Requester ID, and waits while PME Pending is set (bounded), and leaves any
> other PME to the PME driver. On my 16APH8 this does fix the problem, the
> dGPU stays in D3cold, including across s2idle. When the fixup runs, Root
> Status already reads 00030009 (the stale PME plus another one pending), and
> it clears both.
>
> Priyank's concerns about the quirk are fair. It would apply to every system
> with that Root Port, and it doesn't synchronize with data->lock. The port
> only uses its own Requester ID for its own PMEs, and it's resuming anyway.
> So on other systems, clearing one costs at most that wakeup's accounting.
> The race would have to have a real PME queued behind a stale one at the
> moment of resume, and that PME would only be delayed until the device sends
> it again.
If we do it on the PME driver, then you are adding this code for all the PCIe
vendors, if you find some problem in quirks logic try to fix that.
>
> The alternative is to fix it in the PME driver under data->lock and give
> anything other than the stale PME to the work item, as Priyank suggested.
> That's close to what v1 did, and covering the suspend interactions there (a
> runtime PM reference, flushing on system suspend) made it noticeably more
> complex.
>
> The alternative is to fix it in the PME driver under data->lock
>
> I'd like Bjorn and Rafael's input if possible. Would you prefer the quirk or
> a fix in the PME driver?
If this is generic problem it should be in the PME driver, but it is a problem
to your specific platform, so it should go to quirks only.

- Krishna Chaitanya.
>
> On the pme_poll: as Priyank said, it polls the PMCSR of the devices below
> the port, so it wouldn't clear Root Status.
what is stopping us to clear root status with the help of quirk
>
> Thanks for the probe() note Priyank, I'll fix it if the fix ends up in the
> PME driver.
>
> Best Regards,
> Ryan Brue

