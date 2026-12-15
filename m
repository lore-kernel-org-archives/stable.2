Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342915;
	b=ciJ/p5S+NvjX6aK/QaYSDJmdh0R9m2fqeuDKFha1apLg5+wk26c+sMHXOnzeQ4e99loA
	 kxDSSIFep6N1/9FBwRAZJh7CC5tADi31WA+5tP1Zb7lxB+8VdQ27hVHmkPBN69Um97QMX
	 crdba1cVIdLWAg6fsPRj3lILDNUlFHUo6UkABTQwFKkZJEaUqdGge+xhM35nkQsa/4v9Z
	 5kMb3tiUqjEdflU6FSdNfMRS6cQtqUuvmi8aV3tukxt3eJ/O+f9W/EWXFANOlix8OUXGD
	 f1QTnORHjh0nAJ+wP9X0XPEGDJk0A3T+G3PfT6Wb1aVpKIySLMvqOc9tVb96coFL2GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342915;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KtmRToqlzQ5uk+5mDamRyPE33FgDRAQqytFkICtu4dQ=;
	b=WV9YRoLWWhJQNUBwZxHw7Rc2327mYSsAWrvDCAhyLNC6yDfKAFVV+IsoHEJ7y9ixB4ik
	 Z4twCizIleuJiUmQui8XZqFgKVOLLe0WzX2GW1orkGmrzr9s6AlqDYFHtURXvnESWPgWL
	 duK1nsKocW0HUfGVth1FMNDzibWmhFFxUTT7D2xGzHcWSS0a4mOS4ogxctm0peET/oBZv
	 8dfqVqz7DqyOJfy45WewsysWxSih83dAlUCkBzS930TeOCsVPW0DteSmLj2YZEi79sB+l
	 inHbSJUvBHEwrvQBixkMhMPDL5DYUxOuxjMxuzAgpHSZ8XhUCmg+LVQYCqM3SmQcgTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dVIeLvG2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gDIrZcOd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B8D606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8B8D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dVIeLvG2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gDIrZcOd
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1S5f351307
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:55:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KtmRToqlzQ5uk+5mDamRyPE33FgDRAQqytFkICtu4dQ=; b=dVIeLvG2zE88z0MG
	F5yJIIJHp2+EOm1YN3lhtLZGoWvoDx/k5ZM1FXg2I0JBHEg1I3rkUrp6+MgpSK+o
	ab3iSc53Ls5xSzjuMh317ZhoG6rHnFc6MhvKuYqhaWYbusa4J4MqIEe+tsmznLi0
	gaU8n0NhOyHkmJWKLb1goGraLBFj4UwYGs5f28i+J8rqQh7k52K6SXsdPhx6VmKj
	7ml3Hee99/V0DiVKVifOO1H8PnZ8GXl342QijPQv91qKvafB/D+ULd9GHyB8Uebr
	l6qsn0OqnMJwcV+8OeVFUt3teUENDPdQsgoVkZlfceE6W6J6i7dZat9r+4aqkD7s
	F92j+Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gup4q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:55:14 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9460411fce4so5006585a.2
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 05:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797342913; x=1797947713; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KtmRToqlzQ5uk+5mDamRyPE33FgDRAQqytFkICtu4dQ=;
        b=gDIrZcOdNVwm2LldetJqarrM7SdSun3ZN1CvY/fbkIjXiM8ww3R98Yk3m4zaoBkBvd
         5E6K7ciZIBhbsgmuKM4P7nw2iRHWg4oxkVc0SQiBoHQ3qaaUH/Hibl+XkwxkNjD9ma6r
         MenCgSZ6z+lcCcNP91oJPNgFQhBAvs/xc40aaJmh6nBBifk9XCKlWKJhnnlZVD4hCwLY
         cofcm4sD6wgjbQn5ATi84LGe/oea5GNDRJt6/a+TQhVgNDp+VieRD0y+K3LrKAtAlNzb
         69CfsSvt3USZWENLB+9cFnb08sjCgMn0SPMkBX4b+4Jw2/kPDI44a82yvzqba6ZYJbrJ
         9qhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342913; x=1797947713;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KtmRToqlzQ5uk+5mDamRyPE33FgDRAQqytFkICtu4dQ=;
        b=gTC0c7RS0JFvasKStw7Kb7A//mqOX2s2/GGA1LC7jU7WCx6obG7X9yyjzSZEXasRWs
         q/K4YX4KAWuza3yupxuMNNyxT13Ma+X6J/DQW0gcyeleBVwmKNCsiOgTZaELtZ5wkn9N
         hhfmFv+7YkK8JTgwhrJsTcGwMC8Sh8xRXOonudCfrnjuXYwqXRMFyBWsSq1YuPCA2Ma9
         q4U1HhQeefOnhyaNqYZ20PUx6xpghL9Mc8ZU02pxWmlgI3ysG46uPbbpTC5+Uh898S8Z
         iPbC2Jmk2Z2eLQtXh5PoQtAgms4cUJIaXSAPiP/bzT3poxUzWuagpOImhkOQIIoPKVqR
         gAFA==
X-Forwarded-Encrypted: i=1; AL+hErHKE0tzXLwba/4Ji4UFZ6J5HOYocawMdPeXstPw4aIi0tol0xpjdpPF6GZTCeLscyWtpQJR6Qg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxBXUeHfScvv5lM2YPySQN1lbNdhHvlniO+DBho8SgFf5Ohq2s
	FPtFEDcn/bWbpYw8vRMLly7gb1kJwkZia9zFECgzl0x9+67vRSrhYhX+VzDBvXXd7AoYsOWJZ9D
	s6AyVeav7EZ2XkBih3qWmgjV+waMWKBH/ZISiB77mxWRtse5CZ7mtuFLblKg=
X-Gm-Gg: AZFdTZdEgNWbU3Vz536mfFaoUbLlsdRoaEjbgP7la7QppDNzYD/iFlLc+ZOzZj6Aac3
	D/z2oR0zGj8RF55ocojxoL3a6Lzy2FPHiys2LhUxZ4TlAiZnGC4OxmbTNlotdDadWE6ak3IElv6
	ceONG/Vcr3oennUD0GuzdfCQqHz/77C1X5f0EleoaFOQC5iSuZbsfPQZCPYnuYzQunmO8wRi7fL
	HNUeCFUHIz0Gld2HCqxoBSC7bWEdxY9DXtX7wBTc8QtX7KwAcBwaRpss47X9fn/0KbTjfFqrhSK
	pPkE+pvzCpQ7mDNbhRQ+pOJOHRl0RYfZ/NW+tLJMHbfMdPpnQVTPHGCg6+2xIw6RpVzbRBgGNGw
	ChMFjKEXl0VjF35Yd2olVgVs6H1Vb3vVfhe4nebCCENG2JMYhF7Q37Shx1P5+grZWVnbM77Q=
X-Received: by 2002:a05:622a:5013:b0:55f:df53:2577 with SMTP id d75a77b69052e-5603054a328mr41816801cf.5.1797342913024;
        Tue, 15 Dec 2026 05:55:13 -0800 (PST)
X-Received: by 2002:a05:622a:5013:b0:55f:df53:2577 with SMTP id d75a77b69052e-5603054a328mr41816321cf.5.1797342912402;
        Tue, 15 Dec 2026 05:55:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8005cb5d7sm742863a12.0.2026.12.15.05.55.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:55:11 -0800 (PST)
Message-ID: <ecb7e579-9f0d-41c1-81c8-d05da9722222@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:55:09 +0100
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
Subject: Re: [PATCH RFT v2] clk: qcom: clk-alpha-pll: Fix the rate of Zonda
 PLLs with a negative alpha
To: Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Jonathan Marek <jonathan@marek.ca>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Satya Priya Kakitapalli <quic_skakitap@quicinc.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Sashiko <sashiko-bot@kernel.org>
References: <20261207-clk-qcom-zonda-signed-alpha-v2-1-79b8bc894007@oss.qualcomm.com>
 <621aac6f-eb74-461b-afe3-092950b4617d@oss.qualcomm.com>
 <wznsbx5rpqyidsnfespfkhrbmwcgu2jdrfqskathrlx66dkunl@m5kducjqfpg6>
 <54166774-d513-4bc3-8984-725ef02986fe@oss.qualcomm.com>
 <reml5cnvvv7c7hqmrogsz3g7nwkskchy6lmawrsjgyfv3oor4f@oetxgyoj4a3o>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <reml5cnvvv7c7hqmrogsz3g7nwkskchy6lmawrsjgyfv3oor4f@oetxgyoj4a3o>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfXxfEGbZvWpENr
 l0ncWHtaH1wh1k21+5+KKu/q20x23VabTFh2IhBvbhuYDZovJBkY1DsiVFMLIYKZJtKdVtCBqBM
 gs0LQUfOpmowPYEbEwgHwa+2DQxps4c=
X-Proofpoint-ORIG-GUID: 2-LSWDQYoqgKr8t2nUvAUsCUuX2sLAJe
X-Proofpoint-GUID: 2-LSWDQYoqgKr8t2nUvAUsCUuX2sLAJe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX2JLNT/6ZYR4H
 2UqZy/ktJWLkyl5Q0BPONSBT92xlsFvDNWiKM/x+oCxdJa7kcEFwPS4znAPTSZzRNEC4cfbwGvS
 P3ZHh4RcNoIg+75FKJ/GX8PAo3WbiS/2Pe0NqFcDajS8IcroxgXGGwCPX7lyKl3GGyEaak7JUNA
 PAiIBPH0KDtJVZLtHVxT3Z+ff8wdgmRcNIZwS2QmRTFZhQgLP9dqjCResy8GimwkesUzAwpt89d
 LVSNgAtc+9TqN/pkoQlkQBR33uivTVoC/OSegG8pzNVTcKiWHpMXk0JlClT/iTuPWesXBbC7wps
 5ssxgptflRz4rbISakuMUYJEKtVZrxR7YSGO0novdzCwab9LJjEgh0ZPfcBSw1YKalqKl5h4WBw
 nFEnk97kE80nI6RHLoQKGc0TuMLR/HTmJYgT4DwB+nsDs9WUmRZTB5id3eKmjdIEEq2oYlM/27d
 mMiA1fkrPa77D07LFVw==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b2146c2 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=8BLFrtxI4C2ipGD1exsA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150055

On 12/15/26 2:37 PM, Abel Vesa wrote:
> On 26-12-15 13:27:26, Konrad Dybcio wrote:
>> On 12/14/26 10:47 PM, Abel Vesa wrote:
>>> On 26-12-14 15:33:11, Konrad Dybcio wrote:
>>>> On 12/7/26 1:12 PM, Abel Vesa wrote:
[...]

>   without this patch: 993600000
>   with this patch:    974400000
> 
> So without it, the rate is off by exactly the parent rate, as described
> in the commit message.
> 
> The mclk3 RCG still stays on TCXO though, since the sensor driver never
> calls set_rate (19.2 MHz is already the rate it reads back), so pll2
> itself never gets enabled. But the recalc is what this patch changes,
> and that is exercised either way, since the PLL is configured at probe.
> 
> So I'll respin and drop the RFT.

Nice, thanks!

Konrad
