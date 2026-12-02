Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207893;
	b=P4/HfCjdsajUZ8cblrM48b5/OM4PhAqu3TacH/ri6Pej47tNPCKpJL5EDXPbAc1zSiTu
	 R4kZfULm1pjWc7x8WEB0arWUAK66gXMhNf0ufAYY90EVc6gSUQOXEFcUMhTQL3yapbNhc
	 2cE8GWdHnTptcB9C1tC8SoCa4NWMSmRabwyU9IAwH4DUbBFpzeHj6ChAWmF3+GacGeten
	 wJ1+8rAdU3CjKTJT17VmP6wCZMlNTcwhAL38As664iGEAEN8CbQyHxwyZ873Ow5Q85j1E
	 BDRbkmDTgRN15CVA4YN5Ui2R35FTELdy0aWiI8f+hNqqhCECxJy6IEM9GI//AJpqyPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207893;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=cvA4QqCTcJedSks+DCu8/b4sFamo78I1TSlghgFsL9E=;
	b=H/B9+EzANUttg7KKD4+AMC7nlxoW61S9cZhQuL3PovWBaca36/132vRWVguANabhOy2i
	 K6WnjqeiVyMZ4ZAhy4yZAO09PSfYZ4aeKRgv0R265v2gMjAo3OoFFaLH737bLMAOCzl56
	 2O0nmiY7jTSY9W7qax2AV5INVCgQZ9i0j+Qwc/I7fzCr1ylchzn2nIoWD06J16dcJ9RWa
	 sFXepf78vsBn+/SHafknNa0VEZdwe6lRslX2Az0L5ArduqlcDXY8GvgVWJoWBe+qLCP9R
	 M/Lrh1miZZ2n6uHa0xnFl1olwpvi9iKN5tMwQqTqUBeEdMcq4+rR8BW8D9vX+ACpiFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2XA+K2+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EB61606A68C;
	Wed,  2 Dec 2026 10:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2XA+K2+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6202D1F0089A;
	Wed,  2 Dec 2026 10:38:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796207892;
	bh=cvA4QqCTcJedSks+DCu8/b4sFamo78I1TSlghgFsL9E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=g2XA+K2+41dWZrjNWlnWmUcIj0TBggEuviWW6/8eRPk/jr+iR7ZaHkBeagJTeSrQp
	 /yBpyRkIahuU+zl9d3kpKZrE9Fn91GW1IeGp2vTw1ZGg/OS06SHXKlkpgX5vs7mIvQ
	 fMZ6UtQFv8T9tECf+HwOWHZQKxv3FGHgGIfhJcp5vX3+WsFG4NawasPYogOBbkIbyy
	 WIkA+xKBKwHWycGAYrkKQvPsj0kxP/Uyfodeb7jteBSNta5i9UxUqloVN6hS6Y8x4F
	 lfaBbfAyFjgf0KqxvhPuIVB6pqtFcatyP6XqHLmAlNagjOnnwAC0/v2VKGJwq4Mha4
	 AX9DGjOYH2bJQ==
Message-ID: <9c529882-3686-4177-8eca-d76dcc338389@kernel.org>
Date: Wed, 2 Dec 2026 11:38:07 +0100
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
Subject: Re: [PATCH 1/6] w1: Free slave structure in w1_slave_release()
To: Lee Jones <lee@kernel.org>, Evgeniy Polyakov <zbr@ioremap.net>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 David Fries <David@Fries.net>, linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
References: <cover.1796204137.git.lee@kernel.org>
 <04fc999ac2352c9b97aaa284983a2a44bd0c12e4.1796204137.git.lee@kernel.org>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <04fc999ac2352c9b97aaa284983a2a44bd0c12e4.1796204137.git.lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 02/12/2026 10:36, Lee Jones wrote:
> w1_unref_slave() calls kfree(sl) immediately after device_unregister(),
> violating the driver model lifetime rules.  If another thread holds a
> reference on sl->dev (such as via sysfs or device iteration), the
> embedded struct device is freed while still in use, causing a
> use-after-free when w1_slave_release() later runs.  Similarly,
> __w1_attach_slave_device() calls put_device(&sl->dev) on registration
> failure, so freeing sl in w1_slave_release() means
> w1_attach_slave_device() must not touch or free sl afterwards.
> 
> Move kfree(sl) and the final atomic_dec(&master->refcnt) into
> w1_slave_release() so both the slave and its master remain valid until
> the final device reference is released.  Adjust w1_unref_slave() to
> decrement dev->refcnt only when refcnt remains non-zero, and update the
> error path in w1_attach_slave_device() accordingly.
> 
> Fixes: 9fcbbac5ded4 ("w1: process w1 netlink commands in w1_process thread")
> Closes: https://sashiko.dev/#/bug/linux-8d066669-dde3-4c3f-a842-12383edebc99
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---


Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof
