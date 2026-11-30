Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026242;
	b=sF8tVrb4LEcfwV1ANFrKWztZzAVGVmbtKLTsUePn/nY8aZE7FIEZ3cTIeb9SRBHBiXRZ
	 vwOPOmR7RYnFV6DijNd2XqBo4B8YZV7ejYsNSJIsi79b97CeJ7OclsbkPbhaq8tRIlo/l
	 77XB+dAGYpNn0TugjC0Gy/kMnRiyfm686zXHis258xHXegfdVJEvmXj9pD+lM3eGf7C1P
	 CBClM5GK6AeddrYHZxtqRxkOUw8ncYCMQXOKUfS5KNSILR3m8pFAy+pEnlMUT6HgGnwhI
	 HdqA60LUrsG2CDysT7yDNTdM3NnNIy6Xmxj0ZoNEOUs89VmsLXdRcu+WJHi4IIKMgrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026242;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AQn/ZX9hSYmtgu9T1Km8o2S9lNroS6eLW62MIHZROrc=;
	b=frhA0BhJNuXO4tYheAkmAaaOELokiH1AEJ7+qOAXNKexME7afbjNNzS6xbGrk5cvQ6jE
	 qfJLVpbm+IMCJSISo10pQgeesZwTAS1Nl0YSPof2fduBIUxwSrduEx1xjFNB5mmVI1ICj
	 BEcp/0r8g559UgaUJW1SAhovXXLRGoVAVNWMwd0fhLqDVYTIkBCK2hW1bvIUR8yCHMBiD
	 zX01RC8LuT765XEMfxJqnc2g68SbKw4h9+gxeHIrN29tU/DPipeNLTbWDG9E0QQ49BcDT
	 kV0rpw5LSLKobqQOc2yQ1FkZzrqzWCnn4vsHSZbu+zHaXDUqKDuwF+22Zd40W9Ap49A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mf8IZrXo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G8cn1ojm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A834F606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A834F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mf8IZrXo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G8cn1ojm
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5H0H72040281
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:10:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AQn/ZX9hSYmtgu9T1Km8o2S9lNroS6eLW62MIHZROrc=; b=mf8IZrXoALy/fniV
	gKr4aQResKTtHwBmZmj7Ay0Yqax7G+Of5fdMfvf7xy9Qj3I/gh69DvUS3vhBWFpx
	onsBr0Ley2MeZdQvS7QUEXp7ZUYMA0oE40thOG1gX1lFcB6W7OGgn/VIpsdbBIoX
	qz09Q+kKNveC5fCAdHrebH897hFVHK7xJJ7NAQeR/omSVY7VBoTgM72JS9UmUxXC
	GmtnFYwOvZOFqVGt9LbRKJ7bz6sCD2BCxtEV+t4LWhhVpooI18ysI+l/IyQ5jyu1
	BZiUkESbaBCT+2SfoIFNtiGF5zVlKvHRfNp7ml27B+TQPtCSdRpLK/WY5OvTICl6
	G7gNqQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qurmhk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:10:40 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8a079256596so7219878b3a.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 00:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796026240; x=1796631040; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AQn/ZX9hSYmtgu9T1Km8o2S9lNroS6eLW62MIHZROrc=;
        b=G8cn1ojm/Z3AycWG2dnCUbVWjrcGuAegfDzF0Av3Spj+YnLOYgl0PcaHARPTKqCsyM
         hF4dMjW4ZNHz3cVVDcdMVvBiZcXaVUkhmkgFDLZh7ebvBZG1OqATrobCoB5hhYvho315
         lGq8AWMaps2AhWVciCSroQ/aeDRdTIMo3WWr5eiWHFUqp40EkYGofPA8jsMe9jN3oFMn
         P7otCpj23Y9oD5Ii4hx+xavWaHCNecy/pcmj5gVhgUba1A2CCYJyw62u3y6fiP8o84TJ
         wfmm3QaV4xRrNl6DgQ6kTdpbMvRjUVy3EShS61rTg8+pdIjUeK2q368DBX9fLcDBt0tE
         l7fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026240; x=1796631040;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AQn/ZX9hSYmtgu9T1Km8o2S9lNroS6eLW62MIHZROrc=;
        b=b9XWY5JkDa8zmJK5OHKK2ld0Ov3kNXh7TPBfRWi+5QYE3kIm38PvAaqk8hmRrYvqEt
         bFq31Se46mtKfXmMUL02aWiuQ9gpruHeaOyzcFv3KhH/g3eU4Qh9OncDjV9KBchw4wmD
         0fPrz3ncvSn3cbbiMkvnvHYGH5CGJGtdk+rNyINUMuLoP7foO62TGzvKhsYh7pUnZW5W
         kexWPbQgxF5YDtqddUTbC45l4MwserHbgbjEnnbGDrJJnScIVnuttlEa52jlvVxr3dlv
         CoSXJwep7JxHHnM12juVvgv36c9C0/qfcepsL5uP8MlQ9umaL8XV5iobSLWUs+W8Bs4A
         MA7g==
X-Forwarded-Encrypted: i=1; AL+hErGFyOFDSwGZ3WK89TxWOainCm3xiup9iL8RUoCXwocxCxfF1fgdTZgxjZZIt/dFp/z0IkiLBZs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+j310BA55hAujlN7JXQ8+AtXlCv6VG7Si0SubI+9z5Z0rztjv
	N5X+LJtfhX5qOoJfkcSn3vrQdyel77W7rfswgDcMejrfNQ+9bGGqeWbxvecAOF8eeCMKBVfa4kr
	M4NhcPVE48/S1UfCWY+m8WGa6X1nRNBhRN9Xx8bRGLX4wdswgZSG6sjy0PnI=
X-Gm-Gg: AZFdTZdvDZG3hYqUFwsa7/C7nI7ns2K2pH8iaD93Q7ydV/GtaJi370JyoQJA6Bk/3I3
	z2iHIwwFLVcC5k6428thjK/eNdnoNyOsMpxDsyry+2/DZnyG3YWw+le4VaX7KmVbAJyTE8RYtve
	R5/2kNIeO2oWW+0EOq8ZubVEPg6QbYFbrKmqEZ6QpAUtiP3NjVqkZmmu/+KfplW/NsCy7r6Z/UZ
	k1gmLKa8dFt8G2ClJOKOiBtu2XE0e3CVy82XfWHlWIrb22/hrWa29D+a082GLFzf1UXC1j1H0GB
	5Z/AfwcHpKO9RYXH55ihZR8GxR6pa7vuhmTs4HD/BffPiUzMuhyE5cXZIy1oHDCnQ9K9mP+PfQy
	s7jpf9B0CEDOsD9pM102GzqACZ2qcCxJKh/RUOx2Xw0X9KDOjOcsg4PLdICcJPB6W2oQm9BlmGE
	HDfg==
X-Received: by 2002:a05:6a00:368d:b0:8b0:5457:9477 with SMTP id d2e1a72fcca58-8c876739fb1mr29997088b3a.0.1796026240288;
        Mon, 30 Nov 2026 00:10:40 -0800 (PST)
X-Received: by 2002:a05:6a00:368d:b0:8b0:5457:9477 with SMTP id d2e1a72fcca58-8c876739fb1mr29997070b3a.0.1796026239812;
        Mon, 30 Nov 2026 00:10:39 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c86d821637sm17631033b3a.0.2026.11.30.00.10.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:10:39 -0800 (PST)
Message-ID: <bc85a7b5-887b-43e6-b929-ea7ffafb153c@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:40:35 +0530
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
Subject: Re: [PATCH] misc: fastrpc: fix self-deadlock in
 fastrpc_notify_users()
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261130035246.4119744-1-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261130035246.4119744-1-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: VsCQ5iOkCdkRrnSAhC6Jra5DEdXzL-At
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d2f80 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=g--68duIi62PeIg6pEMA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX0jwDiP8t9XD9
 LKZxWJWnbLfHKTERRdKUzuWV72iP7hL3pFubOYbcUWlkU18khSjEfUOobFJ5AwN0yvBPrSmpylb
 Vy1zJ3omp4slLEO4LF0tLF8Op88wUlTn1mHiVE5d5FY0j23lRnozU0Ag8wBwjxCei1zVYqGNDPF
 FizBCuiTSaKaWXRJnjg/Wl9cXp+zB4xtCIN6273GQL5JS0r3CYNsC98lAZE42GBIZZ2b2/h/D8f
 3oeZ0KpX7CgRgKehYWZHCM8u8JVz6JyaxH6OCw2UbjJ/ooLn+OL1Hpul6/Ng8Vhf1Gf/cmfpcXv
 iT4QiD+Yj7dM6vj6miA+sp/8Ie7vDGnbx6qACyrPqdGf6YxuUz8CPakuayCXotMvNFLBC4RGex/
 4gERlCJO+isQQa0uJiVzhjZkTB2EmqlT/N7gqrPGg3zXGB1qU4NwS+6OJAM8r4J2+l1nfuPUKjx
 VtLPsl4aqMpZorD65Yw==
X-Proofpoint-ORIG-GUID: VsCQ5iOkCdkRrnSAhC6Jra5DEdXzL-At
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX5Cqh1ZFLVO1V
 osfuvXMkVta5GsVviywYxz0TRezBRt8zNNl/4A37QV7a6g+86ObiHA70Cr9opBui1GwIWGewQrt
 4FAkk1edwgV2HqgjJJMfGhVsb6ssqHM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300032

On 30-11-2026 09:22, Shawn Guo wrote:
> fastrpc_notify_users() holds user->lock while it walks the pending and
> interrupted lists, and calls fastrpc_context_schedule_put_work() for
> each context. That helper takes ctx->fl->lock, which is the same lock,
> so the CPU spins on a lock it already holds. Since the caller,
> fastrpc_rpmsg_remove(), also holds cctx->lock with interrupts disabled,
> the CPU is stuck with IRQs off. Any invoker woken by the preceding
> complete() then spins on fl->lock as well.
> 
> This is hit on every remoteproc stop of a DSP with an active fastrpc
> user, e.g. on Nord Ride:
> 
>   echo stop > /sys/class/remoteproc/remoteproc1/state
>   rcu: INFO: rcu_preempt detected stalls on CPUs/tasks:
>   ...
>   Call trace:
>    queued_spin_lock_slowpath+0x248/0x340 (P)
>    fastrpc_internal_invoke+0xa8c/0x13e0 [fastrpc]
>    fastrpc_device_ioctl+0x6e8/0x10c0 [fastrpc]
> 
> Add __fastrpc_context_schedule_put_work() for callers that already
> hold fl->lock, and use it in fastrpc_notify_users().
> 
> Fixes: 3f645f6884b5 ("misc: fastrpc: fix context leak and hang on signal-interrupted invoke")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

I believe this[1] addresses the same issue, can you have a look at this?

[1]
https://lore.kernel.org/all/20261127-fix-put-work-irq-deadlock-v1-1-3aa66fe4f2c9@oss.qualcomm.com/
