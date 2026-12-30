Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798589478;
	b=yeEv4PzToXQA6nLIJVPd/gVtisXGatIF743wo5dZVNiGM5nAIbYavJDwt0sJkwpl9x5i
	 xriiOkMXYnoqEg4RwQhE0SxJyrAWYDchK/7+PGLcdvdBz2WuHTAHkkJIRK8phkHHXOlMH
	 rw206sfLasX4NG4cHJdiPtocf6SAeVv4ewB3lMXSPcEshGcS9RrVEI+yi/VsVoAW2tAqE
	 2t5UYjenyEqipHNcbiy/MVoldyDZbn+gYJfXFBuypZmYkbRU0idaA7+5HnHJaq9oFjRwD
	 GvqjNOQhN9yI3zDfD1wFGT82DAJ8/VHXPMcybb3AYASbj3ESl7CbkTrX43ISXoIM3Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798589478;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PfV44ShF5F4cC2LOiBW3wAOSoGxvoO2u8g5jfemiY9s=;
	b=Wdgox9HmZncrUV7QGuJGohJDPym38xDmya9ONDRhB9F62w6Lv7jkyuLQSrNKFNC7uEDS
	 5Fafi8xMZJ5o2u+dcwgonbImXxhzVIRVqU4MIP0bWlPNEvV1xZdQbToy6tB/vINGcjYnp
	 ivvHS1cv/KpZZQ5CHFDuYHsN3N+XKkmihIM44Nyd8t1nM9S2jYpCPQVb8wwjqDvMkIFFo
	 Ez2b64YgCJTG+wkORAahH5zoi3L8igvmy/6cwtKy7I0I/am1dXPTShnaPdOlWoe8MkE96
	 RZAi7QtKIhOBswwFASgIpERn5yMr3axctPhPCMebyIAedx5gbMggwBXsd9YGIE2kN6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fy+xnUeV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E9F8606A692;
	Wed, 30 Dec 2026 00:11:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fy+xnUeV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52FA31F000E8;
	Wed, 30 Dec 2026 00:11:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798589478;
	bh=PfV44ShF5F4cC2LOiBW3wAOSoGxvoO2u8g5jfemiY9s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fy+xnUeViHGIEubCcsUd2O74yIdGwh5pVFztKWx8nWQaRkQxu4TCXB34mRg8hrOSV
	 u+VZ3t47cg8atibBlcjM6eVddXupi84XNQkaVlVs0Fz+d7AJvq7Hxj0RUMoSVAEaIO
	 7W7kMrZKLzEuEB+MydIkXZvC1E1JILm5SDEqSG5H/+FwOAwI+JCiJC82B/+oRSxPDY
	 +RWp8GrFfJc90gV2Ak/9wrgDYBKm//1nmfWNCTJwGzdY2OSZpBrZTru7XDtbEc0d/x
	 svivwnM0De3+g6tcDfhVlCnK0wwJifeoNVkkLKhn8489c5Kv3vC13jlmH4Y3c9Ii7p
	 XemyezltFVNOw==
From: Sasha Levin <sashal@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-gpio@vger.kernel.org,
	Kent Gibson <warthog618@gmail.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH] gpiolib: set desc->gdev before the device is added to gpio_devices
Date: Tue, 29 Dec 2026 19:11:16 -0500
Message-ID: <20261230001116.1580350-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <azN4qaUddhx-5WD0@ashevche-desk.local>
References: <20261228165332.448997-1-sashal@kernel.org> <azN4qaUddhx-5WD0@ashevche-desk.local>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Dec 29, 2026 at 11:08:57AM +0200, Andy Shevchenko wrote:
>On Mon, Dec 28, 2026 at 11:53:32AM -0500, Sasha Levin wrote:
>> Fixes: fa17f749ee5b ("gpiolib: unify two loops initializing GPIO descriptors")
>
>It seems to me that the code is plain revert of the above. Can we make it clear?

It's not quite a revert. The loop which that commit removed ran right after the
device was added to gpio_devices, so putting it back there would still leave a
small window where desc->gdev is NULL. The new loop runs before the device is
added.

The window came with e348544f7994 ("gpio: protect the list of GPIO devices with
SRCU"), and fa17f749ee5b ("gpiolib: unify two loops initializing GPIO
descriptors") made it longer. I can spell that out in the commit message.

-- 
Thanks,
Sasha
