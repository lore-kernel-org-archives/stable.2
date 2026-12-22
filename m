Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962398;
	b=kCt1AB1SYPn5tmAQmfu3seWSVZ5l3fgJj+HKD1medVKR0KegSGInBRN7juSShl6ZQ5zP
	 H+gjwsUYrpPTVN38/2nv8+NYZh47K6hBSIL19ZGqMK8GskAwFRsXZTDUNuegy791q06SQ
	 9vhtup7QI7Ze5jzBYMdyOfCKL9wnjvaFnvJ8QbyO0YVSm2ydxK9WL4UydL+AUJ4JFfW06
	 XKpfrNYYwXYAc1wIBHxIsn99ZkXwsxu1AgJWAy44GNGwXXQlkrxPUf6WcLgIuIlvewFV1
	 xVXtWEO4fiqZksaY9/43VxkaHyGzaqeqKuw3+cHlwkcNYc2DocnB3MTPGTFTeAKEEWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962398;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=62pKgv8N1/hKr5/uKH7oHGJPJKwGW3wkfxGdm9gx9ws=;
	b=3fjEC+ntuzvT3uJipiEvyVrxycKmTlewvxeodODE3PKOc9kdACpv7fqD04IkHmaAAtr/
	 QhC9cp6gWS96bUxjAdOlEGGW88Et7Y8duxmMuMtbJWXyBulr/GmnbPoIXEHM/vgnhjq1+
	 43Nb/w9nds8P5uPgjSVO1WLAwFa+iCEnVxxlJBpJEtvs5vD5bjT/JQTgy4cfmAX7meSP6
	 1xKaFHD2XjNBB9f4F8zxk/XukceZuzOZkvmNaFdQTASrOLQAK40sf48dj+btyuOGM4GrU
	 IwkobAOLBLzAzT3QyLKgTKJ5YrasnUxH3FZVgWArmtGY5Mq1RMldDUrNQIfucnwE18g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="k6/9keJl";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ADFB606A339
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 17:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k6/9keJl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 768611F000DA;
	Tue, 22 Dec 2026 17:59:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962398;
	bh=62pKgv8N1/hKr5/uKH7oHGJPJKwGW3wkfxGdm9gx9ws=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k6/9keJlHvQBsoyu3Kws6NnIgVxoIGI6OitkeA7DbV1x+amwuRRZpWeoliggc4MPQ
	 JAlurUUrAlQxXSXkNYU2NvEPc3M06rkeNZxApNNBqCu/nh/jJ5w99P/KxcBrAh5+Jc
	 Y8zUBma2RzZdMWOMkvaMTAA8xXaWxqQRoivMQnjahRoVirCWWzUQHinTLmoiwcSM8u
	 pfRsG6pL5nJjoXCymc9vD6MK/TQvVKtwOiedw3lTjtJ9QWeGpj6PI/Ep5z59D/9wiu
	 hgf5dTDql5B3hpoorm4mPEoAyH+5Q+8uzLPV8+Ve+1YHbYZAcBFC5KVftlSJtGHqZq
	 fT7HgpRcKOTYA==
From: Sasha Levin <sashal@kernel.org>
To: Mark Bundschuh <mkbund@amazon.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>
Subject: Re: [PATCH 6.6.y 0/3] smb: client: fix out-of-bounds reads in CIFSSMBRead()
Date: Tue, 22 Dec 2026 12:59:42 -0500
Message-ID: <2026-12-22-1-daily-reply-0005@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221155630.185939-1-mkbund@amazon.com>
References: <20261221155630.185939-1-mkbund@amazon.com>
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

On Mon, Dec 21, 2026 at 03:56:34PM +0000, Mark Bundschuh wrote:
> The fixes of the upstream series https://lore.kernel.org/all/20260902104207.1820332-1-diego@bynar.io/,
> in its order.

Queued the series for 6.6, thanks.

-- 
Thanks,
Sasha
