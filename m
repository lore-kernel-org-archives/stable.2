Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986778;
	b=wU6eS7ao6qZuQqiBBjVymR6mFrnBv7dbzLvqPmpIKMvhZpGmsbasxJ+Zu2Gc8FuWtaHV
	 unxFySK4KEO3eYE3ww7yfdduKo7/uFgQeUxMGjG5/hkLc6cIMpfFpmH3TAhfZfA2GIJ2i
	 c4KmE2gB0ggiVvppmaHczYhzvcoVyBhIgkLlQ7lsL6D0TNIH8rqtMQHJ//+FsjQkkcE60
	 l6HI8klw8d7i/UAffIHbfV9BAGTVFRX0vEdEYYQwak5hYo/s5R8sEMbSB7eEDoZy76BLW
	 Q2jfAuB6TWivBODGQZGmEYr8qmZjRba0UnLFQ3CP2Y4MDpio5F575z4BqBdGW9bSYyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986778;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=cp1MULf3fbq3D3GQvjwi8pKXsBfIbBftSK339/C3YRM=;
	b=o0asjHvnSDABsOb0v/PrYaIUVrMt9YjrdfwwvBdWor5UJlEXquNlNNhJ409uI8HqSlKD
	 2OdXeq7Cpsizi3Rq86PEHoBJ80X/BTLI5wDbAkHR8Bu7EHpce4sZSYn6ObP9og2PKsfKJ
	 LuDUdF0UnLnXbh3RLse7JkUoeqCeXLFfloVwq9p2BrZcRkMxqiFuWoOUTn9+kxMQbk2Te
	 O5ZK4KRFZSQ5TR96xGMgW43aw0ML1cFGE+oVXDKKXa5g0vd6bLItJ3pBExDJQtBtqyBEU
	 YofU5/0RGeMcmLTFu1H3W6Fxtu68XBUPX3UWozoI9EdhxJOti4BWIpj5g+2zOak7cxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SWOJJHBN;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IxaZp6lz;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61EEA606A334
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 10:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61EEA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SWOJJHBN;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IxaZp6lz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796986778;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cp1MULf3fbq3D3GQvjwi8pKXsBfIbBftSK339/C3YRM=;
	b=SWOJJHBNTml2mAYoYZlE1qrIEVWpM6oJ5dbzWoi3wiXVut5PH0UVJnsm+W+qN5hYrZb8oH
	5oxbrjY8GspDuHq3G0a7Aizx5LwRds/zvvPEENvAgYLx9ryLBoIUivTXVLe3ZGWpSzIbgy
	uDQTcubTITfQhc1aqtO6zvlOBgS+7TU=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-194-md_DBklgMwCs-3nK27-WsQ-1; Fri, 11 Dec 2026 10:59:35 +0000
X-MC-Unique: md_DBklgMwCs-3nK27-WsQ-1
X-Mimecast-MFC-AGG-ID: md_DBklgMwCs-3nK27-WsQ_1796986774
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4beee84c431so407764f8f.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 02:59:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796986774; x=1797591574; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cp1MULf3fbq3D3GQvjwi8pKXsBfIbBftSK339/C3YRM=;
        b=IxaZp6lz5Q4EGiQ6XvptToIvb3Ie/fgsX+TTR0bOp9RzdCK1EJkNwbaxjjBWJi0dKQ
         fWKzsn9Zre8TdmWl2kzutqu2aZ3+s5vO8slJ1thdB7ge91VqVrSlah8/3ECahmiFUFVV
         e5B/7qSJdkTGmbcYEVdyKxdhLMCGtlNm73BcLKG29iUzfFM7x9VTqtM32laV4vrBOT6j
         vgvBoQuZThTgzh2NcgwQnAzPq91Glw9P9SBz3VSRySI7+unBnWymWnwYB84ENXjY+dAa
         ZA+2CmcXU21mEnU9oYKnnprfTSTJTWQ/L2kj0LHg4mwac+T/ZqiLo6Xc2PB/RM0nrHvh
         FF5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986774; x=1797591574;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cp1MULf3fbq3D3GQvjwi8pKXsBfIbBftSK339/C3YRM=;
        b=tM6Fm0tMx5MjqRoU0QqVGXC/4sQf+5vNrcdkKCT3HZPqVra8opYQKVOEkmwtkc1Ut/
         8v9U2Jtao4klBup5pM/3dCFuglbMBXWPkIWTz+eiZUyrs2x7M+Z+lYBLFIooi7H5Mt/5
         w1b0Y63/K6UG26VwMjBvLHPxc51PtpnPQdTvhchObDmKSXSgBLowoYXVqETvliKyNw+J
         r0yhw/JICDRpYu4Tf130YW1GZ2d+7tPPGLK6J3zWh+xVyJlHmO0Xiz1hDahNDSIfJLkk
         g7BcB+pbM/C7LjhRglGSvUzW4glwucoADiencW5rB4qqThtzFVNNUoKtnHqtI8zYi51Q
         tSMg==
X-Forwarded-Encrypted: i=1; AL+hErGuwiXuUwPAG9+dLT9T2cDOK9PtbSHMusXeLmGySNf4jV4cJjVK+bkqJCJAEZ97/B2kOwFj2F0=@vger.kernel.org
X-Gm-Message-State: APuU4Z//WI1UA7/wt4pJY8eD20WZkbQwQuq1Xn8w0OkD6UrWE3xlRKup
	NglkjJnAWJqfoOmtbSKcyEl2XGs1XW2WcdBQv9+DZ+ggvIK4sjBIJ0FAn/52lZMHnwD7i0XLXmc
	WOl+xBUjR3x+YSLHYL9tQmSyVcJwjMDk3f6sJAwjJZUzJMk+RkcLvCKE8Jw==
X-Gm-Gg: AZFdTZcz9Yx6s6xYqDTuzzxm6WQmYlbylp9oz/kEWEZmoj7IatWdFjimvuHO4E0+yNx
	IwYSC+yi4yLxQf3SinLNTCNkUyBEToCQASVU2clkb66W05PBsd5UkepcGM5sgH+XuGo9dH4pvz5
	qMh1Ogcacxo6ApTSYdzQUDGdmcC9nxERZpB9VFULQxA/aTBMixapBhIxlmRbG66OWwFCIAgwcGB
	GpiijRBWOsWaW8wrSjZvlllpKdgydIXnSy2c6tALCJpquJLtOtyJ5YH+OMhyA7cK2yDwUQQZc8S
	Hc/kJHf/fMu12bLNjKtP/bq1blpIDdTwVg9VS1pU3ssIt99q0y65TivZdVUFDiQOC82wNkjmx1+
	p9z/PJrpJ5N3M4lnv0eyVCkE6tGZOKZxRd3+p7ERvX27XE4pokmyBQQ==
X-Received: by 2002:a05:600c:4ba3:b0:4bc:eb1:5575 with SMTP id 5b1f17b1804b1-4bc2c0786admr16910265e9.16.1796986774370;
        Fri, 11 Dec 2026 02:59:34 -0800 (PST)
X-Received: by 2002:a05:600c:4ba3:b0:4bc:eb1:5575 with SMTP id 5b1f17b1804b1-4bc2c0786admr16909945e9.16.1796986773872;
        Fri, 11 Dec 2026 02:59:33 -0800 (PST)
Received: from sgarzare-redhat ([80.116.143.202])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b336bsm4863386f8f.13.2026.12.11.02.59.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:59:32 -0800 (PST)
Date: Fri, 11 Dec 2026 11:59:29 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Krzysztof =?utf-8?Q?Wo=C5=9B?= <krzysztof.wos@gmail.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Bobby Eshleman <bobbyeshleman@meta.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] vhost/vsock: wait for RCU grace period before rehashing
 guest_cid
Message-ID: <axvXbpa4TFiraWd4@sgarzare-redhat>
References: <179627895906.335073.17960904565008606745@gmail.com>
 <axFG8LeimFx1Zrk9@sgarzare-redhat>
 <179630003262.439139.12879743486189024236@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179630003262.439139.12879743486189024236@gmail.com>

On Thu, Dec 03, 2026 at 12:13:52PM +0000, Krzysztof Woś wrote:
>On Thu, Dec 03, 2026 at 11:43:29AM +0100, Stefano Garzarella wrote:
>> 1 commit for all of those fixes?
>>
>> BTW it seems your LLMs are founding the same issue in the last weeks,
>> so, please, before posting a patch, can you check if there are patches
>> fixing the same issue?
>>
>> Please test those patches already posted, and comment on them if you
>> think they are not complete.
>
>Hi Stefano,
>
>My sincere apologies for the duplicate submission and for bundling
>multiple changes into a single commit. This is one of my first kernel
>submissions: I checked torvalds/linux HEAD (d06ce6f1eb5e) without
>checking net-next and lore.kernel.org/netdev first, and I should also
>have split distinct changes into separate commits. Going forward I will
>always check net-next and lore/Patchwork before posting.
>
>Please drop/ignore this patch in Patchwork in favor of Nguyen Dinh Phi's
>merged net-next commit c68d8b4cb2e7 ("vhost/vsock: annotate lockless
>accesses to guest_cid") and Bilal Hashim's v2 thread
>(179614298864.2872.3567081270371906851@126.com).
>
>Looking through Bilal's v2 and Michael's hlist_nulls follow-up there,
>two small notes in case they help that discussion:
>
>1. On Michael's question whether synchronize_rcu() runs on every VM
>   boot: on initial VM boot vsock->guest_cid is 0 (kzalloc'd in
>   vhost_vsock_dev_open()), so synchronize_rcu() is skipped and only
>   triggers if user space calls VHOST_VSOCK_SET_GUEST_CID again to
>   reassign an already-configured fd. Still, holding global
>   vhost_vsock_mutex across synchronize_rcu() blocks unrelated VMs'
>   vhost_vsock_dev_release() and SET_GUEST_CID calls during that grace
>   period, and leaving vsock->guest_cid non-zero across synchronize_rcu()
>   lets vhost_vsock_handle_tx_kick() keep accepting TX packets with the
>   unlinked CID until guest_cid is updated.
>
>2. On Michael's hlist_nulls sketch: get_nulls_value(node) != bucket
>   catches cross-bucket moves at end-of-chain, without needing
>   synchronize_rcu(), if other == vsock returns early. One subtlety is
>   same-bucket CID reassignment (e.g. CID 3 -> 259, both hashing to the
>   same 8-bit bucket): if two instances in the same bucket are
>   repeatedly re-added at head via hlist_nulls_add_head_rcu() without a
>   grace period, a concurrent RCU reader positioned on them can bounce
>   between the two nodes without reaching the nulls marker. Also,
>   hlist_nulls_add_head_rcu() updates n->next via WRITE_ONCE() before
>   publishing head->first, so rehashing an existing live node (unlike a
>   freshly allocated SLAB_TYPESAFE_BY_RCU node) needs smp_wmb() between
>   updating guest_cid and overwriting n->next.
>
>Thanks, and sorry again for the noise,

No problem, but please post those notes in the related threads.

Thanks,
Stefano
