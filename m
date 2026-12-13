Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182784;
	b=I5OkAZ86cPTdpO7CP1vpPsywrA7NTL8wBq/id6Up9sgH6oxG7T/RPNdmhDpnYnDky5Ca
	 3PI1V9yCNvo4o9lAELtdOUYYrVo2m29QolEMzoAJjCYhL4dAPW7uFzDzj+FdxkPSqOm0d
	 2DymN8lFwLk0/ttzw/MqnxEcfuYa6IcN9NvlbMh7q8Y3hfY/9VSjJRESPfW5nJU070+CH
	 pDSSRm/cSVd98Y9IX532pB/wAVFp/Dz4ZDZZHsg99bIHFIqecpYpMZNPz78pLBxL6ysSo
	 hZd3mRaWE3mOarY3ypS5pHqieHk0y39wqMzh7ry3U1ZhCeCpP4G0T0XqOnyCACPwiGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182784;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Wb6jnjWv6r3SLFtvZVJKDd5/ucQYME0am7W0YRpaG04=;
	b=0oYX8nFhThgV2gPAaZwL9ckKkUGep7wdFPPj+veT9qFJyPbklKB/fFBeibbLuSSk1yxZ
	 rrbpa84tbzuQHxVZX5DFlB0AZ0J7fvR2qfAX9Y3/k7CiiAGbmFMo2a+NhLrXUmSWRHtfs
	 uS0Ghp7lF9LHcimb3/bJRnQfrxZVBIyy5lA9BPMZcrSbsxbU94iSSvQNpTn8gKbXBf4Wf
	 aN7YUTbUDIDwzOqi3oTbTyVBbndsMFMTWvdc/Qq+/ryc7AArfyO6iev9oeKrmbgT0fr8H
	 QoO5GbEhpUcoFsTsnc4a15B7rcwFwMd8+sEziWduNXmAOpQuYuSrL7kkFV1CybDvTqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=awX8jjw4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40EE0606A336
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 17:26:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=awX8jjw4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0905C1F01569;
	Sun, 13 Dec 2026 17:26:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182784;
	bh=Wb6jnjWv6r3SLFtvZVJKDd5/ucQYME0am7W0YRpaG04=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=awX8jjw416zI/iXe7KkrL8bgaY3Br5ZSoCtVofEuZ/LoGHWg27nvKWJErsWTyIMAt
	 QvlYr8+GC9haE9tyzZXFAJ5zQIUWXoy2UJyrJ9pqXnxniKa+VIYn0eN4OOAwdb27cX
	 IjGZJHpTYI0ggnaJ8iYXPM88thbFAjFHNmIU7UPwseyxlln23hx4N9EWanG0pgtqY/
	 nbIOyAXCga5ChqKbI6YgA5fm7tb18hmjJ1tQLnkFXBfODa1uHu4770E3/vcDKNcDi7
	 i0lgHvMZpk6hrxJQcAviQ1OXOPmLe81vpqCNk8hoyEWYJfLtju/hfFPHj9RvRRXqAU
	 HRWrC6RPfrpQw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Mario Limonciello <superm1@kernel.org>,
	Ovidiu Bunea <ovidiu.bunea@amd.com>,
	Michael Strauss <michael.strauss@amd.com>,
	Roman Li <roman.li@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Suresh Guttula <suresh.guttula@amd.com>,
	Lijo Lazar <lijo.lazar@amd.com>,
	Mario Limonciello <mario.limonciello@amd.com>
Subject: Re: [PATCH 0/4] Allow loading amdgpu on gfx1170/gfx1171 on linux-7.3.y
Date: Sun, 13 Dec 2026 12:25:58 -0500
Message-ID: <2026-12-13-1-daily-reply-0016@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213-linux-7-3-y-v1-0-6b9575fc5be0@kernel.org>
References: <20261213-linux-7-3-y-v1-0-6b9575fc5be0@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> This is fixed in 7.4.  Backport the fixes to 7.3.y so the LTS kernel
> can be used with this combination.

Queued the series for 7.3, thanks. The patches only carried "(cherry
picked from ...)" lines, so I added a "commit <sha> upstream." line to
each.

-- 
Thanks,
Sasha
