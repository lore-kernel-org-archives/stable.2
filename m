Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305285;
	b=45xxHJ+AFFa5xdsJiMQebZE+qC2FFtk6KJTK5lWEH449ilZcUzO9HOdTWvJ5XjJ8s/fe
	 3fCrPUd6ID4TUhq9a2hz2/d0CxQlD/IMQ6QVfRqT/0nzV+u0U+5dA5000tt6L5EyKeTW6
	 N67gLVdWK6mfcN2DbBNNKtqCVvUVZmTReykBJ7EuHphQalHHNWH5uh9RCcFTxJ5zm+c87
	 wwVeaMOYdICAUMJaElygztp3X2Ph3T6yI6DYtl4OCm3pCTorbxqPoKzAyrIZgGmgzZt7v
	 /QKgZ/SKaFzmv1kNJhHSI1cPxKQkVDMUlIMD7v2FkYRgICpy1LvgecTaSsUtyqsrFRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=hm8MWCZFYBj3BJqp6PN49dq5QWddoiG9eoCDC5px6M0=;
	b=LDVvQCep1jsx7SVkgihEq24BAdn8+0bS6j07dNmFa5uR7xyKFeb0F5aogB+xOh+ULhJb
	 fAzn6YD9ju/vxIHdcg/0YAt4v3s5ISBoZ5jr2aU1cHgzBMkTYLtYrIjhsxs5P0R/hBIXh
	 yjc1qaUjw5bn/9rcjD5ITIdVrjivUyoIJLmYnRIqGwwJNhsD4U34yzUAhhKVsZ22pQkEv
	 od6sA+cUrPjZBmDrVjUv31rjVE+zMGhIJ+RI9os7rM7UyUmSOV/3x6YCiKFfE8IvSZIu+
	 xwdssSalkKrNzDr5Xg8l9KLx6PUR3PmChOWKwoK2ZmVmIUk6fwyZ8Xjj2CHxwtvAGVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WBx8dnZ9;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DFF2606A689
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 13:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DFF2606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WBx8dnZ9
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b59dfe466bso8098899c88.1
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 05:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796305285; x=1796910085; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hm8MWCZFYBj3BJqp6PN49dq5QWddoiG9eoCDC5px6M0=;
        b=WBx8dnZ9JB4m79ArElxTIutGREwxW4UAkcxhcwd2UcZHK85BjL9tfXNWCEBH3ZRoOD
         UOGn50pfZ540buhqq9CnieuAIUodce6tKjlD5OmVgk2E7XOkibPmbj/frAMYkuQ9+J46
         Kwy4FwaX00tQXPz5tfhMNVaaeYw885mr6EBgL7CZtlWoq9XzAUInbkoR6zQTSHBNGDO5
         fpkOkXNLtztg4YR54LTCNAbDigJ0PQpE/nKY5rxC0TmYlH2uW5mfD6GMzzMHSlilt8Lr
         LZ15FzoueU9SVTC+Q02wsxKodAWQQ83e8qIp/gXdIxk3HWpB5WEGM2Ie4Vg/TRBCz1wp
         BbyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305285; x=1796910085;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hm8MWCZFYBj3BJqp6PN49dq5QWddoiG9eoCDC5px6M0=;
        b=CYFT/oXzSQTZ7yZQjy7OW+nWQ+MQbGF4tNHG4cTZUyhQBIbtjm5n8QXBV7USBZFa4W
         z42tqZvx9bZZXY9SzylEfL3Cy8rBqbiFa2J3s96C4vciG3ohouMQjSW4EzdR8PA6ebrf
         YRng9K2m2joEobsLytbgWhc5S/twpMIjQIhb0U8gQ/avMQ7KZQGWDfACacmG896ChuNz
         tEWW4H4GnJPB8/SREijIt9XMSywx9EEc6Fnlr9pUte6kLgYcRPcLLef2SReVWMaATYN9
         /HX2Wv2QaT0UzyPjnt9DzYkTMgtskni+1asIIWkLiwWRQDEv/3K4tVw/Xj5gC1Df8juM
         GFNw==
X-Forwarded-Encrypted: i=1; AL+hErEo0NWwWpN+oVEewInbwHVFoCh/FyBeBK8qSGcHvrLerC8kUKmssIrqgakUTvubw8j9dP4QAz4=@vger.kernel.org
X-Gm-Message-State: APuU4Z886keGpCcEptVTXu4sU8Sd7ZKMPyqytHYyptZCBp5qbMAPGa92
	0EzsFR++2cfMGGHOvMCvviuhDx3LqGk3/3R4vosRBBFraX2HYrZu+Rct
X-Gm-Gg: AZFdTZeYLNXPMd1gV5/61rsDSvCUJT5A8MO01vXsyy0GZFTFL9Ox7Lg3YB3w2Ys8P9R
	K+kXi+flZUSxFJzXE8KoPa0X4p+OcYXaPXmPPJ7jlnwbB2Zzl/Ll45Y1l71KHdcLy2rn8jUBpVN
	yagzfNlKDfvfl4MOKZqGNkXMK35jPEBVk9Pd0yRmbx8T7UyKLBcHmOZGKs8JdJzfFo4z3Fsl8cs
	0WXt/SiZKd2lwy21Db9wFU/SrNL+h8+x8mYYvXzztwL5MVc9CixeafDKlCHbEQl3z2fC+OVdtqd
	dR05gFbbFEW7OrSKR6p2O+SWosfxYyeYjfLZXOnpcucQaULzGoy5CSg+SVAEXVwcYhPskgWLggY
	xwDGPoGzr0LE94ILtxIm7IFvBlf37Kghf9RjlURLDm5AZn02XI41bmFk3vt4fyOaYt8ob+EUZaB
	y1sm1d4Ya2Ju8J9BzrnH32AxChxy+3qI64LROtGUfNqI+lN/DsyLvN0l0qZtXh7frRYJMTfR2dr
	QQ/b/UpGyQrixrZykDNaFp3fFlj6ZTkzV82Qb/j5iK0auFifnMXiYVep+//NFewBsl6cBr50x20
	CpSQVP8idbZ0lB7BhhZh4ryeEtOWN4qkwfGj/eHGrNjakOiIjqsmOXlEnRGFurtkI0uXTxdJHUA
	PeRFvzaKA5m2ztng+ZPzYGPSXPtlHCfwNucYKUIz6fFT0R+GODJE=
X-Received: by 2002:a05:7301:5f14:b0:387:403e:860b with SMTP id 5a478bee46e88-387403e8e3amr3297236eec.36.1796305284565;
        Thu, 03 Dec 2026 05:41:24 -0800 (PST)
Received: from [127.0.1.1] (M106072044160.v4.enabler.ne.jp. [106.72.44.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm89309842eec.0.2026.12.03.05.41.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:41:23 -0800 (PST)
From: Krzysztof =?utf-8?q?Wo=C5=9B?= <krzysztof.wos@gmail.com>
To: Stefano Garzarella <sgarzare@redhat.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, Michael S. Tsirkin <mst@redhat.com>,
 Bobby Eshleman <bobbyeshleman@meta.com>, Jason Wang <jasowangio@gmail.com>,
 Eugenio =?utf-8?q?P=C3=A9rez?= <eperezma@redhat.com>,
 virtualization@lists.linux.dev, netdev@vger.kernel.org, kvm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject:
 Re: [PATCH] vhost/vsock: wait for RCU grace period before rehashing guest_cid
Date: Thu, 03 Dec 2026 12:13:52 +0000
Message-ID: <179630003262.439139.12879743486189024236@gmail.com>
In-Reply-To: <axFG8LeimFx1Zrk9@sgarzare-redhat>
References: <179627895906.335073.17960904565008606745@gmail.com>
 <axFG8LeimFx1Zrk9@sgarzare-redhat>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 03, 2026 at 11:43:29AM +0100, Stefano Garzarella wrote:
> 1 commit for all of those fixes?
>
> BTW it seems your LLMs are founding the same issue in the last weeks,
> so, please, before posting a patch, can you check if there are patches
> fixing the same issue?
>
> Please test those patches already posted, and comment on them if you
> think they are not complete.

Hi Stefano,

My sincere apologies for the duplicate submission and for bundling
multiple changes into a single commit. This is one of my first kernel
submissions: I checked torvalds/linux HEAD (d06ce6f1eb5e) without
checking net-next and lore.kernel.org/netdev first, and I should also
have split distinct changes into separate commits. Going forward I will
always check net-next and lore/Patchwork before posting.

Please drop/ignore this patch in Patchwork in favor of Nguyen Dinh Phi's
merged net-next commit c68d8b4cb2e7 ("vhost/vsock: annotate lockless
accesses to guest_cid") and Bilal Hashim's v2 thread
(179614298864.2872.3567081270371906851@126.com).

Looking through Bilal's v2 and Michael's hlist_nulls follow-up there,
two small notes in case they help that discussion:

1. On Michael's question whether synchronize_rcu() runs on every VM
   boot: on initial VM boot vsock->guest_cid is 0 (kzalloc'd in
   vhost_vsock_dev_open()), so synchronize_rcu() is skipped and only
   triggers if user space calls VHOST_VSOCK_SET_GUEST_CID again to
   reassign an already-configured fd. Still, holding global
   vhost_vsock_mutex across synchronize_rcu() blocks unrelated VMs'
   vhost_vsock_dev_release() and SET_GUEST_CID calls during that grace
   period, and leaving vsock->guest_cid non-zero across synchronize_rcu()
   lets vhost_vsock_handle_tx_kick() keep accepting TX packets with the
   unlinked CID until guest_cid is updated.

2. On Michael's hlist_nulls sketch: get_nulls_value(node) != bucket
   catches cross-bucket moves at end-of-chain, without needing
   synchronize_rcu(), if other == vsock returns early. One subtlety is
   same-bucket CID reassignment (e.g. CID 3 -> 259, both hashing to the
   same 8-bit bucket): if two instances in the same bucket are
   repeatedly re-added at head via hlist_nulls_add_head_rcu() without a
   grace period, a concurrent RCU reader positioned on them can bounce
   between the two nodes without reaching the nulls marker. Also,
   hlist_nulls_add_head_rcu() updates n->next via WRITE_ONCE() before
   publishing head->first, so rehashing an existing live node (unlike a
   freshly allocated SLAB_TYPESAFE_BY_RCU node) needs smp_wmb() between
   updating guest_cid and overwriting n->next.

Thanks, and sorry again for the noise,
Krzysztof Woś
