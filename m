Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245911;
	b=xTC0uMJO6IVJEk3vD3SC9BqKQf9ZCPU58n5d0BqMuHoPBoej28YqhasN91+sOKSRzqVi
	 GUX7LLNENMCupIsSTUlfarYa+AuYVIRoSidFL3IzZlUY+P1Vwa3tdjQ3dnWwTlGWfx28a
	 +39oyN7/Q2tp8KOInO3cHId3NVwcKSAnQcFe11WqMkIYmd9/4k17baRJ63wkoljcB0TkX
	 HlcaEahwex/se3lchvVtzkZ2ckTJ5xHFfLE5gEsOpmLnjoyI8POBHvFlM9bUOD2CQvREr
	 2BiaGudSUVye33u0HYeSxycT12ewolhAe+kdjuFCfQxA8LrmzLpq+IY+j13nGT0V6oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245911;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=f3uUJqRb6Kblbijns3SkDutslW3iQ1iStVsP4o/fgMg=;
	b=SBrlweoCXuahUhLknHUjNv+f9bguSyFfMc/KG4An764TtoQg7+fKwtypBc6VRf2US5qp
	 bpn20XYj3w79PqYzWjYDNZy3GN32GWoeUxfKUfZZnGTTabYKAk8YEwl7V+zA7l0VIgHb1
	 2pHviVjPJaNd5i0u6P5xQld5EveiMulObzKFKt7Z3pD/5rANtysAMCLvlk+w4mGTVLOUO
	 vhTP4mvcfphPfx39Kb6+qZrAFhEh4oM5SIFUYBxQ4kJyotIYx6oXyAFFcuc45+gEHe4jj
	 ZFgaNd73+PO+GHEQ3rW2l8LR1bkIEfZF5lpwJ4R72WIwHbi1pWM8PaaaL/v66eGyWMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FXX+rHV7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hX9BpnjM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B126606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B126606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FXX+rHV7;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hX9BpnjM
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAh60B1509988
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:58:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	f3uUJqRb6Kblbijns3SkDutslW3iQ1iStVsP4o/fgMg=; b=FXX+rHV7s4pLVcJK
	dxmEY3qUc1XZZqHAW0ncMsUnHRHIP3eF6YESQNG1LUsaRgNBDNS9JiAhTePbL/rI
	rmxNsncjyKT6yB5+ib7ugNJ6CFOi76pAzRfXXvuX7DmjmMJdTLfEowxeYpVUIB9k
	IOSt6PLWL9yvInpvfXHb9FSNT1mx/08Ih2/nHR92KudYVKEdSfCXVsXOYKUjTOyl
	Umb4H7BY80BpjsIxXURIJROgenrtx9zaju0aIi1RrIxQBs6BZIszUkuTegXXjd8+
	CGkcONNd2cRAzqbCoFIyELXFSw8kWGHCZw+R6F6VpYidPumywbY8rN6AFVrHIQRn
	aAQgFA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje988706-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:58:29 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55eafd730b4so2626061cf.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 02:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797245909; x=1797850709; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f3uUJqRb6Kblbijns3SkDutslW3iQ1iStVsP4o/fgMg=;
        b=hX9BpnjM53w0WzjFSnz83zKGuQbH822A9YXTgXGO0JF3tX+aKSy97bFwVSOebAGo9p
         t0/VTdNfB1wY8QjrZsPGc4G+pQm8BzNYVbr71V9nWvjAbXDUAmZ4QJPxc533HukvxkLB
         KFxhyUA3uKP0DT/3HwPq7D7gzijqlSjKJ8zJcUPTRf7+MfYUzEWFFbu+SsH0qikKb1n+
         0Q6RXc7AbbwllgIkSaOiN4m4LLgB4Vt8jRRYW1XCCwoFED1Hm1Z4aq1AiE+SgkkN+pNa
         +/aHCmp/eZdBovGsMR5CGmxsSem0WAWtgZ+ivGY2s6C70bzER0+hbNYR3Pdjzquxg6v9
         Tigg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245909; x=1797850709;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f3uUJqRb6Kblbijns3SkDutslW3iQ1iStVsP4o/fgMg=;
        b=vUNZEARypVouHMG61i7L+u8Dlcj4s0QN9d56qXPaeupCEimhrRhp1pVHaPmbNykXmy
         aVtnF8OS0+UxXOkNFYs5ahP4kvxN/fdUoCHz2Xg+LsXbRaufWxr6zfWj3NbjTF5cEi2S
         jsZO6ycdLssh0IrKjJylXiGBWrTMnRxDNsektRHG5T59CoznCu0fP4y5BbQ4mum4/VhR
         NDqHL9mbENPA+z/OEPxKBaiU7BaRUGcH1q2c3rv34MxTSQ9cBo0BGVNHE6vE3XNzzyv2
         3AmuKr0aiRmYYvtYI6JEqlWfkRW3FChW3+wDJ59W6PAryf9aQr9uF+UhIfG65h4SC2Bb
         +pAA==
X-Forwarded-Encrypted: i=1; AL+hErHPOFlhhW6c4qndGtq+fDijfA1BQxs47DTLdbtf/uGs1gPAY2cAarwuWN3x0CIi7r75cjTzjoE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8hDzvH+bnann69Pm4eTfoYNXp/LPDTw2B1iOemB3RyjO/uVi/H
	eBpuCSS/tLhv2hbIl6parNRhyWUJCPEfwjvfMDwkcSyO4+yJx7tkf8RrSPl9FMB8TifVBg0bsEu
	oIh2XOi3ExDgtMP0FDm2fUsTZEF6oL79edgxsNlUfcmVNJiEpht93/VWHGJ8=
X-Gm-Gg: AZFdTZcu4UtpE8MMd7QtJgmdKUrH+6Qoci4zCFndVrO6h58AndZqnQCgeaG/ZvJ9LqY
	FBx1oWqea3iA188gYtvTvUP6l8AYEIZogNlf6gsVCmO347uViWWcekT6zaIhojpGhadyRXO9ZZx
	2KRb9vqCVOGm9p3zG3p+J7t9m+xkKTep9sH3ofWuBb7OnETZNslRSFJyBZSBgvX5lMJiFYbuYR+
	hB6qvWSr1ZZKtkdYVnGtdeVB+5/5u/Oz7DtGyF3pjE6F3gUf/nw+PhAg/Bcph8oQPe2Ki52sxyl
	XNiWC8a0RaGjLWfGYvXEUABobZKWNxugelpq8ZAbD0RPoKBaM5maMupvjc7k+adJ++GmA8heNX/
	71qlQs3Vp2YSrcuzOAm1IuwMBvqHtH2V/yQViJHqhyR6J03bfqHB/dqliJ7+xVsMQTX08jmo=
X-Received: by 2002:ac8:47d7:0:b0:55f:5a27:cf07 with SMTP id d75a77b69052e-55f5a27d000mr89162131cf.1.1797245908846;
        Mon, 14 Dec 2026 02:58:28 -0800 (PST)
X-Received: by 2002:ac8:47d7:0:b0:55f:5a27:cf07 with SMTP id d75a77b69052e-55f5a27d000mr89161911cf.1.1797245908464;
        Mon, 14 Dec 2026 02:58:28 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017892b7sm163687766b.20.2026.12.14.02.58.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:58:27 -0800 (PST)
Message-ID: <71d90d6a-3f30-4ab3-863b-47fea07fd536@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:58:24 +0100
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
Subject: Re: [PATCH v4 7/7] arm64: dts: qcom: sm7125-samsung: enable
 remoteprocs
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Stephen Boyd <swboyd@chromium.org>, Nikita Travkin <nikita@trvn.ru>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        stable@vger.kernel.org, linux-remoteproc@vger.kernel.org
References: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
 <20261211-sm7125-samsung-remoteprocs-v4-7-6373edc3cf60@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-sm7125-samsung-remoteprocs-v4-7-6373edc3cf60@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b1fcbd5 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=YzURGcWesGG-5-xJePcA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: HFhSaySqFAJB39JHadBPDeL-LsWFcN1_
X-Proofpoint-ORIG-GUID: HFhSaySqFAJB39JHadBPDeL-LsWFcN1_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX0I/D0VpMFfS1
 HaxHm/hv4Hush3XKri0jlrbcS7boMw9Uj1NgbWS0OOy9XQw0NsGPXq0G47UH/VO3es0GFZYXlo1
 s7rEHlUC1Eh16nMGNGzpG3vOuRcLfmoHe9rF3W4cZcNqHDiz4YwexKZaiBFaeuYO7sPNRxkfWGV
 43rVINs5VgDGwFF+ED6uOPNYejj7dMopismuJcM4uOBTTDDZpFJo/vI0AipHf5paUxZcWsEM49V
 8x6zP/C9lfLLBmrLu9YieV91/bcLiFAJRx5LyXRPjuMfZ/cezqv3cQKASmSA3XhzaTF8SDpYC9g
 3yfb/rC9+kZHEAZa5HzxBP6yiupth5J44z5R4NJmY7ycHV0eQFVcTREA1uKttfUYIxrdvUjAx3p
 Q6gkX/gMEomT/2/zQDrdbPGcfFpCu6h3iesRjchwHBjHIzrNmZ0TbO+9a6Sv2C9C//dwylSu3l3
 EC6C9vp8O4NQQ7vRsrA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX9U6de55VgzqY
 2hj8wRqn1tjKzl+1VIcCuH7yGxn1+uEpunKXiQLI6MrISkWl5J84dQ/KkpwuDsJu+n5OruHK3hn
 zlqDS2A0wVAJMzkRGG3cwwnvXoMO3hg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140043

On 12/11/26 5:48 PM, Erikas Bitovtas wrote:
> Enable ADSP, CDSP, IPA, MPSS remoteproc and Venus video codec nodes
> for Samsung Galaxy A52 and A72, and list firmwares needed for them.
> 
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
