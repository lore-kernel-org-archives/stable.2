Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598419;
	b=HC9tggeX4+ol7JgZxcB6sNoorCXR7F2AtONGvmbgoJYNy6O8uvEJxUQ4rFML9UDGhW/t
	 J+KxkR2ORPeZ7WEgFE3shk6Ti9kSO7voMS1Tu/qJYvrTH+u3PdV+etq13ZDuvkTTaR5rY
	 wVOH60kfuHtwG1vaURtPXw6SMQ2DEEeyj9vwKe8eJtXizheI98xp1zi636qzV1IblocTA
	 LldKUkxekEgy2lquY7qlyowwp5WNYaLrDUT80GiQ24v7qrb1uMn9fyl1qmkhMzFFjzRqd
	 9kY7UASSjm3cKC2N19GBToqU5keS1Rb2Aj3WTavGuGBCBjhShs7qdFEnRuOObdoCR6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598419;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1HBdrMEI4/AnTPJqZePxfZ3xbxMGI06Ti2cXH42m25U=;
	b=jh0jCY753JTe3erqnmKnFvMoqqScB53SM/y69EkLntxyUDlRBpN1tdDWgn9UVIUVfMP4
	 vj5GmCMEYWfU45Ewex4MXhsh0cKeNSHXm8abQ94OkUhUkk5lwaqVhbTw0DIONu4bQ/bRx
	 GV9N+K3GIDNq5DqTrJ+2mYOHujxiOdw9GKIFz+IPdJbYnmjsc3wNdGB3CbwfDw/SycUII
	 EeBpaCwYLiqnR0OFJcXC210djmiV3/JtFygMPV7qKdIhKWASOHX3vNKyOtXDfRJbaO2wf
	 XUnLsOHtqsVeMlDk83fYB0vxYKVx/BeeoSdk4J/SSWsW+Dacl9vujpHYHGZp0pc9bGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omZIzJOw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FDE606A6A6
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:53:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omZIzJOw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C46B1F000E4;
	Fri, 18 Dec 2026 12:53:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598419;
	bh=1HBdrMEI4/AnTPJqZePxfZ3xbxMGI06Ti2cXH42m25U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=omZIzJOwgLTm7lIMA9sMeivzRzsb4jQs6kFHHqLyL0boOL/J+B7/RaIxc+apnsXEU
	 ORxvsau4lq5wKy0t/k64HGkdHOqMkG8yDF67DogMs/pf85lltwwERblgSX2aJxDVJF
	 i8lqcyNa0QqsZ7fNMlLqOGfSerL7eF0r7ZyZgwkcSXPeySam4zhbejfWcN2cyCZYQQ
	 sKgVAtjH08HsK/xDx5PwfHlzo7T95gXA47962CO866VbKkt+JNYhSCcKOk7IMVER9J
	 F1Ccmjhg6lj/z2pTHFAETaxqpbzb8YY7FbbxXbedt9WKoubAipqvh6OeY6sXhabEVv
	 9uEJOAtXBqCPw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Mahdi Yari <m.yary16@gmail.com>
Subject: Re: [PATCH 6.6.y] usbnet: don't lose rx mode updates that arrive during set_rx_mode()
Date: Fri, 18 Dec 2026 07:52:53 -0500
Message-ID: <2026-12-17-1-daily-reply-0035@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215183644.1390250-1-m.yary16@gmail.com>
References: <20261215183644.1390250-1-m.yary16@gmail.com>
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

> [PATCH 6.6.y] usbnet: don't lose rx mode updates that arrive during set_rx_mode()

Queued for 6.6, thanks.

-- 
Thanks,
Sasha
