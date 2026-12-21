Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833741;
	b=WPZj1LhqQgwVty/nlwsUzX1EHrjTQYAnPc6vLKezWyYAkN9jrZDx6k37F2AbpJmSPiUI
	 WBfXMydl1QwcVeSPFL3Ibnk2fRspEDbjDi2jZnG50hHGmf8qmPPvMO1IFEwYbmP8D+rlN
	 Tuqh2+yzcSRw9mokBT9Y/TOuHBNlH3jP2eNwNj/hamFES0f/0H3VGTClwaRjHOiLNHtIQ
	 X23vKo5Otb1f/1bj1ynens7Wu14X1GZT5nzJLHTzuZtq5IUIvdggqfPMnpEWoERuqxA5O
	 jABVCijvmcnmbvhBtlsdBePLoI2ALq/tLLX3pnRM2wv7w6pdCn4QYdGJopbhf0J6cAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833741;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UA7GDHnRif/cIppz+PMaJBh885gIGI9kasas81hzQ70=;
	b=IdB7GU6PW4Vw/s9wAOppEDDSd+yb1Jyr43GjxHznbRkYp/PcrbS/fRofu73NZx4HQWaW
	 HQUfO1Gwkk6iXVzgOMLIvfxhVjHZKZ1ijlBAyc3i70Bqa/HYyE9lylhUI73YGxpYAJCF3
	 77bTRh9yikjGF/DWDJZPG9CGFezjtsTT/0J5cqjgkGdZvmpq2zAcIKbQlMgbel8j/5ZuU
	 MNuoqQP3LZgF2cwOgp7fPZ5acPE1hqQ235Z32jWpwTyX+HOP3m8B4TdLqstZyAcid3cWM
	 Wb77lYRWnyf+12zn+aKgGJeDj8ojaXBRtYdSr3nUFu0LpsXSiIN6s4fKB48E+TwqXdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fk6NW1iO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KMH59GhV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 575F3606A683
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 06:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 575F3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fk6NW1iO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KMH59GhV
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aflw3602938
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 06:15:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UA7GDHnRif/cIppz+PMaJBh885gIGI9kasas81hzQ70=; b=Fk6NW1iOjo3Xti5p
	5NRhFyMnfhzhDvQEYkedjCSVQzK4Xbp5Kkp9/iEcTx5cTHG+EEIfJ4lXpF7VVott
	ByxS2w8gWsK5xo7XNPuOjsbpFtPeb8t/dpmkuVSaBJu2RZW4pn+WvjLq8GlWHiAG
	4rIKrMj6FGlEdrRsCT2zzFriZDVpsgVA1rXC4q+ujO9sdUSJSlvMAxFUVqaTrJ0y
	VIfUw1PZBa1uLEojlR1um/MlMlI8JQ4JQe/g678+Tkthy4IJroJjqe+St+hRI0UB
	xm2Z8BQK/iRIWxai75LQiMCm5Bc2GbkZRjxqdIR5uPLmT3y0aefNjcFAjPVorMrc
	WVMFzA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k4rsv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 06:15:40 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0e9e61bc9so2698195b3a.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 22:15:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833740; x=1798438540; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UA7GDHnRif/cIppz+PMaJBh885gIGI9kasas81hzQ70=;
        b=KMH59GhVTihpfvJ+skYUMbpfhZZBhrq4pc/qwNKVr+sGSB237akg3j8YvC6ehVABe6
         7bBRMDn4ciuoACWb+wpasSHKIzK3WcZ734gOU+isOr86McwiUKBBHv6+4W5AcD4Ly8oq
         c+maguByqawzPXbICd16z/3RNbGOmTqdYbxEX+5ZJfDUfmLjugPZ16wlFfhPIeAWBSiL
         Jx7UYg7AGRkIa2MKXQ7J1lNSn3oX8/uBdio8g5e5AJ/vV+Rb7fKmFBOzLru7rFbs6sQc
         9lqkheIhMxPSkdg9ni6U+7HHsE2Rs/4sJwUOdjmtXlUuMKJrBXIkbM4+z11RirMRwkCm
         p0iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833740; x=1798438540;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UA7GDHnRif/cIppz+PMaJBh885gIGI9kasas81hzQ70=;
        b=uKMBHOxfoR43y8TrsVearc6X6DURcZ1LgKhS8navZpdXWUsOjQuytbhkzjKucsTgZK
         HOB/yhRdHbBIif2ZWbE5vBP+EuWosyYeby1dURrlcu8tkU93mobJpRRry77aWO27oxz7
         +bqCb+Uq79KlDKuAjoeBDTjk/5l5mcSoPAtv8Vk23w43GAgoXVg9oppx1j9qsdxt4mOV
         RvQebYOfGe5WVwtUcvuQX4Q5JcQxQ8skRt/K69hMA8IjSqQhUb3D15kasdWFpPRBqHjI
         HcTrOuP5v85pZInT0lEVRwAhpXMFETOWcYLlQO+fdkLGSo+v2pScKxtCVYzK6NXVgRaq
         +OeQ==
X-Forwarded-Encrypted: i=1; AL+hErFTW8SAK+2o25xq9FWf1/UMYiAX/N4ZvaAOQICuNHVruPRsCBLVw+I4Ua/IC2d2q3+G2RSWen8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKjU3pCCUFO3L8AcBeBlXo1GHRbbftUoSraxNyrd9dh+skarmU
	ja59Wtxu6/2NagPkMXqP9vWH/OJYXsns82vr0IAVM8cjTzY2q4oPTfnJLj/pFeT/pqSe56mbRzf
	3FHjmaiqsbJUTYO5TDne0ta8R6xGfwwvvvpwxmdcVu+YGqFXyLzWzVcunKDQ=
X-Gm-Gg: AZFdTZcsa6xitm9qRFam1+JbK4KTnQmkfjbxb06dWbn1BaYyK9QM2TcZHVHaUF8N/sQ
	M6ZMA9C4oyMqvO+yh+uL4jq1uUh+im5p4aoEbxkY9JvAGviZQnVQBSrvikZoVTGQtEXi8r6nQto
	X2lBpCK1O567kZ1IASBkLVdp2AHcOnLRVrMe2CNAHmnjVOjEZFqEX5GQFanqltqkClSN4swghaU
	2ZMbe1HPr0U+3EFaOhUATJLxTDyByK2f7/sEBPnaJAivLvigcDbwvrTEKSByp4UutYAyhG5JHE8
	VWCdHq1D5egtBjIwdw7aZQTnfxP2l32tKXnY7kyX3o0PsBg7hIlZ61CM5GTbidrc+rREe6XnQ+p
	6rF3wcDv1ACROR+ZDQlhAsajl3l1Kfgdy4e3qyV1nctFXRXgOvPR6S1lPfTiJGnkacOb7NoI8hV
	tOaZx6oQBo2VIfv9zi1w==
X-Received: by 2002:a05:6a00:ae0b:b0:8f2:49f8:84df with SMTP id d2e1a72fcca58-8f249f8857emr3871845b3a.53.1797833739812;
        Sun, 20 Dec 2026 22:15:39 -0800 (PST)
X-Received: by 2002:a05:6a00:ae0b:b0:8f2:49f8:84df with SMTP id d2e1a72fcca58-8f249f8857emr3871826b3a.53.1797833739335;
        Sun, 20 Dec 2026 22:15:39 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f245d9c3a2sm4468304b3a.0.2026.12.20.22.15.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 22:15:39 -0800 (PST)
Message-ID: <ec6f398d-db18-4271-9a73-078bead3e9a7@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:32 +0530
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
Subject: Re: [PATCH] PCI: meson: Raise N_FTS and advertise the matching L0s
 exit latency
To: Igor Velkov <iav@iav.lv>
Cc: Yue Wang <yue.wang@Amlogic.com>,
        Lorenzo Pieralisi
 <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?=
 <kwilczynski@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Lucas Tanure <tanure@linux.com>, stable@vger.kernel.org
References: <20261219-b4-pci-meson-n-fts-v1-1-65985ef811c3@iav.lv>
 <c040920d-d656-419e-a137-0eea306057bd@oss.qualcomm.com>
 <20261221-072422-re-30f4aad6@iav.lv>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261221-072422-re-30f4aad6@iav.lv>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfXy18UlViNuBN6
 VALMC1rmepY0Hlrzp03Ln3wC5IsPToS50Ma2R5m3QrW61piPZ173+rZeKaty2o9kGewaw3p8rSY
 FCuMuNqH7LOaqWZ2MYxijHDYvXi6GXI=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b28c40c cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=qiMJ5OqIuosrAXHajjwA:9 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: RPRx8q_1uY7ivizYGnFBEVbvuMiickgQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX7v/iUhWoBwAR
 1dFLyRCMftAhlRlWpdY+GWCmMDnpnAxMo8j5OpQ98tjjnMq0ULUn3wNrEO4K2JMKniO+SH1eI+W
 35UMFGOSYwBJJtP6TxGWVtw5zcH1Mp3z5QwD44aCgZ4Gspa87/UHb5gB+ZG7Umorwx1PXNLB2Ok
 tKlWH6LRjQbuqrtyzg/U40V9ufAyIOIb50JUDK6ZcHwsjL6CpmFhr5RA4TNI50qZNRPLUrGodpU
 NxoOSXmAbU5CuhOryiOznzSedcKUbQm2mOoyDknU+cYJkPZ5fEk0GMmAmxGX4aiuH5hgnraNpG6
 CSUGw0Nl+TDKJXbDtDLvwwrB+TX8y2wTZZDDN+qt1vbPSDQoHSOQiBRzQSE3MpAhY//EvjmmFkv
 TD29Tt7I6yFkjcZ7ykut83Hey27x57WCHEPfZDaYCpK/zgEToQhkwfS69ZpVURtCUGLX+n1+Ixp
 9CEP0QAFMAZhSLOk2VA==
X-Proofpoint-GUID: RPRx8q_1uY7ivizYGnFBEVbvuMiickgQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017



On 12/21/2026 10:59 AM, Igor Velkov wrote:
> On Mon, Dec 21, 2026 at 09:15 +0530, Krishna Chaitanya Chundru wrote:
>>> Set 255, the maximum, as pcie-dw-rockchip does.
>> I would suggest to use devicetree[1] to pass this information for the platform
>> you are using seeing the issue instead of hard cording in the driver.
> A devicetree property suits a value that differs between boards. This
> one does not need to: the only cost of 255 is a longer L0s exit, the
> patch reports it, and the ASPM core keeps L0s off where it is too long.
> Do you know of a board that needs a different N_FTS?
I don't work on rockchip boards, my point is we should not hardcode the value
in the driver in this case, if you think device tree is a overkill, use driver
data to set this value, in a new controller in future, or a older controller
if you want to set a different value it should be doable.

- Krishna Chaitanya.

