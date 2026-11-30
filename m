Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055351;
	b=ku0jC1owguoiUCoOeQERoTd/wm17YYYKPTSdf1OL24FvsZQGbPSy+snffmZCFPu0aN2o
	 gl0mmoHW0e2zfIk8YroGLFTL5lMIYzsoZGd9KMRos8HumznTiN96Z6yI7jGGYdJBs3+ed
	 gFNuWxw2b+OmxlcIcGG6MY1NzgbyiN+kjCmIb+dX77dcgQxl2upO6NNvYIrDNWJX9wc8l
	 fm6arW+zOUlKKg+3b5evlYppwtOiHoDwaBA1vZuNu8uuJaj8oHcWSXvstgJSv/vhVUtee
	 pz2ByouQXeoo2okVPBy7ZIS3FuM5LRqBFSlWiH2SD2ZzuuzrRc0jnqjQLbhxjqRd06A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055351;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nppQmqi6xkqJ/qcsT5LLs67d0+PjlRoFUrc7YtmTJ3s=;
	b=heBXe76E+szzWm0XzkL146psHSAULVf1dP+tqc2NuiGAQCMqaWeBNWAF4zbKAndTcovI
	 LCnWgDAKmCaczz61/Ef5Fq9CEVAyZ0mV2/8jXXDS9G7xzk5KAu/3O4aVAES+mrJaYq/5B
	 m19lk2hSErVp/6ej6lL/oxZ4PT6F4ue6stQW0Yw4ty4S2aZemVKPgei/d+F++xHyjk3kY
	 toc9eC5oJ/gGKYf8dpV21q+FRrE817IneSVGAwOHpTw7iLoAahGFs+9Sm+Fdo8yzbhZQx
	 RWCr6fb6RXIv++yVkJzA68wSh7JlgxEFCJtADYhwhwYB8YKNLa25HWRS0kHyvkyb/rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m0lIOD+Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ME1fzM1E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC2DB606A31C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 16:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC2DB606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m0lIOD+Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ME1fzM1E
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjsZO2190739
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 16:15:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nppQmqi6xkqJ/qcsT5LLs67d0+PjlRoFUrc7YtmTJ3s=; b=m0lIOD+QLhgVjbYC
	iluH1oqGyj96KsMnMA9giuBWhjAOL8A2VGkmCrt3ero192j6uDJFgy7CV4sDeHys
	taWLfr4VeC9yp4qEqNDdBZnPMRbtkCicrk7yGogtE+tz+L8//mg2tP0Ls8WffS8c
	SI8tMDpsq2/E9ZyeIuuW8NHECuzXRlsM0H7POUfVsV2vdMW/l6xZYzuwLUkRc18V
	SkUzMs5T8aCToTDmhkxblRUwEglxgblePBH8CeNJ4y2nxKdGVhtjrXAd5sGokC4M
	mijygAtlBcrcYLvt/HMnPxiM+XBJSbd0+r2z/pp1abO+ezkjBMW87HwssL95NUZq
	FUqYfg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972dsfn7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 16:15:50 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so8066163a91.2
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:15:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055349; cv=none;
        d=google.com; s=arc-20260327;
        b=UPJ1omYB3CvQX3AteT+8EGSfOoQ53QZ8le70XynsFKo//NuW7s9M4XOQVOax5qQRkR
         v1NX078PaMx8yOKMhqp3Y6KxdIs2d8Y5kpxhEvWSM0gjNVeaemMgvOqsAOWX4OaWtzLz
         cpiPNmwAL5qZ6CGUENaIEgprf3cZuae3db1c85qGHq5HzQ1kN9/0GVHYQerdO3FsJyJc
         210DGRKy0ro8M/96gHLfVs9pPlGhu+obV28eIQ1x9eMnx9MJdwCNgnYNqmel6iPyvWo+
         EpTkj6z3OdcUH7UhYTsRvNEWEHrJVBpbNvNmfq/naueXW6fyUCXzuKIhBZX/k9U5D2fW
         /bEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nppQmqi6xkqJ/qcsT5LLs67d0+PjlRoFUrc7YtmTJ3s=;
        fh=f9TGeP6jYdUXQehO9gHEsvDdguDelNSRr00op/QYTzQ=;
        b=LpMfXr74V/PA2AIl0GTEiawQi+8OZ1k2hB4ddIuzmNBFCpznN1dIcNTQGyvLOjEvgy
         rAviOYbIsBEl1BapBlS3QvvGwRT1YaDZgSX7r47HnKb0yHdiYe7CZOpcVdOuMLmtKHEa
         NjBjbgVt5ZXvyIBqfJ+w9GMx+1ztUGDj3CKL2BiIJd3NlI5a19k0VBB6QMozpXXcKZIn
         Fv3MbQAqFWX4S96A6cycIeJ8ToDowNnhIH6BdHUKms/iyYcvSiC2FMIUee7b0BZuB4fx
         d+gR4WAQKGgHNCSZmSYCzYqxENB97aWsUKHPhh5/fReaawfi2zu3pY+GxhykDtvCABWU
         hqdg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055349; x=1796660149; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nppQmqi6xkqJ/qcsT5LLs67d0+PjlRoFUrc7YtmTJ3s=;
        b=ME1fzM1EH4AmmG6kGkX3HAGv4exwilwTVaBYtphgWGJ/qMP7kLunHUG4cP08HeTTnI
         IFbadq6YfOaRoogzPF4PS/b+TuPEYunou2zr55AntLBKgBCTX32esTZVFlaFsd3JCfXS
         /ZCLu9bDHf4ucX3la8FBJqPhVVo/+3kK5w2VokPJJ66BB+8JiK5Js5S4zwm0cfq/rtlm
         Mda4yWIyMvU8Su6hqLHkJOXKqU9WCAJJ8gZDB6bbKBQ6v+3fzBRpXLvBrus3f1esSBuj
         jWRgnzThUJvhiqD/PS0pP+yt21/6B43pDFmEMfXvgN0/774Zi8TsCvxLHINnH7dCrrN/
         O1QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055349; x=1796660149;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nppQmqi6xkqJ/qcsT5LLs67d0+PjlRoFUrc7YtmTJ3s=;
        b=MuVH5BFBBSTMFELeHj4/9oJEqXHdfmdFNzWuRHD9lmghLcWjKOkjLAx+YpiRqy91bD
         kZ/yH6qJeQaumFkfAroB7o6KvKvKWCEKtTz6G57JodUChwlpCtoSimJR2Ap2vbFsFsKG
         CEtpHhkKPD9DHnBM6KjrJobEhjB4N90ZomTJtY1ATmrtT4jBC9nqTivlZezCksGBBzfw
         XOlKBGd19Qj1jSHPK01aamuX2XIWdu34z8A6zDOteW7tLH9Gif2yVmKa9jUYCOWzcCFl
         6yxZlP/n3H7n92+4MwMmJ5264A5yOnm9GVtZUsR2L/UT84Kb+4gP29VPkG0MtZzBs2Yp
         RATA==
X-Forwarded-Encrypted: i=1; AL+hErEX55WzPqxIzhog/Q84QLgLdIXT3q+GGlp/n6HDdDguVTS4A2LhVslhhbsHPbInf2cXucuIpIg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+f7DX+JjaiOMsTCOCh/1Q/hAL15pODmDPwF4soxqYzTKmSQHNt
	YzvwzGnKaDZcRhIf44EK7sTWAHTC5nF0gytc0+X7TXBI5rNakZ+Xj4JWMpiErIJRaryuYSy8MYi
	nDc9tY/F4bdHIqxjwlaFL7uS7xjyinFW96/iUqL//5cSJ+ohOpCR6AGQ5Y3ynvS9QF2RKtZ8wxT
	Gm0sHOMaNnT4lKKFLorYIjO0pF/+7CbMhtEA==
X-Gm-Gg: AZFdTZeW2sYKjYDvRLyJgJ0GvWjlITPtraE/0iRAt9RXMTZmXdIpP9bOidPCnrsr3PY
	19sFW98ilGnkDBuh3Kdya3rYkg939bAbrn6Cz1wYAOYPbEtpI09oNt+uzA4PL8mY1jB3+8Lkigb
	35ULsySqa2Zf+0VL7AxiKwpFXOkVDRlG89pH6ACOjwtDSfKqgwgellgKUChw==
X-Received: by 2002:a17:90b:1802:b0:3b4:1359:45e8 with SMTP id 98e67ed59e1d1-3b41c92c55emr32613552a91.44.1796055349292;
        Mon, 30 Nov 2026 08:15:49 -0800 (PST)
X-Received: by 2002:a17:90b:1802:b0:3b4:1359:45e8 with SMTP id
 98e67ed59e1d1-3b41c92c55emr32613509a91.44.1796055348726; Mon, 30 Nov 2026
 08:15:48 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118033225.1212442-1-wangxiaolei01@kaihong.com>
In-Reply-To: <20261118033225.1212442-1-wangxiaolei01@kaihong.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:15:36 +0100
X-Gm-Features: Aa3M54rp6DRgt88ElbsPT9WDz8x3X0OVMTo-PBJnQlQnqcRK6v4tPTX8Jwnzhok
Message-ID: <CAPx+jO_JAkJyKf5eYA1qYGP_Dd8-Wq8p_-Mu0kouasYO+0D3UQ@mail.gmail.com>
Subject: Re: [PATCH] mmc: core: use GFP_NOIO for SD cache flush buffers
To: Xiaolei Wang <wangxiaolei01@kaihong.com>
Cc: ulfh@kernel.org, cw9316.lee@samsung.com, avri.altman@sandisk.com,
        shawn.lin@linux.dev, linusw@kernel.org, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: O6kDeOpXtUFQtbNPS0xROOW68ByeshWd
X-Proofpoint-GUID: O6kDeOpXtUFQtbNPS0xROOW68ByeshWd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX7uYru9B/sxa6
 cmk9GU7Uf7Mdm0T59KCiVa5SVqOEe6j9cBPTugqI5rBUozg7b/wN5huW0NSYGBIk731H0nhDotw
 QP0lCdVWpTwRqhkZ4dPR6fg3lNNQEodBplknysy/i5Rqh6JXwZ/G4LhIxKtuJJqL6PReA8eZdIp
 1XIXnFFZ+14bXBfMmCfARm/hWhdAdTDTZOgcZTHjvzY2FBj1Z+28hFllcZn+j+zxfCiCtHTmRHA
 KaBhNoz8sJTm3CXxUVokAI4jQkxNfdvqo2oN9/oJKvZfAhvtF0az9C5TvXgrmELL7n6B+6Za9Xw
 TiS7TQd0XXVstZ4M0DWvWHyMgPCLwQX6A2QHo7kXcPTEM2TPzrq34vezeNcgHy9vj8LxBwD0Y99
 uqH6vDqXu/Y2OmvwnzRVsRrrDRUMtaFVUpOLT4yFUFHRe4CUqlqHbQyT0gc239yO0S1WfbaNbHj
 EhUAh+F/+c2+POdpSdw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX6RjHKF2wTSjs
 4ebNYPRvlV7xQ7e6+CBFSYb5bVFzhU4a48BTEQtE8wpCDCigudYzVEqccmRmm3/ZMxk+F7b2Bms
 wncPN0jX686Gi/NVmszPhavdbNcutKc=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0da136 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=YiRbpWbZAAAA:8 a=VwQbUJbxAAAA:8
 a=y_knijpK1y5OyXUYYo8A:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
 a=2F1wlHnNLZKe5ludB5M8:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300064

On Wed, Nov 18, 2026 at 4:32=E2=80=AFAM Xiaolei Wang <wangxiaolei01@kaihong=
.com> wrote:
>
> sd_flush_cache() is called from mmc_blk_mq_issue_rq()'s REQ_OP_FLUSH
> branch, which runs in the block layer dispatch path with the queue usage
> counter held.  Both it and sd_write_ext_reg(), which it calls, allocate
> a 512-byte buffer with GFP_KERNEL.  Under memory pressure that
> allocation enters filesystem reclaim, and reclaim may submit I/O back to
> the same request queue, closing a cycle against queue freeze:
>
>       CPU0                              CPU1
>       ----                              ----
>   lock(&q->q_usage_counter(io));
>                               lock(fs_reclaim);
>                               lock(&q->q_usage_counter(io));
>   lock(&q->elevator_lock);
>
> lockdep reports it on an arm64 Raspberry Pi 5 that boots from an SD
> card, with the flush dispatched by blk_mq_requeue_work and the elevator
> switch in another thread:
>
>   -> #2 (fs_reclaim):
>        fs_reclaim_acquire <- __kmalloc_cache_noprof <- sd_flush_cache
>        <- mmc_blk_mq_issue_rq <- mmc_mq_queue_rq
>        <- blk_mq_dispatch_rq_list
>
> blk_alloc_queue() declares this ordering explicitly and teaches lockdep
> about it:
>
>   /* Teach lockdep about lock ordering (reclaim WRT queue freeze lock). *=
/
>   fs_reclaim_acquire(GFP_KERNEL);
>   rwsem_acquire_read(&q->io_lockdep_map, 0, 0, _RET_IP_);
>   rwsem_release(&q->io_lockdep_map, _RET_IP_);
>   fs_reclaim_release(GFP_KERNEL);
>
> Taking q_usage_counter(io) and then entering reclaim is the reverse of
> that contract.  GFP_NOIO drops __GFP_FS and __GFP_IO, so neither the
> lockdep dependency nor the writeback that could resubmit to this queue
> can happen any more.
>
> sd_write_ext_reg() is also called from sd_enable_cache() (probe) and
> sd_poweroff_notify() (suspend).  NOIO costs nothing on those paths: the
> allocation is order-0 and 512 bytes, and reclaim without writeback is
> still available.  Keeping a single gfp flavour in the helper makes its
> semantics independent of the caller.
>
> Fixes: 130206a615a9 ("mmc: core: Add support for cache ctrl for SD cards"=
)
> Cc: stable@vger.kernel.org
> Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>

Applied for fixes, thanks!

Kind regards
Uffe


> ---
>  drivers/mmc/core/sd.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/mmc/core/sd.c b/drivers/mmc/core/sd.c
> index c763efb10f64..88d0ddfe007a 100644
> --- a/drivers/mmc/core/sd.c
> +++ b/drivers/mmc/core/sd.c
> @@ -1041,7 +1041,7 @@ static int sd_write_ext_reg(struct mmc_card *card, =
u8 fno, u8 page, u16 offset,
>         struct scatterlist sg;
>         u8 *reg_buf;
>
> -       reg_buf =3D kzalloc(512, GFP_KERNEL);
> +       reg_buf =3D kzalloc(512, GFP_NOIO);
>         if (!reg_buf)
>                 return -ENOMEM;
>
> @@ -1335,7 +1335,7 @@ static int sd_flush_cache(struct mmc_host *host)
>         if (!sd_cache_enabled(host))
>                 return 0;
>
> -       reg_buf =3D kzalloc(512, GFP_KERNEL);
> +       reg_buf =3D kzalloc(512, GFP_NOIO);
>         if (!reg_buf)
>                 return -ENOMEM;
>
> --
> 2.34.1
>
