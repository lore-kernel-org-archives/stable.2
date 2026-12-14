Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265093;
	b=kWI1DYpcN7Kzr6ZAqQkUlUkxDSmo6mld+BRjBdin8mU5hs1BPk0XetRBE1BxBetiBxSo
	 dXB30RXv9jr9YlngsTq4Alr2bURBHrZVtYGEOGwFZzMpbJMP6zfPKRsoT2tJILYZxFwlP
	 /njLXN2OF++65Vvuar0tJdDwzS5mQwxcIuIiwM8rbrVt79l9LYlPBSx+/Rn0s6I9O7W5d
	 gmFAEAOuQB+iF1YvvnvH7kKguQMLnoCR5UfA0rSkxviaU55SaCR3ZA+/czLxZEljV61UD
	 +G1W54d3RhhMVbk0yVtT77mFnz/bq3tkaVFLhDz8yThQJE+jw/d5qLehEoGx2q5ZLrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265093;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nXh6QCCN5deW7Sir47hsEXKxqsWMdsO09zzSlj2x/FE=;
	b=jOShSmqeJ74XzMIofEgoPrJmEv2HBzUD7u8AVI78+brf5ETsJ4XA2kieW+DThlWLVaya
	 1gcvXFUgxucvEYT/jG5a9p8fWlJET8uhsvzQPmsXBGItRmu9pLdnD08/f8mjiDA5/o8JR
	 d+Ma/JHzwDzpuKdhpgfAb0DIselWj+4LQfDAZQSVSR21sYn+brjG2D2FWCrsWbV/XkHmy
	 RM80oSYvAu3lncVQZiIlMZKlmqT+aKinBAo93GxSujg3oMfJCekPd3oA843c1Hga/nQ4u
	 9Qz9RwmaflbcjrTw6fTMdKR7HASiYcvsJKH9X39rDugHtZfgZh8iawZ5hDL3cLCFWkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DbkPYYp4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jVu5cS0E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC5F606A33C
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 16:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FC5F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DbkPYYp4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jVu5cS0E
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGBReV3451202
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 16:18:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nXh6QCCN5deW7Sir47hsEXKxqsWMdsO09zzSlj2x/FE=; b=DbkPYYp4y+lyo6JJ
	d3tHToXerGIDZGSHqcqQ+aZmavTGz4moNqubos2UQbhYWfuQ0zsICdl9edEgW3fC
	YZ/dBzukmuBxJjYDHZcls2dh0tPz7TMxe/PYGOYTn9/Fc+yWNmuqRBMQ+cWt2DK8
	V6KSw4LvcZZ1qiJla+1Igz8fA/c4wTbb5bRlFvjCTScM4fGGB3QcpyskF5ny9qMq
	tH015wYnEVwas40lfxcNnvgOy1cHWTCyAdmahN9OAiRoDogG6+bg+GeAs+7svWN1
	gi9su2GayyVnUBN5agX2w8RqWrYjYB0vrX8nJJP3jZ911CW0CIIaPJs6XmHCdFBe
	dS3whg==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjgtfgwa6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 16:18:12 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdaf2073b0cso1908794a12.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 08:18:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265091; cv=none;
        d=google.com; s=arc-20260327;
        b=gTZyCkzzHUeqsugvUrbuYu5BNdYyFsPTj25X4D7cM08fL/XAdmOyQKFedyDcqV9eab
         WlGs0cuVJhDwMWktiDkAVJdMbkAnJN/NDDTBfIaLtq1bUhCUoZfcKdQ1FsbUzzwLvjsL
         9F1vuZbkQlTtjEzBEMGmQrmOf/1ss1wxxDsrFWFa/yJje3yvQiCFKS9Xo3HLFiNFRxVe
         JOx5E5UGy+e5ywzSrHJr3+KtclAUN9w/sXwjsu10+BqqeZ9a7soZqbKP+n+TYLGsVSuk
         LWsyCT4i4fp9LdluJ3IezRlTzV9W66m5EpLDk2S5FFz0oZwhtO82ptdlmbKRLyc9yY15
         wRuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nXh6QCCN5deW7Sir47hsEXKxqsWMdsO09zzSlj2x/FE=;
        fh=+Flpb6p2C5skrnMW6ygx902xVs3Jn0aqg+KIRTqrMcM=;
        b=V2jpYJhaiyEE5zmqdS03Ce8nmoX4G0+Xz77hWaQesMAncVl1C1HHxQVTtIV6b7yJKY
         kQtQptPaG5R6GgeNbLKGPVn9u1VFguEUjRUVaieSFbPO9diGyoJAQ6YGOcB9DN76/pIE
         QRxu8HOg7HCgc7lbSLPOy49utgo3jxgwmXe9zfpIuX2nb3zbi1ES/GqeNop0EMr3edBV
         6OIMCyqiMrgGqJhdqtFLyRCJrnd0Vk+vlAkkkSsmbYPDNdcUPkhgH/cBzuSFt7xkNcc5
         n14wYwpXGT/sV624VdXs5d1jQr73p3GcdZcy9k1uq1h/YwH3MCUcB2SExmnsZdGlRjM5
         GOww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797265091; x=1797869891; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nXh6QCCN5deW7Sir47hsEXKxqsWMdsO09zzSlj2x/FE=;
        b=jVu5cS0EaN/FxqsDi0YOjSgo76raGF7c+h+KOJ9oHPLoga0fC0LLSy1sjTNbDeE51R
         8paeBrp/Te/iflnkacbMBmPFltsAIC64Dk9yApNrfZ9tYSx+RNCX9lPhlnoiaTE1hHsS
         oaKkBmV5+syq34mgigyB3Mn1Gnwnp8xWhzmFfyn7ZsFKX0E0z4AdmXG4d45wHak9kWAW
         LqgPLf9g1zvF7abxlg0lbIRewk/4zoUttQyEvOYfaw915nxXYaN7pDPd4R3cMVcPUEsw
         ugzYj2sB6ohr6dWdfJIVrnfAMf7Q9OtSy0vG7vrleKA5EaLsOpPr23XEq2fEsqDicogf
         it3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265091; x=1797869891;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nXh6QCCN5deW7Sir47hsEXKxqsWMdsO09zzSlj2x/FE=;
        b=pDq/rU5eltg7LNjPTzRotw/stLTbH3r4wMQCNUqgg2V3Xf5/QIb6Yoy/a2DejXlrCl
         2YwWT4JBrQvDDa43h3ONWWlBCLdVE6JFt+zYxr783sEP9xpTP3Ej5lbSjoSqWDBf4uiu
         H3KtDsB5EFtqw15w9wqahLFAYauHr4TlxUFd+dgaUIvunHbQHPTdFZrz4KvZueOiUOYX
         Me0t7kw8JBmeanh6B0Y27urC7R2IMbge28XaLvlCQKnUTEBskPYvY1emp6KY5WDEPM6f
         kuROc7POtrMaB6RpPi3rGFi+ADOlRPLUAenpEUMXyOruFxZ2q+RgF+Che47L52z+zlFu
         GAPQ==
X-Forwarded-Encrypted: i=1; AL+hErFe5pFekufTsIpH4TcHh0/sHwPujzlTbW2DC8i6YTUzyJ2FcELwDRPTCEBhT7jm6Sh4OPwl0Yg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJACkGEorn2Dhc3M5L8lOm3AAVDQVZR8cBRUrXCIUPjjwT4FhZ
	wvOpVkOmPRbEsm1FP1xTE4GZdv9o3RH8fJbBRUlMFOJSJhHyoyMmxtORaXU8N0m0CBn0QD9Jp2T
	glESJitzhEdCbJhalEM3tw2B1dJvDYYQt6L3+xojzIxcP10x69nw8F8LMQEHWlB3F3K0AXPdCc0
	LPD62+i75T0Bt0cta2JC9BAu+pYMO2X8Us3Q==
X-Gm-Gg: AZFdTZeGot/qM/0sVVpLdAkDQDGk3PGNekgph4BhwiC/TkZgZdN4PguuaUtVZ7y/RtM
	qjBM2s1OAA+KwrA1DWNcrd7n9y9zlB81tFW5vAXZMWS//7pGoeRsK5NUnfQeeZ5ZeEgHWuljafh
	1yWIVq6aUhg4/lFHc9gxtXRHPwP0VVFl6drMREyqcBkff7904sfkJqlmNi8fAEF4pS/YyG
X-Received: by 2002:a17:90b:33d2:b0:3a8:495b:d64b with SMTP id 98e67ed59e1d1-3b8e9d2c240mr4868106a91.4.1797265091007;
        Mon, 14 Dec 2026 08:18:11 -0800 (PST)
X-Received: by 2002:a17:90b:33d2:b0:3a8:495b:d64b with SMTP id
 98e67ed59e1d1-3b8e9d2c240mr4868076a91.4.1797265090414; Mon, 14 Dec 2026
 08:18:10 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <fab32f0412c96a10668e9c116abc19abc86710fc.1796065294.git.bvanassche@acm.org>
In-Reply-To: <fab32f0412c96a10668e9c116abc19abc86710fc.1796065294.git.bvanassche@acm.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:17:59 +0100
X-Gm-Features: Aa3M54o-HKKALJJgKrxAlT1qmardUElobo4WXScz0S4XV5YpnUPA96qV3L827-A
Message-ID: <CAPx+jO9XjJRrPO+KPikAiqhteVJ=LGAZ7vdzjp-=LdY6E3Y0mw@mail.gmail.com>
Subject: Re: [PATCH v2] mmc: block: Wait for idle before switching partitions
To: Bart Van Assche <bvanassche@acm.org>
Cc: Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
        Adrian Hunter <adrian.hunter@intel.com>,
        =?UTF-8?Q?Christian_L=C3=B6hle?= <CLoehle@hyperstone.com>,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: KtEM0UuNSRHSkwKj0arkvL99OuT1cI8R
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX9I41Po3y1k6W
 Wfrh51fcvTzzEMApQbYi5WM13800IvPoeYiD9Epi364BXEBNgupe5xmWkLYQvO6gFgQM7YuEKXx
 s5/P6nx/pbFwHW013iy1ySkc+YbcYICMxpz0qZ7gcoPJWmhDVIW2ZNKLlTe5EJ1RwSnHnQjv07q
 LOFL6VlI+gNIFBK+8ORvFuaxO+iXeAUtNXt1XF6nKnSYRxfJ0FiNI6GpgpW81TICP+s8PoTlPvU
 TYRDWd+mLdXUNYR5eMFJiOFil43cwpZa7Z8KkvJEAGvKUydDzZ7H/IQ6FaDYQJJoQ8Q3K3avvn6
 i/+hNl7PWzsUFVc6+kGktq0n81lZo9ErETqvvaSPyp1gQriCPILERL7emxzJHnbvo+mNPcSJo5t
 3LXRLuDrbEAdIQYzc3FLvJqGPoD7nBvLkmIWB9maAgYsm+DiKTz1n0D1nJFPcEsaKGVw/AAeu6b
 ni9EhvYHkSweyBBHGqw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX1oz3uJcUJzeD
 c5jUH1ldL4lHWnuaYNMtBewHP/jDYJteEe3SKMyEpoCXWM0XB7/KpzQ5LMQxL5I4FUH1xMUu2YP
 6fAnyMwRXRa/GEA1WhlRvexd8uxXC2Q=
X-Authority-Analysis: v=2.4 cv=e+GT2qp/ c=1 sm=1 tr=0 ts=6b2016c4 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=N54-gffFAAAA:8 a=VwQbUJbxAAAA:8
 a=sor7TUetkBKymwWrjrcA:9 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-ORIG-GUID: KtEM0UuNSRHSkwKj0arkvL99OuT1cI8R
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140064

On Mon, Nov 30, 2026 at 8:02=E2=80=AFPM Bart Van Assche <bvanassche@acm.org=
> wrote:
>
> mmc_blk_mq_issue_rq() calls mmc_blk_part_switch() before it waits for
> the previous request. That is safe as long as part_curr matches the
> partition of the request queue since no command is sent in that case.
>
> Since commit 406e14808ee6 ("mmc: block: Remove error check of hw_reset
> on reset") mmc_blk_reset() sets part_curr to MMC_BLK_PART_INVALID if
> resetting the card failed. From then on every request submitted to the
> same queue sends CMD6 from mmc_blk_part_switch() while the previous
> request may still be in flight or while the mmc_complete work is still
> running error recovery for it. Two contexts then use the host at the
> same time, sdhci_send_command() overwrites host->cmd, the completion of
> the overwritten command is lost and its submitter sleeps forever in
> mmc_wait_for_req_done(). This has been observed with kernel v5.15.167:
>
>   WARNING: drivers/mmc/host/sdhci.c:1612 sdhci_send_command+0x7b0/0xf0c
>   Workqueue: kblockd blk_mq_run_work_fn
>    sdhci_send_command
>    sdhci_send_command_retry
>    sdhci_request
>    mmc_start_request
>    mmc_wait_for_req
>    mmc_wait_for_cmd
>    __mmc_switch
>    mmc_switch
>    mmc_blk_mq_issue_rq
>    mmc_mq_queue_rq
>   [ ... ]
>   INFO: task kworker/0:2H:8115 blocked for more than 122 seconds.
>   Workqueue: mmc_complete mmc_blk_mq_complete_work
>    wait_for_completion
>    mmc_wait_for_req_done
>    mmc_wait_for_cmd
>    mmc_blk_fix_state
>    mmc_blk_mq_rw_recovery
>    mmc_blk_mq_poll_completion
>    mmc_blk_mq_complete_work
>   Kernel panic - not syncing: hung_task: blocked tasks
>
> mmc_blk_reset() also modifies part_curr if resetting the card succeeded:
> it sets part_curr to the main partition before switching back to the
> partition of the request queue. Hence the same race can happen briefly
> for request queues of other partitions, e.g. boot partitions. That
> variant has existed since commit 81196976ed94 ("mmc: block: Add blk-mq
> support").
>
> In addition, if a pipelined or synchronous request passes the initial
> part_curr check while the previous request is still in flight and that
> previous request's error recovery subsequently calls mmc_blk_reset()
> and fails during the wait, mmc_blk_rw_wait() still returns 0 and the
> waiting request is issued without switching back to the requested
> partition.
>
> Fix both issues by:
> - Waiting for idle before calling mmc_blk_part_switch() inside the
>   part_curr !=3D part_type check in mmc_blk_mq_issue_rq(), so CMD6 is
>   never sent concurrently with an in-flight request or error recovery
>   and the hot path is unaffected.
> - Calling mmc_blk_part_switch() again after mmc_blk_wait_for_idle() in
>   the MMC_ISSUE_SYNC path and after mmc_blk_rw_wait() in
>   mmc_blk_mq_issue_rw_rq(), so a partition change from the previous
>   request's error recovery is handled before issuing the new request.
> - Annotating concurrent accesses to part_curr with READ_ONCE() and
>   WRITE_ONCE().
>
> Fixes: 406e14808ee6 ("mmc: block: Remove error check of hw_reset on reset=
")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bart Van Assche <bvanassche@acm.org>

Applied for next, thanks!

Kind regards
Uffe


> ---
>
> Changes compared to v1: fixed Sashiko findings.
>
>  drivers/mmc/core/block.c | 42 +++++++++++++++++++++++++++++++++++-----
>  1 file changed, 37 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/mmc/core/block.c b/drivers/mmc/core/block.c
> index a02bb2fee874..e9d355819961 100644
> --- a/drivers/mmc/core/block.c
> +++ b/drivers/mmc/core/block.c
> @@ -947,7 +947,7 @@ static inline int mmc_blk_part_switch(struct mmc_card=
 *card,
>                 ret =3D mmc_blk_part_switch_post(card, main_md->part_curr=
);
>         }
>
> -       main_md->part_curr =3D part_type;
> +       WRITE_ONCE(main_md->part_curr, part_type);
>         return ret;
>  }
>
> @@ -1062,7 +1062,8 @@ static int mmc_blk_reset(struct mmc_blk_data *md, s=
truct mmc_host *host,
>          * upon failure it might not be, so set it to MMC_BLK_PART_INVALI=
D
>          * in that case.
>          */
> -       main_md->part_curr =3D err ? MMC_BLK_PART_INVALID : main_md->part=
_type;
> +       WRITE_ONCE(main_md->part_curr,
> +                  err ? MMC_BLK_PART_INVALID : main_md->part_type);
>         if (err)
>                 return err;
>         /* Ensure we switch back to the correct partition */
> @@ -2319,6 +2320,19 @@ static int mmc_blk_mq_issue_rw_rq(struct mmc_queue=
 *mq,
>         if (err)
>                 goto out_post_req;
>
> +       /*
> +        * Recovery of the previous request may have reset the card and
> +        * changed part_curr while we were waiting.
> +        */
> +       err =3D mmc_blk_part_switch(mq->card, mq->blkdata->part_type);
> +       if (err) {
> +               if (prev_req)
> +                       mmc_blk_mq_post_req(mq, prev_req, true);
> +               if (err =3D=3D -EBUSY)
> +                       err =3D -EIO;
> +               goto out_post_req;
> +       }
> +
>         mq->rw_wait =3D true;
>
>         err =3D mmc_start_request(host, &mqrq->brq.mrq);
> @@ -2353,17 +2367,35 @@ enum mmc_issued mmc_blk_mq_issue_rq(struct mmc_qu=
eue *mq, struct request *req)
>         struct mmc_blk_data *md =3D mq->blkdata;
>         struct mmc_card *card =3D md->queue.card;
>         struct mmc_host *host =3D card->host;
> +       struct mmc_blk_data *main_md =3D dev_get_drvdata(&card->dev);
>         int ret;
>
> -       ret =3D mmc_blk_part_switch(card, md->part_type);
> -       if (ret)
> -               return MMC_REQ_FAILED_TO_START;
> +       /*
> +        * mmc_blk_reset() sets part_curr to MMC_BLK_PART_INVALID if rese=
tting
> +        * the card failed and to the main partition if resetting the car=
d
> +        * succeeded. In both cases part_curr may differ from the partiti=
on of
> +        * this queue and the partition switch below sends CMD6 to the ca=
rd.
> +        * Wait until the previous request has completed and its error re=
covery
> +        * has finished before doing so, since the host can only process =
one
> +        * request at a time.
> +        */
> +       if (unlikely(READ_ONCE(main_md->part_curr) !=3D md->part_type)) {
> +               ret =3D mmc_blk_wait_for_idle(mq, host);
> +               if (ret)
> +                       return MMC_REQ_BUSY;
> +               ret =3D mmc_blk_part_switch(card, md->part_type);
> +               if (ret)
> +                       return MMC_REQ_FAILED_TO_START;
> +       }
>
>         switch (mmc_issue_type(mq, req)) {
>         case MMC_ISSUE_SYNC:
>                 ret =3D mmc_blk_wait_for_idle(mq, host);
>                 if (ret)
>                         return MMC_REQ_BUSY;
> +               ret =3D mmc_blk_part_switch(card, md->part_type);
> +               if (ret)
> +                       return MMC_REQ_FAILED_TO_START;
>                 switch (req_op(req)) {
>                 case REQ_OP_DRV_IN:
>                 case REQ_OP_DRV_OUT:
