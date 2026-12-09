Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851277;
	b=OUVBto28vZX8HuMnxk1W/szpJzKOfqhaXXVJTpHrHxAnaXE5aC0KquC/BkoCgltcWcAV
	 /iqQNlXke0dT3XsAN91iZDSSWg3gVv9tvkBrbhZLudDWkUL5iRG4OIEBzQ0rW6a+KTDwo
	 WpdMVLEmgymrYhbGBocUg5yAdnlrrZlkP+fLRm7CvWfTj4V5GDIiZhlwvEqPrfujePBpb
	 gE1oFX+JUZ5ofPRZhPLrW88b6s5OIPzOTALQeaPzI27kam5OFypFJFcPop6XMS1d0A+LC
	 VHtFELy2b1BepA8OLfX9nx1XWvCAtO4gVe5X4n8DC87shPAkjI0O5y/Qu5IzcnTByXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851277;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6qyXEpwPn2T8f6rRvjr8YtQvhIxSjRruv5S0oo6GWv4=;
	b=psPSAHJiogvPHbdj+1IrvDLlTMeQ3Mc+ypa5X2MQucfQyWaxb2sJ5Fg1TUhxlIwE6Jrm
	 zAFIhAGz45yn5hxeTtQIez7g69ZZAEzUULT/YpPdKmS+UQhbY1z8DD0UkktS/2UtDDJx7
	 s+2RZtr05nY6cX3NYMBiLCz7UCRacXZcc1TOoI6OfsQEosYgKE2dtc8hIsWErxeEIn8w7
	 V6miIqmD1zkcsCji1xIE0GWYbIDQz4rFDFcYYA/lxnJ23pAdy1aHuSIt/27TpxSHjLCKH
	 Xkl7vXV4x9bQoBJslDmMGb7mJgxD3lN0LRlthSg2wpZOfgUwR6w+VkUpTBqTvXkUZXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T8a+KZNU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D5DC606A323
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 21:21:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T8a+KZNU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 584D71F00936;
	Wed,  9 Dec 2026 21:21:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851277;
	bh=6qyXEpwPn2T8f6rRvjr8YtQvhIxSjRruv5S0oo6GWv4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T8a+KZNUewCm0hzxs/Sk6EIfKFNSOf81NAosj5fYeTqVtC+Og72Jq3iJWhs5cRjfe
	 Pq8QWmcUZd6H4gq9FtmRnP/V0Eg70pLm4oQw90WoqzLQxw+JKvcyqZUutWmG/PLtok
	 OzltkIGNCz+ZcRoNfhsNlWIOlHdQnInVC/v501XNnYvR0Tm6nd1fN6uectSV+v/bnj
	 3v/UBJ+kyVdWMcZY1xrYmtv5PxNrNvMNlwJyd2f7kwYxmz//YBjsj94oiAG5cwbZtZ
	 FmxsXttnr29H99oXmgCcZZe58DfrzINSWU67lfJyLhWFr/YIE+SeXsuLazcTCtlLeD
	 H9dboC5WoG2BQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	kuba@kernel.org,
	hramamurthy@google.com,
	joshwash@google.com,
	Pin-yen Lin <treapking@google.com>
Subject: Re: [PATCH 6.6.y 0/3] gve: backport fixes to 6.6.y
Date: Wed,  9 Dec 2026 16:20:59 -0500
Message-ID: <2026-12-09-1-daily-reply-0004@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208200800.1472249-1-treapking@google.com>
References: <20261208200800.1472249-1-treapking@google.com>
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

> This series backports three gve fixes from mainline that did not apply
> cleanly to 6.6.y, in mainline order:

Queued the series for 6.6, thanks.

-- 
Thanks,
Sasha
