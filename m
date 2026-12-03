Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294379;
	b=pT+DB3TlhoVRtR//Tci9VM0CVZH4frERgPY1ScAdtu/ruFqxqJ2EKL62arLAbkh5ICh9
	 8t/tCHObmPrlGvWeN+86kyTZRpBqj1lG2hjqRPqlcW46h5ArCN13DBFhR7By3t13PNUcc
	 kgdH06ZH5vBMeI1v89qkiFNmITwGFuUaDRAsOZYfCyheWyUIUa6+ji9h7UYAre0P8Ptru
	 iAdur9LorOD1bETs8H0646V3W2PAswmFCSBg4cqbKgHw4fVG3MqXSvsgUuje7Loa/u185
	 +Ho8Iw0m3bGm/9Nn4elTjAM1yLb1s5Vygpqx9DvDxelW+4HJ8q32m6foX2ElljY3GuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294379;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hAarRqXi0pAiHq+RKm5iRJp+gC7fRfEmwmfrqfPsRa0=;
	b=o686TDAtRTnPWbyIaTbnPucSY+BIlU288oCP3jKVpv2Edy5XUOcCjsKdVYCSWFdbiFAd
	 HAiMHU9iWvsh2hCJsAt2ItL6fDGKoG0QMHMxWKg/Cb2MISgCqKlnz643Ndr8nJJDoQEn0
	 R/CXkUhsH/QfTpzHRTSm7nXUMeAm6tfeFxJejLZ4asBcal+nnNXh2tuGO8CVYAZBNaCEQ
	 lvnOTf17CLpHEl9CMbkht0pfBfOmNhJ3PPmLeNWHWfbrbh6s5whOUiOp4I5Lz7Nq75R7W
	 QMfZQpdgacYLdEz9iB65enTnjO5H4aRCntGRMSxWt6o36gr24Noce4n6KVNZbgbXAmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nupcaNvN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gk76xJ++;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB6B6606A32D
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 10:39:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB6B6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nupcaNvN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gk76xJ++
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGaMw3324016
	for <stable@vger.kernel.org>; Thu, 3 Dec 2026 10:39:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hAarRqXi0pAiHq+RKm5iRJp+gC7fRfEmwmfrqfPsRa0=; b=nupcaNvNpLuYFxra
	qkeJlNGb42ziTciHqazWFxD64d4H+iWPLbJcgoPyJFChfW781mN5gHfF2elMvCFT
	DE3ayiUg72oaMePK4dDoStpdQC4SiC8rM4XvExr+medDOVLcYdKLB4aO+42ocCzH
	G8y6Cs96bKkCWfQ/HevGZgJdKx6LYrT9Va3dG+CI2C5aovv6wrV/1JZg/PeBSm0z
	UHBjfNdIYJIWZvI+M7+MiOJj77I1dvNKMDfSHa0SYumjLtc+P6hJUzVJoxTwZYkx
	Ywzk7DW7xhHYRggtHLOIMzeUbgBGGgSrWmLSqQdaFH0UFFX5l81i6T/ANA3f7l78
	p+P/hw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y79dme-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 03 Dec 2026 10:39:37 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d3ad11f50so21415841cf.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 02:39:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294377; x=1796899177; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hAarRqXi0pAiHq+RKm5iRJp+gC7fRfEmwmfrqfPsRa0=;
        b=Gk76xJ++0qItPgChnIq9UkAgNqCXukyVdryUfUF/ZFyRlnuQ/8zOaErt+uOStMzACv
         df1YvU39OSWxGx60abfTAEXO0wOOy8PU32uRb6wFvG0Y7jM9bEBn4WYFwx2XNNYA9gDr
         xn1NC9kNL19qtbMaGnBV3H1V6HiNmpgbwrIg5TdtYER7sn4lBg4LG2SyDCna4lgXESMg
         nB7inUkaLF7RO+qbM53pNAitwug5sMimKCWDOJDF9vsmDHf7weCJjP3ZaFXWk9AXYyMb
         jzOO9B5J6SFl1aKTGzqE/MyEfQrp8QuvLuAR8zmi1tpopRkDaTFk6hV07j7j5jqYXzcb
         GQNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294377; x=1796899177;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hAarRqXi0pAiHq+RKm5iRJp+gC7fRfEmwmfrqfPsRa0=;
        b=fVrfCqPUZUGrClSwR3tZBbwMyw5Cb9wmexwK1D65ThgZsS5BNYNvDF3y/HMzpxUNMM
         sXCrKk+lynzbESM+Xty0/fh6tOX00PRqHcfYdGJj8/EWSaklKMeQKaLdjUkFyCTt86sq
         ggVdAevtcERm0S9JDXsmqFyrnkiJu8SYSnniDvGKBDUA0mBiUo/znsYWHAehAQgwAT19
         vMrxEUbjiVRi0t4zd0mp/gGeH6+k8Mz/thUBCpg+iH9zmpGE/VpsJlP4wvcZnGROmEQu
         aAqaF5LKiP+09fPMyC/pJT2PW/QBbtJQKesPnY06KpLKW3WbRwHXWoy0l2jXGaxL65lr
         o8hw==
X-Forwarded-Encrypted: i=1; AL+hErHPByUk8uKXCwY0Xm/FjD2phPhFIH0G3BHUm7VqU9j5lnBNEGhs2BRtZbXSb3+mItVKb4UXYjI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/f0wGmY3bJhf6Wx11oG633JfKeLN2LQKzEa0M1wAN3v/6r9wsr
	1PVgD5QEi1E51+wPOl8kgNOpr7XMTdi7A8LSVBpUfys2XywwxVBGPcQZt23qn/SKKA6Xo4IPg2O
	Lx91Vybz1F2vfROhmoniTTH42qprkvZliN4qgXH3Uwk+qMe/Pog4HxWWdiMo=
X-Gm-Gg: AZFdTZfCaPhjFA/Hj2zy0PXDrUwZ+nmlqpuZL0ZSasSeWbW7yg8VGsk8kURQkgdFjjr
	P37UQU7icbcSCtnEiw+k4dctpzqC24o+oidBae2L7IQHg8xMWegGBxgpfdithH5Q32XpMKQUyzP
	AloRGjTmTPVX6bpMYIrU5OiuygsxE4Np0CiVhTk1ekkpC39VDFCWqGm6LdCdQz0YNA5VaxYYT9n
	m83sDZkfTlE42+Nos+EZ5XqJlsjwMM3mMr9P5R7zkH0PzdW8rKcMGXYlaA5U+26kjAMdigfrrbf
	YdquCAXdkpbJ9MedvwluDeAxs5RvJT50mhYaRVZjVo9RM1HCuxejtzqPIN3AKl2HBKLlzO2EG/z
	K2cQzpMFXS8AK8aKlv0a1PEk3ckkqPyz6WYYttfzKUfraeCMwmleEPrBtGN1aJdKbluEk3Q==
X-Received: by 2002:ac8:4912:0:b0:535:f9db:3b86 with SMTP id d75a77b69052e-55e2ab0c37dmr18133921cf.3.1796294376898;
        Thu, 03 Dec 2026 02:39:36 -0800 (PST)
X-Received: by 2002:ac8:4912:0:b0:535:f9db:3b86 with SMTP id d75a77b69052e-55e2ab0c37dmr18133721cf.3.1796294376474;
        Thu, 03 Dec 2026 02:39:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea3701sm1492900366b.48.2026.12.03.02.39.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:39:35 -0800 (PST)
Message-ID: <ea010cdd-b72f-473d-975b-d95a2df07e70@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 11:39:34 +0100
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
Subject: Re: [PATCH 06/10] mailbox: qcom-ipcc: Remove IRQ domain via devm to
 avoid ISR use-after-free
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Bjorn Andersson <andersson@kernel.org>,
        Jassi Brar
 <jassisinghbrar@gmail.com>,
        Kumar Gutta <vnkgutta@codeaurora.org>, linux-arm-msm@vger.kernel.org,
        Manivannan Sadhasivam <mani@kernel.org>,
        Raghavendra Rao Ananta <rananta@codeaurora.org>
References: <cover.1796286447.git.lee@kernel.org>
 <461b81989c852bbc9f1340e98f81dba49b828667.1796286447.git.lee@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <461b81989c852bbc9f1340e98f81dba49b828667.1796286447.git.lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfXx/TCkGxD3jEU
 mWOyfOQdLUB+jkGQD/kgB1JerWJiHlN1a5c6KQYlhucSuUrONFqTPDTEHnUJr2Ie+tXum9uzeAS
 8ek4g8+K9aXGJtT5W/t+d3Mxs3qttXLY2gfvqrlvojdJEenOU/Xoz71uiCLmdhnXZT3mTvpYMj5
 LllvCbBSXtDgRUd1FzgJPIP9LY+DE5fEssOigUvk96luE7fFMADjYJCRI8anLLOyxL/TrIzw0XS
 IiCt2kA/J6E803MGTW/Wrk54GpNNV+DXIolyPLzCrsGv3ayTYOYY6m9LENMvHf5NQhOYcVBc7Ak
 IDo7RKrTBVGyU5TUYZV4N1Moykkd9Tft8PtWV6FZrzWfWdA0icwwagpv399eK6YOyNLizUdo90N
 B+EQPkN/Z7fN0Y1QhOeK6mSeDd0CBe4pb1X/viHifx5KwMW4jfhpwUsl8JS5lLJEsJOguGB9xV2
 HdAJqk42XBLcM7QO/xQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX/qH4erEqwSc6
 M3ZNBTN1CvFngD7tJ6ZFfuCJn2j9BpkmDI0XNziFqggS1DtcSw61+/ongE1c6BJyWvoBCc/PO5K
 DuWFJMx12C9D+E5xKDXnwTcoCUGnzGk=
X-Proofpoint-ORIG-GUID: NO87VbLHBqRWg9kLZs5wOEF1KtttAq9N
X-Proofpoint-GUID: NO87VbLHBqRWg9kLZs5wOEF1KtttAq9N
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b1146e9 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=61CPhN0ODZCNHQRGL1IA:9
 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030042

On 12/3/26 9:28 AM, Lee Jones wrote:
> qcom_ipcc_probe() registers qcom_ipcc_irq_fn() using devm_request_irq(),
> but qcom_ipcc_remove() manually removes ipcc->irq_domain before devres
> frees the interrupt.  If an interrupt fires during unbind,
> qcom_ipcc_irq_fn() dereferences the freed IRQ domain.
> 
> Register irq_domain_remove() via devm_add_action_or_reset() immediately
> after irq_domain_create_tree() and drop qcom_ipcc_remove() so devres
> tears down the IRQ, mailbox controller, and IRQ domain in strict reverse
> order.
> 
> Fixes: fa74a0257f45 ("mailbox: Add support for Qualcomm IPCC")
> Closes: https://sashiko.dev/#/bug/linux-f9f9c7a3-ce00-42b7-9a78-843c2f3712eb
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
