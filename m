Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618201;
	b=OKEcOirdQNo/X1mQ0tM8xBwu97QeTmrodW2DZ87XudL8o/PH+qgJOBvPtMQG1e1UmB6l
	 9wavRGcrA/eSZgykCyIjf4ueog5t0aO8iySsI1UFLc+CALO4VQMAysySUr03q0vlukX6m
	 SOqP6j0+81lsguyaVRGo+7T2pFvGqAuLGUww0cBGYjYo7pociXsZgSwYBOKrwu7oDmTNG
	 x1KItKTJ9odel9ze8VBckLdeKvE+xolP8Do8XnbqHjPiPqpXCUhkPS14duULut+wwPrGv
	 d7a6M7/Eq3pe9ESxKJcEPXDZVAbHPau9+yNXEl8F5UO/hQuuZ0gWQ7yD/umnOK5TNkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618201;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DDMmmUbrKL5P10NACd4T5cEAp+SdIsqdwX0IgGLBoAg=;
	b=unzm74rWjcDuh/ontwVJrm63S0FHXtPv74AIKJWCPOn6kiU+2U1fr65/J526C1AzyNhw
	 29pxbU6lhwvGNmOgmiexvzKbMJEBf/zlnyxOzfByssP9K873sWVx41Ws0v2A1R48h66mX
	 oO6lxzzqK6OUTBY+CcbkcfmMe6qoRS+OsFZQDX0IgJGzIquhlkh5+xAQ3t+YxlZwHJg1P
	 L1kB7RFGsYN1iO/f1jUy53xxXERDv6+YVXFphQf/4G3j03UChFKAXHj5Rri7qaulwi7zB
	 760ZIsVOrOKKmtCGZqVozpxmJKYLxXdasnc+yscq+YNHrwjyf9DBNvBjQCIFA+e88gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HXVYlQPI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gYgYPL+s;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 525E6606A6A8
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 04:36:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 525E6606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HXVYlQPI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gYgYPL+s
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746Zxm4167273
	for <stable@vger.kernel.org>; Mon, 7 Dec 2026 04:36:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DDMmmUbrKL5P10NACd4T5cEAp+SdIsqdwX0IgGLBoAg=; b=HXVYlQPIFzQ4aSMS
	UkstQ5vFMyGbP3w3K58fGUYIX2/PD3p8Bk+fVQYaWb/RGNg3CZWxT4iSZ3XWxCUn
	BD898ADuAe1Lgh9BBBrrNrFv1q9S0XHHilrP7D0BWixTALq3FHTR0rwrzsuyl0mX
	GkSbF4ooxGA3p5Dx6XI9DCfxyNTJKMqvbq5Lhs+GChJJAKbi4t/ewYv4dtqxkzP7
	LcZnSpQnZqNtpZSUHOaOZOsuKAfE6f/tD7P5I/Gmbcw6yy45EU6xBLxjrXIJvE4m
	tZxD5gu3H02qNtaTRJ/7bTWdJmRcbcbSb0FCc1OUq2tt2Kku2vqol3IjQePm50Mm
	+HT41Q==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpr5e4q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 07 Dec 2026 04:36:40 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so2732518a91.1
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 20:36:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796618199; x=1797222999; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DDMmmUbrKL5P10NACd4T5cEAp+SdIsqdwX0IgGLBoAg=;
        b=gYgYPL+sCECnqUISvfQ81hAq8T3UmX9KT948Ru+/aTJUpWHcCN6u9osOG/QtEQeWJE
         PV2jCZI5s45g+dE7yaMvej4PVZoUnsVl//LOfrk+EAYa36ZjnZPEbyeDr+Jzhg6Lkxbt
         D6RaO7w2tolKRD7qw8wEHQ7laYkb/3auaD4mrtqtWLVTF4JWLLpTozf7c3a4+Yg+jJUn
         OjGNBP83flVqWalOe7SLeTU8wTeN/Jg8OX1iknFokxSXumxSGeMRBvjYvYho7ugJtbx2
         ZYfxyIqxCzd/AbqOUQoC+ICcQ/F+TB6p/lPMZep9yoi7Uu6AH87qwNLdQ8DMHC8krVt3
         H4kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618199; x=1797222999;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DDMmmUbrKL5P10NACd4T5cEAp+SdIsqdwX0IgGLBoAg=;
        b=fg77vsdcyfjuHgb7TsZJY6adrYOEAY+4xsYrJEJbMpzTAWCz9f8KChLmcsV+SeKjTK
         1JdTeKHoD735h/lfomxSMClhhnhirqejp+NZpo7AD3AAv5+WrDPvRg6RPcWlnscHPkEh
         79rPPlTMgfwXlVyvFX976j6BC6RvAmaFCdrGBvTgxXtBrfGR8HBnNAmfZAFSleLefXcD
         HP0NslZ7hhc0Qkba7SxB9hdMxwXYRSPmUk3IZ31pQpsQl4oz4ZPWg+U63kPCp5Yuf3Kk
         Nkiz5+0ZyZ+hqcTqXjVoEkqZgKuCvHGJv/0C1EZeUEXM7jZofCY+e5D74h6XZ/wVXc0f
         Kzxg==
X-Forwarded-Encrypted: i=1; AL+hErH8KmXFaZllpZvALdMGdfpxtJga+29r+nNlj8CFEC06NtcY8qUbvhpwDnGXihXcXqt2x5f+FqI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlWW/wqCl6e+WzIcYCe8XyJ8a1q8VcB9OvWP/9RzX9J/U3ckEm
	Sd/azvvmkI5B+xczHRvgOBvrHtHYV1RyD/ZuiR1ZZHTYvSTK/gsQ4Nno3F3vxGWGODiCArNPmtz
	w52Mmjd6YtCtatLZ7XesH9lXAgsB23+S8AV/FLj3Sek0ED/JzpVbNuWfeeXE=
X-Gm-Gg: AZFdTZe/Mq+hxMaVfupppSOjdSqMXh7hyDnaMKQzK/A8rf7VVGdsmWXihvL9V1sXq34
	dbrWz+qw+CNPYl03b/BtxymgW4UZ9uRmmo1j+YJSctfNmzd122RXZux3LR17sNfwCs3OMlKvcTM
	VmJq7/nNvgBmyGnhqOLSgkmum2re8yJSsQHoevz9S++YSv9SA/06sIlDJ+J7dCnrrHJxTAph07f
	vP7n1BZ89fKkmW6qBRdwQUHXDSwV9jNZqEI6mnnyQGBAYkh7lMhIEWOtzDUi0lxXFXpdYMqVNfH
	j0I8BUot7AT6M9c0UweIKrmzRTlLTaGQkJBj3tQMBEZM0/FMUZwWljr/HIoS4ykH7qdW6ThO9Wt
	fNsFd4K+VpfKf8KGJjpDlvfFaW04abTM60Rmj/D/CdrjBU0KOSAfYzaDY9p5JB5IuRBa2M3OnHm
	YOvYyu3q2iRvWUaeKokgmUyerF0rhnGIWzUaPo98hEbVM=
X-Received: by 2002:a17:90b:562c:b0:3ab:9c73:12f with SMTP id 98e67ed59e1d1-3b5e0635c9emr8572211a91.24.1796618198723;
        Sun, 06 Dec 2026 20:36:38 -0800 (PST)
X-Received: by 2002:a17:90b:562c:b0:3ab:9c73:12f with SMTP id 98e67ed59e1d1-3b5e0635c9emr8572192a91.24.1796618198234;
        Sun, 06 Dec 2026 20:36:38 -0800 (PST)
Received: from [10.133.33.84] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15f49sm14576693a91.5.2026.12.06.20.36.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 20:36:37 -0800 (PST)
Message-ID: <3cefbe62-9b95-475c-bb90-93c2f23238f4@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 12:36:34 +0800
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
Subject: Re: [PATCH] OPP: unlink opp_table from lazy_opp_tables before freeing
 required_opp_tables
To: Ziheng Wei <zihengw03@163.com>, Viresh Kumar <vireshk@kernel.org>,
        Nishanth Menon <nm@ti.com>, Stephen Boyd <sboyd@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261204031243.1758640-1-zihengw03@163.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261204031243.1758640-1-zihengw03@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: ITuGCyNcKhsFyGKkKblmrwQPdoPzcVm2
X-Authority-Analysis: v=2.4 cv=Aup7T+9P c=1 sm=1 tr=0 ts=6b1637d8 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8 a=a5ZwJjRnDhLTsjx5mxUA:9
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfX4jXOvDOWk27r
 ZuxbQdfUTN7WotbR7ckFgn+1R5PpoK+h2vq0cA2SxvHUA+isTCeG5rw8Dij78jIFvi6MuHcDMEf
 1CeKtRsW4kNjwC+D4bQbDYmsUVP2lLcJvwprXWS5bkh1v7fw2jsAMulVy/z571KfAYAWmxB1EJh
 8BI8KDEiCnnl8kE+BgZ5YqCa9Ya++K64YGuXLWlCi4nlbys9Iu6YGz4/kk641ZEi/QWBAgPGI37
 CLF6vmt6zJRXnDAvWX+uhoL/G8/6LVUnZXavNJ2kJ854awbDQK5EP+TmrQxHAGGzKPXd+tSIYUN
 NeOESi+8b4Wb4zFKgSaSGwP0Q4etFJD8ICSnsggnOniFvHqJb0iubl67lpnEDwaCItE3QWTJAQz
 RtOw7hlHxpjoU6GkbI1KmQgbnt2XKVPrn/Q8JM3v/dB+rhw8JqmOjMnnUkY9OP5zeDk1S/uHheg
 PZoq2903EniCgAJ8UBw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfX09oLTz5z5c9T
 ow9aqBvaQUkrW4iodNsNoazzT9Zso9+3tPYHBm+vXVxaWS79H6wV0T69ZsFcPAX5/gZO8QYckrz
 xtxUlORpSnfkZG+pmjj4SpAJbtqweEQ=
X-Proofpoint-GUID: ITuGCyNcKhsFyGKkKblmrwQPdoPzcVm2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 spamscore=0 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070010

On 12/4/2026 11:12 AM, Ziheng Wei wrote:
> In _opp_table_free_required_tables(), required_opp_tables is freed and
> cleared before taking opp_table_lock and removing opp_table from
> lazy_opp_tables. A concurrent lazy_link_required_opp_table() holding
> opp_table_lock can still find opp_table on lazy_opp_tables and read or
> write the freed required_opp_tables array (use-after-free).
> 
> Unlink opp_table->lazy under opp_table_lock before dropping references
> and freeing required_opp_tables. Release opp_table_lock before calling
> dev_pm_opp_put_opp_table() to avoid recursive locking.
> 
> Found by LLM-assisted static analysis. Compile-tested on x86_64.
> 
> Fixes: 7eba0c7641b0 ("opp: Allow lazy-linking of required-opps")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>


I reproduced the UAF on QEMU (KASAN enabled) by adding
a delay around the kfree(). It goes away with this patch applied.

AFAIK, The same window can also:

  - leak a reference, if the required table is linked after the put loop
    but before the kfree();
  - hit a NULL pointer dereference, as the count and the array pointer
    are cleared without the lock, so a reader can see the old count and
    then the NULL array.

This patch fixes both too.


Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>


> ---
>   drivers/opp/of.c | 6 +++---
>   1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/opp/of.c b/drivers/opp/of.c
> index c773766e7..cfe5b8111 100644
> --- a/drivers/opp/of.c
> +++ b/drivers/opp/of.c
> @@ -123,6 +123,9 @@ static void _opp_table_free_required_tables(struct opp_table *opp_table)
>   	if (!required_opp_tables)
>   		return;
>   
> +	scoped_guard(mutex, &opp_table_lock)
> +		list_del(&opp_table->lazy);
> +
>   	for (i = 0; i < opp_table->required_opp_count; i++) {
>   		if (IS_ERR_OR_NULL(required_opp_tables[i]))
>   			continue;
> @@ -134,9 +137,6 @@ static void _opp_table_free_required_tables(struct opp_table *opp_table)
>   
>   	opp_table->required_opp_count = 0;
>   	opp_table->required_opp_tables = NULL;
> -
> -	guard(mutex)(&opp_table_lock);
> -	list_del(&opp_table->lazy);
>   }
>   
>   /*
> 
> base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa


-- 
Thx and BRs,
Zhongqiu Han
