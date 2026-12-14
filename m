Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.240
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797276614;
	b=j7vFk27faMk28UltDLHB8hQ7cFW95yfnexNxkGMrMde8xddluhHYCChAWWp2vbRCr1Qr
	 fQM6cmhCTry2mcgf8VbwZepkRQd0eq0UK6nO5WbUKa7pTUFKjQ15VfYdUwahbDFQVr9wH
	 n3EkYH4Liq6PXECf+VT7JQ772KbMEEL1kjV7E3+G96RxDjK39cRZY1L1yz0h5pQtcgo1d
	 LrZemy0z38wcSKQ3tYHWLfNf+zYQI6qCJ355JssgcTBY6omiwuV30m7F5HQ7A39fk4OOU
	 yGPnD2jN57arEmB9VElyiPUSEhazyd/VnldsXzSNbwksbD1gCD25+LjQlBjZdLS8aEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276614;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Orig-IP:X-Proofpoint-Spam-Details;
	bh=3wRY3owkNbmiFp+vqDnu6bPDnu7ftfg2EXc3sR5+RM0=;
	b=hfLFcLOfILTiFTXMBaMDOclvXafLW/mHIXNjGRokE7McSTlYOfoKOHxIv+fRMnUtk2kP
	 GgTZI5nH7cgiVgvTyV82FpIRLfTP/YdCmaKWnBPVIAOMXY1Oslw2Bi7mkihGeXbr7+MKZ
	 ahTwbhSAWFczhYM/N8vCGQynEP8lg0uBsbsnRhJ3vJtsDShJ8v8QSbGf5Ehyirdxwp2le
	 tSPrKZvf6WOqcmR3T8KxI7Y6lcG7MogQCs1cvuGHvQKLJ/yMbmBNfSy4DlxuYRmWZC487
	 lZpJWz8ZzuXDgPRMMQeG7tjwj9vrO5RK0ZTpjSiQs4RefJgv2DyitDMem3p7xn4eOZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nyu.edu;
	spf=pass smtp.mailfrom=nyu.edu;
	dkim=pass header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=20180315 header.b=jA14d2Nq;
	dkim=pass header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=nyu-googleapps1 header.b=bd4eXB4z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.240
Received: from mx0b-00256a01.pphosted.com (mx0a-00256a01.pphosted.com [148.163.150.240])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D73DF606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 19:30:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D73DF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nyu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nyu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=20180315 header.b=jA14d2Nq;
	dkim=pass (2048-bit key, unprotected) header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=nyu-googleapps1 header.b=bd4eXB4z
Received: from pps.filterd (m0094546.ppops.net [127.0.0.1])
	by mx0b-00256a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEJ1ioa3505115
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:30:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nyu.edu; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=20180315; bh=3
	wRY3owkNbmiFp+vqDnu6bPDnu7ftfg2EXc3sR5+RM0=; b=jA14d2Nqt15+13tc4
	XOpfcE7BNufX3MYZiIg8dnBUaX85sb5npL/IudtypiybIXp/BqBJk/DeBo8KRe9z
	dhLLVcvL4IL2BSACVm9aZqHYKxP1dYAqgKFH1M3RTKtnkchj6cdgrMo3m/1B8SMM
	IUZ6EE67uiA+FmFLFjeUURzHXAkM9kPqfYtc/X4XazHNASp1M1rgKmDctrc2FmJv
	XTNRFhjz0e1IvKst1R219wVsb5P4n1d/iCR+o3PFY4mc8pJAb0gm+mchMejj85m0
	4eFJ4ZKfjas2Cstc344q3K0GgLFlXZoaG3Ie3IMLuZkfkNkLXstlQl2HLk+rx97u
	X01xA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0b-00256a01.pphosted.com (PPS) with ESMTPS id 4jjp8ngf11-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:30:07 -0500 (EST)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a65fca25so5335940eec.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:30:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797276607; cv=none;
        d=google.com; s=arc-20260327;
        b=QXba5U3LMYSq/B6JPRSb3w+tEEX2awcewmZE40giBG0K4npGdnm3sLMQw+dOr8gLQn
         ju6S1Tg1bwvqvByYfl5Mqol5ygajQb4RU+koturg5GGtfT/JRW0qu544Vr9h/gMn/gMb
         NG8qdzBrp62mkwRcH1g7A0xmNJEjt0P/sS0OCFFLGjPbe1SMH2PhrVBRvEvEnSLFyfuc
         Sl2Da7RyDBvxvWgVTJGuLv68zG+fJimkyNnlrGJU26dVC7PtE0HkazQnFNyB6ufdwkB9
         KTrsLaFfU/O2ESbnwW9znVR5DlIJ7a7i0n165Bwqs7oaSNmN9xlKZ8VixGJyxrTfxJEa
         Zqaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3wRY3owkNbmiFp+vqDnu6bPDnu7ftfg2EXc3sR5+RM0=;
        fh=qJOD7TuMjCRxUez+JXJquirjLGxqV2ggD4qFbDPoqN8=;
        b=PsyNnrhZpk5KsYvccUj7/VMwEtxawfAb61iXOUnlFQA5Jj3SC0I5g8lCNQrt/E0ttB
         p0/NwkWdtA5FxsoVCgGCHk+uZCgqAsWKcV196S/fQUxPHJ8f8w4sIbGqULnA/IekJ9Wg
         DrnuNf+lBKlXQp1eIXKXU6Nc+XBWrUUlPW3kwhTkvgWj1X0ALJM8kgNHV9nUyQbWa2ZR
         etHOHJZ27Thg8ZiN4pH1IVYmvR8YsiHYe3G+ErYfbNmp281mMYYEoNDDA/PwrcBZmUY9
         MIVpeNqv9ymvuNDBCF9mxskXFwAv2L/a3J0PhtldB1GX0pwSzDqy7S5ibD5PuL219njx
         CIGQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nyu.edu; s=nyu-googleapps1; t=1797276607; x=1797881407; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3wRY3owkNbmiFp+vqDnu6bPDnu7ftfg2EXc3sR5+RM0=;
        b=bd4eXB4zmDNDOIPGj3oCCNuCyiddvgDbuqvSoVEyYT/o2hGVDIiMKRwzd9PFNBwgN/
         Fqx5OevsFPcMSYF9iByaNfdsirf8EuBNQo1xRx0saY0H9OKTMTIuYlG9UNEVXiiP35Xm
         oAzkxzbzhjFPMJ9Jsx82TlK/rfPL9z3JHLsCPBC4fg5OWIxw3BRBNrvGBlLnEG0DCR4t
         ub484zMGi37J3UnRRP/FKB7pS3pSDZ4zK4woE7quJ7MdL01I65x04/rj3+ApkX7rjyAl
         necDzprsnu3ovwPCa5jS5CYr/qg2vrKuyEqrpZRxRlQC2RXd7LZN2Ly8EFGSvdJBDGjF
         YHwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276607; x=1797881407;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3wRY3owkNbmiFp+vqDnu6bPDnu7ftfg2EXc3sR5+RM0=;
        b=Bm+XGv36MGRSluNYA+NZP/XHrd5EzRXOLQD4pUM+jhWP0TOoU8xibGPL21GMAev6X2
         i2czuD4QSjAZ+5p8mReAWm1AMyzPlcEu0SHXakxeIlMAcxdkqq5lvJaMmFus6e9hT1p2
         njbW73Kyllhx9+7YvINP/5ZyElKo5143fK+DCOm7oAOQ4Fsl1EVlTmBP2X1AYEaeiqNC
         dslDpIOyyBmFtiAaSlcsCpgHas3wh8CxseP5L49bwZBz44gCiGWseL5RBNCVF8+QcUnu
         l9SSlwk2IKtbBx9ovLcQG95m+7ODhkpOzzH3FTNl0F3al5yo9WBZxvvzz+YnbkIPTMlT
         kuHQ==
X-Forwarded-Encrypted: i=1; AL+hErHfwyyiVfHa3vzuYHO3sAkzw0tOS3/o6A7amGjGbSEhhX3XJfTlErm/d/w0ZsnPaHRuQEGCACY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9s/652q/TptDvSmi3hGzxWgVtHwA7nwoGqElfc9CMiJk3nTfXd
	XmfIyTswBtGbbutWrPcUkV97D6SSpF8mOBIZhgbBDyiezU78vA/YHXvupYVwVPU01e9q+FTzhvn
	0GV5bT9E6CQTmUQn2JoH0om8odcp/XXA3BF1RYftVHEmBhtZTo4hkcHgFDAQkq/qUgo+1VtaJVT
	y+9VkWGx4w0DQrFps01wFHzMUFI1n6MEOlorwx1bZa
X-Gm-Gg: AZFdTZfCyPM95hyElUUOxzneD7tmC+0vGHEcY4OuLet4wH1mmCX2C74hGgqFEetTE7T
	LBNqTXTb76aXzUp2z7MJQ+go1HYGRP5ZXt/vDG/YBxV9jGBgIbdC8t66gX+4/ur07SLArz0PiQ+
	0FoX0CvC3fX7WaSO9iEdlAwqO8JkUcav/NbUZidNY8zEub3UljohsZ3FX80Q==
X-Received: by 2002:a05:7300:1485:b0:381:6b5:56e6 with SMTP id 5a478bee46e88-389fc93a7admr7296634eec.16.1797276606465;
        Mon, 14 Dec 2026 11:30:06 -0800 (PST)
X-Received: by 2002:a05:7300:1485:b0:381:6b5:56e6 with SMTP id
 5a478bee46e88-389fc93a7admr7296589eec.16.1797276605676; Mon, 14 Dec 2026
 11:30:05 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118003641.1069010-2-kj2864@nyu.edu>
In-Reply-To: <20261118003641.1069010-2-kj2864@nyu.edu>
From: Jerry Jiang <kj2864@nyu.edu>
Date: Mon, 14 Dec 2026 14:29:54 -0500
X-Gm-Features: Aa3M54pW38lI35cca0MoPPnCOziJYty6yVqBjdqwl5I8t2UObkH0JhIfkTS3KRk
Message-ID: <CAPqbLS2h2QT=z4QXCGOTeP5BWtrCShWaLGf1UvU=cRg+fRrMdg@mail.gmail.com>
Subject: Re: [PATCH v1] libceph: replace undersized receive middle buffers
To: idryomov@gmail.com, amarkuze@redhat.com, slava@dubeyko.com,
        Xiubo Li <xiubo.li@clyso.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
        co+a9f1a2fc804a2921@bugs.sh, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3NyBTYWx0ZWRfX9V2bXSeQMn9N
 tKeuTMcTULE0Wnu9zzKxZVRlSugPhjGTvtvj5yoKDXmHLLn1mWHozQGLSWd482vj5tORjasXBMT
 e8JrUXC4dXNOJmuJsdsNWatotTBKF+s=
X-Proofpoint-GUID: 4Chp0abIypxShv3OYkh9vtOqQxYIcaij
X-Proofpoint-ORIG-GUID: 4Chp0abIypxShv3OYkh9vtOqQxYIcaij
X-Authority-Analysis: v=2.4 cv=DPUacCNb c=1 sm=1 tr=0 ts=6b2043bf cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=S0S_EcBMpFAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Se5WoFf3ZZRiLcel0nel:22 a=T67y4n-0JBmO_r8OIWtK:22 a=VwQbUJbxAAAA:8
 a=4CFy9H_cbnzWbeAVNBQA:9 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3NyBTYWx0ZWRfXzzU1ksfcakye
 nPr4qWlCHZahjvsHq3cYF6xGPgV7/pNdc4M4/9DxBCHBDUyxx+QRtC64M2XwIsolNW1NQv8meYX
 DRLLUVqf6n9XQe7uGFD9AV0Lmzqv5bjuOucZHNa/Eit6EXP69U1AsbcUK0z20zR6UUGRgGoJqxw
 tGnlbUnka+3YFBSOlXU2rsd/wgE4ts49Xc+u+75QwVbjpCfSUm/xKX/uWLpxzH/EcQTdBEG//Uw
 Txf83k9mwDKspY6FeKdOlXp2BYh8KLsCo6xZXem83mor5z3vAoPw2capO5vbAdScQJXlhc/Q0Q+
 pBFNezT0ktjfCeC2pocTWBIM3WEzMOfJVnFIoEAeDFrU567NLxy2N+e/nZR3s/6VNNuUmR0dnwm
 O7TCZmy4wy0APJu3UBlwntr3knc3OacLhp50qAuDDzeOqwFXyWV6vx8nj6LxcWpt8l1MwjH+FH8
 fM2IAtUWEZVK1ZHHAfg==
X-Orig-IP: 74.125.82.197
X-Proofpoint-Spam-Details: rule=outbound_bp_notspam policy=outbound_bp score=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 adultscore=0 suspectscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140077

Hi libceph maintainers,

I wanted to ask if anyone has taken a look at the issue? Please let me
know if any issues arise from my patch and what I need to fix.
I also want to apologize to Xiubo, I accidentally left you off in the
email, my apologies.

Sincerely
Ka Ho


On Tue, Nov 17, 2026 at 7:37=E2=80=AFPM Kaho Jiang <kj2864@nyu.edu> wrote:
>
> ceph_con_in_msg_alloc() can reuse a message whose middle buffer is too
> small for the incoming middle length. The receive path copies that
> many bytes into the buffer, causing a slab out-of-bounds write.
>
> BUG: KASAN: slab-out-of-bounds in _copy_to_iter (lib/iov_iter.c:77 ./incl=
ude/linux/iov_iter.h:86 ./include/linux/iov_iter.h:308 ./include/linux/iov_=
iter.h:332 lib/iov_iter.c:197)
> Write of size 4096 at addr ffff888023765000 by task kworker/1:3/4983
> CPU: 1 UID: 0 PID: 4983 Comm: kworker/1:3 Not tainted 7.4.0-rc3-g666539ee=
cdf4 #1 PREEMPT(full)
> Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 199=
6), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> Workqueue: ceph-msgr ceph_con_workfn
> Call Trace:
>  <TASK>
>  dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
>  print_report (mm/kasan/report.c:378 mm/kasan/report.c:482)
>  kasan_check_range (mm/kasan/generic.c:186 mm/kasan/generic.c:200)
>  __asan_memcpy (mm/kasan/shadow.c:106 (discriminator 1))
>  _copy_to_iter (lib/iov_iter.c:77 ./include/linux/iov_iter.h:86 ./include=
/linux/iov_iter.h:308 ./include/linux/iov_iter.h:332 lib/iov_iter.c:197)
>  simple_copy_to_iter (./include/linux/uio.h:228 net/core/datagram.c:521)
>  __skb_datagram_iter (net/core/datagram.c:435 (discriminator 1))
>  skb_copy_datagram_iter (net/core/datagram.c:535)
>  tcp_recvmsg_locked (./include/linux/skbuff.h:4268 net/ipv4/tcp.c:2851)
>  tcp_recvmsg (net/ipv4/tcp.c:2955)
>  inet_recvmsg (net/ipv4/af_inet.c:894 (discriminator 1))
>  sock_recvmsg (net/socket.c:1154 (discriminator 1) net/socket.c:1176 (dis=
criminator 1))
>  ceph_tcp_recvmsg (net/ceph/messenger_v1.c:34)
>  read_partial_message_chunk (net/ceph/messenger_v1.c:975 net/ceph/messeng=
er_v1.c:964)
>  ceph_con_v1_try_read (net/ceph/messenger_v1.c:992 net/ceph/messenger_v1.=
c:1245 net/ceph/messenger_v1.c:1417)
>  ceph_con_workfn (net/ceph/messenger.c:1576)
>  process_one_work (kernel/workqueue.c:3495)
>  worker_thread (kernel/workqueue.c:3578 kernel/workqueue.c:3659)
>  kthread (kernel/kthread.c:436)
>  ret_from_fork (arch/x86/kernel/process.c:158)
>  ret_from_fork_asm (arch/x86/entry/entry_64.S:245)
>  </TASK>
> Kernel Offset: disabled
>
> Release the existing buffer if its capacity is smaller than the
> incoming middle length, then allocate a new buffer through the
> existing allocation path.
>
> Fixes: bb257664f748 ("ceph: simplify ceph_msg_new")
> Cc: stable@vger.kernel.org
> Reported-by: co+a9f1a2fc804a2921@bugs.sh
> Assisted-by: LLM
> Signed-off-by: Kaho Jiang <kj2864@nyu.edu>
> ---
>  net/ceph/messenger.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/net/ceph/messenger.c b/net/ceph/messenger.c
> index 212e7797f9e4..ccb650708663 100644
> --- a/net/ceph/messenger.c
> +++ b/net/ceph/messenger.c
> @@ -2098,6 +2098,10 @@ int ceph_con_in_msg_alloc(struct ceph_connection *=
con,
>         }
>         memcpy(&con->in_msg->hdr, hdr, sizeof(*hdr));
>
> +       if (con->in_msg->middle && middle_len > con->in_msg->middle->allo=
c_len) {
> +               ceph_buffer_put(con->in_msg->middle);
> +               con->in_msg->middle =3D NULL;
> +       }
>         if (middle_len && !con->in_msg->middle) {
>                 ret =3D ceph_alloc_middle(con, con->in_msg);
>                 if (ret < 0) {
> --
> 2.43.0
>
