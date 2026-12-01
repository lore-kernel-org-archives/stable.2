Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796089402;
	b=5iBV7AGrHzqTUeuUeIDghuIDyHX2mOcVkdMNzwIqz4uk0ETc3/u84DBbXT3F51Hxua7N
	 poNhXKh09wGwgVmKz1UkDqeX0HGE9rwJFbG316euNbbr/pJA1MCce+hmaSc5i9hcc+pvf
	 iOC9Sp+WH32cNWUplbPywm143L7s1d8BFq6xftYyn9e60fY7sWMOPe3uLcTeftsJ5CoeZ
	 uUWIwcQ1kU3O58wou/ih1eLZRXLfrq3vp5UZJd6GLXP72MfHQZaRfSSiteDZeD+bPdMM4
	 DnwUajBybjRu4YPJ/kMVnTt0Qvdcs0Oylx7RLFiVxK2yuL8IMJXclUfHYABvjS69q+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796089402;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HSZv9pkRnCGcqBWkjWr0FlNF4KxfJZ4fTuhpxJXXBuA=;
	b=Oiqu85W5vg02A0dlUzGTxvrKw/HXGEhcZ4sL7FQnSEIuel5aqV1t59lQd9CwENZplfwD
	 kXg4vqnRUiaBhgufCanFrjQdX/aTZU85ORyF/9A8RE2DRLV36eZ+Dqq0IoK+PQOpVx2Rk
	 Y8WXOaPuFj0ETNbOoSNoLKbMNFbNyADCtOhYlbJrpVy5sccVqsMKTnDF0G16fV3WcsDNX
	 84oxTQCVQ7AFbwwQEPvj5QT+lz+wIOdgm0B8yUhvwJXdg8VYQX6duK2Y1bd9faaEVF6y4
	 UZf43EIFpYpBqx97kpI8GW/Hn1V/7oV9eQn+Oc5uDREM7/4Nui/IQDsk3DPcjdz6NHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c2zLnfpr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dkFA1RQX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F141D606A33C
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 01:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F141D606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c2zLnfpr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dkFA1RQX
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B10XJ4N3707256
	for <stable@vger.kernel.org>; Tue, 1 Dec 2026 01:43:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=HSZv9pkRnCGcqBWkjWr0FlNF
	4KxfJZ4fTuhpxJXXBuA=; b=c2zLnfprq1vM/TTJjsIkuiW5boWPSKibmrhKcm+N
	CyL3wWEHFNJggiC/Qeqice7WKmk1aFm3nneHlrFSRNlnRkcF8J8HDeW/8+aBiq/E
	T2rLpEzsxc3Ok1AAuJQ6HjyxEwHnOVSwBwmg8PzaZjM8g2Pajc/HYsrgJZtbafK4
	LBBjAFU95+dprytWiCX4BZAnlkxCB8drE8gid/NL1Mbhc5VNC02iL5l4SdYsS5U9
	IH6RQHsYn8G2vh1h6pLmFPvnJ/xeyfxmncLTzNG7tu6TceRMUJubnqCi75Uk6dau
	w/czBLCUiI83AL7DHYUMmLZI4ccbZT6En7MXHKRuqYiH4A==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfv31x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 01 Dec 2026 01:43:21 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3869accaac2so7171935eec.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 17:43:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796089400; x=1796694200; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HSZv9pkRnCGcqBWkjWr0FlNF4KxfJZ4fTuhpxJXXBuA=;
        b=dkFA1RQXn0x1I3IrCiuPJr7oVzI59V2Ii0pFC4nPejkpbZBQ/d4Dj8V0a1AGkDufWL
         ik21t8rR2hSliF7LfLo71YZO/ppZ/IaqiJi6Lllg0f5Ho8wjzxOH2ns72AUuEj0bZK7R
         Fwohv/95l0WBUODYTFyEM6qeFEUTx6jOR2RN8dwYoNu3CQ6GG8cZyy7Q4PWXcCVJ8G/S
         b65CJEatLLtLUGh7k/QZ40QkMTxEF98u0YzwyJNKh3oI6wfHxAd/gLxQAPRLIQWcPHZA
         XYFq3SwU/i2IJJRDLHUUvqSK9nR/q+mFucsdwoTyouhX+KfGbo2Xwy3HGKt4xD+EoOlS
         Vn8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796089400; x=1796694200;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HSZv9pkRnCGcqBWkjWr0FlNF4KxfJZ4fTuhpxJXXBuA=;
        b=N4HBy5nZysGOGuMMeHmy0WOQiwRUPKONW03A6RRvw1b0ANtko3ONAhOtW2rdKnaMS/
         xKXgj7rJ2EhU3vj2mJEDUgEtk/jcm3OQifWlOo1Aib5YKjw7GiTmYw1OwdlS5kQDYYDC
         4YKat4lzlHcV1OQsDlUFBUfWFNV6tCGXD5gXhvqx/djHf3Z6yamoUnnjfcjdtW8aJyR0
         cV2hTgzIiEJYn8B7/OPc35NZcpsjOsTAvL3VYPFrtuC+9GXv3b8KmHlWR/dR4A/6uNSR
         EB9dUsmqAEvN6rEGGmFemVYtZIRGn4nwni45ESab0HL0nU51uoBuKbZwNJtIIPQwBS7x
         qFEg==
X-Forwarded-Encrypted: i=1; AL+hErFvw6Ms6HoLb4gL7UZ9v0wuuwuOuCbhwg5Ns1IAaqw0+2MFUsWCN9J9o+W2zFOWGcMhtpcN+Hw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vY+14PKxr1Vz6pVuNvQg2pvph+YjEv0ftxEH2ltKexKPLV7Og
	jsvSKBQVUG5Wm0vxCzDHorZygvbhwJZe2UJagEh4z98ZXRuDfM3Kg8d6lH2IdAd0o5kSL0brmSt
	UvEx1owl3jv/LJgl9y/Rr2UwfsrLhnU62HAFURC4jutUBsBa+udUb543vh8o=
X-Gm-Gg: AZFdTZfLpaca3wgeo5ys9n3bzoOye8Qu2SYgERKy6IoKcMYEtZpXr1LU0yvvXk6Vpdn
	Pb2sC6sFHRlTbuz4ZEhKwUHZqw6XbNNPVQPBFKQOsD2ohgUUvfn5QEL9zcDYFh45pdQWykSF96d
	KCq6C/8G8GfcTyfX1jmPRjZu6sNRs/2BxJT+9gSJl/59anTtyhRGSwzDwNQNPvbD74uy3Vu2R9v
	pr6KlfpE59HgBWX4aLYZ1tIFc5j/5IwD10Os/oOwS3sGRmZ/gBY2+B6NvnjiP5UQsho0t/HqHjE
	zaROqYV8Iw/JrRwuXzvFJX4Cy/TPq/8mNeAZK74AUI7V7+O/nhNVPPRPy9gi2yYHsPRsAQaMSF5
	EFnuoo+ldQOQfA5lsyEy/yG3j3zlfjI65j21TcI7KpnoQwIGJ3v24jgo82Ncdl4r91m6IItoeq3
	zw+SHdQMcbvdBQpw==
X-Received: by 2002:a05:693c:8084:b0:386:c5d3:72fe with SMTP id 5a478bee46e88-386c5d37550mr20440698eec.0.1796089400348;
        Mon, 30 Nov 2026 17:43:20 -0800 (PST)
X-Received: by 2002:a05:693c:8084:b0:386:c5d3:72fe with SMTP id 5a478bee46e88-386c5d37550mr20440669eec.0.1796089399782;
        Mon, 30 Nov 2026 17:43:19 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386ffc4ab65sm18851666eec.22.2026.11.30.17.43.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:43:19 -0800 (PST)
Date: Tue, 1 Dec 2026 09:43:14 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] misc: fastrpc: fix self-deadlock in
 fastrpc_notify_users()
Message-ID: <aw4mMpG-BuFtewv0@QCOM-aGQu4IUr3Y>
References: <20261130035246.4119744-1-shengchao.guo@oss.qualcomm.com>
 <bc85a7b5-887b-43e6-b929-ea7ffafb153c@oss.qualcomm.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <bc85a7b5-887b-43e6-b929-ea7ffafb153c@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwNiBTYWx0ZWRfXweX0mHGTcREZ
 tQe+Eav3+zOrMstiv3UUS1oI07AkJhh6fNTxuIycQ0YJHInyCKJWObuJVMzEmtC5Agfqe+AHio4
 4lfvzSWfM5DZ06YENslckrhza/KZ4/U=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0e2639 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=g--68duIi62PeIg6pEMA:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: vQKxpiTYiPQFbmCPPGhV6PDi67zgMgeT
X-Proofpoint-GUID: vQKxpiTYiPQFbmCPPGhV6PDi67zgMgeT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwNiBTYWx0ZWRfX4AsJiqNfXx2G
 bQ112sqKRtavbe7EuYGcnMBXfs2pkepq5HD8GtVtQashIKFgEdEK7hjltqgH9jkGg8fiUzoxrVe
 wJO7kj7AhB3PjE+mc1uOurQQszDe1MIURycIFYd3V2D2iYiiMMONZeiK5n2iVRXKrQJ+VDOL3nT
 gmES5bW+0702nM688pfPlX5ZauvGdw0PcB21CLFqsRwd3xEGkk+zm0g5aC2rxAgZhdLacvaSxbu
 vOAZ+rrE41fmY3i/UIPjhTeOSDL6tOR/rNFk4Ojzax/n2uxnoB4kBp7Ho3q7BzL4szDMuOy1ors
 hJeF59m11EqJsLP18DIMWn0pRpnXbiCNpauqodsxxtDuN9vqcC3pzZpOfTEAjalEKIZUv6a+Ixf
 Vxxe41RaPQ0kWqmGEe0l25NAhGLCt2TLcowIbYC5yyjbHpjl0lzgSR2mIddJXiF8FQ9vQdRiaq4
 ZilHgCubZTHxaD9F5+g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010006

On Mon, Nov 30, 2026 at 01:40:35PM +0530, Ekansh Gupta wrote:
> On 30-11-2026 09:22, Shawn Guo wrote:
> > fastrpc_notify_users() holds user->lock while it walks the pending and
> > interrupted lists, and calls fastrpc_context_schedule_put_work() for
> > each context. That helper takes ctx->fl->lock, which is the same lock,
> > so the CPU spins on a lock it already holds. Since the caller,
> > fastrpc_rpmsg_remove(), also holds cctx->lock with interrupts disabled,
> > the CPU is stuck with IRQs off. Any invoker woken by the preceding
> > complete() then spins on fl->lock as well.
> > 
> > This is hit on every remoteproc stop of a DSP with an active fastrpc
> > user, e.g. on Nord Ride:
> > 
> >   echo stop > /sys/class/remoteproc/remoteproc1/state
> >   rcu: INFO: rcu_preempt detected stalls on CPUs/tasks:
> >   ...
> >   Call trace:
> >    queued_spin_lock_slowpath+0x248/0x340 (P)
> >    fastrpc_internal_invoke+0xa8c/0x13e0 [fastrpc]
> >    fastrpc_device_ioctl+0x6e8/0x10c0 [fastrpc]
> > 
> > Add __fastrpc_context_schedule_put_work() for callers that already
> > hold fl->lock, and use it in fastrpc_notify_users().
> > 
> > Fixes: 3f645f6884b5 ("misc: fastrpc: fix context leak and hang on signal-interrupted invoke")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> 
> I believe this[1] addresses the same issue, can you have a look at this?

Thanks for the pointer, Ekansh!

Indeed! The pointed patch works for me. My version can be discarded then.

Shawn

> 
> [1]
> https://lore.kernel.org/all/20261127-fix-put-work-irq-deadlock-v1-1-3aa66fe4f2c9@oss.qualcomm.com/
