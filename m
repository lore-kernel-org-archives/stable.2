Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261943;
	b=cMJ26gtsxFlyIxlIiQbxwKGGp5snfjuWRb5JVedQ8kqt17/HAyVtp+SAcIGZI2kHEsdV
	 U25BQ6icbDSD1y5gfAePrVfCy0fbJRm4CEhRtFSSLkXCWFW3AtMYIxWRbL9Wnmniev+Tq
	 9aiu/iz2FEj4SnO16LsQ1fOE38eDMUg0v3sKg3h05xgFVy8mPNCdeLSga43HgPCP5CCed
	 yJR9lqzlNEKZxrMHz44s7ULA2PdW8tKbwchbRLLDOCo6bkGOlKpP4wZVZKFeWR2zoMHvc
	 T1Tph/7AJ2baaZArL85fR3EdZ5XEiQpX+jlJOOThIJAJezTgP1OxJahMWosDpF9mSog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261943;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IFyE7BGHAdlMn9h6CxRhH3YbGdvavVRDiRTLifah60w=;
	b=4TYQwf3E4VJjBnZCmDs8LAk8ZEoplwQfdmNwDydFwAeNLu/maZPOs7xGEP0wBhD9YIql
	 mJxlyzr75lf6jkWANQKnk8g0xrJI8U0ed2EUj8H/kFG/2oji83r3dy1zDqOKoxaEiBH2X
	 OkJmwPuyYZdhvXNYjgDV10EhKRQuYW9ctBtyI0o1eT61nzh9aS4OxRNceYERKyNqOaGDX
	 crdgCsuJNF2IWlHC5QCJ4L+yW/eMRruVNRlfAKwbS27mU6l7COJbt8rgxMo8m8XRJc9FO
	 IaBFfJSzQ0ZDODpAoVqaEFu9VEQlgfuVIO6zpyfORoWov4yJWKPx07AI/bJr8hwmoNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=blwevMuK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P1+vJ6Kk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 056A0606A32E
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:25:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 056A0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=blwevMuK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P1+vJ6Kk
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjs6F367538
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:25:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IFyE7BGHAdlMn9h6CxRhH3YbGdvavVRDiRTLifah60w=; b=blwevMuKnjwDBBPj
	mLBWNgXgUsXuYbmbRGreh0crXYtZc+sRgib1EIDloPo+uC2k06Mrjy9bmz+ny91r
	zSrCoZhkje/qAvoplOssj2uf62xvN7/8zV1TQmX2M9bRKxF3fsT1jn3q8iNo/rN+
	a7Bs2ASpnuRSkMZsHYL/tRQFhXIEPPea8BolYk+UiDsTql4F6zjAe7avpIgnvnCy
	pMmZFv4RIPpXT5uQn6yNd9IN7P1QxMv/zJiJVx78m8PY63BmRQnV0qXmt2wOtqd2
	scoHFIneRxCRZ7wRZt2yleLzFz7n46ZyfRG8JQs8WIva68RMhmmkhenuQI+NoACm
	PF+Cbg==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2hfr2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:25:42 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9906ce36960so67945241.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 07:25:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797261940; x=1797866740; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IFyE7BGHAdlMn9h6CxRhH3YbGdvavVRDiRTLifah60w=;
        b=P1+vJ6KkfB9lcItRE/t7Xtas4hydTROEHjrIII+bblgQ7Km/sBfr5CLTcxj9m0k4jJ
         vSoDmgJ6JESTXXByYnihguZTv/ta1WvaK7ixVwtY3iQx1L0ljIfcQpQGqUznwC0KSCpX
         TRE6WO7xOnLm8gd+rIEVE1A3h4Tw+jtVkm9MJD9LuHXzKh6DBdhoqhlCjrR2yIhVGZ7K
         GcuAuJ+9HVhaMEVoe0xf7IV99wO9Cb6UQG68e2IbTFh8PZSXEG6iNf9Zc3r7I+ZfI5kT
         3cXKXgN0akAJZPcPipucNQsdWy+PBchEbwSSl0b7LscTKMyiEmVWGe+NWIcOhAXkVPDP
         RAIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261940; x=1797866740;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IFyE7BGHAdlMn9h6CxRhH3YbGdvavVRDiRTLifah60w=;
        b=o+a0bFXVMUY2et9fzd3NJRMe59+RpBVkZYvd/jb7hfrbMbrZ3URkMwwuQIseS66PY3
         yFKGyB2npI+P+yKmmAWG2QjGO1lbcfUK66kge+xb1tEKhk1ygDxk6ES1EZCSqYMLF906
         eR86OyWSrSAd/839HLI3IiGMcBoI8ETByTrhfOYS6zirbwx8c85uSmxuge2HZHsETj1a
         nDVZcICcxwygzjqhUzX3GPU1tLbzbL7U42hzPTsk+1GhrniLzBO82lNQePzl73LczZBt
         ydXw2l6aCaFWiKgjOPj3pKfSy/RW2wh2NMES6t7gTpyXK9c7kPIjeO72GLGgbEwA6eXp
         GgSw==
X-Forwarded-Encrypted: i=1; AL+hErFOppBj4rP/fRssOgencoNrHkshz3az+JApQq/aybMlsoH1UwzstCtXzz6/uTTUoy4eJmasrxE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDQkuV69cJQIaW0dmuHD71QhmtDNyT9a846BVn/g1NZe27WO+2
	0i4wCH+Nvis9B1XFpO1X1j36h27ozOn0cTHDev98NR8DKeKeQciNmoDy0XMTTaDDWd1Eb+v39Wq
	zy9zMH9PxpOEUWDmYv+2COlIF84Vr/U0q9bX9ZnMwLV8xiH0NslAEMb1P1pg=
X-Gm-Gg: AZFdTZejK/Es4Isvok4blNMOSB4JfieaMGBdzerGkD9HfSuYxVtZzTToyDwlzx2BpuP
	c1OfJW2d1W+/3JUpXZeMHG/smojJ1vycKrhPcsxdwIIDxKyhFV7zclnBEKqFVZNGY3HVv+hpd70
	VzcKV1JXV0TRXMqzs4QiC3GM4jSEwxc72dXdbuavrxYxOQO6ndxy0lEPO2xkGXabgbmBDCXhZjm
	bxq43W2wSiD9+N4ogPuKL95W4Yx4QI2SC/He/8BfvFMUdL8SFUdAmpjPJQ3vDhzyRrd55in1wu8
	9cHqCP82ZtBumMoL3l5fxF6mQcIQEbBF1HHP4lNcng4ntQ4c5fUOHiS85iQKGuvrgTwbyk72urS
	rsYcdxQtoJj1xkD5rO8dfxm5gv3B9RZX8zEcNy4uLoReGu/bUqVK+3EyJc1bK/lybw5J1b5Q=
X-Received: by 2002:a67:f0cb:0:b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7db874cceebmr3352047137.3.1797261940434;
        Mon, 14 Dec 2026 07:25:40 -0800 (PST)
X-Received: by 2002:a67:f0cb:0:b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7db874cceebmr3352015137.3.1797261939921;
        Mon, 14 Dec 2026 07:25:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c5c026d322sm1242231a12.15.2026.12.14.07.25.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:25:39 -0800 (PST)
Message-ID: <5df68925-04b6-4559-9026-d796b59fd45a@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:25:37 +0100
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
Subject: Re: [PATCH 1/4] arm64: dts: qcom: ipq9650: fix the TCSR mutex address
 range
To: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261120-ipq9650_various_devices-v1-0-14f53b84c42c@oss.qualcomm.com>
 <20261120-ipq9650_various_devices-v1-1-14f53b84c42c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-ipq9650_various_devices-v1-1-14f53b84c42c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b200a76 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=iO7Z9d539XdOpRfm4J0A:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: o_hjkLDHsTn_mFgPW5oA_RwuT-GKhLmb
X-Proofpoint-GUID: o_hjkLDHsTn_mFgPW5oA_RwuT-GKhLmb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MSBTYWx0ZWRfXw9fNfseWBarX
 zPyStDb1OlRnsKV8EfCICGS+LCgdmyOVEG9lTFj+9bFoi6pXJtuqy1BN0JzRsEEmxymz6p+AQQx
 l22p5s/hbGNJm4sDq1FJbHt88Qm2vxXzTnI9RFRMW08TlZFxJJ5Rc7CScZ03GYufKK1qoySmPDQ
 /XaVVP70wXWKaoHBWYFPpeK+u3YGPdOlxDKLvLFbkRkNCUwqiU0V4L2HCaxZDSHk8mG8ZSir5X9
 qC63V8Zpbhtfsv72kzHg4rW7PSlVWlwbCJX2au9+lSkjUnUQIlc0exqo1ZAiSvoOT1rhcmq9CGo
 mzj+mZu3wcIpmSFj0n1gxR8IH4FNgitRJ+d7BTfPkYX+/ESQDBj6t9jnVAQdtvHpXK0GxeZdOzO
 rn/n0J37vZQKDEi+Vs0pQVR93C2DVPzmxUo2/PBFCBS7cWgCcSmJS3Iygz09HljUoFdq/iKBKk9
 R8RkWwAnFFqj7en3apA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MSBTYWx0ZWRfXzZz35gY5Nnww
 JSMTCqwxQSzI62CZ5WxzUc5Ut4vExZOeA5c65vuUa5GheJJh2axe7UDyPUGodh2trfglhiUZgfq
 Ac+99TBhW6O737HmrXX8PVQP6KvUBBc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140061

On 11/20/26 9:59 AM, Kathiravan Thirumoorthy wrote:
> TCSR mutex region is 0x20000 but it is mistakenly mentioned as 0x57000.
> Fix the same.
> 
> Cc: stable@vger.kernel.org
> Fixes: 8cef25a0044d ("arm64: dts: qcom: add IPQ9650 SoC and rdp488 board support")
> Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
