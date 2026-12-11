Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.30.211.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992082;
	b=hm5dYLjoUCYRuLdffvRfaMTvzSr0tQAnlm3MhtQQovnM5kqZy8HpjTcbfZpV1HJQUNQs
	 FZ0nsYAlCFZ7IikQuH/rE9mL+678vaNIHK2bnGBERSQ6ngzoHhQZyirSWFXEDIpRcN+ID
	 ha27igoFZQzFGSknO1FZCnviMK6X5p/3bX05u0IOq06v0qbZ6bVFzlVgZ+NHSBy5W84Ft
	 5Y5AZ1+zIzMhO6to0wKBtgmsCsmhoc4sOQhqWEq8tpgsiNq8phUjAhZSYvjFjHM5wUoXe
	 cAwq4Qb0qwqpBQsDICaqALMr5TF+kg45fl0BrH1CFMiHESRvs1HXggegRQ2SSY4/WjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992082;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-HalOne-ID:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xid0Qmcm8OT/eQ8f7T4IS8XLKm8yMY726R9pqVorPtc=;
	b=kz/e8RkUCyA2Co0SIhkXa5wEYWV45tzrngT5Z+x72oE0TD7GKC902Na2UBhwcytZQTnR
	 AcV9Tcs1GEyYRqgRXCipZYR2Rss19BoRFEzdLM0X9lkAWaMtioYJRQE+Y6J1VE0evyUWE
	 mQtTYkx6acNxxiFS2hsviSjimB1CXJ6MC/oddvhJVXB12L5lqkDx+dWMcYlN4XZno/kpg
	 cwP33BNr1OOOgYU1cuZVBrJIsqfrjWgT821aqnjwLdBURKYzcttGCAHAKKfUgJRlzeTxu
	 rAeOB/kkXgU7kGFf6bEvXIbS9uthoMOBbXUny8d11jHcUDLZz+QLWGSTsFkblfbPqpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sudmix.de;
	spf=none smtp.mailfrom=sudmix.de;
	dkim=temperror header.d=sudmix.de header.i=@sudmix.de header.a=rsa-sha256 header.s=rsa2 header.b=Rm5qGprC;
	dkim=pass header.d=sudmix.de header.i=@sudmix.de header.a=ed25519-sha256 header.s=ed2 header.b="l+vh/MSP";
	arc=none smtp.remote-ip=46.30.211.176
Received: from mailrelay-egress1.pub.mailoutpod2-cph3.one.com (mailrelay-egress1.pub.mailoutpod2-cph3.one.com [46.30.211.176])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2546A606A680
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 12:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2546A606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sudmix.de
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=sudmix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=sudmix.de header.i=@sudmix.de header.a=rsa-sha256 header.s=rsa2 header.b=Rm5qGprC;
	dkim=pass header.d=sudmix.de header.i=@sudmix.de header.a=ed25519-sha256 header.s=ed2 header.b=l+vh/MSP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796992072; x=1797596872;
	d=sudmix.de; s=rsa2;
	h=content-transfer-encoding:content-type:in-reply-to:from:references:cc:to:
	 subject:mime-version:date:message-id:from;
	bh=xid0Qmcm8OT/eQ8f7T4IS8XLKm8yMY726R9pqVorPtc=;
	b=Rm5qGprCJM9p32e/ReRnqmzdUtXneYMIJVAQFSRX9FIw+2/YcS+wgEkRizXpzQzazS7gMN7UG/zNZ
	 iBIkZJhuoM7KhOvrRByPDNmr4Q07Ipy3FyAuz3vIXVGcW4sRDwq3KpK7AALAGoVtkx/2NCzNlKaiZM
	 h/+9SFDkAa8ul8X+CXMmoKkAUOfofMp2E8J+4sUxU/mU6qOPqT2XX6uCsotHotNnMFTqZxlqDNI7s7
	 TMGTF1WPghIzIpqr79eDT5QNY92aqCPCyjLQesqnjQ5MXj5vuuLIUTCn2UmMIrFIAbU+fQBosZPKPh
	 teWTjMz9FUShT3A3DtOEyHpm2hWpmxw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796992072; x=1797596872;
	d=sudmix.de; s=ed2;
	h=content-transfer-encoding:content-type:in-reply-to:from:references:cc:to:
	 subject:mime-version:date:message-id:from;
	bh=xid0Qmcm8OT/eQ8f7T4IS8XLKm8yMY726R9pqVorPtc=;
	b=l+vh/MSPJsvWWvB9pIj11nZM5PRwce7SC7sJQE1BrVGU5iRqMeX+hoK95eTT601JWPT/ajrhA+BwK
	 yTymTQ4Bg==
X-HalOne-ID: 48421942-f55e-11f1-8fde-5feea43acd8c
Received: from [192.168.0.225] (unknown [94.31.108.188])
	by mailrelay6.pub.mailoutpod2-cph3.one.com (Halon) with ESMTPSA
	id 48421942-f55e-11f1-8fde-5feea43acd8c;
	Fri, 11 Dec 2026 12:27:51 +0000 (UTC)
Message-ID: <cee38e44-185e-48b4-a45d-8beb499048bb@sudmix.de>
Date: Fri, 11 Dec 2026 13:27:53 +0100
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
To: David Airlie <airlied@redhat.com>
Cc: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261021-nouveau-edid-segment-v1-1-101dd5aa3ecd@sudmix.de>
 <c6120042-0982-4a19-a90b-6459e3ae4ad9@sudmix.de>
 <CAMwc25pJqDz5fn=zumNfFCzYfGRAKHK7JRMU_+Gfep4w6xmc7w@mail.gmail.com>
Content-Language: en-US
From: Joe Finzel <joe@sudmix.de>
In-Reply-To: <CAMwc25pJqDz5fn=zumNfFCzYfGRAKHK7JRMU_+Gfep4w6xmc7w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On Mon, Dec 7, 2026 at 11:59 AM Dave Airlie <airlied@redhat.com> wrote:
 > I applied this, does it affect needing this?
 >
 > commit 06bb2e5c71e9983519929a8482bea89da6d80ad8
 >     drm/dp: keep MOT set between messages when no_zero_sized is set

Not on its own: nouveau_connector_create() still sets no_zero_sized
only for GB202 and newer, so on my GA104 the helper still sends the
address-only start that GSP-RM turns into a stop.

Together with your "nouveau/connector: set no zero sized all
displayport on nouveau" it should: then there are no address-only
requests at all, and MOT stays set from the segment write to the
read, which is what NVIDIA's DP library does. I'll test that
combination on the RTX 3070 Ti with the AW2723DF and report back. If
block 2 reads correctly with it, my patch can be dropped.

thanks,
Joe
