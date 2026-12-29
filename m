Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798586205;
	b=eXQXazZm3ZKHRviKdPMuVO0nBXnMu9cY9DFqV+kFWVb49EVJW6uutsJjljsyeUPHWUBf
	 sNioQhblskOk62TjfJZX4K2fgrrgE1cjH/2ODyBAE9qwZVFayl2iq6C9tArjK+hlzchOd
	 H8O/7pFW+NalhssINvy8Q6U/li+sNoJZnSVXrsl8QG3ur0oFcGLSldr2dcf5Dtlth82c5
	 ljkBEKZVSw4bb0OQwN3LWzbH5goJOd0eSdprj7ffN852eFK0V71yWJgKFVvlrTb8/1PK/
	 kLNsbDUxpjnRCD61f60M0MAh3ruf+TPSfWZiuWz2iXNx/6W/IzAjeO6VDYZc2U6GvRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586205;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=92x5PdLROYgmoUn4Bs3AtSTv1lnDUWq8vee8c7lh9CA=;
	b=AzA/nmFTL+5nv3PnuN/aiKsNTNNbIby5v0jzlHFOLAzIj2u1OGOsD+Rxheyh985zRLLA
	 P8u2Vfrl0HvdFj0XrPV2g/wY3O6p/TWk4J/AXvO7lNkHdagN1iFh8e4rdIn8+yys/xqmz
	 YY4ZckX8AazoHhf97OsVwH2lc/HR7F95PQYPWFp0rgKibAnUapIftWp9ORydS37+SuLtS
	 dFbn9FEvcw0pAZTxptfW9baI9HcL45t5AjkYp3ZxKkzTUPtKNIuoT0migluvzJ9qZINzG
	 NLfgH6xhp/QkFr5GiOcEdyrPywp6ABj9nHsR9cW3kbv+gpZx7AHpRexr1KH3TIEnmqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nU0ykQ+S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00900606A31F;
	Tue, 29 Dec 2026 23:16:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nU0ykQ+S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31BCB1F000D9;
	Tue, 29 Dec 2026 23:16:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798586204;
	bh=92x5PdLROYgmoUn4Bs3AtSTv1lnDUWq8vee8c7lh9CA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=nU0ykQ+SZSwRqZsEdp8STYXZ9N/ZvuVqDlKP6Hfcd1eaqmlzfuGALDN1xXbemU3vy
	 9l87atk/flh/wgv4lAQgUvxxySO8IXFaicizwh4T41aVkeeOiT7fjArdD0w+uF5B/g
	 aU8xiCnBZAP5RFozoW6Lti6NX+bKg0gl9QydwNAh+5O2NRjMijXUMy4Wu5hWxPYSlT
	 XVy/sYeN6bfM+bmaq4zMvWOmguscqqiH2XWSGTA5dlpa/UOm2Ajy4TcqrteiV/774/
	 XWJi6V3NOteAufcgMsZQFPFUSeZv2nbO+lB4su2lQ1zg0p7tTNKw9PcIqmyVS+ccf+
	 h8HnUTOp3Kixg==
Date: Tue, 29 Dec 2026 15:16:43 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Runyu Xiao <runyu.xiao@seu.edu.cn>
Cc: Elad Nachman <eladv6@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Vadym Kochan
 <vadym.kochan@plvision.eu>, Serhiy Boiko <serhiy.boiko@plvision.eu>, Taras
 Chornyi <taras.chornyi@plvision.eu>, Andrii Savka
 <andrii.savka@plvision.eu>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Jianhao Xu <jianhao.xu@seu.edu.cn>,
 stable@vger.kernel.org
Subject: Re: [PATCH net] net: marvell: prestera: Protect sw->event_handlers
 updates with a mutex
Message-ID: <20261229151643.2bcba958@kernel.org>
In-Reply-To: <20261220103419.4086464-1-runyu.xiao@seu.edu.cn>
References: <20261220103419.4086464-1-runyu.xiao@seu.edu.cn>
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

On Sun, 20 Dec 2026 19:34:19 +0900 Runyu Xiao wrote:
> __find_event_handler() traverses sw->event_handlers with the 3-argument
> list_for_each_entry_rcu(). While prestera_find_event_handler() holds
> rcu_read_lock(), prestera_hw_event_handler_register() and
> prestera_hw_event_handler_unregister() call __find_event_handler() and
> mutate sw->event_handlers without rcu_read_lock() or any updater lock,
> triggering a suspicious RCU usage warning under CONFIG_PROVE_RCU_LIST.
> 
> Add sw->event_handlers_lock to serialize event handler registration and
> unregistration, and pass lockdep_is_held(&sw->event_handlers_lock) to
> list_for_each_entry_rcu() in __find_event_handler().

Looks like the callers are already in probe / remove context.
you dont need another lock
-- 
pw-bot: cr
pv-bot: slop
