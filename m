Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798665963;
	b=lx96IfPcGkHx5QKSgX9mcNlXY5cujBOedaeMgKcm8NYCAMUTXrRwtcMZCcI+8Tk72fth
	 4xgNqHTpOYc4OBnS6OACdMui0kTv7WlRQPYqj0dB0HgPZV/SCmnbhC1GN1CqfTxI9WzZo
	 xOJIjbIIxnKWrEto0ipNNYx3IF8e3rCYhQXVPh7K1hTmpL4hTRHiiyuhvTQ49c+4HHEYT
	 1vcmPczmiH4iaPB3tXJAcr+fcIhyxH3H6j/iT0uozZgcvjylQBRjIaKf6EHvnfD1+WgKA
	 YDn//P05i06r3rPLy1+uPmOi92fJpBSV2UkmeFZ54564XgV4q2v696/nHgCGEQKaCyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798665963;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=p2TkXMHxrmtOM8UUuUQEBz7C+3ftTZRewgI+O91UeWk=;
	b=gTm1YX0jVQLInBmCKKi3I18BvIUlDAJ+LOIqLk2RaO7EvGJUOIZQrT9Cqs/2PivEt8Xc
	 74/p4sUXRIoO4aqvyxS/CEG2zHyEZlqJCPQzJ2DG81HYaUFJEdjfKyqr1R2HOlZ47ee66
	 m2YBCJPi5ZHjONlMLQb042yEb9PHPFY6qEz46z8LwefiYp9z37BQggIhnX4ZBBpOcsyDM
	 K4Ho+UUb3/ZbkBKMaH/BPCt239q7K73D5b25pKEMlFTBTdyp/NlRpSbIBHqNFvSrHuEOj
	 ESmrnN/O6muMGnsFrc3X+PpLEbh6dqz3cPSldilxCfeYJEhyAbiCr5/wG1vVM84veew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cjtZxWB9;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dZ5QmMI0;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0926C606A683
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 21:26:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0926C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cjtZxWB9;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dZ5QmMI0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798665961;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=p2TkXMHxrmtOM8UUuUQEBz7C+3ftTZRewgI+O91UeWk=;
	b=cjtZxWB9aIUs9K7Zd52LfU6BXBsJvlSecHrd2jjFnNOBUU/h7r7PPBIOUUtGLabDea5+/K
	fy/o7ENPHR7yWnoFalAlJavFY3SAMgmrm9W7/+fNebFR3Y4hCNDA7qfPtaTFqhxzOsUe6C
	gd74IxGZDaVj5eOg1kI2lvfTQo7KoT4=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-678-WazJvftHObGOcjya1-4lYA-1; Wed, 30 Dec 2026 21:26:00 +0000
X-MC-Unique: WazJvftHObGOcjya1-4lYA-1
X-Mimecast-MFC-AGG-ID: WazJvftHObGOcjya1-4lYA_1798665959
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4f16e3816a2so1514012f8f.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 13:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798665959; x=1799270759; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p2TkXMHxrmtOM8UUuUQEBz7C+3ftTZRewgI+O91UeWk=;
        b=dZ5QmMI0B64BRLjwGXQHxExkpM/RXSaoVVketJ21OdKVcRRl+ifioeBlDqGj26NeMw
         UGxsEWXUxj0VhnXWIM7MTSaFIQRBuzuTKGZLU4Zy4VvWzlHlkr+RmIKqBSZpAAIQfAD8
         0VQwI1MEHYboB3TEpyyVd7ustooiio+L5QdhWfOc/UkLE7RGvxOwu6dNpLKq8eGvSUrr
         fiCsqf9kIsCpfOSzmtKAJwDIrh5e5VHiEhsnZkJCor7rV1irb4XhYL5uyS9xwnEWRjlq
         C34+Y2KVoGJPYn1wZp/e8G/NCHQADdHaShFAbql5y1TXK5P2YS7hTUyKw29pbnPHYDj9
         SleA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798665959; x=1799270759;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p2TkXMHxrmtOM8UUuUQEBz7C+3ftTZRewgI+O91UeWk=;
        b=NFxyNt2twQ2mjNT3UcF6iWlrgRKDg8klEwv1n29CLGfqyptNwSyceiOvPVg+Tks8gK
         xYtEkbgIBsormSQz+lHIzee1yRDdaXhL/BMcPInedQIIY/FRSo2U58E6JEsFiNIfb2oE
         Bh77tvS5ta+8LAfrL5KCMyYBEKVRPiieVWC1lGMfrbED8oelv3DPQYXuJkJWBu66R5sf
         u5GIZfIT19a6Ln7ejeyUbIkPayWIdtSJdDnLh8ayfPKmxrmKQRpmSsqRgw4HRaee+pIx
         53U3Mk9OBVls6NSpm5o4k9V4OK4RS6/duUh5RsTL2Hy/MPtmAulqSQIJFzs2oyLzMICQ
         VSOQ==
X-Forwarded-Encrypted: i=1; AL+hErEv78/yGPkKFoPgLkGxHVCCFHRU4FVEVFpDasESzxREpugB4KuyinT3OPcWX3QNmICwDZ6Kwb4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFwUHjr3vjHdHkxkUVMCycItK8QOSDXLQM/onvcI1lV/9o4UlM
	lOXbE04sT5cJSD9ZLzE6jRTFhc9sBxgCanKym8hgnRQsnNqkMR/Tpo3bnP+3HmQSiHdY0i3CK91
	BQuml3qJpNAWgUF278ZHBfjyPjcsNEf056am8uQCOHmCebDyLdkXREBkg1w==
X-Gm-Gg: AZFdTZcPVSKeWFndr/GGTf+PbXXsDqxWsp0E+wBHFbWyXzlIoi1QSyWnVqldb2ygxNq
	G22DTnDHdkZJLhzAl2+64phOHuP2cs/RsK2h7CpwNllNQ9cQ11nHWEptneTTwSjE45xzJGhyhl1
	kCABD7OTx3r6TkgsS/a63zcXIH2A4qVHpt+4C1VT00KLP3g+baVN0u7VT++BPx+bzQCCyc2bVJm
	a/OchRYJPOOCgj4rTyrQXeZfXJ6pnnaJYYL34OvEjv+igiZREGCl+O+rTgQJ51HEtu4sA3n3OBs
	ZDKpx4Go9DBPlIOFY0V9qLBpcf1J/jHi72EO2ge2RNrj7C9NzB0EVAeSOHv11GEbBOn60TUDCYB
	vNpim4e6j9M77jUsXWv67VhY10ZKn5TLolVV+GIZODGS7du29C+x5
X-Received: by 2002:a05:6000:2282:b0:4f1:4976:4373 with SMTP id ffacd0b85a97d-4f14976445amr32169878f8f.11.1798665958589;
        Wed, 30 Dec 2026 13:25:58 -0800 (PST)
X-Received: by 2002:a05:6000:2282:b0:4f1:4976:4373 with SMTP id ffacd0b85a97d-4f14976445amr32169863f8f.11.1798665958083;
        Wed, 30 Dec 2026 13:25:58 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1401:eb00:f6ac:f9d1:6f57:bfe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f17bf8cbf0sm7425067f8f.57.2026.12.30.13.25.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 13:25:56 -0800 (PST)
Date: Wed, 30 Dec 2026 16:25:52 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	bobbyeshleman@meta.com, cuitao@kylinos.cn, flyingpenghao@gmail.com,
	flyingpeng@tencent.com, oss.patchbox@gmail.com,
	physicalmtea@gmail.com, pulpannie@gmail.com, stable@vger.kernel.org,
	stjepan.poljak@gmail.com, yangguikun19@qq.com,
	yhlee@isslab.korea.ac.kr
Subject: Re: [GIT PULL] vhost,virtio: fixes, memcg accounting
Message-ID: <20261230162519-mutt-send-email-mst@kernel.org>
References: <20261230094131-mutt-send-email-mst@kernel.org>
 <CAHk-=whqmn=Ogk5aX=SP=1j_OQS4Tgs91JYwksvPBwY71dwHqw@mail.gmail.com>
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
In-Reply-To: <CAHk-=whqmn=Ogk5aX=SP=1j_OQS4Tgs91JYwksvPBwY71dwHqw@mail.gmail.com>

On Wed, Dec 30, 2026 at 10:09:00AM -0800, Linus Torvalds wrote:
> On Wed, 30 Dec 2026 at 06:41, Michael S. Tsirkin <mst@redhat.com> wrote:
> >
> > We now correctly account the vhost kernel memory allocations to memcg,
> > which is the right thing to do, but of course there's always a
> > small risk of some misconfigured userspace somewhere breaking.
> 
> So this merge window I've been doing LLM checks of all the pull
> requests (ok, so some of them admittedly got more checking than
> others, but they all got "some" checking).
> 
> And that check actually says that this
> 
> > Tao Cui (1):
> >       vhost: account the per-device kernel allocations to memcg
> 
> is misleading or incorrect.
> 
> The commit changes drivers/vhost/{scsi,vdpa}.c but the message talks
> about vhost-net and vhost-vsock too.
> 
> Following the message-id in that commit, the original patch actually
> *did* change those other cases, but this commit only does scsi/vdpa.
> 
> I've merged this locally, but I'll hold off on pushing it out for a
> while in case you have a quick fix if it was a mistake.
> 
>                   Linus

Thanks, let me check what happened here.
