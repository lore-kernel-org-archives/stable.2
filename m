Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979256;
	b=NVrpYAnyjK6FBO8NM9M3mxNj3ngDf6iDv7PGvw3oAK94VSuiDo9AFak83R1FxnyDTbgH
	 9LP1WnnlAUxE+SBBObBD+iYBGALJMEGSq7GTlei6GhQ2xMCALxkND39+0rm5aSIAjn3r4
	 k7dMgO+8l4JfbjHHYW0TvlNI5xrM5rxRD9HDSqYOOj4cUyhzEt+X7Vnb3OORZnpaYEdJ5
	 SO6oojB4N9Zujuw+p5kTzggt1wlf0Rhw5jD62yfXP8ddDLJC+3IAz4vkr9M9ZKt/N5+K9
	 OiKYimRYO2dF0yRtncs7m6t6qpX6JC3Xz696t1BCfWrlkK5sgk4iGWE7UcaGRgaVnJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979256;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1Bzk+ChG6gQCKXepcGi/18m4zCXjf2sJBEr6SwkC254=;
	b=XQfWtGs+5bz32GNSQCTpdDKSKqsAuPORkUBqhNvaHpCX/B2Rq+KEb8jjL1uSTt7YOMkV
	 3THcRR+I+wA2weq1ZMmCrBweb4LSOGsDfXOtRmLqwEeC2QTJHC+EG+3WXJ2rlRTmJY56q
	 FhxzCberkvnOk4CfOV33Rc5cmNNsGkZVoJJWvZbxJVWTyQiV1zSy0hjgVT1Md+zBFSfwC
	 o3SZ29qALQa6cAE1gKoiGsnK3o15Wh2nvhtKbwztnvCVXXstwVPXdsTsKAJ43BOoRnMTA
	 WHkpsvszhBRXp7fEp66Af1dlJgclDae9KR3OMIW3czl9gWUwQLzNfIXbJ1chst+pKCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DgfW4q+H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EXrHnq61;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED10606A32F
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ED10606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DgfW4q+H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EXrHnq61
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8prbp904783
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:54:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1Bzk+ChG6gQCKXepcGi/18m4zCXjf2sJBEr6SwkC254=; b=DgfW4q+HW1Zvu4w2
	55J+onpFAqwqvDy46l6o4fI7zRR8Z2ZGDNzBNv2af64M+Ex3lPsuKlmniQwRdoyt
	95L/bCPxSHv6cVbTO4CVHalwIQmi6A6T5nrXMbfNfY8X65Qs+yYhu/QpbMb7UKLW
	lxBasniwFexRVe/6YJZ9lsOTM1pR/HKtwQ4007Vv5S8cC+X7V74L+LR1m8cypDus
	2P3lk2a3WiF+U1B39yFznFe19tlC3kfqhk8OF2UwyZ6DzTUyghFC5ynSlp9QHIru
	qNjsuWXV1UbNVtorzoCl8J4jwWJLjWZwExxGtPNWFmoARCe/YaNlOg2t3814i9bm
	fb2Ugg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bp9nvm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:54:13 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495e11a684so9973185a.2
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 00:54:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796979253; x=1797584053; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Bzk+ChG6gQCKXepcGi/18m4zCXjf2sJBEr6SwkC254=;
        b=EXrHnq61J94lCfzoYobbRJjVGvlwhwDaZcfKAT69MzM76F6S5D6sa29NA0cYDKwP1u
         9oGiDESEC9Fig/8zrSEaDJT463Qhy+OLDzlIfm/7SyS69Q3p5vm+zzJnhPFKOwoICqnh
         ZdlXOlPr80n62u4hE5mt5RUpMLsu+JUjJ61pSr4QjZSWswWWbnjAbNRhlCkePOcyDi2t
         GGOjrcES9M/ACxav6cRPS4f53MFrs6jrwlLmKhQ7DjSJ5y07UOD0JDAC4t06xwfA4i6q
         t1WN2ac//S5fBDPyeMSBMKbR75ncQPN9U9rfee4G5qP0iaIqibtxilHWz7weGDnV6xTi
         sFaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979253; x=1797584053;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Bzk+ChG6gQCKXepcGi/18m4zCXjf2sJBEr6SwkC254=;
        b=xYj+axsoHRU9nhpSmKmTThWWujErqdkPTNgGJ7Y9hQWDW8jrZAzXnqJezSKgv9f5Nf
         F7+u0td6UpewLjLxZcyzIj9SYsGYmkVvColCJ6/mVRJ7FSa+x7X/lH31h9pQ22VAOfGS
         opcOsBL/T2w05ywSoZD+s6eYY46hy+AoFFXygfI/eH0S1Q2IqZXFGeP6VcQ/aFh2qy5w
         Zr6ICrxmX7X875bVcXeliPG/assZy0sBHiZBgN9lfZR99FqyJm/Qs5KBvc64kIl9l/Pe
         ZbriqMBdyVjdTSx/R6ACuNm/vy0Jx8tzllVY9bV23C47ztGTeQDMQW/s/l1gMIczUlzb
         eZAQ==
X-Forwarded-Encrypted: i=1; AL+hErFzsGPCFxCyzEc7tg0Kv3Jh6Jce8Md4Ejv20naLgFHaQXaTPH7o+Egm/C38Ggq/2Fz29PQAceU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAI8EBTbYC8YbSryLmUGrY2IjqDHpKEGKIvXPdwlNnAG5DXmof
	yeuqBTdDJZst5DZy9B2ZW2CA6iUwqMhtMtMBI1zyIHWz0ZKuf8UVLdqjc1Z0yET/YEGGC+MyrRs
	YzbzLqAbhz0VUSxHLPdlfKd1dIR5+Ed/WylKJOqEuvwiZtVMI1stOIf47scw=
X-Gm-Gg: AZFdTZd9QDNVDNQTqimMBZ3alkJxzhovoP1ww96MITjaQNBP2ON17IlcbYrTDJdpaf4
	bcW3pdzCTnYtaxKoPghxHElg5Ih8XZsx4ZhMskX3Ohbo0pI/+wcrkCmu1gpSnqDK05tA4Z3zEnq
	oUyxtVtytzJQR4wRep1Q8wJAGtdfLVJp0Bmnvm0HMJit5TtnQlGOteo0QdIqYUFRamIszYv/ljQ
	aRXBXlphmoYReFxWx/XccLCPcszO2lbtGnJyNJwGVStKPUrjoLDFuWkjf741Gd0hvkHY/Wf0kAP
	OYUlZH4Z6+fQbk9iOjUwuIET1s7TBK011JNYEioRpc8pwY/v+cJDsLP0Ona6++gSHBE0BDYdBFg
	lSCvBHeIGIcTsEC6WHaBu2omtbxpGICkxCCGNNMDhkDmm5ehqF8GNfhYoM606YKJaAzV37RQ=
X-Received: by 2002:a05:6214:1943:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-923e4a1bc1amr38893466d6.2.1796979252565;
        Fri, 11 Dec 2026 00:54:12 -0800 (PST)
X-Received: by 2002:a05:6214:1943:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-923e4a1bc1amr38893036d6.2.1796979252024;
        Fri, 11 Dec 2026 00:54:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d097d46csm56936266b.40.2026.12.11.00.54.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:54:11 -0800 (PST)
Message-ID: <79c913e4-286e-417d-ac5e-1f8449af2778@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 09:54:09 +0100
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
Subject: Re: [RESEND 2/2] remoteproc: qcom: Skip unregistering uninitialised
 SSR subdevice
To: Lee Jones <lee@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Alex Elder <elder@kernel.org>,
        Rishabh Bhatnagar <rishabhb@codeaurora.org>,
        Siddharth Gupta <sidgup@codeaurora.org>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Alex Elder <elder@riscstar.com>
References: <20261210201321.3595380-1-lee@kernel.org>
 <20261210201321.3595380-3-lee@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210201321.3595380-3-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNSBTYWx0ZWRfX54L+533bBzIl
 nLL5JWu4A6OJOQoIB9nosn4VE4xNn5uik/N1V/ZCoxrMI7US37Ywj2CjsAqaoH6og+KF3qBaIvk
 Y5aJ/tWvwOBxgqUdnpmOUP3n329GIEw=
X-Proofpoint-GUID: Tuxz8k5i4C3iXOUBnL2OGzXy19TfinoO
X-Proofpoint-ORIG-GUID: Tuxz8k5i4C3iXOUBnL2OGzXy19TfinoO
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bba35 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=ee_2aqc6AAAA:8 a=EUspDBNiAAAA:8
 a=5itxl5X9QrTMCbPYAIgA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
 a=GvGzcOZaWPEFPQC_NcjD:22 a=VOpmJXOdbJOWo2YY3GeN:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNSBTYWx0ZWRfX24If8AmjkIej
 vdH2NSC01u+sQULQ18A19iPecbA7+40soByg0k5FccQ/qrBuyww++2G8BV/+8c4zDXKonnPOZnD
 uFgCNMKfTo7pUw+AqqMYzr+DSMwAEwLlQzTlOC7rC4N9anN141ZumE+zmPbUtCxmdO1FqN8kkE2
 OLtE7T7nZenkzvTFwa2WHKploJoLel1nJz0KYe+hpso1wmBOzGXmN/Xm8Mi6kAH1Mr1vL/LKJJd
 qqjhPHGI9gYnF0/r3APqXdXqJfWyeGUm0YJspbn0JJ8FqLyqzmwmOtd/QZfQlPvXH/S/D5sTmWa
 4oNM4GWFivLNhQpzpQmu5rqFCPdfVtWFrsjsVTHYQOqdv9ID48a6+CfLoOjtwATDdo3Ov6Mvpst
 lx3lCjmZgF4wENlAY0o8QSKEF3oMRBFsQ2PVJDgi/fYOLT5Lv97EAIjMnQDEC7XlMHrQgymZrev
 j2e0L+pQJ+4a3hj67cg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110035

On 12/10/26 9:13 PM, Lee Jones wrote:
> If qcom_ssr_get_subsys() fails in qcom_add_ssr_subdev(), the function
> logs an error and returns early without calling rproc_add_subdev(),
> leaving ssr->info NULL and ssr->subdev.node uninitialised.  When driver
> probe unwinds or the device is later removed, qcom_remove_ssr_subdev()
> unconditionally calls rproc_remove_subdev(), dereferencing a NULL list
> pointer in list_del().
> 
> Guard qcom_remove_ssr_subdev() on ssr->info being non-NULL, matching the
> GLINK and SMD subdevice teardown helpers.
> 
> Fixes: 5abfe5cf0b83 ("remoteproc: qcom: Add per subsystem SSR notification")
> Closes: https://sashiko.dev/#/bug/linux-5594c348-0c41-4482-b001-481878256d30
> Cc: stable@vger.kernel.org
> Reviewed-by: Alex Elder <elder@riscstar.com>
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
