Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796977872;
	b=yz3i+BHItvYa94s3GCOqZOvGw24b2TwhCwuFGXMxHaxrbcQhT+WFGhoUAEmOlVcivZJ/
	 WmPZHJ0mJwksUjBIFNlXrLUAF+tnVjvC5K+esQnqP0oz23q0DFSsPtebIDBies2NFT+ND
	 nfThWGmIAhn8py7vqFEkFgUXNwuke8ZRDG5IDUqJulYbijdPpG94mH4lmciYP3iBWkYT/
	 Le1lH5qiT+z4+WbR0GqM8vmdktb73DbF0hw81A89bixhu2fVhsfpWen8TXISRy8tTH+M3
	 2FAt/QRfwTCS07rjXq4viTzU8B+pzej/yOkhA47CrcOm91+R494RO3arMWfELZ7ebJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=4HyU/3ZKamV3xQoJcbILYdhVGYmCnw1iUG6AAytNOCc=;
	b=z3csfkZL4/ItTZ4cg9mXI+u0rsMynvWgtrTiCoBRaKz26k3hWaV0+D++3JF6zeJs2JMG
	 uqc+2iVBBXUEWbbfTnBlv8OsxcrIFIAnLSy7AuQyxjLV8txfia6exr/gk+r/L7MS/m5cp
	 8E9oRWdgE4otePt8ZWltyNUwS3qDj6+1Ibkg1J9eIt8gFByOs8dptlaC2S+CBmeq+vn07
	 xthPufCTY8Ing3PUbZ4HoVdXgpxl1kgI7z2Im0W+pg5CQzyrUOkTqysHss1PbiUqpwD32
	 DS9GOmaPCg0vWTJcjihcpr70LP8TQS74i7kpBo06nCmyDWd9+bxpgjEYOsz/SRS+gWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=RtCEYI2a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 915EB606A32D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 915EB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=RtCEYI2a
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6bc48670261so725517a12.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 00:31:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796977870; cv=none;
        d=google.com; s=arc-20260327;
        b=a3wik5Y7uzVCjPm4rvDGYRMToUpWs9wwR3x+X8ggLPvzoPD0UCcNKOvbPaAR+JWkAZ
         RkldqXEK//RchMzuQIMmzoG0hA2Y78nbVItzDlnlkvOsvFW7C6565G6zZJaFwL+48iRG
         Ly/k7n2Y71P0S5ONdEcoyVx3VgkoJKjdjgiTgXHaD2GfifOgRy9hAB+iIP6YfF5ZArgK
         kHf6XDPjNN8kB9fS9uJPR5yJ0rCsCa+PE2Mn1mM4I7qIbAjCEWpJr/OPMHZrA5VOfy3F
         G/VNosf/mdr1LNfgzjklkDTFsVa0RLW6+lTyYs8sN+a4sSIXBn6W9mTSMwch1Wgnvngs
         eSug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4HyU/3ZKamV3xQoJcbILYdhVGYmCnw1iUG6AAytNOCc=;
        fh=7v+XEEUnsmoqsyxPaccYxPsXnFAUbJ7eQYLWT5typCk=;
        b=R4+5r+9wr03/NCi2HspXWXWPsazYFD3PUM9efaFSKQxsFX4mHh0MZA0DobQrlc8TVG
         /DDY2SPQMDKhI23TP7zi9LgH5VGl3hRAkCjlWe6+xXfCYVsIkVHzg26Lk0rghovLbIsO
         ByhOkhF1GP1OKG+Ew7xuuWnOTXggXOENAdiEZ+YZGvQe14eesa/pmyL9Y5c03tmrcdce
         j2vv+1AqvnDPAVJuVwIyKwh/zI7OzJHKx7gCQxjxXA3EhZIUb2aNZDTTUxLW34SGqnyP
         zz6DihEITh0vN6BHGcxM9hV1hvCZ3c6zb67bdP0gsU5crOiqJc29zQ8p2UihiX3qotiV
         Tocg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796977870; x=1797582670; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4HyU/3ZKamV3xQoJcbILYdhVGYmCnw1iUG6AAytNOCc=;
        b=RtCEYI2at8w9E3yKkKmtR71TtkZBC0vsSMvFdk2EsMvD5c6lFnnFQ4jnm5S/94FfJ0
         GO2B1m9XKFHWfVylpFYDzUNDHp3MvaRtxjT2oqsLjkHkxPxGVIeQBKEk2TRPBENvl2vI
         SjwrsvKd3KaYCOhwHIv8ftHcwJNOw6x4FUgcKWYSV8Eg/wHk0X7FDoOMqVYMjPTLmDfF
         xEffh0yQmXQNYswXqmICdOW1Qw04CBKXlE43WSUNT0ZMZUv2yeVzXLgSVl77cQ90JPsX
         PjSn82ghLlLkDPAmU1NM1VKuMFpdjePIQi0VWimZFKhOzkwQje2XynW61cPvcF2wivjn
         gy7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977870; x=1797582670;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4HyU/3ZKamV3xQoJcbILYdhVGYmCnw1iUG6AAytNOCc=;
        b=Rnl6tBbx9VardRc0fR/6WPFTwBD5Hh0hEPp3z0kKBlQwV1cjsSVoedzeT8MWm9mnSC
         iJlK4Mi7PKtNQexapAunHCyK5C4zgA9s7M8sIv9XBr6BAOfoudO4jeXCadpSfSyhu69/
         W+wFN5Utbze5bpJukwD9X59XKk3eLBhpBx+kP9EOJsqSmJbbAU3NYxp24gVt6f4BVe/j
         SipGRWewqvEO+t4qfK2OpUH7oiz8tLp3Fo4REne6+zYGNq3IRJSSYnizHF/5ocRQwc1V
         4alfmJhymbuOu2m6IYSS87MUffU3e2S9kpk57ql6RO1hg9z4SRqcrT9GCvV5n2N/yCQh
         6qYg==
X-Forwarded-Encrypted: i=1; AL+hErGOovx7oAzFj8URKrljml8qLI2Z83tnVEKHF+8RCI1Qm5ksy2x8uRu1DfFC1AXQeVcO8ka2HGg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEg/Z7ZRLMpHikEX1enPdkxUOOqYgU5yHZ19as9cTMHAV921Ojb
	dceuC9OLbYaLgxoXWe0PHz79yqhEGZAROEQxhiNzF47shBmX6/prMsSJgO880iYhnc1GW8+thiz
	p/jELSG7O6JWF+6510ALIPZvxVbvrsUM3r3EPkhjH9PNL8MmKeCb4FtGA+5v7iuQ=
X-Gm-Gg: AZFdTZfRjwbBpDZkO7ZAcFDIyxxaBU9pnrbLFgyFl07DCBfafJWymkz23KU5sdHvr/A
	lAuqvsfrzRkudAIgoCyCP9bkSDAqEtrZ3rM8w2YbB1dYc+tSfAtdYnZAUIagSx4b9TET/hmFhiR
	xnLYllpDIb/KSee5qbBF/YPE/CBzpKAxtIRwO1kip5afzZcrz0oHq+6B2XDB8BGMsMGdSmNtY9Q
	6XgcJ0bXBQGdbE3mIxipZRo2WnmjSKQt9jNB216uzfr/gkgq9ig9sKssdDaXTiKfpt9PQSGVjcA
	IrLQDhNf67Tvm4CBi2S+y4H/vFIX1P3axnWPpCz3fK7k4K6qys9TVXd4HjJfR370ucsHG7R5qN5
	QcEkKcR9J+dPVZzj2swmtjZ8lM8y/Oh5ACoR7Iauk6y/oWTLYXGLjqOChZln5W/bBdQdxvNohSd
	UKhQzv5cUvG2PSO81M6ExmNuM6Z9A=
X-Received: by 2002:a17:907:2d2a:b0:c55:96c1:b1ec with SMTP id
 a640c23a62f3a-c55d6f04a04mr73420166b.16.1796977869754; Fri, 11 Dec 2026
 00:31:09 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210134637.2780469-1-max.kellermann@ionos.com>
In-Reply-To: <20261210134637.2780469-1-max.kellermann@ionos.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Fri, 11 Dec 2026 09:30:58 +0100
X-Gm-Features: Aa3M54p7M5KqFDFrXHQbLGvIWgIgV1Sz9V35RlBCGQKe9lWiFUModdK26MB5ynQ
Message-ID: <CAOJNxR+VgZCzPBTqaVmVM0meSaihrJe4Hires_3fU5u+kqfaMA@mail.gmail.com>
Subject: Re: [PATCH 1/2] ceph: validate the split lists in ceph_handle_snap()
To: Max Kellermann <max.kellermann@ionos.com>
Cc: idryomov@gmail.com, amarkuze@redhat.com, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Max,

On Thu, Dec 10, 2026 at 02:46:36PM +0100, Max Kellermann wrote:
> num_split_inos and num_split_realms are decoded into int.  A count
> with the high bit set moves p backwards, so a corrupt snap message
> makes ceph_handle_snap() and ceph_update_snap_trace() read before the
> message buffer.

I could reproduce this.  With an UPDATE whose num_split_inos is
overridden to 0xfffffff0 the unpatched kernel reports

  BUG: KASAN: slab-out-of-bounds in ceph_update_snap_trace+0xdf0/0x12a0 [ceph]
  Read of size 4 at addr ffff8881562513c4 by task kworker/2:0/34

and with this patch the message is rejected for every count I tried
(0xffffffff, 0xfffffff0, 0x7fffffff, 0x20000000, 1000000 and
0xffffffff/1 for inos/realms, for both UPDATE and SPLIT):

  ceph: [...]: corrupt snap message from mds0

Regular snapshots (SPLIT with split_realms, UPDATE, DESTROY) still work.

One remark, not a blocker: a bad count now ends in "bad" with the
sessions left open, while a bad trace sets close_sessions.  A SPLIT that
is dropped this way leaves the inodes in the old realm, and in my test a
write after the snapshot then showed up in the snapshot.  Setting
close_sessions for the two new failures would be consistent with what
ceph_update_snap_trace() errors do.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks
Xiubo

On Thu, 10 Dec 2026 at 14:46, Max Kellermann <max.kellermann@ionos.com> wrote:
>
> num_split_inos and num_split_realms are decoded into int.  A count
> with the high bit set moves p backwards, so a corrupt snap message
> makes ceph_handle_snap() and ceph_update_snap_trace() read before the
> message buffer.
>
> Decode both counts as u32 and skip both lists with ceph_decode_skip_n()
> for every op, before taking snap_rwsem.
>
> Fixes: 963b61eb041e ("ceph: snapshot management")
> Cc: stable@vger.kernel.org
> Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
> ---
>  fs/ceph/snap.c | 32 +++++++++++++-------------------
>  1 file changed, 13 insertions(+), 19 deletions(-)
>
> diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
> index 895968ab6a1f..479ee2357870 100644
> --- a/fs/ceph/snap.c
> +++ b/fs/ceph/snap.c
> @@ -1030,9 +1030,9 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
>         void *p = msg->front.iov_base;
>         void *e = p + msg->front.iov_len;
>         struct ceph_mds_snap_head *h;
> -       int num_split_inos, num_split_realms;
> +       u32 num_split_inos, num_split_realms;
>         __le64 *split_inos = NULL, *split_realms = NULL;
> -       int i;
> +       u32 i;
>         int locked_rwsem = 0;
>         bool close_sessions = false;
>
> @@ -1054,6 +1054,17 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
>         doutc(cl, "from mds%d op %s split %llx tracelen %d\n", mds,
>               ceph_snap_op_name(op), split, trace_len);
>
> +       /*
> +        * Skip both lists even for non-split messages: the MDS can include
> +        * split_realms in an UPDATE.
> +        */
> +       split_inos = p;
> +       ceph_decode_skip_n(&p, e,
> +                          array_size(num_split_inos, sizeof(*split_inos)), bad);
> +       split_realms = p;
> +       ceph_decode_skip_n(&p, e,
> +                          array_size(num_split_realms, sizeof(*split_realms)), bad);
> +
>         down_write(&mdsc->snap_rwsem);
>         locked_rwsem = 1;
>
> @@ -1066,10 +1077,6 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
>                  * (with caps) and child realms that belong to the new
>                  * child.
>                  */
> -               split_inos = p;
> -               p += sizeof(u64) * num_split_inos;
> -               split_realms = p;
> -               p += sizeof(u64) * num_split_realms;
>                 ceph_decode_need(&p, e, sizeof(*ri), bad);
>                 /* we will peek at realm info here, but will _not_
>                  * advance p, as the realm update will occur below in
> @@ -1136,19 +1143,6 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
>                                 continue;
>                         adjust_snap_realm_parent(mdsc, child, realm->ino);
>                 }
> -       } else {
> -               /*
> -                * In the non-split case both 'num_split_inos' and
> -                * 'num_split_realms' should be 0, making this a no-op.
> -                * However the MDS happens to populate 'split_realms' list
> -                * in one of the UPDATE op cases by mistake.
> -                *
> -                * Skip both lists just in case to ensure that 'p' is
> -                * positioned at the start of realm info, as expected by
> -                * ceph_update_snap_trace().
> -                */
> -               p += sizeof(u64) * num_split_inos;
> -               p += sizeof(u64) * num_split_realms;
>         }
>
>         /*
> --
> 2.53.0
>
