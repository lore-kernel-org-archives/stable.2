Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250628;
	b=MebTLtNZ60rsR57QpiWLKyroICvHauX9Q+2iXSKArJ4RX2PJruoTGXqDEOq28hMaq6tj
	 /54sgMc1+ZBTWrS8X5MthaNGer8HTi2VytoW/Gd8gOgI3t7q2PhtB3MhgMRqq7GUFazl0
	 yhneYGStawnVmTIlzU+pHwa7fE3vdnh+v2gXKkjEHdHxHJHdf4aN6BSxo4dZ0gwzUY++Z
	 OK8jVSBeUQUSzrAIx8S1UjnJb4s3o4FN7dnmkDcQQuj6TiCx+JG14ZP5YOtCxljp1OZY2
	 fc66a7v/Eg+BHLpRmguRW5jpzVL/Bv+8pJsmFYRlfQi4cxPxERwFw9XBe3jJJfPDZYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250628;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6tVcMylcum5FeUhlbFqDML8qTOrxTM4QtNWEd629rms=;
	b=qmxhWdcXiIrabo5vuu7qXjgVFvuJ3BcIW413KLHbwfSyWXOHkoUK3ZVeO3Pe7wfGXNlf
	 TKBtyNDt0sz1nSwczWC3pfizxqiFVqAXK4CD+lTRb+TIBZsO74sdZWAyEhgqduk4eA8bh
	 dqwtQPjBOlMBMgiGEF+ZAjqx9oYl8NIRkP3r2DM4q3/W4zLPIvwqcKpmIwlUTVlumGZ6x
	 DfbaIipRmZMlCDa5ltQ/SJ0cT9buOMrD8PthEr0jEm8Bj+DM8J1HuFWdJTGP8X2ZK3Ttc
	 6NlikVZrwDPip3XLEdmrG1gj7XzGSAxzgdZ5xcfw52bEArBRLutChFo2gh7OhSWYrBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZiADF0Ls;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CknlKlV+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAFC6606A329
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 12:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAFC6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZiADF0Ls;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CknlKlV+
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHJGa1079071
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 12:17:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6tVcMylcum5FeUhlbFqDML8qTOrxTM4QtNWEd629rms=; b=ZiADF0LsI5pzFqQF
	iv/lx5xhNwdZlfkhuNhDT2mGJVfThZunWFO7zuw8V8h52NbtgECubKPbMqAawqhJ
	OoKQziJlVelGAJju1pDVAzoPwmyFAzgzeKRSN7Vx49Iqd1AKwL8jSPWjgg3+K3Cs
	sdteWfVtQva0xwo8ChVeEjNAT8LThhkrUOKii30aFt5WOY+B6zKOeOmfSRAWdSIy
	uD1uxMknP6TjSo4Cngm/gH/r2gtiHEm7YJl78ICGjLzJ8ieSJQNjBdjSP1Uqlf3a
	N6ez8EhhYI88oXjRV4CWSmVn1Yjap5tGJpp1qB2Q4P4+oU2Qw8MwAcV8sj1es0jL
	uGRVYg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gr811-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 12:17:07 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db061f9f1eso110569137.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 04:17:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797250626; x=1797855426; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6tVcMylcum5FeUhlbFqDML8qTOrxTM4QtNWEd629rms=;
        b=CknlKlV+0E+WP3gRijJ65V6a2cue32xpvSdzNJuSha0f6i7HCoIaxg+KugQIr1E6j0
         lTXhlMc2E/p+QxaPjV7hWWw7Ps7nDEjYAxNtYu+CI9NjdarBTZdgdmaFnss8m2pL/WIr
         FYg/cltD6DdfUOlL3HMWikQq8NKVQgPfl6QWVPLEHUn2KaCXbcJnC1A1kRQRRosvZge+
         EuHA3hAge9GkuHOgsGnKtGem7sJLrwpp0sRL57jR2AgtO5G7N8IlVDYBSN/+VLipBkJn
         KGianAptbVcloi3m1kKVySuSUka0wBGwlrZ182MYLlyEoKFuaWMd/+Xzj2+U7X3/MJ8R
         Xvow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797250626; x=1797855426;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6tVcMylcum5FeUhlbFqDML8qTOrxTM4QtNWEd629rms=;
        b=DIXidc9WT+9VoxcXrZQ1ZKJRTm/hJDOlNkDP6yXZ8QRGrbp39lJCCHZdvegpeTXMBX
         ERknH5nIpMHs0jlInmpGtuCH+2txblpENbCoSx2Z7vjyPjwThsag9PPOPUKv2+9tEiw1
         o1B88OpCcvreMpCZuNy8fuFnAbN90ZGku3yqLC82xASry63/yQ/MeUV9VAFNGGS8R1rz
         tg3opjsetUBu+b3Dqx6sl1NfFW9KXV7TmEBzy947T124826clYN3rvCbtZ8CEbUndqGW
         QO3mvLo9iglqJ5btEXuF6QHDSw/2F2VvYcY5rBjmuJF7gAq2F8QEWO6K/hlIH+4hXBK4
         ACyg==
X-Forwarded-Encrypted: i=1; AL+hErE0lXXfWxYZcfH5Sqxq/G5OpaffcOEnlQR/EpeGq1MC4U8Iddyzlnt2C8+My5Vd+2Dcpw6fgnY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgB4w9H9fzjRdmZ6cdBXGcTO0KVmLHeRDtyOUUM3fbm+/p0Wn6
	yqw940kr037hWSUokVdSb1Z27YvH/Gub6tarwaD16EFSxXvgg33ZKnJKF6s4+uwbt7TbjESytE1
	ZUh2OEp5yjv5517K+ZAoEnnZ+TIimOJKygln04TXjyi22W7JXcKUNkFG6kZE=
X-Gm-Gg: AZFdTZd1gehaMTp7WZLhp/BbtGlFo7FxXhjF/ns2wL5uRZ6l8b723qapjbwuXwV/YRC
	EwcaiBbCkzkIZM16b7TFXte0ZeBmBYV8UtN95CmjLkgc9+OYCLYFEIwX/7G3n0SGO8TrpJdvYGL
	YoIH3NnA6BL+B/t3BRnYr6wPw01HewzNWPSP7zq6XupzN3gIxDdVc5lUCCBmetT9g8Hl7EYbvQ5
	So1rkiOU/K19g5V3E+lDH18puzB5k0+qRDSNHHBoANO+yN5591Cc/6pfxmzSLNvMT/lIzyqX8ue
	MCmuLXwiTx+GxAVLeVeZDv5ptNPpA5QjhD+IUfKNG7TE3pJJ38WN/PRLCUgaM+LmcWhuDUYFe4i
	IvPWKjajSKYZcapNc/N09p68ICGkwBtmBSBjOJWs6tiGEfY/eSL/tlyjVdbcAqMkblzHCrsc=
X-Received: by 2002:a05:6122:811a:10b0:5f0:390e:6a50 with SMTP id 71dfb90a1353d-5f17c866f92mr2824303e0c.2.1797250626316;
        Mon, 14 Dec 2026 04:17:06 -0800 (PST)
X-Received: by 2002:a05:6122:811a:10b0:5f0:390e:6a50 with SMTP id 71dfb90a1353d-5f17c866f92mr2824279e0c.2.1797250625719;
        Mon, 14 Dec 2026 04:17:05 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560178938dsm168906466b.15.2026.12.14.04.17.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 04:17:04 -0800 (PST)
Message-ID: <03d21142-4ea3-466f-9e58-f1b802da25b4@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:17:02 +0100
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
Subject: Re: [PATCH] soc: qcom: wcnss: Validate message header size
To: Kusuma Harish Etamsetti <kusuma.etamsetti@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
References: <20261208-harish-wcnss-fix-v1-1-16ad36317f48@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-harish-wcnss-fix-v1-1-16ad36317f48@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0OCBTYWx0ZWRfX+/sVLbguzcnZ
 UywTeJ1Qt4h0XzIJYHWZbuox4LAw1tQb3cnkBs7rQH+AV6idyq/kElPCMVLNttM4sI2jcKkUrm2
 nUCoB1+a4TmP9Zfhhg1LGv7ViwZ8VcZrQV4f6xmisYdRSRZpDDu8CIdcgvg1RFjI//LdNz8tke5
 PTFWtTuCNAmXIkSALTvf3zbNHj1LqvjVuELfMTmoIeyvXVE3Wt5FpVy0vB38BVCqoGubNYrEOxp
 6DaC4jqCQtAgxqgozOyvSOQ74nwXoEIZAvAGsw/mn05uWYZmB9NWkvGYzXA1p7jGjBxCUA2lHTC
 pMQjapOsRfICvRRWfvwc42f8Yaavxg1aVeHVu6gJSPCzNlLKNqm7Eomrzuo8jkX0lO8qp7jxxoq
 2awUwQOJzBzzl8KipOrIRhYWfC0bpacJXQ6WKBBPrzCd5nT8/m6QPYsG0Q5Fa6GOk+tRLT6O1dD
 W2ZjQFIDzBpc+FgMTAQ==
X-Proofpoint-GUID: fKKqiEPllKsqAU53rLnINWP0bU4-CJIS
X-Proofpoint-ORIG-GUID: fKKqiEPllKsqAU53rLnINWP0bU4-CJIS
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1fde43 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=w93Mik5ssRCYYmtL2oIA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0OCBTYWx0ZWRfX2QalXiq/0A39
 wC3nBY7BaUUahORMOiqVGQ+keaWcCzyXDccpCnKXb9QRSDx3h7EBat9dK26nuhGNzX51wAXQkwd
 GZl7Zlg/d86G5ZviinIDXl73fnKE9B0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140048

On 12/8/26 11:03 AM, Kusuma Harish Etamsetti wrote:
> wcnss_ctrl_smd_callback() reads the message type before verifying that
> the RPMSG payload contains a complete WCNSS header.  Qualcomm SMD can
> deliver nonzero payloads shorter than the header, so a malformed message
> causes an out-of-bounds read.
> 
> Validate the minimum message size before accessing the header.  Return
> success after rejecting it so that the SMD transport consumes the malformed
> packet instead of leaving the channel wedged.
> 
> Fixes: ea7a1f275cf0 ("soc: qcom: Introduce WCNSS_CTRL SMD client")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kusuma Harish Etamsetti <kusuma.etamsetti@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
