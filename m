Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297830;
	b=Dr2CNd5J01rCUgOHO269bKZ/oy97Jcr6FDqngAH/t+vb+SYGem8N9QlA8GGUovPMC3EW
	 e6L2gjMg3waLe3hVjyc7snRgg92wdG1L6Jnd/dSylpybFlU/gHBPTwFbEmI8bjAoUmHxR
	 TkJ77831bp1pmkWH3ngD6etql3m0mE/j1hR1v8Klzvbe4zf1AAz3koAp5VPxmoJv34ydS
	 Eh2+PuAwgU+aSjLvhFXoQ/cJNaee7oGkX0lFDy6ce9fWSL6J+ru5W8F2y+JcYl7lJmlKC
	 y8DWRyuOPL+TSH5nyuYzL+jyY/lyzQJO0+tjxZu6YYBaZT3ux8xHCzKV9OQNY+N6JTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297830;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Vcru66dAnMUKqGG2HBM0gACJesoR6cYeChTkF25uA08=;
	b=0WFfoyWzDS+AJ/x2Z3ASSrjEsDBgxVM22oyRy5qZuel776QHP1Pu6KrLaSQQemKGz/4v
	 opKdhGwoa+8Qmxq3E4GvbfLAviqfAVSEj6IGNrpZ1CYX20OQcNi6r9rOd3h6/vfGoyzVA
	 JmsAGXyvYL0vJliH07ZJ+7pFyrlkCqfJUMD/0ebjkiPOTFDB088NgD7jx/6baxUbuoo3W
	 tM0M7arW8mXjq390MNJwzBZ2DFCf7Yfm0f7Mub+UAghZvMohLll4Xhj9JOs6SQh3ywWt4
	 6brN3Quig4ePQT8THciw9/L/1hnUgRzL1YVU3L4YqjS84kawYwY4WOmVj0CSWyYIdfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZVqgrhpo;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SZHW0gMF;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11091606A333
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 11:37:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11091606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZVqgrhpo;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SZHW0gMF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796297829;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Vcru66dAnMUKqGG2HBM0gACJesoR6cYeChTkF25uA08=;
	b=ZVqgrhpomeeyO63jxA3JWja9uMqT6pGDn2ZR01SgJzYQKfkGlqbreacJma8Mdpe3Pvwnym
	YG4g7hnE0uuFgezl2NUvGPXgFzdzN/F9UHPOs9wBVzh+gdaWChuQgKtmxD5whHnpLWGKDs
	z7TnLsLHQtlAPuvcFAMOFvpgZUn+yKk=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-681-T00fsgfQM4KKGWJjscZ6oA-1; Thu, 3 Dec 2026 11:37:05 +0000
X-MC-Unique: T00fsgfQM4KKGWJjscZ6oA-1
X-Mimecast-MFC-AGG-ID: T00fsgfQM4KKGWJjscZ6oA_1796297824
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4c6ed3aad4cso2319938f8f.1
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 03:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796297824; x=1796902624; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vcru66dAnMUKqGG2HBM0gACJesoR6cYeChTkF25uA08=;
        b=SZHW0gMFSgw7TrjR/jbUALryKGNFuLcH1gafVqChzsRoS032GTr6qaTzlLkbhSQQDZ
         5Ed7m1lYWd6EzrMo2kQcoA2od3+45vhsA2OeyfYjl6wFknv6w1OLbMhRvjuI4xrmNfSD
         wrkl/U7/JZvH4jbO3h6BQ9Yq8ueHNR+rb42BLOAFiORf0ckUdJweY//rFbNYxjBa0Mtd
         aggt5oCz21RrraUxz4Vu1s7qFk0CjW9jMfN0ndjb7v8dgx5CFKr/xefbR5xFcVOXflCc
         K5yypjwxcEj3A4ACqceMPBK4AgzZEbyWHQQVEzVAvVNmsHq7OUbAmgZ6FIxXZ0vvfc1j
         OQ7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796297824; x=1796902624;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vcru66dAnMUKqGG2HBM0gACJesoR6cYeChTkF25uA08=;
        b=m4CPVm5lxHxGlyqwaeLwEBh4v8s4icXfU8rEgTl2I87nzQqUZRYJ9FqMqPF9Pph7sC
         U64+0zCtwWO9lXQXk/hboJu48OsHwQ5WOsRAY/GjhX4Yf6MUPctr3g5Lf3ovUhumzK7L
         SWQD+PeeO9D5ky5Es+xt9+2KHXLtUv2HRFyTv/jIrFgvZx3ScczrSGnBSRb5eeuCN3cn
         TBz+RxmlQafS1djDtGcGAWKY7uyQO26q/1NQLRPeC7GINZHwUQvnef60/NXhCuUsJlDY
         KDyZyx1fdnn+u+7NnQky5vDoJnncnXGXJofAIKEEbnhSrt8YlA/DWKcX1vsNb3Igt8q3
         k7KQ==
X-Forwarded-Encrypted: i=1; AL+hErFkPveL4rNCPFahK9PEj0sE3tKAe1ncYXTp6N1PmEslop7a9CUA8a5wfstF7JtkvqdUUaRLQnQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8N0gSaFAYlpUaCErjkWz2Xa/lQoZkRCNV9GcC31Hjf/PAzub0U
	Z1yCPRaBmgjmHhlFWnhwhpXUqlX+k2iJY2i5zuQreeBXP3wraDV6L+SGl+yY1dSSB0QUGne9cNO
	SUc4Cz15HwR2VdvSLum4qhweEQFyaO/HUZms0eGw5ahxQeI08Pv6JSpjTQw==
X-Gm-Gg: AZFdTZdF5j4I+tWrJbThb63+Tg/6DKrvdJOYw1n0FsOCjS/3UHM14L1ppc1WOc+JaDS
	MLi1wVDARhG6XLuC88pS3igjWeg6ZhaheLPxAf1Jfc2Dg/ZKYfp61XPhTsMIrcnt2hMPgBBLrm8
	xia3kPWFo7xQbukOmuHCBLfZM4WjxNPtfoCJ1kbC/UF3fa57rDJV/FJW2VbTQm0HMvNJpXIHja5
	Ykjdn9Mtol4uAPuZHBqmvQ/+7rVsU16dU9UzqolIntusXxOl3Nrc54qLuL4vrGPRvuBrVw7JfFv
	xmdy2bq3rdV0+HorTeNAZlYOcA1BekvgQjcqnprw4eYjkRfR1E3peHRJ9ScM9XffM7FT9cFC/WD
	68qmRcZlZstXhs6jFYgbvVRrENIOQHRFUJoAA/A51vw==
X-Received: by 2002:adf:ee47:0:b0:4aa:5396:a792 with SMTP id ffacd0b85a97d-4abb514608bmr65859520f8f.23.1796297824070;
        Thu, 03 Dec 2026 03:37:04 -0800 (PST)
X-Received: by 2002:adf:ee47:0:b0:4aa:5396:a792 with SMTP id ffacd0b85a97d-4abb514608bmr65859464f8f.23.1796297823555;
        Thu, 03 Dec 2026 03:37:03 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b33a596f9csm49534321f8f.12.2026.12.03.03.37.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:37:02 -0800 (PST)
Date: Thu, 3 Dec 2026 06:37:00 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Dongli Zhang <dongli.zhang@oracle.com>
Cc: fadouse@pm.me, Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Linfeng Sun <linfeng.sun.dev@gmail.com>,
	Fang Xieyan <fangxy@xiaopeng.com>, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] vhost: mask the in-order used-ring log cursor
Message-ID: <20261203063642-mutt-send-email-mst@kernel.org>
References: <20261122-b4-06-vhost-in-order-log-oob-v1-35efdba8fbab-v1-1-fc1253d60351@pm.me>
 <20261203035348-mutt-send-email-mst@kernel.org>
 <7b0f7feb-75d0-4041-9660-3b53b6c177ec@oracle.com>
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
In-Reply-To: <7b0f7feb-75d0-4041-9660-3b53b6c177ec@oracle.com>

On Thu, Dec 03, 2026 at 12:59:58AM -0800, Dongli Zhang wrote:
> > vhost: reject used ring batches larger than the ring
> > 
> > 
> > is in stable now, and seems to be the most comprehensive way to address
> > this class of issues.
> > 
> You meant mainline tree instead of stable?
> 
> Thank you very much!
> 
> Dongli Zhang

No, I mean stable.

-- 
MST
