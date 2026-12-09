Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796775837;
	b=dDCmav9eojL0QiOPZ6N2tSfQokCJKQp1KAOSWFy9tWhYuzksw4P6jOtKx4kZ6gP6FHBS
	 4tz/ysMwGOKJ7Nj64GzM3W3J9rEISjbNE++2lxI++i0CQgN4RlAKvQZDqUFlnnuFIEVEm
	 +BRJHlDr4fDO7ujBkcO7h12HfLnee6L5JlxRZUaK5U4QlgcsYqTX+n0aI9btV9fOPaYIH
	 UZuVF97ABYN4fWZD3Q3gNDdF7dtsbAa4Eam+hTkBcIa5vM28JPRRN5HhQtey/68VwaYrC
	 /o+r0T7PhMMElawGonoNN1mjLV47aIZWqUNY0eiTPVpSCEF/JOcMNlAIhtvJlp+h/tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796775837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DnX8AdrSReRFmrWttDTipElc2lZ71Ur3z4XN6KpmXW8=;
	b=2belBzkJFrsKDym0d/TVqanPfFsfPgsITCMLK0VjQBev0gCpDj1PYy4suhbgzU7uuenj
	 OMhlCsmmBizvmxME/2kB3NfQVx5OMfkBUbu0KduU5GT4iu6TnS6nUbmbMqRLiN3VPnXqh
	 N1qg7gLbuKdQ/94Fhn91y/5eQCkp6d6rCYU+aUjdTuZye2QrlRlKR3U5x4qIO+UTo6yzO
	 yy5joQQWEs1epwBQB910EiWHTFvD+mNru9O+3iZQhC3I7FhoJkvxZPid4b4/sIVhtjaP5
	 mYyD78EAEKy3RFgmnIkfYZyPtXa0KKUNF4wc9HWvE1QlDAC5zkFJJsiUimz8fkYnVmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=kIVGyFAB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB50E606A32F
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 00:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB50E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=kIVGyFAB
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c559cc3d4a9so2325066b.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 16:23:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796775835; cv=none;
        d=google.com; s=arc-20260327;
        b=FBhCu++46kttIATCL4B3SfFVhan2aBDHigYEZXVR2ch/GkILWN2xIE8RcwNrwNX7ST
         j55DfpL8wgyUz/gABOsAsXokKmIIMuJTN107a8hpxuKL1M9G+ToOPAn/oD0zkuS6v2nS
         cEG6/JzCO56PxzSb35mTbnZ7QemdOmPb6tiHmZhFVaALJxjHiz5n+NfzYAKSSTDEII+p
         tQFVOHq4iQ5YZi4KKumUwbSbUX2edF2dNq7HLIOI/3fyYRICvlcSbiJF29Q+BBUdy+g+
         +PHUZ7/yvwyo25DUQaMPOfpsICO7lt6DashU4Iql5QhVlNSLpywJnN7/ZGxKPy/9z27S
         ASkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DnX8AdrSReRFmrWttDTipElc2lZ71Ur3z4XN6KpmXW8=;
        fh=/5RRHS31FKtzkt0sVNJsOnzFGjYZriDUUKQ/fsEJox0=;
        b=DNVtEs2DBKf+/P1QvA3DD62T0+2Ve2H5uHgH8tdpajqH+P+k2nvL/Qcom7Hzl33nGq
         b6ATKsm+x7deb56cXgflAMgYCJZJT+fc7xIcYpgaxG8wIkbTu9whwqpDJk2OM1FNZTQU
         oa4dZAd6AogaVHBom+7SUWN3YkvyQRLSCAucgOyyl+LOOjhMRTCNZwvJG5rUOip6KoDS
         3VDi/uvm7e92GuxnluZ63F2ajDGxccsjPo04WXhBSFbF3FHR4y/MYgEv7mRiEnTkOjM4
         BrgQrTW3IGDqV6jrd9RIXZIsaVpu/sZeYfrokGtMDfAhgbIfuVQ0dLRVGhxVVSTjZTnQ
         m9Bw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796775835; x=1797380635; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DnX8AdrSReRFmrWttDTipElc2lZ71Ur3z4XN6KpmXW8=;
        b=kIVGyFABrMqE9Fb6Hm9ZOe/I31yyxICP9igkF4vl7EXZjgJe/QICxWCX8/aL45QShq
         rS6GOnVFKTi79YH71rtxu3gsiELkUUb+4K9DASWfugMQ1rDihzJd8t6YTQONq7AOEACd
         EsR8/Cujf09ilAmwpnYCgusFpc9ILTxkpuZKrJK+VoVREp2X9ZBlOjDimix5BKYtcjhP
         vgdqHbZq3XtplwA8Fv+8LANkEPr65hwg7w3sJumxcS2WJjTsu3KU2R02bCEfSduElKuh
         97nRiWpBfGJFp6sZ3BgiDh5AsbKD+ba+JjEYhipsj5cc3mjoXvzr0gxYf1EmN+xg5iv3
         afVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796775835; x=1797380635;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DnX8AdrSReRFmrWttDTipElc2lZ71Ur3z4XN6KpmXW8=;
        b=R6jJJV/CZxQ8nfkHhd33PIAQnRb99C8R+GuJ3voRu6oxgCmF6nQEmKmE+A6Gd3jTzI
         9VEL1ciThfkNGc8MY/ide/jhcajQIP65I/hatmOrFjoaTUIVgV65xdeiDmZsiALiKnea
         QjUs36zJdY51nCZYsUFFw62eXcsDxa0IVzmntde+XAuJyvsEahe4CE4u697K5eTeN5Xg
         IndJrgVVvCLJWdZ5qymQUYFHZzauu7kRuwspPtj17A4qPLEl3Dqpu6vh2DddutF5GpNX
         QTxBbJPXcOmjSr+hC84/ok3EJZtoZtxvig8/mQK20P3cX8GlxBpfodyWndRCDmqsSqbM
         vi4w==
X-Forwarded-Encrypted: i=1; AL+hErGpXk+6IomtDh30atdkkcY5Xm+uBX7woXTxSMHypiZWatiz2wYadi9HHaJVdevAYNKqXyu91CM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Lg0ndNuxK7qkj09gF6fjuPwHQGnNJEr5rJhZ4jp0uAM5Qk90W
	akQbxbyU7giC5r3/kHDNKiQJV5mdX80QUBwHoaVZUlvVoADaW9E0LbpyvyFPqDrKaxp+xQNTAS2
	opNH6ycBaVRkH53EWy4XRIYpToVKG+vIPThAFwLm+NA==
X-Gm-Gg: AZFdTZdxmA2F4vTDq+JeQ9+QnDjjdDnxB4bnpDWF9hlxgdSp8X77PPjVqIY/xxFGrXu
	FeLhblVSK9u8C0lSFdslSmVY1b/IlUEz9H0tFOAdfm0ItV+fKOi+jAFzvW7M6brT0NBZ4jcsA9t
	6SJYIRDldLAI3hRL/LQfWHAjd2yCxy1PUZHuyp0de4IlG3mq8kf1gzBehFlVegNC+D0gstnrrW3
	D/S26ZK/hN8iz/NL5+L6a64g1HdCwYHG1hgAiJVcC3OJJ2qLpYSc+FEfPakcjALa1USuDUKsj2i
	htgLIpp5+voEV6kASPSQAfU2zEBBTc02zOS/3HQI+IGHm8CX0ZTPh68w4x/NfY5ppvmY+CRj+Xi
	GZT/WnoeTGmiFtm96P5gAdyJL8o6QnQSeyvPh4tgmR/Lcoec7iAf5Ht2YzQ2wuqokb8pA3h7Yw3
	zvmVc0FeUaBmAwEa4Wmj/xSj8NJ/U=
X-Received: by 2002:a17:907:3f96:b0:c55:7047:b951 with SMTP id
 a640c23a62f3a-c55960f9ee3mr81253166b.27.1796775835230; Tue, 08 Dec 2026
 16:23:55 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com> <20261207-b4-libceph-revoke-fixes-v1-3-9afe8acaf610@uk.ibm.com>
In-Reply-To: <20261207-b4-libceph-revoke-fixes-v1-3-9afe8acaf610@uk.ibm.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Wed, 9 Dec 2026 01:23:43 +0100
X-Gm-Features: Aa3M54rtk_ZSOEowwtYt__I1ca5_rb8h1vVqM0Q8xQmEP7k7UB3mUrqSMQyu9ho
Message-ID: <CAOJNxRJT-+Mh3z-Fwddi-gzM8iqZ0peZgUOdNCro=g07MbrO8g@mail.gmail.com>
Subject: Re: [PATCH 3/8] libceph: don't carry a sparse read's chunk into the
 next message on msgr1
To: aainscow@uk.ibm.com
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Jeff Layton <jlayton@kernel.org>, 
	Milind Changire <mchangir@redhat.com>, Chris J Arges <carges@cloudflare.com>, 
	Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 12/7/26 23:59, Alex Ainscow wrote:
> Nothing clears it when the message
> is revoked or the connection faults in the middle of such a piece: the
> next sparse reply on the connection is read into it first, after the
> state has been reset and the extent array it may point into freed (by
> finish_request() or osd_fault(), or by get_reply() once "libceph: reset
> the sparse read state when a reply starts" moves the reset there).

Reproduced, and it is worse than the cover letter says.  With slow
replies on ms_mode=legacy, base + patches 5 and 6 (3 and 4 missing)
gave:

  libceph: ... data len 10080 != extent len 0
  libceph: ... failed to allocate 268435456 extents (+ a WARNING in
           the kmalloc_large path in mm/slub.c)

and 3 KASAN reports across 2 runs that are *writes* into freed memory,
of 5041, 5882 and 5912 bytes:

  BUG: KASAN: slab-use-after-free in _copy_to_iter+0x96a/0x1950
  Write of size 5041 at addr ffff88813e37cc4f by task kworker/4:1/163
  Workqueue: ceph-msgr ceph_con_workfn [libceph]
   _copy_to_iter
   skb_copy_datagram_iter
   tcp_recvmsg_locked
   tcp_recvmsg
   sock_recvmsg
   ceph_tcp_recvmsg [libceph]
   read_partial_message_chunk [libceph]
   read_partial_sparse_msg_data [libceph]
   read_partial_message [libceph]
   ceph_con_workfn [libceph]
  Allocated by:
   __kmalloc_noprof
   osd_sparse_read [libceph]
   read_partial_sparse_msg_data [libceph]
  Freed by:
   kfree
   ceph_init_sparse_read [libceph]
   ceph_con_in_msg_alloc [libceph]
   read_partial_message [libceph]

That is a half-read extent array: the stale in_sr_kvec points into the
sr_extent array that get_reply() -> ceph_init_sparse_read() freed for
the next reply, and the socket data of that reply is copied straight
into the freed slab object.  So the cover letter's "No write into freed
memory was seen" doesn't hold; with a large extent count it is a write
of several KiB of reply data into freed memory.  Could you say so in
the commit message?  It makes the stable case much stronger.

With this patch (base + patches 3, 5 and 6) none of it was seen: 4499
and 4515 reads, no invalid extent map or data length, no failed
allocation, no KASAN.

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo
