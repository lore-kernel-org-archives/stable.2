Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.30.211.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796470993;
	b=HdRV8ixnhUUUpz1feLp3LlkGFp8fLZClYspNLDIVfR9egk9xVbf19lJB4i9okXylaHUP
	 mGVCm3rDmjsBaq2pLijnc4fZm0U7Z4aZsF3kP7jVptXQlX/9F01TRV8b4SMtCzZab/RhJ
	 YiNKnAu9eZorTAWeWerWLMvFe53ge4PZa1zz7LYPpbVZ+eiPp0BkJqi8yaKve9mK2DQUV
	 fM9Aet6CO6e+XuFesSOe9TveQH0j1AX8SbMPfdgwxw7wbQjaDsvKrzcnKI/sATjD1N7wX
	 w2mU3Nxq5DDOAOJV2UlWMtfzCzUsfZT/2hAD2gv/UO2uH+ZnS+a4rTLfxdlNRg+Xpkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796470993;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-HalOne-ID:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=18HTqtYLNTWeZjV1qRXOPqd8GyhG1RdDePN71JSDdy8=;
	b=juZbF5BcGxuUp+kU9Tx5m8kW0UyAxpAC8q+QdLo/THgClELCaXu2UnKzLNCfZHFoAwke
	 JXp/kNAXH97E8gCEHIV2nzh4wToTp1pKX9xsxnZCLAgL9uxsAVQ42SdeNrh+LKe++63R6
	 IdHvjrIvMlBV/Pa7v6yhAwvmCf+qlPnzck0sUhKmo2wQgCYBDLqW1fRcplPmuEaTfWmDp
	 kx7ynb+pvouRziwBVojMepAfs1Jv3xsR7QOK7H32uYR8kpy5widiXq5jGEFkemZNTQStg
	 WKx2osOWOHctHjv86VFImuSP5r7XPYd6k2a7OoCNPlUNj1nXCIiGAqglX1mwn1NMToA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sudmix.de;
	spf=none smtp.mailfrom=sudmix.de;
	dkim=pass header.d=sudmix.de header.i=@sudmix.de header.a=rsa-sha256 header.s=rsa1 header.b=hzFl+ihd;
	dkim=pass header.d=sudmix.de header.i=@sudmix.de header.a=ed25519-sha256 header.s=ed1 header.b=37DATN5f;
	arc=none smtp.remote-ip=46.30.211.176
Received: from mailrelay-egress1.pub.mailoutpod2-cph3.one.com (mailrelay-egress1.pub.mailoutpod2-cph3.one.com [46.30.211.176])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A9E606A32F
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 11:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30A9E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sudmix.de
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=sudmix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sudmix.de header.i=@sudmix.de header.a=rsa-sha256 header.s=rsa1 header.b=hzFl+ihd;
	dkim=pass header.d=sudmix.de header.i=@sudmix.de header.a=ed25519-sha256 header.s=ed1 header.b=37DATN5f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796470986; x=1797075786;
	d=sudmix.de; s=rsa1;
	h=content-transfer-encoding:content-type:in-reply-to:from:references:cc:to:
	 subject:mime-version:date:message-id:from;
	bh=18HTqtYLNTWeZjV1qRXOPqd8GyhG1RdDePN71JSDdy8=;
	b=hzFl+ihdSa3P0TsWw9/azXRlwHPxKmAajznmu+nxdsz3+0QePmW/rTI33R2OiWVRDTu317JhsPtmb
	 g485+VVBAv2eHBw2rGY/YPxXPs7ftuGUY3nSKKDRR9Cr4pxgAfDHf7W6S8TvZK9NoQC9Q8RTKnX24d
	 BXm52RMJda70a6/HvlJESTlc3wk7IZ0ZoSoz+1bbeuQvKvhtaSjIFle/waY3dXsMkXwORBu1HE03po
	 FcsavrZG0bsu/BmBFl24u45AjTZciGs09PeZ9JGGTYz89hx9mdR9XT11RRdX/DUvAKYWFv3q+pUB6O
	 XWodg9+WyA4cqAweqIp7ve8MvnaloVA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796470986; x=1797075786;
	d=sudmix.de; s=ed1;
	h=content-transfer-encoding:content-type:in-reply-to:from:references:cc:to:
	 subject:mime-version:date:message-id:from;
	bh=18HTqtYLNTWeZjV1qRXOPqd8GyhG1RdDePN71JSDdy8=;
	b=37DATN5fEA3w0WoO08b+OpNbfRZW8xnn275lXXc/8nYr6Yq++4asBwBOzm/Bi0P31A5VWaAK6lW4v
	 p6QBYzaDg==
X-HalOne-ID: 08cb66a7-f0a1-11f1-9410-2383db88516b
Received: from [192.168.0.225] (unknown [94.31.108.188])
	by mailrelay1.pub.mailoutpod2-cph3.one.com (Halon) with ESMTPSA
	id 08cb66a7-f0a1-11f1-9410-2383db88516b;
	Sat, 05 Dec 2026 11:43:06 +0000 (UTC)
Message-ID: <c6120042-0982-4a19-a90b-6459e3ae4ad9@sudmix.de>
Date: Sat, 5 Dec 2026 12:43:07 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/nouveau/gsp: skip address-only I2C starts with MOT on
 GSP-RM
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Dave Airlie <airlied@redhat.com>, Ben Skeggs <bskeggs@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261021-nouveau-edid-segment-v1-1-101dd5aa3ecd@sudmix.de>
Content-Language: en-US
From: Joe Finzel <joe@sudmix.de>
In-Reply-To: <20261021-nouveau-edid-segment-v1-1-101dd5aa3ecd@sudmix.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

gentle ping on this one. It still applies to drm-misc-next and mainline,
and it has been running on my machine (RTX 3070 Ti, Dell AW2723DF) for
the past month without problems. Happy to change or test anything if
needed.

thanks,
Joe
