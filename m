Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034089;
	b=f24zbGH6M2Ela51wDRePIA12K0Kbad1FbA/JEf1HOHXes9lCNQs0jf/bLH+Yfg1ir6um
	 eW12LenhCZhnOC9tAYrr5eH8LIGmszrpYNLNT+3Ye5xnN2PxAWEniLHE7Ln4Y/PEqs8Wu
	 7QWV3Qr8qOkyGRbrv0/HFSWT9mKRZznU/GCPZqIrGZ9+cBP6EBvRY43HtF8bwPkdWk+PT
	 V23etcq1ze7sxOibJYqAtTd5RP0MDoM/bJGv1nZovHTk9MgJFyWQR4lRJ7LKN8aShdOj2
	 UjHoOl2oHV/4x8hUKCooqTq2g9WgsfHGGVSR4xFTIgPUpfvaMg83xSi8nn7iHuaKkZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034089;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fkYGP8pWOTD6grgV3Sa6EyPrUKEIUO2Zdw6RDkL1bWg=;
	b=XX/41GsmidDRBIdG/GnugpLnuZ7Pppt/HaHh6zuR8udhhUkpwhDTHK8GcZfmS9TR0s7s
	 G5p6Mqsm9/EiX46bAW14QAu74adNEJnfQqR/BgaZB49aED6Z4ntoitL8eYyLoLSmjyDn6
	 wTGY2KO2kIrxjkkNFdvpF04Mh+Rp77/M4yKTztN8l0BGFDaKf2E5OU8+C3uW0efxP1qJ1
	 HD2c1ylb0/tXEO4LygmfHkEpqDAORoSYLTxLjy4Nh/JXkmFgLYMT23yGJzNPU2hRekXL5
	 LnGQUZ6MVsR2VQHmxdYEUEjhKB+4TsbbMwEODVBjBpMh3VCQMAegm+71of2qdjEwv/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EpiBPlt0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZmY2h6Tp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B185606A330
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 00:08:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B185606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EpiBPlt0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZmY2h6Tp
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC03X4F2203657
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 00:08:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fkYGP8pWOTD6grgV3Sa6EyPrUKEIUO2Zdw6RDkL1bWg=; b=EpiBPlt0I4O7F0w4
	kIfeoVuPtRppKx5RWne04IaUP63Lf5DvAsjABhapOkn1hBmkQSNDqQk422BP0wY7
	HlioCrSikxv6BuwA1bjD6r6Kz+NnuNtlG0Jajg/g2nj9nVMnKTPgHKdYkUislSpO
	VRh84A/PESc5RrRaTgR+dvhIxyUIA1K7A1T+5mpoaT37EHDr695iVzpuI4YsEduv
	zV3buTxE3A57u49hQ0uOg3IKaX91lgb+GhIXGm6CVd3a9wQK8rJhTuHJaXde6m6K
	NsKBJ3OfuyjiTC5VTO+ttKHPpMEUac9wwwngNloPxMriMI6uK+v2A045+irss+Kt
	SZGezg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt93vk0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 00:08:07 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d8f1605f88so317087137.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 16:08:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797034086; x=1797638886; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fkYGP8pWOTD6grgV3Sa6EyPrUKEIUO2Zdw6RDkL1bWg=;
        b=ZmY2h6TptsIZ6Dbcm4x1VHEs2TjVRjQwHNB7suIi2LElGrKse+2KkN92uOjQca6nC+
         dcl0HtN7cj+GYrHdDUErnr2IB2OzHp758cyO+pheNzvyctq08edXwp/bqkN9rKde1cOL
         7pb1YKzm1sJf8J5tJfAGWcWY/P7tv/jv75ymTdU+4tm9aoFzPVScqZIGjQQ6LA95AUtO
         70mg/pY/y0XzDtevhrM/xQ5UJ1lQKDnTmWUUKouQ9kF7iua7t4pURa0UCXbhYtR5+gai
         Fed1sn68RJrqF6v8v3aKOIqICfS5mAoQr+k0oqzGK41wz2kJ93EYHeDcUI6UFt2YxC3B
         oaRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797034086; x=1797638886;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fkYGP8pWOTD6grgV3Sa6EyPrUKEIUO2Zdw6RDkL1bWg=;
        b=INMCSNLLRFQ/gErg6WULgkqvcPkI+qga2Vd7aofCWrrA2jcGX5UnnqYwPbPwcnIVPw
         2hgFNNBAIJv4rwfebHyXxXDy2L0iFFPXv4Y3Nfuq1m5P7pXlEfxisV/y+dIv3tMZh4OP
         Xow0+E12i3Mk2h006BeiC0RqyX2lmvmQuFLxiRaQp2Z88710ki1OiQxjkQW0pwsLNKKc
         zGRqh6n1Hu7ANsSSBGZZkZjWqd29tCGX1vZYDALllpyPIo2+D8uJRCylnlpvEVnI/IDX
         DL6xfflY4QVvbFnxhvLJQgp6mA8CFTDGbON3+WLEu8c1yJjkbBNUx8GHRuwkk7clbJdB
         VdNw==
X-Forwarded-Encrypted: i=1; AL+hErGS1Pig8BHxPYsAbqUPTICs97FSt49d82yQGqsYR+9b1Q1WialsNaIJvTre6T+t0nPf53XaL5E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCXroWZv/T0cHWI/gdVl7SuKvPTmWMnDYWaRY7K2yVOE/E+C+Q
	LJiHBdv1m0N8psSPyLMQR7vzuevlkRuG8IoHIyHV9GcfkKtN+f1W49fxNCPKruWJjcUgjJIeWYi
	VzGgnwbP2yMNbiuPA+WaqYcZ8Aydxiw1N6X3+TzLGa4Myk9s3mRXbAiF5F24=
X-Gm-Gg: AZFdTZfgbZe7CcMMElsh68CEriBQHOwID0+mon2j7i4Lxewo1OBtGfNuSL1nzKiv6AP
	KAgsTnlCEsbMGLC4/svZCHcfA+cFt/bLQef50fs1m3kHw3De5sWR1x4wY+MG8CLjHIFihpbPWN7
	ELvdgZV1CKRA4Rs5UZ09p+cxhHGTA6NLHZu+lzHWat0ndXpfxZIkBMXvoq6Y07RUwL4PwJKVBWN
	HyMgh4fStkViNp7m6ZxJ7HAen33D5ZJGejQ0rogHAwdHYrYtgnG64LVZ/ejnHvsytg3XDIMmbSP
	mDzHtGszy+QW+AsDyeIyh8Q3ypvvJ5JnCJr9Hkj60BCDSK32xsZfkp0sRPluNu3IT/WfMMY6IyP
	VQzYrce60IrSvYAyiye79ee9h/vz6e0YEBePTu3tEk39LCQWMGv3tQgRAcAIOwb144/L3WWHwEO
	RUehX/7KbDUV0VLIwZgp8oQUXNYo8SNHzuMde8ILQ0Cs1AaU21RG8PPgpS92Y7C9megVBDyBgLf
	sNhAgs=
X-Received: by 2002:a05:6102:3f48:b0:7b3:6079:1900 with SMTP id ada2fe7eead31-7db88eda17amr180955137.37.1797034086459;
        Fri, 11 Dec 2026 16:08:06 -0800 (PST)
X-Received: by 2002:a05:6102:3f48:b0:7b3:6079:1900 with SMTP id ada2fe7eead31-7db88eda17amr180932137.37.1797034085832;
        Fri, 11 Dec 2026 16:08:05 -0800 (PST)
Received: from tern (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f6ee118sm7583003f8f.8.2026.12.11.16.08.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:08:04 -0800 (PST)
Date: Sat, 12 Dec 2026 01:08:01 +0100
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
Message-ID: <axyQYbfWVx151vjy@tern>
References: <20261127104354.8452-1-srini@kernel.org>
 <20261127104354.8452-5-srini@kernel.org>
 <axxy2eHhgMi4rvXo@tern>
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
In-Reply-To: <axxy2eHhgMi4rvXo@tern>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA5NSBTYWx0ZWRfX9mhtQWzO+nMV
 ifjcDLPwpSxPLWJifaPaALlDgcsGK5F8whQ+CZg4s9bsoCRMAtPq0kKKy/l3tU9B3a7Ctbf8z/s
 f84bt9PnyLRUqlCGT0A4qozhM568V/g=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c9067 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pcS0oAfsE_kTHUiaPMwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: kgO0ehp6tjaaUzifnJScmPPYiPaVtCmS
X-Proofpoint-ORIG-GUID: kgO0ehp6tjaaUzifnJScmPPYiPaVtCmS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA5NSBTYWx0ZWRfX4MPsgM3Mo86x
 ibhH/6VH8inZb/pfO/eqDpai+tEjzcGFbpBWIJbhO1eLO0SphJEofFWXRXyX1/iXm1cpbOfbPkI
 aWDpKBX4JpHKA02NyApYsyPFzRjP3uvkKbcDNO4vXsmM7eoEfdJxYxBNqUciu7Ylu0xLzxSKFRh
 NhSt8ZWC4qSwHd03o8J2HTwngdjr6FosQVuLrftL6FyWryvaBRc8gJA2ZT95FA5CbrzgSeFKf3B
 lfssY8MLI2TxXp2G03FIgmpngKzOpz7S+WJd1Y1hpEg+wJfbeW845Ucs6RMQGV2eIz0BBO/xoCR
 XGc47l/3ph8AibNsKrQ89W2ji+a1t5r+gZW6an8Zvu8lvze1kJwlsFhmD5pGzxU8wGqIXCvONBd
 g3IaNJhI721YWBinerveJ2e29KMEMswjxwdW54xuGqP1NPujMVithZp6iSDfa6J6Dg4zhRhppbk
 IthHFEVjwp8McZ/eJBg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110095

On Fri, Dec 11, 2026 at 11:07:34PM +0100, Loïc Minier wrote:
> I don't know yet why the put makes the ADSP restart hit a NoC error.

It seems it was due to timing: fastrpc_rpmsg_remove() runs from
rproc_stop_subdevices(), before rproc->ops->stop() powers the DSP off.
In my test, a recovery started from remoteproc debugfs "crash", the
ADSP is still running at that point, as it would be for an orderly
stop. With this patch, the put it schedules frees the in-flight
contexts, and unmaps their maps and buffers, while the ADSP can still
access them. Before this patch they leaked and stayed mapped, which is
why dropping the put avoided the NoC error.

kprobe trace of one recovery, on v7.4-rc6 with 7b982a5e39b1,
81b3908cf7b9, 112dc91edd51, 85f055e32e9f, 367972113065, e8ac43ce9e5e,
this patch and Shawn's "misc: fastrpc: Keep compute-cb devices across
channel removal" [1] (ftrace timestamps, in seconds):

  59.639268  fastrpc_rpmsg_remove()
  59.639476  qcom_scm_assign_mem(addr=0xff400000, size=0x800000), remote heap back to HLOS
  59.639496  fastrpc_context_free() x3, fastrpc_free_map() x3, until 59.657995
  59.886331  qcom_pas_stop()
  59.938402  qcom_scm_pas_shutdown() returns 0
  59.941822  remoteproc remoteproc1: stopped remote processor adsp

So the contexts are freed 250-300 ms before the ADSP is shut down.

Deferring the put until QCOM_SSR_AFTER_SHUTDOWN, which
rproc_unprepare_subdevices() sends after ops->stop(), keeps the leak
fix and avoids the failure. On the same stack, with the diff below:

  without the diff:  0/2 boots pass, ADSP offline after a NoC error
  with the diff:     8/8 boots pass, 80/80 recoveries, no NoC error

and every recovery released 2 to 5 deferred contexts. The trace now
reads:

  60.010922  fastrpc_rpmsg_remove()
  60.011681  qcom_scm_assign_mem(addr=0xff400000, size=0x800000)
  60.199033  qcom_pas_stop()
  60.249821  qcom_scm_pas_shutdown() returns 0
  60.251474  QCOM_SSR_AFTER_SHUTDOWN
  60.251509  fastrpc_context_free() x3, fastrpc_free_map() x3
  60.253206  remoteproc remoteproc1: stopped remote processor adsp

The diff is only to support this explanation, not for merging: contexts
stay deferred if the channel goes away without an SSR (e.g. driver
unbind), it doesn't address the race sashiko-bot reported on v4 [2], and
it's based on the stack above, so it predates "misc: fastrpc: make
put_work scheduling lock-free" and doesn't cover the interrupted list
that 28b1f55cba43 added. I hope it helps with reworking this patch
rather than reverting it.

The remote heap is handed back to HLOS by fastrpc_rpmsg_remove() at
the same early point, which looks like the same ordering problem,
although it didn't cause failures in my runs.

Shawn, this also fits why your patch fixes the resets on v7.4-rc6:
there, fastrpc_rpmsg_remove() destroys the compute-cb devices, and
with them their IOMMU domains, at that same point.

[1] https://lore.kernel.org/all/20261201084430.398721-1-shengchao.guo@oss.qualcomm.com/
[2] https://lore.kernel.org/all/sashiko-outbox-218551@kernel.org/

Thanks,
- Loïc

---
diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index b4b5b3d56bfe..da45272cb21d 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -28,6 +28,7 @@
 #include <linux/bitops.h>
 #include <linux/compiler.h>
 #include <linux/iopoll.h>
+#include <linux/remoteproc/qcom_rproc.h>
 
 #define ADSP_DOMAIN_ID (0)
 #define MDSP_DOMAIN_ID (1)
@@ -281,6 +282,8 @@ struct fastrpc_invoke_ctx {
 	struct list_head node; /* list of ctxs */
 	struct completion work;
 	struct work_struct put_work;
+	/* on fastrpc_ssr[].ctxs while its put waits for the DSP to stop */
+	struct list_head deferred_node;
 	struct fastrpc_msg msg;
 	struct fastrpc_user *fl;
 	union fastrpc_remote_arg *rpra;
@@ -737,6 +740,7 @@ static struct fastrpc_invoke_ctx *fastrpc_context_alloc(
 	ctx->cctx = cctx;
 	init_completion(&ctx->work);
 	INIT_WORK(&ctx->put_work, fastrpc_context_put_wq);
+	INIT_LIST_HEAD(&ctx->deferred_node);
 
 	spin_lock(&user->lock);
 	list_add_tail(&ctx->node, &user->pending);
@@ -2582,6 +2586,105 @@ static int fastrpc_init_reserved_mem(struct fastrpc_channel_ctx *cctx,
 				  cctx->vmperms, cctx->vmcount);
 }
 
+/*
+ * Per-domain SSR notifier. fastrpc_rpmsg_remove() runs from
+ * rproc_stop_subdevices(), before the remote processor is powered off, so
+ * the DSP may still be using the buffers and maps of the contexts that were
+ * in flight. Defer the put that frees them until QCOM_SSR_AFTER_SHUTDOWN.
+ */
+#define FASTRPC_SSR_DOMAINS	(GDSP_DOMAIN_ID + 1)
+
+static struct fastrpc_ssr {
+	struct notifier_block nb;
+	void *handle;
+	spinlock_t lock;
+	struct list_head ctxs;
+} fastrpc_ssr[FASTRPC_SSR_DOMAINS];
+static DEFINE_MUTEX(fastrpc_ssr_mutex);
+
+static const char *fastrpc_ssr_name(int domain_id)
+{
+	switch (domain_id) {
+	case ADSP_DOMAIN_ID:
+		return "lpass";
+	case CDSP_DOMAIN_ID:
+		return "cdsp";
+	case MDSP_DOMAIN_ID:
+		return "mpss";
+	case SDSP_DOMAIN_ID:
+		return "dsps";
+	default:
+		return NULL;
+	}
+}
+
+static int fastrpc_ssr_notify(struct notifier_block *nb, unsigned long event,
+			      void *data)
+{
+	struct fastrpc_ssr *ssr = container_of(nb, struct fastrpc_ssr, nb);
+	struct qcom_ssr_notify_data *notify = data;
+	struct fastrpc_invoke_ctx *ctx, *n;
+	unsigned long flags;
+	LIST_HEAD(ctxs);
+	int count = 0;
+
+	if (event != QCOM_SSR_AFTER_SHUTDOWN)
+		return NOTIFY_DONE;
+
+	spin_lock_irqsave(&ssr->lock, flags);
+	list_splice_init(&ssr->ctxs, &ctxs);
+	spin_unlock_irqrestore(&ssr->lock, flags);
+
+	list_for_each_entry_safe(ctx, n, &ctxs, deferred_node) {
+		list_del_init(&ctx->deferred_node);
+		schedule_work(&ctx->put_work);
+		count++;
+	}
+	pr_info("fastrpc: %s shut down, released %d deferred contexts\n",
+		notify->name, count);
+
+	return NOTIFY_OK;
+}
+
+static void fastrpc_ssr_register(int domain_id)
+{
+	struct fastrpc_ssr *ssr = &fastrpc_ssr[domain_id];
+	const char *name = fastrpc_ssr_name(domain_id);
+	void *handle;
+
+	if (!name)
+		return;
+
+	mutex_lock(&fastrpc_ssr_mutex);
+	if (!ssr->handle) {
+		ssr->nb.notifier_call = fastrpc_ssr_notify;
+		handle = qcom_register_ssr_notifier(name, &ssr->nb);
+		if (IS_ERR(handle))
+			pr_warn("fastrpc: no SSR notifier for %s: %ld\n", name,
+				PTR_ERR(handle));
+		else
+			ssr->handle = handle;
+	}
+	mutex_unlock(&fastrpc_ssr_mutex);
+}
+
+/* Drop the DSP-response reference of @ctx once its DSP has stopped */
+static void fastrpc_context_put_after_shutdown(struct fastrpc_channel_ctx *cctx,
+					       struct fastrpc_invoke_ctx *ctx)
+{
+	struct fastrpc_ssr *ssr = &fastrpc_ssr[cctx->domain_id];
+	unsigned long flags;
+
+	if (!ssr->handle) {
+		schedule_work(&ctx->put_work);
+		return;
+	}
+
+	spin_lock_irqsave(&ssr->lock, flags);
+	list_add_tail(&ctx->deferred_node, &ssr->ctxs);
+	spin_unlock_irqrestore(&ssr->lock, flags);
+}
+
 static void fastrpc_notify_users(struct fastrpc_user *user)
 {
 	struct fastrpc_invoke_ctx *ctx;
@@ -2594,9 +2697,10 @@ static void fastrpc_notify_users(struct fastrpc_user *user)
 		 * fastrpc_invoke_send() took a second reference for the
 		 * DSP response that will now never arrive since the
 		 * channel is gone; schedule the matching put the same
-		 * way a real response would via fastrpc_rpmsg_callback().
+		 * way a real response would via fastrpc_rpmsg_callback(),
+		 * but only once the DSP has stopped.
 		 */
-		schedule_work(&ctx->put_work);
+		fastrpc_context_put_after_shutdown(user->cctx, ctx);
 	}
 	spin_unlock(&user->lock);
 }
@@ -2670,6 +2774,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 	spin_lock_init(&data->lock);
 	idr_init(&data->ctx_idr);
 	data->domain_id = domain_id;
+	fastrpc_ssr_register(domain_id);
 	data->rpdev = rpdev;
 	dev_set_drvdata(&rpdev->dev, data);
 
@@ -2881,13 +2986,26 @@ static struct rpmsg_driver fastrpc_driver = {
 
 static int __init fastrpc_init(void)
 {
+	int i;
+
+	for (i = 0; i < FASTRPC_SSR_DOMAINS; i++) {
+		spin_lock_init(&fastrpc_ssr[i].lock);
+		INIT_LIST_HEAD(&fastrpc_ssr[i].ctxs);
+	}
+
 	return register_rpmsg_driver(&fastrpc_driver);
 }
 module_init(fastrpc_init);
 
 static void __exit fastrpc_exit(void)
 {
+	int i;
+
 	unregister_rpmsg_driver(&fastrpc_driver);
+	for (i = 0; i < FASTRPC_SSR_DOMAINS; i++)
+		if (fastrpc_ssr[i].handle)
+			qcom_unregister_ssr_notifier(fastrpc_ssr[i].handle,
+						     &fastrpc_ssr[i].nb);
 	/* Exported dma-bufs and open fastrpc files pin the module, none is left */
 	device_for_each_child_reverse(&platform_bus, NULL, fastrpc_cb_device_destroy);
 }
