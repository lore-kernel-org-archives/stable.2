Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749292;
	b=SVeYGY7ukYzXf8Ly8/MJX6YZ8n5kufpbJy90+nlbZ+ZALRyLG6jPty/2b3Y4wgAnL/xu
	 1zcO2Vd9zcOh8xLae3b4KAssImz/lNJIpLrS4zpna12JQaAVf6rxlPGgfVX8sNzUFSg3Y
	 r/zkYpIrP0eZmtyzptQI4n2PkQdrJakvbO13lgC/HxsAqPLeztbqT5RKARsEDYp61EXJT
	 u+VwJNqUdX5slMtF8QYqc7lPoEYR64o2xSP4I+M0xwCjEApTYzmnZja1gh03ixNetBs83
	 6p8+Auezr3D8ZPGfutVqHlFv4bLQxwfnbYCU7D4AQzd7rdH18R18Zi+UCG8YazfEsPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749292;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pDf1qKkY62bLsN/gaMSy08lqj7oXDjAYiK4MdiciK+c=;
	b=CgfZYfCo+Y9sKENUYIAujb2ApG01pgPSwJduTsVF/5L9hgGoBaCFxP3V4JoojUte90GP
	 R09jc+M0YR1x49dDrCa34VAomy0Jd4fg8XN9FvhJ/bemgLl5jVr8/6sKmqnH6eKhmA4er
	 PyWb17xVlC+8lP/WEhKq+2t+Cx3JDvxWvP9VHpIlD0kkrOsUM+S2x8Oks2NNCoQn0ZwG3
	 +W1yHuIfiyEE5XCFUPLg/6KxIJVcG6cl1awbjvAPO0PH5BQXcbLiUUbL1SLJ35iJdAPJK
	 0PE+8uQNlL0KlKYvDvv+QrFo9hfWLVtHYd0LKcNt4ED9wqmV90tK/hsG1IFetaaL2ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpREOaac;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 346EE606A33B;
	Tue,  8 Dec 2026 17:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpREOaac
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57CB81F00936;
	Tue,  8 Dec 2026 17:01:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749292;
	bh=pDf1qKkY62bLsN/gaMSy08lqj7oXDjAYiK4MdiciK+c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EpREOaacR+GjaW0PhIYLPfW/qHWnFhF/7vMznNUQJL8Ow/B8cQSdY29hXIv7Yr3Y6
	 +YavN8ooRlvTUCs0WzYkup1eQmUD5Q193YsM4UgaARbZYrY2B4fmHOQ9676dATzqVw
	 7++55SovU0CfY/ZHa2H9M5QM5wc9tBkotz5cww0z4fLjL00D1niu7N4CVdod1aEHbP
	 aPzUlKLhiJ4cwda0aU6gvIXU0EX9uy/VhE5B8AbWvLV+ZSBi4QU8K9h+AQOQRyd1R4
	 sVjR6ZUzAQ2vV/4wXck6OC2ph6W11r4vc4mSBlN9Zto3y4M6fi0O1DJbs7frh9x+n4
	 xeCmmXW2I5zGA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	Ibrahim Zain <zeroxjacks@gmail.com>
Subject: Re: [PATCH 6.12.y] Backport request: de92fb3fc2bd20ac9ad267af4dfb075b8e792fbc ("usb: gadget: f_tcm: Track BOT command kref")
Date: Tue,  8 Dec 2026 12:01:05 -0500
Message-ID: <2026-12-08-1-daily-reply-0002@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179663633694.1167.1315164612529986188@gmail.com>
References: <179663633694.1167.1315164612529986188@gmail.com>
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

> Please consider picking it up for linux-6.12.y and linux-6.6.y.

Queued for 6.12, 6.6 and 6.1, thanks.

-- 
Thanks,
Sasha
