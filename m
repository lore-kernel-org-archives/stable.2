Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798331728;
	b=bNt1N5uybDI7ybTj5Jsl0oEn7kXLSpBCzBcoW0ti9hDGhHvBMTcpHxBXRqByJ8GHQ1Yo
	 +HTO7oF8VjHccnAK2YpQo9y7TiyHEXPPAEVsOXxNrmDp3aA0frAAkF+g1ZfRp1ZzCXT5r
	 CyqVFpcawqrw+6KupyPQcOO393Gv0VeGJQemSV/Lk0iGwEAgpXIqdOGgo88uVwKKksUHY
	 NBEEiUtWGZjXzqIWAdixevPhx6JxRJpBEQ/QynYGdT8DluGBTHyhTkAcPpXkh1Mxj7Hhr
	 E10MIdlqMmsnwukV4YDxOtUQnicul/CuGwgJHAxrcijuwvncfV2995GmmPZDM1Yqnxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798331728;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=E4DbyeVBJCA9RqLRLgxFevbLVLl4fgXYsdJgiKD91lk=;
	b=WqYxf2eocyXDJf4+9YxKNjQEym/gtk0BIyN3/mgotagI42oe67uJl11QAZJFj6g5BEVv
	 nbSa7LsWGjhvE5j5Z4Bn+aVX2pvWK5aw0LGu1o09ADbcQsirqndNy7F0verqWROrAxSh3
	 wWWiQi1uY6tAevOY+KAJs1tmfPCk0X/RNifW3fJn4hyTQ7wh7ltc7IeGFaHpIPsJ4v9UN
	 AfGU2JetGioASzvYkXfsEZOsaUGiTPXWOO9gR8UgC3Ic4kzCmXLs28bLlxDkt8739qSGx
	 AmTRKnZUlG9pYEhd4JuXXC9/3eQftxSRGzndA2rs3eedjU5x+xJ15MzG99ZkueiDOCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hAeI8o0O;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iSqnO5r+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA4F606A31F
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 00:35:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBA4F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hAeI8o0O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iSqnO5r+
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQMsQMB3784820
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 00:35:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	E4DbyeVBJCA9RqLRLgxFevbLVLl4fgXYsdJgiKD91lk=; b=hAeI8o0OIh8Ne+DI
	Rt6XxLaJqn2AvIX+4AYiANxjd4Xzgon89A7gDA4xhCnYESClLvKv+buGIrBTDacx
	DBSaPO8zKw61atehYYmb+hIX2Hz75DbV9iKOf9Zh2XpCdnGhVUxxWesxs0FvL/8Z
	SfTjhHTyt16HPmZ5UrypOsQlIrR7uJsK0j3WmcMP8u0NX/izr+4JOQkcFioNIG6O
	VEs9hW8UsmOb8dxb6eONqqKs5UE6J8b7POGSuLa721fB75FHBDri+IW+m/gmyd9L
	YrNRfaf9XDVAldwraN2npfK8IF96CGpfhOEZDfX1krbs2CXQz8G7QKxLfYxy862p
	0s/Vqw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh1nmr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 00:35:26 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95266775625so880516785a.2
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 16:35:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798331726; x=1798936526; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E4DbyeVBJCA9RqLRLgxFevbLVLl4fgXYsdJgiKD91lk=;
        b=iSqnO5r+r/v0uSxOQQU8zJ+UNL9OdiEPcXzh8JZPRcHb7kVF1FdhDeAxOAYpR0zTMU
         4t3/xCLV9di/YEGn7b51PBgSa6JwtrC483Ot6l2CSt3PvwHy6TqBA0nujZXZQD2wPXaR
         rJdmJf/nb6MCjBVF+OYQYGm26BJrwiSfAAL90ac/+LnP97GnK+aEqk6eL2k8tix4MfAa
         sHt1ObY4xhX6rVLkZeXw8zfyFaHMPN58d0mGdwgTCetStZ2nt/2NzPu7bGt+93bGaM74
         r71RRt4vRmcolRkkfff2VTdjTM38FJMtKJX6Q/frPIkezwiglfSVRFLbJnK97TlL7oC1
         kF9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798331726; x=1798936526;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=E4DbyeVBJCA9RqLRLgxFevbLVLl4fgXYsdJgiKD91lk=;
        b=eJRngzgc6KcCgufKY3aQuNIWTQJlaatMrd/fgoDu4UeyGJld0cZQaeQcG0r4Dz0ILF
         DH8/CqYBzpXOTamPJce5eApRKPPuO58OKfj70Te85ECZUPukPMlVvj98E1EBb5EzXPT/
         oOL3rELUQNjXL0SiN741cMcL1Ohc3OdnY1K8p7u7I9oPP4B4VmCs59VUp0uQZsdNHj0m
         JPnUIhHy2cOGiEzp0l4xwU4RNpE+UPAgnAghXcol3Kv/0RqaNqZSY0KNLbLzTLjRew2r
         9lxOPRoeIAcoMIYwgQdAH+cddv/JIrGX3A+hiIQlL6JE4FDcxfegjLnZJKQOmOeXdQYC
         x0Fw==
X-Forwarded-Encrypted: i=1; AL+hErE+8nPW5JBq/ghgttpM+fI+qd9KQZPI74uSBQGkcwuQwjyz82l668U0FfsYqxRna0JI31I2sFU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaF3q8q8mMqpKJFjXUfVrIVN8XFwo+25K3SwlsaQeI3qpimfSF
	osxhEzAQek0DNQRO+q0Ye4zgM4Gcx2drp90IQlT+UQuzCtE4AolYMVG0vyhUkWfSXdUSfY5HNIq
	YUUg6OeHX47Sm3IlJSQNwEDcRRdPHuQ8nYIFRZhjLD5JiGvhDLqT5wBrEqhM=
X-Gm-Gg: AZFdTZcF+0fKakD6QPkgAetGfv17n04VL9yz4bBOBHEvXin6BuMSggNbqGNNvQVvNih
	UIFsX8YZCELh97cssszD0ZIlCMzm7jFL+8QPq+TEQiLAMp0T1If6AFAVUwMRU7IVwm/VMgiJk3X
	TEy8aFjp0zuuxCvNxOJFhlzWxWFjC0EENt1bZiweaQokS7qYGK74aktSn83fjNkopUW5dXlNkxY
	ql3nndpbeXy+fSeM22BSQ1CknMBgYz4+0cJdcrpowJGap1mDbE8+BB8n2bbP52dE3vRwzC8rU5o
	4MgniE4Umk3bmIAEvx0RvP4JSm1I8zZr7GBmvqUlisnymBBwqnL2gLOcrxgYZiSeQRsZAhAuL4f
	lVfHKfc03CzKyWLwIL6UwcFAQ87gUJAV8z7QSmF91AHu3r7I+/SwUsDZEECaVKn2k0+ETvf3LYN
	lxw2z2Fc/hub1G8m2xB7100WCJQhFWaUcnMgJpUJq5Sa07Khwvnbw6WEzwIMSEEktlm+5d48a7
X-Received: by 2002:a05:620a:2848:b0:949:733e:ddd8 with SMTP id af79cd13be357-9562c0028cdmr2867886185a.54.1798331726196;
        Sat, 26 Dec 2026 16:35:26 -0800 (PST)
X-Received: by 2002:a05:620a:2848:b0:949:733e:ddd8 with SMTP id af79cd13be357-9562c0028cdmr2867883085a.54.1798331725669;
        Sat, 26 Dec 2026 16:35:25 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c954300282sm444541fa.21.2026.12.26.16.35.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 16:35:23 -0800 (PST)
Date: Sun, 27 Dec 2026 02:35:20 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
        =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>,
        Andrey Derkach <gabin278@gmail.com>, Gray David <3059305632@qq.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] misc: fastrpc: Keep compute-cb devices across
 channel removal
Message-ID: <a7v3n6acfbn5naj53tvg7ktfaqiwgvyg6xsmu3uh2foxfqjtbi@xlthwfvbnccr>
References: <20261213144138.99522-1-shengchao.guo@oss.qualcomm.com>
 <20261213144138.99522-3-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261213144138.99522-3-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAwMSBTYWx0ZWRfX3v1xnPBiYuDL
 uAo5f2fLCKLQZnFDaW7hR3zljrQev0fj32MehmvHKrtetsgrR/MYVR1nXAwHbR1DJq/9RpnbXqO
 FM67mnVw5m2ElXYlqtTKzR1MYcSEkY/Cug8BeB0F0ivvuo/YW8IpZjo+iIpUQEBcN8fNUzWXs2C
 0a4yRMf49k6PmCE+20VxuZNq0LAvsGWeedUfh2WP/7FdXYH9w/BNTN7Vw2d6aSqeio0XYyf3aR9
 7D6XQHhBI9SCnvfrddCxYlbcc1AhFqcYOxv671jVpBfvXfkIUz7a38VHdEYHtBKtFRCxpctbR2W
 jHXoVxmDwRsJ858MuMt7jsE8msq6v2s4A8p/CYF1QSyvpi4iqUH56j9Z/qiRUZG7rBcRSlQ+47H
 TiaNHvzU+zhp2u//QdxjgEOXsf+prdVap3TcvXYyfChH7wDtGoT/1FOpzRESxZ/qqzBn8rlMmXF
 YihfJ3D43XoO/ErGbHg==
X-Proofpoint-ORIG-GUID: mtUVzLgIeh9p-Q0IPC0VJj68iK3UvH-6
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b305d4e cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=lmccq1kd3XM3FzZCTEUA:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAwMSBTYWx0ZWRfXyySEQ1zse2W4
 3b36ZoWOCs50h3fIQsEKk0CjpdveNTKTLho9wzpf9OrmzuflCHPlwisGO17IvmmhvRRQYmVDwfO
 jkkUL//ZdYpju4B9CFsczAt7ZiFuokM=
X-Proofpoint-GUID: mtUVzLgIeh9p-Q0IPC0VJj68iK3UvH-6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270001

On Sun, Dec 13, 2026 at 10:41:38PM +0800, Shawn Guo wrote:
> The memory of an exported dma-buf, of an invoke context and of the init,
> map and mmap buffers of a fastrpc_user is allocated against a compute-cb
> device. Userspace may release it only after the channel has been removed,
> e.g. when a fastrpc daemon closes its dma-bufs in response to the remote
> processor crashing, but fastrpc_rpmsg_remove() destroys the compute-cb
> devices right away. Once a device is deleted, iommu_deinit_device()
> frees its IOMMU domain and clears its dma_iommu flag, so the later
> dma_free_coherent() is handed a freed device:
> 
>   Unable to handle kernel paging request at virtual address 0000d4d5dddf6748
>   ...
>   CPU: 7 UID: 0 PID: 735 Comm: cdsprpcd ...
>   pc : dma_free_attrs+0xbc/0xfc
>   lr : dma_free_attrs+0x50/0xfc
>   Call trace:
>    dma_free_attrs+0xbc/0xfc (P)
>    fastrpc_release+0x28/0x40 [fastrpc]
>    dma_buf_release+0x40/0xa0
>    dentry_kill+0xec/0x2d4
>    finish_dput+0x1c/0x90
>    dput+0x3c/0x40
>    __fput+0x110/0x2f0
>    fput_close_sync+0x40/0x100
>    __arm64_sys_close+0x38/0x7c
> 
> A reference on the device would not help, as the IOMMU domain goes away
> at device_del() regardless, and the buffers can't be freed at channel
> removal either, as userspace may still have them mapped.
> 
> Keep the compute-cb devices for as long as the module is loaded instead.
> Create them without a parent, so that they don't hang off the rpmsg
> device, reuse them on a later probe of the channel, and only invalidate
> the sessions on removal. Destroy them at module exit, by which time the
> exported dma-bufs and open fastrpc files, which pin the module, are all
> gone. A device that failed DMA/IOMMU configuration is still destroyed
> straight away, as nothing can have used it.
> 
> The issue is seen on Nord Ride by crashing a CDSP while cdsprpcd holds
> a fastrpc dma-buf.
> 
> Loïc Minier found that it also fixes SoC resets on ADSP recovery on the
> Glymur CRD with v7.4-rc6. fastrpc_rpmsg_remove() runs before the remote
> processor is stopped, so destroying the compute-cb devices tears down
> their IOMMU domains while the DSP may still be accessing them.
> 
> The change builds on the driver creating the compute-cb devices itself,
> so it depends on "misc: fastrpc: iterate CB nodes manually instead of
> of_platform_populate" and "misc: fastrpc: move ADSP duplicate session
> creation to the driver", both queued for v7.5.
> 
> Fixes: f6f9279f2bf0 ("misc: fastrpc: Add Qualcomm fastrpc basic driver model")
> Cc: stable@vger.kernel.org
> Tested-by: Loïc Minier <loic.minier@oss.qualcomm.com> # Glymur CRD, v7.4-rc6, mainline and next-20261210
> Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (SDM712), backport to 7.3.7
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---
>  drivers/misc/fastrpc.c | 77 ++++++++++++++++++++++++++++--------------
>  1 file changed, 52 insertions(+), 25 deletions(-)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Tested-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com> # SM8150 HDK

-- 
With best wishes
Dmitry
