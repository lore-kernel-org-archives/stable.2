Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782767;
	b=HqCjZ38jAULV+ubhxice/BRwHS38Qj1QHe2EQ7BOq1AIFa1+Acrite7/+tAasR5hq+5f
	 0wYejjyb7JArNEvjDKToCHot1OMxcu2MhpvVyewbzAOy+YvK5Xh0MaxYQ7oif8hogBRt4
	 tTSJE6Vp90BROhTHzuc9x69BB6ys4GlF+HT+ybcKLIpttkjUIGoLejFMmn4Mcee/vyNiN
	 yWeYIP+0y4MViuhqmIEPKw20jEO5hdKf42t8kE81gkltcoD7TOr5XCRFnh4puuZ1fMltX
	 swJeHGxlmCCbq1SW5JYI863YxSGyGGkmVngItJBbkAZ8PsZJ5csA/1SEFpybdZ1yO0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782767;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cBQaESGPfNfDhRQO0fJSzwOM0IZkZhXFuZC6pZYYIGo=;
	b=DWpT1KOz5vZjJSpXncmzysvWvFPsXikG5hpgoD/JYypCpH5MS9qrmfc4pX6WG+wnSmQp
	 6L+A/N0No1FTuA0nvWGwlZm5tS9cfsb2xf+w82uCaK3950TMmCKpX7KE97tPHSm5vrhOH
	 TDbBmKnq8JvmYPLHJoqKvK25bz5q+rybNq4rIuLUUdsDj3TihkrNRyb/mDKLRgIgW7Kd3
	 0ucXKiIlf43CSqwPpNl6d3dQs8IB20I7EhE8ZfO3MqbIaMHI6hv1yjeV/Z+31FRTDSnro
	 EYlIPgQY2RE8vyj6BHpqK2T7P5snsD3RBHrQJZJ7z28mtvJGxiVjovottk5AZ14zffA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=peZxK8bM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z2bTsTIL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15DFA606A320
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 02:19:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15DFA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=peZxK8bM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z2bTsTIL
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Kjvgx3466479
	for <stable@vger.kernel.org>; Wed, 9 Dec 2026 02:19:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cBQaESGPfNfDhRQO0fJSzwOM0IZkZhXFuZC6pZYYIGo=; b=peZxK8bMB3rgLc9v
	URhl7nhQK522i89syHdq/mjwoKcmsXoeDuLVjyVwWLYd4+y+mfAegQa0IpI6X/nn
	SoZIZVjUGunFLumQWv6e0+DZ/HHsFe9f9h7Oxbki3Qwoo+Kft0KpGJchOZeG31mR
	ExdwzYqrTPUMpqVIXihCAHVmV/A6YFr/d9FDohMIFg64vznShlAUFyzKQvKhHudJ
	ofTibO1+obIMXPlNiVHLTd+7DUh+ucywitDHHxg6v7qf7cBK9odQULhmu2qcQcyh
	8DdMhItKJ2S0NCXH+BCsgmRfOJp5aTUCuTEp5u2UjHN6PahDqFGpj2IoHEcoB3aX
	4wytMw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh916nw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 09 Dec 2026 02:19:25 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b58400fcc4so98253a91.2
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 18:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796782765; x=1797387565; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cBQaESGPfNfDhRQO0fJSzwOM0IZkZhXFuZC6pZYYIGo=;
        b=Z2bTsTILNbW1lByBzQj+wsqEyWO2j5oVZ0O2I4U2fJrp09UADdmD64kIIKRVy91NO5
         VuP0Xvd3fQU99MbA0j46YT25snntkiYZ1zqVhJQZuy98d13bAMhC1o8pyZpV34qc45JH
         sfq7CMSnxYcvR++9/9ZXYQCCe34HzTUfFcjpJn5W9a1VbCmTvgVqqGRkTEglltF4ejkV
         ChrcIGCEmQSM2pUZq3AnKkS/132ur3SQi5YLwXcmWMYSFAGBaVRrBVQuuCSn1EcnpWuF
         HYlCxOcsj9HXvFF9IHiNtZFyZ7U4WXNi4O2LnbGNbYQl5ir7YXIDyKhY7NA0GGKqvMme
         JsLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782765; x=1797387565;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cBQaESGPfNfDhRQO0fJSzwOM0IZkZhXFuZC6pZYYIGo=;
        b=lmtQ0sEsJ3wHNZkdHv4zMdke5TmJvL950TWG+ihfMd0CLdGO2HBU1P0nd1teOUzRKv
         uqL5VhATsBk3eaChY7y4Lffq5m2n/aRHoOA8gfT+hOCbD9Pbc6wGLbPegCQQH/ReYIq8
         74eh8xa5qejsGwmkDkqamrEB0qfsQZSqsguVF1yfJA6JUWL/U9eYxmbsxRTY2LFp4SXB
         ziQjvZg2O8otzzLC3yq3lwkdawSG1rPjQnQXNO7tWkAQ9RZFemTHTFvMfMWCROfY5x8q
         zjfdJG1rmsC4H+TQnKXzFkA9DdKqZOI1ZwVGcNt8lM70J8qklBBrJGQHfeWGp0/qB/+a
         btSA==
X-Forwarded-Encrypted: i=1; AL+hErEFmYIgY415nJa4bHKCCU+GViOJk2gnrKsEEragreP2rUOuepPyPjPW2mBfDgnFgv6PyMGXQWA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1ULu8en6hB2Ufd28VqsRTAmk5yxFDBDgQOkUJPH2IvM8xeMDm
	FzqKX3AdFVTSbMiP/OoR/P5BBCppqCwhFV07zWQRBUS4eXwdo7YQG1KGRNDcy25eRJ5aPEYPYvU
	2SAHOtY87k8UhkN6SVMGSJWnHNqQVny6mQPMQj7WsyDXdrFLJZKw8h14tEa0=
X-Gm-Gg: AZFdTZcF5dv7nwQjNpe4KHYenq4pfzomZl+/Ccd6HYIpmPyEuDnsPqeDgJUJtIk/P0K
	HZl7u7lJN6UdhtHJD6tySJnk5Sycjon1bvlMvNgjcM5IzQZVx0dNjcJKkJyp9C6TqFxn2+IlaqK
	TUWZT/PZv1kLGHCM2Q0sTFwCgpJ7Pfc+nwp9IRLco0q/jxT+gpXebPp1lmmdhjonexJU6GVHfQU
	iOGMfscggOtR5n/F9AH8D705iThlWCTZlLhERlcCv8dmXexPyygoVf/urW+l0nZ1MlappiG0WyH
	9+HHuy81X/E2Ij/RCcJ3VPd/wvG9jceQI8HYfK1GneeVaAm4eK92kPZzfJrgG7SG8OasA6By6EN
	n9DNlqQF6bjPu5nGu5d0BgI75FP05bNb0bYzbhMaZmqIlNCCni+ADzlMCyv08I0kh/Do7KthSnP
	6VvmbrK+Kak2Ein5GIkRfgvKi+bgX6nWF6DPjRdQ==
X-Received: by 2002:a17:90b:4c09:b0:3ac:a7ee:6785 with SMTP id 98e67ed59e1d1-3b87039fd91mr2434357a91.1.1796782764898;
        Tue, 08 Dec 2026 18:19:24 -0800 (PST)
X-Received: by 2002:a17:90b:4c09:b0:3ac:a7ee:6785 with SMTP id 98e67ed59e1d1-3b87039fd91mr2434318a91.1.1796782764436;
        Tue, 08 Dec 2026 18:19:24 -0800 (PST)
Received: from [10.249.16.126] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc7fd9sm6652774a91.12.2026.12.08.18.19.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 18:19:24 -0800 (PST)
Message-ID: <95e34964-e961-4aee-8ba7-ed974b27c2fd@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:19:20 +0800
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
Subject: Re: [PATCH 7.3 0291/1005] Bluetooth: hci_conn: Fix SCO/eSCO
 Transport_Unit_Size for HCI data path
To: Thomas Zeitlhofer <thomas.zeitlhofer+lkml@ze-it.at>
Cc: gregkh@linuxfoundation.org, luiz.von.dentz@intel.com,
        patches@lists.linux.dev, sashal@kernel.org, stable@vger.kernel.org
References: <axFfOf7RbS51mN8S@x1.ze-it.at>
 <dce6ba32-bd35-46f7-af6a-84936fa2b7b7@oss.qualcomm.com>
 <axX5pp14eB-ackyi@x1.ze-it.at>
Content-Language: en-US
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
In-Reply-To: <axX5pp14eB-ackyi@x1.ze-it.at>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b18baad cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=LW8bSSmbKsFAw867QmgA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfXxPWAscQrdF55
 ZbQRLwNLMY/EMfUeny0W+Uhr6hkDk3PZy2+prw+/g6Wc6LIQL/MGHWrhijZbId2a6RoxqdT5h2J
 syQZBFyg4BzdXS4apzEzt/XHDydXbEspCgS2x0VK6PRsb78cnwMjPdqDc9khXlYCydKJU7kNiad
 uJ0GxOZTd29EscDxOUN8r2jwRR2nOOg29zOoJzkOI7ZgGXyaGqplYZaX/DZfMTBASEz05L1jF5k
 7h2pYzl6IggIio/yS064D6hpbDHIA03kDoh6VlIdFPteakUO8j4snKyzcNc9RXcuplotMdMpTsr
 FmU5CWVqjUPUrozPEdgJGmtSx2OqhLVrbH/E2suZQ3bWQIOmPB1I8RzMVWmzq3qFC1/z8ZHz7wj
 RuCldMkzguFyRF08akkh2xHLy/wlq/nx85gflhOsuVN1fijP9GZjU2Jv0lxLReYPq6ozhBnoWJ0
 nw573boUBMjIwMQz5bw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX8JUdsZoXuIca
 CcPfBKYZvLPuV2z/oRujsVCl9iKUvl5uznX3kewSCuRbI4/cT+Qfh82XgENM3SJzF/fEQTrUn/6
 aRJFqIfkdIA/PSh7FeezG4RkquZFFwg=
X-Proofpoint-ORIG-GUID: LJuzSXKKL5zKQygOuhKu_mn-8OdFaMPu
X-Proofpoint-GUID: LJuzSXKKL5zKQygOuhKu_mn-8OdFaMPu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090006

On 12/7/2026 8:11 AM, Thomas Zeitlhofer wrote:
>       The controller rejects the command (within ~1 ms) with:
>     
>       > HCI Event: Command Status (0x0f) plen 4
>           Enhanced Setup Synchronous Connection (0x01|0x003d) ncmd 1
>             Status: Invalid HCI Command Parameters (0x12)

This looks like a controller firmware bug as reply in this thread.
