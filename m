Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119107;
	b=tlS9PSJ91//gqUzXOUtWk5Cp22Xy8rlanEGeA7P5U5+sxAZzN95Ujx2GYwXNak98tmfL
	 gJlzSeNXFMohcpYpYmfZt9xRl65sZHIgeQg87nV6Qqtzv/YWtjQXpi4z81/Gh74/09aBt
	 LewLgsb00KgHh5ikkD7gpbwlmFkloosZDlw0R8WbGfp585KNruJZpX/KOI5J0mkANVC2X
	 DpmdmJrJbadXRE/78dC1tbw+1raC0EvqicEqak88UErqcbqAtAHDls7t3JI9f05IKVlOJ
	 4u8VmM4biS2zaNgMDZFFHCdcByjmsRzC0SZaHI1q7BzzFaomNfMWB7q6uAITAT8reTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119107;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mAIferIsXuhhxlriJpKsGsBvvTNDRKIsWnExTCoH9WU=;
	b=iYh69XiC+o3N+mDamKmwrCB0dP3UUqcfVU57EgeYR4XplTtcQeXKziCdSymowURgIu6Z
	 TzD2UGBMbfG20xHXv5Xkr28OOwrqkNvxT/z9dDJVu2ZECYhU7vk86o2ehd5F1LtFNbHQF
	 XLJtI0befbhu+iAZGsZOU5OF73sUARBkMWYqplmIp82rNzfsVFBC2+FQ19HJ7e4xs+Oui
	 8nzjnTyAEuBSCXp1V2HJXyeZD9lsLETApr6othLy8Zqgz0ef2rg0Nl/rgmj3MTDQ7NVOE
	 mUJPnunqbRddOWbNpi9Bpyud6Qn9wIH4GY8SyqKqMAXpsNp5IGoG0Tco2Z7/J98UhPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kD8pi4O+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 513D0606A31F;
	Thu, 24 Dec 2026 13:31:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kD8pi4O+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C20881F000D9;
	Thu, 24 Dec 2026 13:31:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798119107;
	bh=mAIferIsXuhhxlriJpKsGsBvvTNDRKIsWnExTCoH9WU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=kD8pi4O+gaOgnycaYOzMWYJ2cwSPHo0ahbxJ8Z7H0gpwig8PUQG584tDa7h8EpSTh
	 d9lXFLsmncndGpFkS2aNs0tfiqXPqTzTS76G7F9Bz8ULAGPy6cJji5aV0tqpVrksAj
	 Qpo4VOBdpBW00EmcZs6N9eR/kUEtBupNQuGWhijrDjuXssDZyZWeO6pvjQ5v1qMQ5j
	 +ZCMnQlZMWqfiTmhC9qshg/8QWBeSv97TeQz6c6dPYuCrZRq/5XqMovFWN4+Dx20mN
	 PtLubyeOOz2Be62eBUC+n/pk0o8PFULo3GCl2lhq4Rw77Z9+Mgal6eRWLyhF8WoQ5/
	 MxUO3goyvvpvQ==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id D51593CD041B;
	Thu, 24 Dec 2026 13:31:43 +0000 (GMT)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 1/2] regulator: core: Drain forwarded event work on
 unregister and error
From: Mark Brown <broonie@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Hemanth Selam <hemanth.selam@gmail.com>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261213173303.3561761-2-lee@kernel.org>
References: <20261213173303.3561761-1-lee@kernel.org>
 <20261213173303.3561761-2-lee@kernel.org>
Date: Thu, 24 Dec 2026 13:31:42 +0000
Message-Id: <179811910252.962067.2464781068156777242.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1043; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Cfjh4IjOtNkgk8y7kj6khUgm3UV/2YAm1NZcoTuTE70=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ15fafXPY9OKEvzVNcwffBkWL7mQe+f7MxtLpT98S1R
 W9/QXlERykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACaieI/hn9afqSkzQxfoi209
 lsSzKvf4jeOd/ufrij0qZvg7PhaOaWX47xXSvv7y5K4QmWkJ3+J4buTbCCV0zd65tu3m4YMhpvV
 zuAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> In regulator_register(), the wash error path releases rdev->supply and
> drops the device reference without calling
> unregister_regulator_event_forwarding(), leaving a dangling notifier
> attached to the supply chain after rdev is freed.

> +static struct regulator *regulator_teardown_supply(struct regulator_dev *rdev)
> +{
> +	struct regulator *supply;
> +
> +	regulator_lock(rdev);
> +	WRITE_ONCE(rdev->unregistered, true);
> +	supply = rdev->supply;
> +	unregister_regulator_event_forwarding(rdev);

This waits for the supplier's blocking notifier chain while holding the
child regulator's mutex.  If the supply is shared and a driver does
something like a regulator_disable() from the notifier it'll end up with
regulator_list_mutex.  If something else comes in and tries to walk all
the regulators (like regulator_summary) and get the child mutex we'll
deadlock.

We probably need to pull the child out of the shared datastructures
before we clean up the notifications.

-- 
Mark Brown <broonie@kernel.org>
