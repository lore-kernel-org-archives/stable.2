Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413807;
	b=odLohY6vA0KpBbYwbtj/M+wniayJPwz9aDxIGI+2Z1PuTBPobKG6iDYOa2cf2GuMowBa
	 qkWJACiJHKOVUaI1ouNH7XjcHpmu3UaXYBcM27mbQMF/uWrXGsYi45yNK6Xt9I6IIC0+D
	 +LuJbPmcvyA3wvvEuTg1LVhXWEQELtwvar2+Y3udD/UOspDOc+aH7BL7AF5vG+qqoR/ZP
	 qTFJ8WVzr0LWW+BHj3XVpy95AEHCkbVJHgQjH0kabVatxcdc2TbkAZWBTViy9R5PEztDm
	 9+0VAYEVL03Y82+sdn5ZWovHW7r7yjec9v3XXCZbP2y2gDXhcMx7qxs089ke4ZOgixg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413807;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ByHobRkXwx7f8IBMQIUJtMH6WTp/anPmw4fpBmSrWnI=;
	b=EJ3MarYYsq7vIQb6Uh04Zf9b3Y92vMuPPvFC+3JcXAOWfo2z14m2rG3pFLfRfMv/5z85
	 gqhEDaLbqg1W70deQgaMmfbDgZag01wg0wq01cADeo+/WBvwRlMkC6u0gL5ZcZCGqbWSJ
	 +L1toOvH/OULuHZN1zp8egK3u3n268fb80BUStU14M1QThtgYJSAgrTOyuuKM4uNTu+CW
	 Nkg4hlzwNj1mhjENhfXipZN+ZXfgfq/dI3fcDmzZ79+JAkU5JrRIIrUisqKVPk7zti47y
	 9sMGn4sXjMilklLn6qcIu2kkx3llLYecCKIFCyNaMKA5a/5l9p7pdYEo6EWivN/nD9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jBj6/zcf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A836606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 19:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jBj6/zcf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7DAE1F00936;
	Fri,  4 Dec 2026 19:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413806;
	bh=ByHobRkXwx7f8IBMQIUJtMH6WTp/anPmw4fpBmSrWnI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jBj6/zcf29X6/bwRFK059g61DJ+kZrTBqN2763hiP8VHaAnVbhm6tCKnuQdg08MPA
	 4eChmAsnK3qkLWzYM0IEAccuh+oP37rThLU1vmVoi70ruMxZhkAZ5fVAO691Fighrt
	 CoPd6NE9iZzHOgV46N8iSiBP+xQHYGG2sQp4m0dDP5oakEam6zv9Sz6jOvUc9sXmfK
	 Qx8XtEvB85kb+/fzSKnyKBLxcVj+JX0oMW9A9N//bJc2Q5+Kv9Nr8S3L850FIlSbny
	 BZs/swod/tRivmS7s3TNAKo5SsovFsYG6DR9SE2nOriLrts/vgselXb/tVibdey6S+
	 idNF3P49KnYBQ==
From: Sasha Levin <sashal@kernel.org>
To: Wentao Guan <guanwentao@uniontech.com>
Cc: Sasha Levin <sashal@kernel.org>,
	gregkh@linuxfoundation.org,
	stable@vger.kernel.org,
	davydov-max@yandex-team.ru,
	wutengda2@huawei.com,
	Jiri Olsa <jolsa@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>
Subject: Re: [PATCH 6.6.y 1/2] bpf: Add link_info support for uprobe multi link
Date: Fri,  4 Dec 2026 14:49:47 -0500
Message-ID: <2026-12-04-1-daily-reply-0007@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <BE8759F583DA1441+20261203154947.2425177-2-guanwentao@uniontech.com>
References: <BE8759F583DA1441+20261203154947.2425177-2-guanwentao@uniontech.com>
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

> Closes: https://lore.kernel.org/all/1e035d4c-3eb0-402c-afaf-ff0affb9a5e6@yandex-team.ru/

Queued both patches for 6.6, thanks.

-- 
Thanks,
Sasha
