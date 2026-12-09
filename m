Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851280;
	b=sb4axTLjUSxdfTRdID2wThLc4Mz630AQswFa2TdiRKZm90Vob1J3+V9Dbo7ybMke5YTu
	 useabZWEE+IyjMBrIiUdBfXdzbWswvVZdTRQlYdr8pXvV3F1QcSAvMSLq/PFuKCiwSc0P
	 pST6ovPUZ0NZ3wsIWXNK6i3KJVOoc2yf14pQlJgSzuC7yRF3YLOBdyqW7aqu6bf7wPm+x
	 KYwylVawN9qW4pV/W5UR/GHSTCtj/JCqVXKvuim/f4OySC2lIY5a2Z5P8Opstc0/KD7Fd
	 X2RrJZmH5FC6XPceH7Dpej34Ed79yUmQ2cSJec31S8xC/HB+0GltAreSkOzlvm9xHOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851280;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mp5t7VmtacXRbr6V0GesdzAYeMNdkbX8NDfu9rn0crc=;
	b=MVZTeeJ2RxDOwGUNc3s7sG+TCDFythgq4DDZMYiE863yCb0NCVmtuilp0aL0JEEMPEFP
	 7MaJcIgegYIH5qdswj/RLpnceLRxUd1tYwOT8+IWSy+ZHKWwa3MTaRHF28kW59pSMBkZN
	 nCHPtISiJVO6mJkKVask//JkBiZaK0rynLh4aV5sgkfw06KWdhdOMEDc61sFnhe0z/l4w
	 JSlluhGxOHxZO4WeLlXMT9m10F5w/1PVf2t7XgEMzNTqyXxAzg37jDVTLvXJjZZrW18p3
	 l5vwpDbsyIg7Yc7FqKJPosqTzdFcyr1jWceqTyr3nZZHfAB3cbIb5uqxH+Z/kpTUl4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jddmilNp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A8C8606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 21:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jddmilNp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A6FA1F00A10;
	Wed,  9 Dec 2026 21:21:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851280;
	bh=mp5t7VmtacXRbr6V0GesdzAYeMNdkbX8NDfu9rn0crc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jddmilNpYg+XArojPaTGf6II08rVCKfN2pEmUbbNBMscw/9TYnaBfn1GZPkIwXSqn
	 ItRuA7Q35IRmbuZQhVVQWt0HAF+weqDZooyXgKpTdZ+CAX9jVofYTgVqgnZDNlmoXW
	 d7LLajXL+wrWzpztHfRuys0J1+siFrjKT60QBn/SZGx3KHZRPDiPTXs+1Vdf7X7OkG
	 f2yPeFT8XBxq73Foqhb5ulDFK+ZB1CIWT1VFrScpPvR/+rpcuD76lXYSuBvRRJ5/IZ
	 lGjpvm1QSotl4csVrUemL3gme3mDbor27bQ+G6AO3jVO+orKaqu+3lAuizX8d71hms
	 pLRuAJ+Qs6gUw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Douglas Anderson <dianders@chromium.org>,
	Rong Xu <xur@google.com>,
	Snehasish Kumar <snehasishk@google.com>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Han Wang <nesthanwang@google.com>,
	Yabin Cui <yabinc@google.com>,
	Nathan Chancellor <nathan@kernel.org>
Subject: Re: [PATCH 7.3.y] kbuild: AutoFDO: Disable Profi (-fno-sample-profile-use-profi)
Date: Wed,  9 Dec 2026 16:21:02 -0500
Message-ID: <2026-12-09-1-daily-reply-0007@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208184707.4096647-1-dianders@chromium.org>
References: <20261208184707.4096647-1-dianders@chromium.org>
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

> (cherry picked from commit 3df238d7a9f5ac7d78115958fd7a36139f61ca34)

Queued for 7.3, thanks.

-- 
Thanks,
Sasha
