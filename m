Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797026860;
	b=w61MUAG0D5a4VTUFC27mrg2Fl1EsWLj1lidW2NmmoEdhGlszfgg4dDyfqqGlA60B98w3
	 mR1GWIVIUa9YxLm2Q21v3l+PDwZMrvv55w8Hc0bLBDAqeGbDv4d4xFZOqQWhhMEcvUEC6
	 rclajxqCi7mWs1sRUbG0vcE3qA1CKkxbHjw0i4y5GMwTObNWenV7Vc/0yofFnFyw0J8bj
	 aP6Pe2HMv9Z5xvs9MmIzMFSDEUovtFaDCKCsGAR/pinYQKCvKToeF/narVaRbKOiy4PJc
	 FC9LFVzbAocBSBS+aZ3DZ9BkRjd6JDCM8OGmfeFCzWRDIizS8/0nq5thDeecLtOEANg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026860;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=p5Zh7n/YDG0GnVtTVTfEDSsrGcr2GZic1B8p51MRkWI=;
	b=Qg6geXvUdakYPCO5EASw9CcdbbmBGonFum8u4ejKi+zF/ntfOKeAlN47S7D4C+h+nh9y
	 Zs2eanm3oMwOgx0Aifz/vwW9Nuo165DcV4O36SjszDdDoVO48lbFz0T+RLVTu/mfW+bwU
	 WrU8ccooe5ayhe5clTg0iFZFQ2kM+uIkA5RuBmCsWPeLYs9a8memfqZfRXdNDPz2YhUlb
	 gQ/WuKyrxQ0TN/EW0UY2JIVs/FiIia0eC8SsM4HRfEZVlFSnt3duLS1Y/OESZVZqp2RYt
	 puMdDrMXh/4uSa8y5cU/WzP8wMwQPdFQqZMk/HA5svwhveSPVBfJ8hr6PhP8IQT7pnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=THyNMzfD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dpZ0Z2G6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D31606A335
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 22:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2D31606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=THyNMzfD;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dpZ0Z2G6
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBK7Bex3882881
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 22:07:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p5Zh7n/YDG0GnVtTVTfEDSsrGcr2GZic1B8p51MRkWI=; b=THyNMzfD2LZC711Z
	kzmLPgrPvPecffjs/DzuEIvCS2/340ik251cVOURsVD+KcrGcRXgDkGOb+iOXE5l
	ilkXFaV3bpCxuukGRxb/dqmrNjjfXJASH0u/g71bUwtwzwUeptKlSVPw5hynsinm
	WfcCu5PhdK2gUBBziqTSGcT5qd2SSDa+aaXikFohSG6WrRuCgwCTGvlcQ8t9fm23
	RcCt5wcmuxN1kQoINVw9ecuyVvJEXykxMe2haxOY5GM7pid9jEbSJaaDB4bY4GVw
	MZ79FJW3AdVK4H+8kQxC2Wmr+9cODXr7QnHH1LPxogPHWYn1eyFUxKMehSXIu1Zn
	6jmjNQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgp098wwr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 22:07:38 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e2a69fd42so22736061cf.3
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 14:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797026858; x=1797631658; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p5Zh7n/YDG0GnVtTVTfEDSsrGcr2GZic1B8p51MRkWI=;
        b=dpZ0Z2G67gyMxCpMNfmRWoQKwcqWEGsscTl0i5zqM8KEsQwGHrkQ7+N/ku2AGtWB9z
         5x6XkdWK6OxTN/NYJ/IplERcWa5K4Y7RCc9inY96IBzF9bdaH/js2+ZxbODTK61/737C
         sQk2LHnJJXx8VJc7wuMa1XNTgaQoTZ5KPFFVIgj3bmWX0H8MTo8+HD0hTa2QlE0MMCRz
         5C59PqBQckEsnLEFKsQCqIjQE3U++N1t0UIz7XFjxtlqhn+hyWzuaC5Mr8C+xOtHYbwK
         vunhkb6lSnS2Y9qgYCSDSGR++n7JhOBEChf5BbnJUOwDNCwUTK07SqcVF9DY0QiorLdn
         UaDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797026858; x=1797631658;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=p5Zh7n/YDG0GnVtTVTfEDSsrGcr2GZic1B8p51MRkWI=;
        b=umYNovd+D3ZtpASXbkWToLGaymB9daCnXPAQoM8F5KADUxBFmrE4R13sRWImXJPFqM
         u+X7E8aXd0MK3JPjQcKLG4XizccMPlYEDsxlvoQpOSdB28CNXJWJWNY+lzlV5kVG4MHR
         zwE8XUwxFeb234CcfROBRgUYoHGOWEdG8Wd6UF8mbVJRKfcIZujVgmHuFerznfmk5fYY
         v882s7YNpD1t1JEb3rW2lTKf9lHlFeNpWTbnqOVgx1MsiQ8AVLOiWNADxOn8aMBCkw78
         9nGrv8KW566A+u6Ixv3FN8fm0RQhcP6J3Fr6NYZi5e1DemiwiRv85hBh/oTZE53ifyHS
         g2aw==
X-Forwarded-Encrypted: i=1; AL+hErE4AQJJC3YytGDlTb4AfxiiMr5EOUK3hjmGnKlMYXWBIk1TNHqVorsh55O/3aOWfwECMSaGrWw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+dG0XmA06e7TjqS4G3bC3UnYMwMagHTSvEWU0oEDowBQk6cml8
	RoNlNJZhzS9xPPP+jvNlmiT/bZicCLSv8EjsdxYWuX9kUHJ354Hp5uE2Kzd6Rl11p20/GdQK8Yn
	4nSJjiabXlZ0MQ9/SgzM32xIRQmdc7qOOPxZ5xCQvWmcndYElvvKAcKY1pIo=
X-Gm-Gg: AZFdTZcFiHLCE4xa4k4WriFQ3xwZ8WCvglYUT7rCQp0d+e1HQQG0PXXwiYXE4CydB36
	rCnsppz4FdM01EhUdbi0DNRPNSieJ/H4jmZrYlJdyNxaSHajCv7Ssa18RLY80xGwcToDdNHXd8M
	jB4IsbAp16m9Q53MGnwIpduHLBPe2CwlUWmVSXyPG/EO5F1PWbWZfna5NAr/YV7d13c9M2CwfbL
	h1uC11W8JlHPPWVlAoXEU52EB9LPT8sfnnGRhPYUvbwnADkADTtN+vQrH/MkrKUSqTFiaxOzABw
	s4kd07ymHzgTKfKOKaE7cGeXr+1U7ZGg07IEHiSk/EBFGYssPakd0/WIbWEOUhDqHZOdXyGOhj0
	EQxBrYqZgKSjT1LLRue+T/BlIQ143jG3Y6M6vu98KJ31fhPeZJbi2klIZ47UoyiE8egRWGjhUFt
	SJ5qbmxJEsHECMZ04uqUHA1RoXw6Ws1h/Hx5x6m1PWd6ktMeoFYXA0x2bkEhEz5kSqSFK8G0T7Q
	9YaehI=
X-Received: by 2002:ac8:5d90:0:b0:536:6f7d:1144 with SMTP id d75a77b69052e-55e991bfba3mr68257171cf.19.1797026857802;
        Fri, 11 Dec 2026 14:07:37 -0800 (PST)
X-Received: by 2002:ac8:5d90:0:b0:536:6f7d:1144 with SMTP id d75a77b69052e-55e991bfba3mr68256851cf.19.1797026857298;
        Fri, 11 Dec 2026 14:07:37 -0800 (PST)
Received: from tern (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae66fcsm52793865e9.3.2026.12.11.14.07.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:07:36 -0800 (PST)
Date: Fri, 11 Dec 2026 23:07:34 +0100
From: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
To: Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Andrey Derkach <gabin278@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        regressions@lists.linux.dev
Subject: Re: [PATCH 4/6] misc: fastrpc: drop the DSP-response reference on
 channel removal
Message-ID: <axxy2eHhgMi4rvXo@tern>
References: <20261127104354.8452-1-srini@kernel.org>
 <20261127104354.8452-5-srini@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261127104354.8452-5-srini@kernel.org>
X-Proofpoint-ORIG-GUID: g9k1RR3jeYesherOsgLUC9jJX2xAA2xA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA4OCBTYWx0ZWRfX8xhAN5mGKQsZ
 WaRngYxkWLxzwVyE/fkg6NKttPm+oFxxUx32AnEp1r2J+HpyMvPkgbdL/7rvF7TsAJfnYlsgVUe
 14Z6ypALmmBm/83JiUUl2oKSgC9PiJynb+P21fueUr0h6XvQl1OKWU+Sf3CtQV/kZmRsfhk2Wqq
 tY6PoUQYfFCb22qE1catnkdz4jpOgWLFf7MvY1Q1WyHJVqhNfLSqDphlivgs9xI5oz4qkdUZChJ
 Gka3Bad8K/r0FsNa8AQxpazJfRl9HVfpbEwtuCtJHYO5J7SA3k1znUdlTC0ILpemLZnVNK3kpba
 UGvMA1FkoXIz+xoWurQtl+aHurYWE9Yw4/b3VhDBCGfEwS3tRerzRp80WYRCyRB3zYHWyxeOz6Z
 G+UsiXtJjU88nFHDO+fC7Ty7db53cfqaYiyepyz4ohy9j1//qr536dJGudnhVPnJ0Lb9UOtOD2J
 RMhxYK+jV2jLYU2p9rw==
X-Proofpoint-GUID: g9k1RR3jeYesherOsgLUC9jJX2xAA2xA
X-Authority-Analysis: v=2.4 cv=bsrZl0ai c=1 sm=1 tr=0 ts=6b1c742a cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=g2e6cbtqxLOsoRMxw3wA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA4OCBTYWx0ZWRfX9nzuWC5kZdvY
 anZzj0icFGIOuNMScqYT3BvSSkiPvFeOqRLuWVDhtzqCoW19zbyANDAXcgXtG6z1TPctF4mIfwp
 Rv4scmPHDK1SpBNznhbkmcuC1ke3QhE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_05,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 clxscore=1011 lowpriorityscore=0 bulkscore=0
 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110088

Hi,

On Fri, Nov 27, 2026 at 10:43:52AM +0000, srini@kernel.org wrote:
> Schedule the same put_work that a real response would have
> triggered, exactly as fastrpc_rpmsg_callback() does. rpmsg guarantees
> .callback and .remove are mutually exclusive for a given device, so
> there is no concurrent real response that could race with this.

This commit, now in mainline as 5cb8f2410bee, breaks ADSP recovery on
the Glymur CRD, with adsprpcd and adsprpcd_audiopd attached:

- On its own, i.e. on current mainline (03b7d7c0643b) and on
  next-20261210, the kernel oopses in the page allocator within one or
  two recoveries:

  Unable to handle kernel paging request at virtual address ffff00007fff5000
  Internal error: Oops: 0000000096000046 [#1]  SMP
  CPU: 0 UID: 1000 PID: 3384 Comm: frpc-crash-test Not tainted 7.4.0-rc6-next-20261210 #44 PREEMPT(full)
  Hardware name: Qualcomm CRD/Qualcomm Test Device, BIOS 7.0.261006.BOOT.OSSUEFI.3.1-00058.1-GLYMUR-1 10/ 6/2026
  pc : __pi_memset_generic+0x16c/0x188
  lr : get_page_from_freelist+0x1950/0x1b90
  Call trace:
   __pi_memset_generic+0x16c/0x188 (P)
   __alloc_frozen_pages_noprof+0x18c/0x38c
   alloc_pages_mpol+0x6c/0x1b0
   alloc_frozen_pages_noprof+0x50/0x78
   alloc_pages_noprof+0x10/0x28
   __pud_alloc+0x40/0x240
   copy_page_range+0x1acc/0x1f20
   dup_mmap+0x214/0x738
   copy_process+0x1f10/0x1fe0
   kernel_clone+0x84/0x38c
   __do_sys_clone+0x70/0xb4
   __arm64_sys_clone+0x1c/0x28

  This matches what Andrey reported in reply to Shawn's "misc: fastrpc:
  Keep compute-cb devices across channel removal" [1]: the contexts this
  patch now frees are freed against compute-cb devices that
  fastrpc_rpmsg_remove() has already destroyed. [1] does make the oops
  go away here.

- With [1] applied, the oops is gone, but the ADSP then fails to
  restart in most runs, and stays offline:

  remoteproc remoteproc1: recovering adsp
  remoteproc remoteproc1: stopped remote processor adsp
  qcom_q6v5_pas 6800000.remoteproc: watchdog received: NOC_error.c:346:NOC ERROR DETECTED.
  remoteproc remoteproc1: crash detected in adsp: type watchdog
  qcom_q6v5_pas 6800000.remoteproc: start timed out
  remoteproc remoteproc1: can't start rproc adsp: -110

Each boot below runs 10 ADSP crash recoveries (remoteproc debugfs
"crash"); a boot passes if there is no oops or SoC reset and the ADSP
is running at the end:

  v7.4-rc6 based, plus "ASoC: codecs: lpass-va-macro: manage clocks
  in runtime PM" (7b982a5e39b1, for an unrelated audio reset),
  81b3908cf7b9 and 112dc91edd51 from linux-next ([1] depends on them)
  and [1]:
    as is:                                    8/8 pass
    + 85f055e32e9f 367972113065 e8ac43ce9e5e: 2/2 pass
    + 5cb8f2410bee:                           0/2, ADSP offline
    + all 7 fixes of this series:             0/6, ADSP offline

  mainline, 03b7d7c0643b:
    as is:                                    0/3 (1 oops, 2 resets;
                                              without 7b982a5e39b1, the
                                              resets can be the audio one)
    + 7b982a5e39b1, 81b3908cf7b9, 112dc91edd51, [1]:
                                              1/3, ADSP offline twice
    + no put in fastrpc_notify_users():       8/8 pass

  next-20261210:
    as is:                                    0/3, oops as above
    + [1] (ported):                           4/8, ADSP offline 4 times
    + no put in fastrpc_notify_users():       6/6 pass

"No put" means dropping the fastrpc_context_schedule_put_work() calls
from both loops of fastrpc_notify_users(), i.e. this patch and the
same use of it for the interrupted list in 28b1f55cba43 ("misc:
fastrpc: fix context leak and hang on signal-interrupted invoke"),
which brings back the leak this patch fixes.

I don't know yet why the put makes the ADSP restart hit a NoC error.
sashiko-bot flagged an unbalanced put_work in fastrpc_notify_users()
on v4 [2], which may be related.

As this is now in mainline and tagged for stable, could it (and the
interrupted-list part of 28b1f55cba43) be reverted for v7.4, or held
back from stable until it's reworked? I'm happy to test a fix on the
CRD.

#regzbot introduced: 5cb8f2410bee
#regzbot title: fastrpc: ADSP recovery oopses, or the ADSP fails to restart, on Glymur after "drop the DSP-response reference on channel removal"

[1] https://lore.kernel.org/all/20261201084430.398721-1-shengchao.guo@oss.qualcomm.com/
[2] https://lore.kernel.org/all/sashiko-outbox-218551@kernel.org/

Thanks,
- Loïc
