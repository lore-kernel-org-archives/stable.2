Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123258;
	b=2nMBsBz4m976qYpoXIALUUyTFKzEgCKhdXyfVb9gyHVjpdvnrOJmhLgYDquH+CgxHO4H
	 sg+NZT0JAqJp3i6yqaLwxAKVmQwvf58fAjtr80UOEa1gs10qlfZWCUGpKGGm8mdc5YmCm
	 EcOf+x6g27zUqrMBw7m9O6dLgD9af1skw9hRsGfg2XMcJOvuI8kEzIDvNpmSXtkSaBxOd
	 JeGew6h6DrS77BglsttFrnanEm6QZy3U+sQKxdK2i0/Y+iTuEgNoPxgzezTx99kWF3bSP
	 6IAnbZ03zLx7a0u5gf+Cbw4eoAB/Xzd0N+sVJh13EQ6rO0zo1fppfHek7n5bM6JT4sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123258;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=W9pxmJDLK0odQ+Eq+mS+g9msQZPeSYUysHmLhrKhwFU=;
	b=4DaLiQzvErvRSKNchx8YR3rdQOoWraqB8K0oNpuKLzQWKLpUnwnKZ78Wbq3M3FZ0oCJU
	 9gaojyakOGGvLPCHi/3lEbD/NGmtI2LApGx+jnJWsteeTwcHbOx1Tfds6hphZWsq15JUb
	 +3j+OYlQuWMeYoQFgazWQzJSzNTpp9V26imw+zZq9vmKTvO4V7tbLyTO3UTM9nko7KucN
	 AnB6c6cdSMyqevcBDEe8wMBdHP7LGisQrCIHrzmQ8XbMD9oj7FfM30CK6OqDtw0yN6zyS
	 2r6dYH1RbtmNa3T5vdMXRMaIpFn589iphLgRaNMY5k0twUBMlIeuzwShJLWgCqvyo+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XRpzWsxt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PU5uTcSv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B881F606A327
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 11:07:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B881F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XRpzWsxt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PU5uTcSv
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1ARWlo3032823
	for <stable@vger.kernel.org>; Tue, 1 Dec 2026 11:07:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	W9pxmJDLK0odQ+Eq+mS+g9msQZPeSYUysHmLhrKhwFU=; b=XRpzWsxtB4ChM3ST
	1AjXZmDVTT+sCkas52JJi7oKz1oOMQVCunpKmzJTffA9sq3WMgXJIsY3P8tKrS5R
	1VAKk8v5u7GO4cKLs2voLEwR98YCoAQqqBP4NYHBaIkUcLjfL862g24mpVRNP5Q9
	RyKPMyTdnVMRAY7VHAesXQbpxBvxGHsif/SekosxuBIy4/KK8PEu4bIZAZeyNi5I
	xwHcFA2OL/GnArYBrnFw8uNLCaar0ROHCaFrzM9ubb9QIKndparg7/EtrsHrV3/n
	28cirutzNZKhME5TV+qTq+AMf8O4SW8ier5J6YO6h/yQ3chhVASBaWT8usshjw9W
	J304uA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ta1gsy7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 01 Dec 2026 11:07:35 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso3658555a91.0
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 03:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796123255; x=1796728055; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W9pxmJDLK0odQ+Eq+mS+g9msQZPeSYUysHmLhrKhwFU=;
        b=PU5uTcSv/eg72s2SiAf00XXXXjBYbhT/aJK5RCg5Xxk5CYmIOlmvFUywD7dPdmSysu
         Wz9S96IwBZQkV+A3uQMaP5kJIifHHLti8nJmuCKlw19iABTQk0VHIdRmcHrrhImJ7lbq
         LxNByFuMHY5/bLmPr8TuXCeTAZpvTGgzw7KRoNsuvrtHOZpNSj50bXlj9fo/WyHoFT+5
         ubObWYIBH3TNjmo+ne/w1Pfos4vUG6wozVO0EYtD3AI+wPSAom93zYLrAsipgVZvXosK
         IVxugrJ64Y+WLrsoZHe4kyjx96wbuLcQwx2E9ltmNlXd/0T7jqPpbi5GueE5xLDDYwiw
         UBUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123255; x=1796728055;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W9pxmJDLK0odQ+Eq+mS+g9msQZPeSYUysHmLhrKhwFU=;
        b=lmDKK+U/dNs9aEgqjmLRbEkrcEtwaJpZGBYJccmXNhdK75eEBrM4xdck1uNK4GyhXc
         C8Rx8G29Rd18C0sTqA0aCoDApXpQhSTIubgwB6xK4p3IRin5r1M8+8KvU/HIxLHt5YIg
         hz1Rw0SDMw4BkTcP++OSAKln1RWoNMKKOgyC86q3kzNpiTwD4fgHO160u/zjTZqf2Dcv
         B3b0CKWLs3iMTfZlEjQsgHZD5jHfrAfhweh94lxFYuhJjAC9KGM8KItBUPaZDRK3FCQr
         Nkd4qSzSTkCWxVMCPpuzTzlg96cLJut4KVMunt9kbLuWM0Eo0rDkXieJ6v0vY5LEdYhJ
         j/FA==
X-Forwarded-Encrypted: i=1; AL+hErH2mhhhOVcQJ0cJxMdX4dggE5pGfOwTd+ZxB7Gxa2+BLo1Fi7gtrPzq1VLDkTFdJPoKWtb8E0k=@vger.kernel.org
X-Gm-Message-State: APuU4Z9fwLtAhBU1kyJ63DRz1HyExIBm6vEiyda5A8mzvM0wCh/hmQg2
	XS5b/ns+JRgFq12t7RtuiZBbXcVjR3y5z81URoGRDwFqV8+Wk5MpJ2RFjpikgdpDld3vZeoeWR5
	fqd993AszVXFJfubjv8BtmKeOcTjOzbxD37PUQNGTczGraFQ6YGqE7h1nm08=
X-Gm-Gg: AZFdTZdxnn2FFzQFWywft6BbWkRjrEs5KU4SUyGQxXCrIPOAdCDdAmzpVjn2fDMnyR/
	NZP+ii1CJ1ifrDtLicx6Zp7IDb46m63/GEKkzBD/ahw3kAXL3mhx2PCdRhQLB7eeRN4Rd9FbEXh
	33yknshNk4DLmynyMMc+uTZRof87yS95KW/+5o7+JHxvKzYWzahe3IB4HAvo0SMn98tGvWyvpph
	q7J/QPoErozuRuxtK8j7unwdZrggm3VBdeg5X10WzKXxglnsHgcfAcFshzot5iZf1cmm/EIj2wK
	up5tCZFHToWsxMist9gllW8SfyH+Lh6DkDQ/gOJsOZbb/9w1eczicZzJwOrchJ5TYljdoVTYRXI
	kO4/2a54/xF4Xv5s/0G0mlPMYASBFKkl48VAaLjqogi+JnmWnR54IBFQ90ABXpODLrWyhWFXPMa
	s=
X-Received: by 2002:a17:90b:4ec4:b0:3b3:bf8f:9ccb with SMTP id 98e67ed59e1d1-3b41c8ffa94mr33068248a91.18.1796123254543;
        Tue, 01 Dec 2026 03:07:34 -0800 (PST)
X-Received: by 2002:a17:90b:4ec4:b0:3b3:bf8f:9ccb with SMTP id 98e67ed59e1d1-3b41c8ffa94mr33068217a91.18.1796123254081;
        Tue, 01 Dec 2026 03:07:34 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d97356sm59153567a91.13.2026.12.01.03.07.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 03:07:33 -0800 (PST)
Message-ID: <267ff915-0966-42d9-abb6-40730fec29cf@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:37:28 +0530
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
Subject: Re: [PATCH] clk: qcom: camcc-x1e80100: Use clk_rcg2_shared_ops for
 PLL sourced RCGs
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rajendra Nayak <quic_rjendra@quicinc.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        stable@vger.kernel.org
References: <20261201-hamoa-clk-fix-v1-1-5d38c3cdfa16@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261201-hamoa-clk-fix-v1-1-5d38c3cdfa16@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: PXGBcXdaPFzbzfP4ptf7H74wLNqEkeBl
X-Authority-Analysis: v=2.4 cv=SpkFe/O0 c=1 sm=1 tr=0 ts=6b0eaa77 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=YK93jURMWYL9mPBofB0A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0NCBTYWx0ZWRfX/fXA0MdIK5gv
 r2ASc4BlUFMLKsevs39hm736XIZlxWyAl6n4RBNpWCeksmfjux6vxPGxw08p9orxvbDkVcKTCff
 dg3XnOf1JscOJgX0RHfCYmMMin3xXFE=
X-Proofpoint-GUID: PXGBcXdaPFzbzfP4ptf7H74wLNqEkeBl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0NCBTYWx0ZWRfX59j/pT4oRJZw
 7gL13WTFv22QZkknQ7X4m/o25uuvJ9G8KMZNv//COQeaeJkK5As2bbqPhXH5eiuTDC58+a/+4bo
 MeMPJ7ehC8CH666epIlJy7K0ovnU0QAw372WevR6WK2QG5pMFCXBlp5+TFFetVFL7Tb89qPR+Sh
 P+7kWBVXoSzB+kKYCNNwqJBbX47ZrZJe7NMQW9peujLM34AqMIV89Cy/6sqq6DNk9NBVWM773PC
 tZRQ3Wqx7xbXhhIlVrwRwI9/xAuaESgElFcP6PhC+Z+oXbGog7ekIzLiwbDG13057cr4+Wl3oF+
 S+AjiwJNMVmTLILC4ze+aFXKnDBknjJwYC3cECVqkBLfTPBWxL3r0+BeFRPK0c6/KWV6srLX2vM
 oncDkh4rUi/ckZ+1C8AC4V4X2a5xoTThIGf1eHQbwjMzYk1/JSjf9CLx3ObrElfwA17G+hlM+V0
 OgqbdcIOXUskrjP703Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010044



On 12/1/2026 2:54 PM, Wenmeng Liu wrote:
> The camera RCGs fed by the camera PLLs use clk_rcg2_ops, so they stay
> parented to their PLL after being disabled. Once that PLL is off and the
> clock controller has runtime suspended, they are not restored on the
> next use.
> 
> Use clk_rcg2_shared_ops for them, so they are parked on XO while
> disabled, matching the other PLL sourced RCGs in this driver and the
> same clocks in the X1P42100 camcc driver.
> 
> Fixes: 76126a5129b5 ("clk: qcom: Add camcc clock driver for x1e80100")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/camcc-x1e80100.c | 34 +++++++++++++++++-----------------
>  1 file changed, 17 insertions(+), 17 deletions(-)
> 
> diff --git a/drivers/clk/qcom/camcc-x1e80100.c b/drivers/clk/qcom/camcc-x1e80100.c
> index 2bfd42904a293255bcc31a239b0078751c444014..b8d66db0bd65f1b5afa26055f093f54d9e566e1f 100644
> --- a/drivers/clk/qcom/camcc-x1e80100.c
> +++ b/drivers/clk/qcom/camcc-x1e80100.c


Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>

-- 
Thanks,
Taniya Das

