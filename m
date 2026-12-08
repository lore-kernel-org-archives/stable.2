Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749317;
	b=4trKyG9ZQwQMVdKjr+wVvj1buLHIU8HuhryJWZmC7jxZs92eyXxYupVVwvXR4wiwD8tG
	 tvllWCfm0UaoXKzIKqYEzVxWDMzOqpJJ4Aa81QSks78/kvJzewi9FoRHBx3aSrYWjDddN
	 8MyywYPqsQpgtQXoJ5pluWHg3hKcadkHTd9geJIleW2RuGC9Gv3cKWgQetPh5GiCqK9lB
	 EGTkcSasVka29IEE+AjnlWeQ4WiEIURl7jBcN0MHtB4koiu1Xyt7mTrkPgtaNygJbuhIv
	 Xhg4AY+Ek38YIhsA0/EcOsFyAYQeFXQwYnkU+krgPLp/tva5LVXpTl3y7FXeViGHKIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749317;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=89mWDhQVOsezJ36piqrJsca8zs/P9W/+TAVAV8AzSwQ=;
	b=E+jC+hjMc0hD2cLBivqq7uW5+AXjXa8ll5l3vgagYixzKrml9WAPDxHpqyuvPRdW0PEF
	 9iyN4vaosCf1wl54Akllp+nOQPmHgmw1ZBU7CdEQj7UIfukE8B+WODJtqSdiJofAzKsoH
	 V4v5v1lGNrLUcMGkM97SdwVl9zwPGVAa7IGvL6WXj31ETLhyQh6bFWl4Ko1sYhpP1LjqE
	 aSD8lfBbaQfC5f5FDq4W5MQOV59vL42ak8r3TPXUEBmI1BmYSiRh2GidQQ+3LOxI8J11m
	 2x8GY08ASQB9DVbgp+qFqrG8nqnSdRE7mb2ZziWtvR5m2F/qZm/BTpf2HaegI9VFf6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qowo9tRa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 722F3606A330;
	Tue,  8 Dec 2026 17:01:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qowo9tRa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FC0F1F00A06;
	Tue,  8 Dec 2026 17:01:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749317;
	bh=89mWDhQVOsezJ36piqrJsca8zs/P9W/+TAVAV8AzSwQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qowo9tRagRc01sIDGqtvzmod0KxzJNzitbjbNdawcWGbHUDFCHbYpJK7pgEBzn2tg
	 AnNX0edRFsXW/wPTSGZCYnztwfisYROD2IgwC45b3duxPA26tskWGj+986kxR6bnj1
	 soTOJeOT+Gd6oBwD7AWwAhTNtNMgSm4bZuxzTzCShpeuBZWXwfaqYEG/M3RWzhfnE9
	 r6LN4toOldSSMwDNk/Lqwa0rUWvyjaWKshfeG5EqopAaVsssLgm/a2NjE5PhumV9l2
	 aiykbCpmGzSrPOCpKqoWv55qyF2XrwgDqUwg79iqiZ5joNwPxOkfxmKVspRwnVxfh/
	 XYuzzaSVCnRpg==
From: Sasha Levin <sashal@kernel.org>
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: Sasha Levin <sashal@kernel.org>,
	amd-gfx@lists.freedesktop.org,
	stable@vger.kernel.org,
	regressions@lists.linux.dev,
	Jeroen Beerstra <jeroen@beerstra.org>
Subject: Re: [REGRESSION] Suspected amdgpu graphics regression on Ryzen 9 7950X since 6.18.58
Date: Tue,  8 Dec 2026 12:01:27 -0500
Message-ID: <2026-12-08-1-daily-reply-0024@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <47B92250-6DD8-43ED-9822-DC5F514189A7@beerstra.org>
References: <47B92250-6DD8-43ED-9822-DC5F514189A7@beerstra.org>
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

>> hmmm, a xfs commits is a bit odd, but definitely possible. Just to be
>> sure: could you first verify if latest 6.18.y is still affected and if
>> reverting that commits there fixes the problem

A note on the bisect result:
4b963fddf470 ("xfs: factor out xfs_attr3_leaf_init")
only adds a function and its prototype, and nothing calls it at that
point, so a kernel built at that step behaves like its parent. The
first caller is the next commit,
7ea3850b9ce0 ("xfs: close crash window in attr dabtree inactivation").

So the bisect most likely went wrong at a step where the lockup didn't
show up reliably. Could you test the parent of
4b963fddf470 ("xfs: factor out xfs_attr3_leaf_init")
and
7ea3850b9ce0 ("xfs: close crash window in attr dabtree inactivation")
several times each? If the lockup follows the second one, please add
linux-xfs to Cc.

-- 
Thanks,
Sasha
