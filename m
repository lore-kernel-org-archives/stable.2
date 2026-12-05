Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796483900;
	b=WCstwGesoW2EPQ0nTiy+ZyVljYGJXDF/UnNwjFytl54sSsxm1I+NYt+SuAL3uYdN0Z/E
	 PH0oDR1GocKk7QaBoLQZBvivqIT+5tHdl6whN6bevFw5Hp1SVlCp3EJBD+xaPLTQCj+Qb
	 zkx6/1bWJZOQcuDHZ3Kh3qJp87z74dWYcQgUNVP2y6OPmPqIkbYrsFsHlzKYzI+gn2NI3
	 ww0zdlfZ5Qyt/PgI2URPw7x9D7uq5rOJEL5Y7CQYL7SywvxWc+AGKpHXOtYXhLF7w4Bp7
	 K7vP6vOnrUUgXCKHWXD+YOfmoSsC7RTJThGBU37t+mDfPTUjciPR4I1gsxXi3PhMOMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796483900;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=C5WYdGA47qW/T3d/Ci+8PuV4+BJumhLMABAsEYRTQps=;
	b=qiDxmDDmzyziqVbQmPmpmNxU1jWCBLbPAHPRh7rRZ9GICsCx2HQxhN/5KJCyJKg71o8V
	 B0oZW89S/9Sxuvn6XMXkhHsqqDKKPCU8CupBfA+B5W8BmzTTL71GxpipekrXM8WqehRB1
	 E2mNhP81hQzgfi2d8mIufcZw97Xm/mEBQBsvYJv7QvF6ghxY9G4kZpEyvGG+CxAC8gs8Y
	 LBZuJJbjEmLBdmOq/J6HmD9wKv9JDgUL9kMp7fKUYEO+0AvmzFw3o6qrLuaYaDSYK/wUy
	 DeEuDAlOOun7dudOw0jZ/iZ77p/U7dhfaQ3dvJCu+QA2BvNizYiDz+BDyzLkPX7omCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLhPa0wg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68264606A332
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 15:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLhPa0wg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B16C1F00A11;
	Sat,  5 Dec 2026 15:18:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796483900;
	bh=C5WYdGA47qW/T3d/Ci+8PuV4+BJumhLMABAsEYRTQps=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OLhPa0wgERBmIIRrO4BmeK66IUfyWCaFv/QFwZZn2HGAKXkiTlWgDktBWdYcs72S1
	 Dl/TeVXYQklMsEULYHlLZYccLEKi4Cd9NiYZa8WmOTqYHvMrzNUi/TDcU8sLOXkm6B
	 78hOD5X0BnvTyXimRUEoqpewf3NWh/JFZyscEHMXo+pd8rwNlFfEK9fUQq2wYSwRjX
	 D6GCUqtEkgDR7bWiwriK9kOWgKIAmSLBjTNt2mWdWPLmemOZUZA34P9my9omIF8uP0
	 K03IeE6CkImZuWjDm7uP+TwQNEBA7GsACtuIuSBvnzHFwvcimmnE8nUi0rd7Tjoedw
	 8EbRJgZGZ69uQ==
From: Sasha Levin <sashal@kernel.org>
To: "Serge E. Hallyn" <serge@hallyn.com>
Cc: Sasha Levin <sashal@kernel.org>,
	gregkh@linuxfoundation.org,
	mic@digikod.net,
	brauner@kernel.org,
	gnoack@google.com,
	jmorris@namei.org,
	john.johansen@canonical.com,
	kpsingh@kernel.org,
	matt@bobrowski.net,
	paul@paul-moore.com,
	sergeh@kernel.org,
	stephen.smalley.work@gmail.com,
	stable@vger.kernel.org
Subject: Re: FAILED: patch "[PATCH] capabilities: Check PR_SET_SECUREBITS with ns_capable()" failed to apply to 6.6-stable tree
Date: Sat,  5 Dec 2026 10:18:14 -0500
Message-ID: <20261205151814.3255064-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axA4cUecKrtHzg7r@hallyn.com>
References: <2026120222-aspirin-anyplace-2c7d@gregkh> <axA4cUecKrtHzg7r@hallyn.com>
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

On Wed, Dec 02, 2026 at 09:25:37AM -0600, Serge E. Hallyn wrote:
> On Wed, Dec 02, 2026 at 01:59:22PM +0100, gregkh@linuxfoundation.org wrote:
>> The patch below does not apply to the 6.6-stable tree.
>
> Hm, yeah, Mickaël, is this really needed for stable?

It was queued for 7.3 and 6.18 (it didn't apply to 6.12 and older).
I've dropped it from both queues; we can requeue it if Mickael says
stable needs it.

-- 
Thanks,
Sasha
