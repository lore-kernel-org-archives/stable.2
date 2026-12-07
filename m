Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606741;
	b=G44dSxyHcDd2rqfwbBTqQ3x8tvcD8Hd/mGugz0zVCQwbenG3D51ZTNT0abts9lrB4HZ2
	 NTwxu3/D8kOUpUmgMmJUuHFK215bqNNH0T5oUltJZZgcLZFWYIL8iNWA+O3BH4zLguUK/
	 5sjd7ENOSbVoaMw5G0ISvmIPEgF6t4cS7qwRxuC5iv7urojWG/Dr1nRSAoLeBpAomt9xh
	 WgVtQcF8kq5KsA6R3gDQp1N0/25evlUAVNs6JKtagcXhrZ0lurgazAEeCze+jr0df4WXp
	 ikeYj16G77uEtdPP48yaDKe3JCGyG9LSkYyyBh99FKqz/hxY4H9BaBUKEAMKJeJ1srg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606741;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ivWbOhXGeDmgu2Uz3UgATDIbaJWrz4RdKaQBeRg7q3k=;
	b=d3a5a0TmaeTIBBZyX0F92usmibiFMN2DBY+LlmJuWIu555pWxC3robkqMjmsrdR8S8Pz
	 m4p3QJwYxee6AuYjzSgvzqEZVKti6HJYzxbiAF7awI2xagg1SG8La0SDN5tjcOrcVcjHM
	 /WjMIIrJOtudcWI9948rFJr/D54zpoekJ9IOjxR8gom8Sy+kv0WCoeNvRx4ZrdIJDz4Jo
	 r8uIhQQGlO4n7WkO0bXmEaOy36K/3WejRA6LWALBOx94UDT+nB5k880H9tPrq1iqe8z0c
	 pQKxP3MeT2+jBSPgs40nQIr/8z6v4pxWh/QBoMvcD0gLlMCd67ov6EafT5n49ICUN4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cRZ5X1oc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85593606A31F
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 01:25:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cRZ5X1oc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B53491F00A07;
	Mon,  7 Dec 2026 01:25:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796606741;
	bh=ivWbOhXGeDmgu2Uz3UgATDIbaJWrz4RdKaQBeRg7q3k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cRZ5X1ocLgSWpJgbnd9KaWMYqGvm8iNg62W7g48Sz/nmEXLwar9JJmx+/VrMxsHeC
	 yjeKhsPh1IIZ1pMOS04EKEWkC8gWrjimVgEkeEdh78mmJNL4PBmrwhlR8YF8f5kOCD
	 O/1jBoG5GvTwAxc9pwIyviYBlNBzr8QcK2MrwUsk=
Date: Mon, 7 Dec 2026 10:23:22 +0900
From: Greg KH <gregkh@linuxfoundation.org>
To: Ibrahim Zain <zeroxjacks@gmail.com>
Cc: stable@vger.kernel.org
Subject: Re: Please add e606d8329be1 to 6.6.y, 6.12.y, 6.18.y and 7.0.y
Message-ID: <2026120730-smugly-antiques-93fe@gregkh>
References: <179660614513.968.13845991070455366173@gmail.com>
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
In-Reply-To: <179660614513.968.13845991070455366173@gmail.com>

On Mon, Dec 07, 2026 at 03:15:45AM +0200, Ibrahim Zain wrote:
> Hi,
> 
> Could the stable team pick up
> 
> e606d8329be1e19b7eb3e0c6c72a73cbbb25ae3d
> HID: logitech-hidpp: Check bounds when deleting force-feedback effects
> 
> for 6.6.y, 6.12.y, 6.18.y and 7.0.y? It has been in mainline since 2026-04-09 and is in android18-7.3, and it is absent from all four series at their current tips (checked today: 5988c32aec6c, 9d1a0a88d90a, 18432203ad73, 458c6079fc1d).

7.0.y is long end-of-life and totally insecure and no one should be
using it.

This patch did apply to 6.18.y successfully, but if you want it
backported to the older trees, please provide a tested and working
version and we will be glad to apply it.

thanks,

greg k-h
