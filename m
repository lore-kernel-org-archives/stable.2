Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294623;
	b=gm8sFV6nptFs3pakMT+WnGG0HQJRu0vid94LrSIvtRVNVOkEFYkGEcfbgH5q8L0A71hO
	 RpOxucA7LYjr965vjRIZGemgtJCQGm0EwlGOVD7mzJMqkq9cAHpqNaOD0Vre+uXDL40Sy
	 bKHIYi6/7jbzu5xWqqoyHokPx3lAsKKKcBnePfDvCnemi5N2VW29kOGpGiT7vcEUpEkjC
	 6wiUnzLZl9w0MM0oLYNKjioCfEOVUS9ORqTFxQFwjzyiUfRVLSiOG8UOPkutbS+Ybd1vf
	 tIBD5NhLmYZFqo4PMLWzZnevl+Nyw+jV39JMxTf0f7K+Mll+TzPbwT6927H9jfqNIYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294623;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=OATzN3YacwXVdOVH1s0PyJX5yWgwc03ranF2XCyglEs=;
	b=gsBa2SrJEVyo6NFkJtTbUs7GjAbwRRhWb1kvwY5nOTZLYxDOW1mAqI24Qfk4mKZXPSsL
	 /d9aw7D1ripWe/Y+58nZo7kcwbGkXK8kXsJxHOa5T6HE4StWYm15h5xPwM2HqNQNl4Z97
	 FI1Pv31jMoc2thCMB3eTrWcWgilp/fmlHpftDjVAQP2ri+vYVqLHdrJDih7XrNB2v2pGB
	 XUfoznKbcVqaB5E98uN3s6Xt1VFZOskSdbAk6bAAoh6bo/nFMmg9ff603xU2KVMPtMIeI
	 he2iPC2xYf0eAWthpZZYHYlFZkdHFQ90RPrlmWzC1fVI/2zTMoymBeFk+3TSR2gkbOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SPqhbny2;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rexBvtzD;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF5CE606A330
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 10:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF5CE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SPqhbny2;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rexBvtzD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796294622;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OATzN3YacwXVdOVH1s0PyJX5yWgwc03ranF2XCyglEs=;
	b=SPqhbny2AuEKailsQ0by0V0HcRS9EZEgFt/J+ulUnZkJnHJuN3WYxmTiMsNaJc6J87D1nf
	2YeWtBtQr5fvN/Pu9+cf9vku67TyvtdsjmIQZ6YLLSrPI9Ct9JYS+29blyIyKIIO/5lni3
	mK1FvVDpEyCwM2jNaUbemaGKPHITXRY=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-106-QrZTKUiAPMStxk7Td9yp6g-1; Thu, 3 Dec 2026 10:43:40 +0000
X-MC-Unique: QrZTKUiAPMStxk7Td9yp6g-1
X-Mimecast-MFC-AGG-ID: QrZTKUiAPMStxk7Td9yp6g_1796294619
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-48e0461e040so12000003f8f.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 02:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796294619; x=1796899419; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OATzN3YacwXVdOVH1s0PyJX5yWgwc03ranF2XCyglEs=;
        b=rexBvtzDiLKoSBqK7pf1kTxX9mgvtCbgPMpVjCN+jM/uz1XpHID5lU0hPg4xC/Qedw
         sXY+/h1YEhniVgqsuRnfNZnb3xqoAtDgrDVVj6WR2cCzWQ6yX1nbP0K1FmFi9NxyCSpG
         CBDUqtsUYkB++F6iWN7DYk5iH55U94DiOzxGu+R5najPVGM14LbKW4u/CfSYrUaKdEl8
         ZLp3U8Jq0QwRFUvDlcN8BaaBIAiHpwW3WDlxrnsoawrXl+i7xHCBA1GT86JhL0t1ZAga
         AgHPwCcnb4whr6HeRDbZ3mvG67F0cPD0R0vlnv1lNbkdkNPxilhfrJYD3vl1U2ghvShY
         GGXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294619; x=1796899419;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OATzN3YacwXVdOVH1s0PyJX5yWgwc03ranF2XCyglEs=;
        b=0nwqAHVWUMD+WRUfqKaWUQEDWD3NO+eQp2R0Kn9OP4XUcHR2bnfF2m5t84lKrK/lf6
         ak+DdBNENnSQ6Ir/i+XCb9HdI55Eo+PevfpkJDYcLw3ofQgTydg2QJIp1gH3NjCOGGqX
         ihG+CJcN8k7ygQBotMCpJoXUMaCaTvLU4lzPwkX0YINvPM+i5/FtbBSksctEkNWObl23
         q91D8AE7q91noLORuRh8RglUamjujITY/UCJSCNuq3ABzOZXUIifIiYez8iBzE7dCjLU
         7vLgLoQH1zCCNjnCYAM6cpMx4R2SmHdJm4cIbC4WfOeJzTQ26bZyGjKIcmiaP25yTUw/
         Nu9A==
X-Forwarded-Encrypted: i=1; AL+hErEwwj5O8tF22w/ypWBdjw/lKE6s5/ZSSFAWzweTfBdWpDSpM37ADL97VJh21E7YHWRF5njWI3Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hvRifLiHUMo4MaTXcf7gIAdJc7qiLQh1JnKX32Kpkyq2C5YAM
	I9ncGTgYVOcglmeQ44Esvo4NGvRgUhArqp4qLWcEZDU6b2sX/I9iASacP3L2p0oQhDv9CXF6X26
	Mwwcec8EbQ92zVIn/UBTKXOVQRgu7iVerYEEi5zE5V7Nls2pW7dF3Dh6nww==
X-Gm-Gg: AZFdTZfSbBWMEWMbPHf+Mnu/T3JLcM0+CLURAXdLDHPhWhKUw/w9pkDNMLXtDjQKIVT
	OP/m6YpooDdOQtHPQ0/XlOkD9ao0sul2odqXbn+oB3cqSk4slF/YFg6jOsLnKD9cOS7ixu36bdR
	VH1ihavZPv6h33iOpph8rFd4P7DZYSfz6fbrTvvo8auhFsvJvz+cBEgn7tg8LFovBc5lpHSg/hf
	jvr9cEBtkgkL632sB6vwR9FMwfSDBhvwum333CuomnZTg+flUXQa9zK7mSv1lp9n5nYA4KindQr
	sGDE393U2kCN1X9WaKXPyCi9gaiaA54CNHpvKBD0mY77F72ihO7rcFE2duhpSOLW8HGUUXbgd0j
	LddYVgEx5QWrTEev/+18IM8ARN0344me64WJBViUOwLx/U8tdeAw=
X-Received: by 2002:a05:6000:2f89:b0:485:8cc8:1f5f with SMTP id ffacd0b85a97d-4ae0a0b0809mr75577188f8f.42.1796294618774;
        Thu, 03 Dec 2026 02:43:38 -0800 (PST)
X-Received: by 2002:a05:6000:2f89:b0:485:8cc8:1f5f with SMTP id ffacd0b85a97d-4ae0a0b0809mr75577138f8f.42.1796294618245;
        Thu, 03 Dec 2026 02:43:38 -0800 (PST)
Received: from sgarzare-redhat ([94.32.63.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm79791226f8f.56.2026.12.03.02.43.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:43:36 -0800 (PST)
Date: Thu, 3 Dec 2026 11:43:29 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Krzysztof =?utf-8?Q?Wo=C5=9B?= <krzysztof.wos@gmail.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Bobby Eshleman <bobbyeshleman@meta.com>, 
	Jason Wang <jasowang@redhat.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] vhost/vsock: wait for RCU grace period before rehashing
 guest_cid
Message-ID: <axFG8LeimFx1Zrk9@sgarzare-redhat>
References: <179627895906.335073.17960904565008606745@gmail.com>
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
In-Reply-To: <179627895906.335073.17960904565008606745@gmail.com>

On Thu, Dec 03, 2026 at 06:22:39AM +0000, Krzysztof Woś wrote:
>vhost_vsock_set_cid() (drivers/vhost/vsock.c:832-867) updates a struct
>vhost_vsock's guest_cid and re-inserts its embedded struct hlist_node
>hash into the global 256-bucket RCU hash table vhost_vsock_hash
>(DEFINE_READ_MOSTLY_HASHTABLE(vhost_vsock_hash, 8), line 46) by calling
>hash_del_rcu(&vsock->hash) followed immediately by
>hash_add_rcu(vhost_vsock_hash, &vsock->hash, vsock->guest_cid) with no
>intervening synchronize_rcu() grace period.
>
>In addition:
>
>1. No early return when other == vsock: Re-invoking
>   VHOST_VSOCK_SET_GUEST_CID with the device's existing CID falls
>   through to hash_del_rcu() + hash_add_rcu() on the same bucket without
>   a grace period.
>2. Unsynchronized plain accesses to vsock->guest_cid:
>   vhost_vsock_set_cid() performs a plain store (vsock->guest_cid =
>   guest_cid;, line 862) while vhost_vsock_get() (line 81, under
>   rcu_read_lock()) and vhost_vsock_handle_tx_kick() (line 575, under
>   vq->mutex only) perform plain loads without READ_ONCE()/WRITE_ONCE().
>   (By contrast, vsock->ever_started in the same file already uses
>   READ_ONCE() at line 311 and WRITE_ONCE() at line 640.)
>
>Overwriting vsock->hash.next via hash_add_rcu() before active RCU
>readers have exited their read-side critical sections violates the core
>hlist_del_rcu() contract: readers currently positioned on the rehashed
>node are silently redirected into the destination bucket (or back to the
>head of the same bucket). As a result, concurrent lockless lookups for
>unrelated live VMs sharing the same 8-bit hash bucket can falsely return
>NULL—causing dropped packets (-ENODEV), missed cancel_pkt purges,
>erroneous ECONNRESET teardown of healthy VMs' sockets in
>vhost_vsock_reset_orphans(), or repeated/looping traversal within an
>rcu_read_lock() critical section.
>
>Fix summary:
>
>- Return 0 immediately when other == vsock (eliminates redundant
>  same-CID rehash).
>- Serialize per-device CID updates with vsock->dev.mutex.
>- When reassigning an already-hashed vsock (vsock->guest_cid != 0):
>  unlink via hash_del_rcu(), clear vsock->guest_cid to 0 (WRITE_ONCE),
>  release vhost_vsock_mutex, call synchronize_rcu(), re-check
>  vsock_find_cid(guest_cid) and (under vhost_vsock_mutex)
>  vhost_vsock_get(guest_cid, vsock->net) before re-inserting. Clearing
>  vsock->guest_cid to 0 while unlinked ensures that if the re-check
>  loses a race (-EADDRINUSE), vhost_vsock_dev_release() will not
>  double-delete &vsock->hash.
>- Use READ_ONCE()/WRITE_ONCE() for vsock->guest_cid on lockless
>  read/write paths.

1 commit for all of those fixes?

BTW it seems your LLMs are founding the same issue in the last weeks, 
so, please, before posting a patch, can you check if there are patches 
fixing the same issue?

https://lore.kernel.org/netdev/20261129050514.1278990-1-phind.uet@gmail.com/
https://lore.kernel.org/netdev/179602872770.13688.17108715679213800277@126.com/

Please test those patches already posted, and comment on them if you 
think they are not complete.

Stefano
