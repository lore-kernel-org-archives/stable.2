Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798329039;
	b=nTMEMyIWzDUMLOd5VnRA7NiT4SW4qGDHXAssi/wxYFnBH02VBhVLOQCnlaCxnGUiaTIt
	 19kGrrS5/jqqTnHt3+L0Om8p/spM/n1ibZ09uBwSrJi99/Rkj6VpRWWTw5JslWMkOAgrS
	 nddaxqtfArB9Jkoi1n+vk7HGVWMxMOeNPxHiyKYvZcFt9kKKFA1/HvUfSGRVvq5CP3ui0
	 iznHhDPxgh8cN7oYZmaM+hc3cL+jnXyBNdCP8QxmUpUfOBLQAZSmumdPw2OKQzMOnUjGI
	 +MyGR2usebNzMReVcn7smxG5eaE4s/vIgFAP6uKEQbu/cR5uxHBxxs0hDz04iSw3cag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798329039;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EH9U+PWQ2F+ZcRrhtT2XKtI8OX9+1BTyz9UqfbpjSoA=;
	b=DADurjZiu/7Bt7N4ayXM9E4c9ok7YEsofnIQ+p/Ar8ZPHV7OXV1CgNLjD4NFu857xz5n
	 QW6fq5IOBXPSkvcAhJZYUfHb3sDpmBwo/xP4xkHZ8uj5JS3Ompx3D7h4DzBAEoSB9T4u9
	 NSVC5ODcU4P1gM7c/uW50JVKdBstiTNBv4T5GreYnFA8WaU3mTEbviUNa1WYP3WNgaPSK
	 wVJ+IXblVNE6UCujY5mvITmjOXNQCDSolIisiBjOG7GQ9IOiCmGiEkd5TonMomlNjEuYq
	 nSbEwkNlP0wLwvnW6AoSAtLJZMUV3y42ZMY8zWUkt+xqC4Zc9JK3TBgbDqudY7Pd6EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JqspNg4J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC39606A31A;
	Sat, 26 Dec 2026 23:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JqspNg4J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3C201F000D9;
	Sat, 26 Dec 2026 23:50:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798329039;
	bh=EH9U+PWQ2F+ZcRrhtT2XKtI8OX9+1BTyz9UqfbpjSoA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=JqspNg4Jg+olRUo1JbL/ZInhSkwd4FVAoZpL/+5uu3BY3bJkyIv5fW/2YMDLEhEtg
	 +njWDAf9MNsPaOuUZtF2N9a8UQ8EDb97/RJH5eNy/TF3twMzJmrP3dHEtOEc6qwoQR
	 7DvWXly8DBwJY9k2G5Eb6YXujhsvZ9YAeubw0FraRMjGO3iaq9KSYnb7UOfzIw676P
	 somU2yBZX6J9efyEXoEqwSc3UY3h5UXmc/Uq2UnYEO7lTyAgh/isJkM0zW95mkTOGY
	 GLv/RJIYJNvi0kVbhUqH+x8SzwFJj7MhpoRhVSWo5sNa2AYnYA79V3cn7763KKE01A
	 aq2XTNR7nu87Q==
Date: Sat, 26 Dec 2026 15:50:38 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Yangxi Xiang <xyangxi5@gmail.com>
Cc: Simon Horman <horms@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@google.com>, Paolo Abeni <pabeni@redhat.com>,
 oss-drivers@corigine.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] nfp: flower: fix qos_stats_work deadlock
Message-ID: <20261226155038.0c55e9a8@kernel.org>
In-Reply-To: <20261218060909.55086-1-xyangxi5@gmail.com>
References: <20261218060909.55086-1-xyangxi5@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 14:09:09 +0800 Yangxi Xiang wrote:
> nfp_flower_setup_meter_entry() holds fl_priv->meter_stats_lock while
> nfp_flower_del_meter_entry() calls
> cancel_delayed_work_sync(&priv->qos_stats_work). Since
> update_stats_cache() acquires fl_priv->meter_stats_lock (via
> nfp_flower_stats_meter_request_all()), this deadlocks if the work is
> running during deletion.
> 
> Release meter_stats_lock before calling cancel_delayed_work_sync() (still
> needed because update_stats_cache() unconditionally re-arms itself), then
> re-arm qos_stats_work under meter_stats_lock if a concurrent addition
> incremented qos_rate_limiters in the interim.

Why is _sync() necessary here? At a glance the work will not request
any meter if the hash table is empty.
-- 
pw-bot: cr
