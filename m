Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796702680;
	b=1f2d4loiGrfhDGUB/BhtWk+U/bVkXKRefYHQjg+lqlK53PeCp5pgGBBNCqK6g4bHfV24
	 Ps/maQPAA2hVZo6s7PvYlJSYSy41rX1sFcbx8J+hyRdbRtU1+GXnY1JOySSnhmbFtOoir
	 Is4qCYaWVgj1fpqZFBbDUXfbw4uJhX5GAho1J9l5XQqzvSHz2GjRv3Lz0fvMAxaQeNE96
	 1w78uSu+mW5xYWxj+hbcBjh1OIlX0kFzoGb7/JVuEtfnSqtxfmBvrd7KflcgIlFCLOKWh
	 5YVDlYJO2soeaK79NdUI6SxOGE6HGJGQY/O74//FVvurJo5sLRKBZAjFOHVa5nFHtjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796702680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GTmiVhL6gx0WE/glL005vC7Y+8nW8cNU7M2G3VamQB4=;
	b=x0d/wPOjqo+OIpYg7js8M/BXAVg5gw6Ht4lCdoOdOVpYsvrm3euojfHxRPQQHxZ67WoL
	 dBwWSMbQTJsBrMTXVjy9JLwMgzRX71YL0Tcf62AUGmMYYWHPJrJK4ynsHRMpKJCVueOQj
	 /xfOM7xhm0URd9pu3/jtioSc+5FX3uHd1kRYPc9Hfb0Vbc/MzKl/tgR5ZmEcf7amPKlGY
	 OU51BFZ0xVmwRf/8S88umBxOY2beZpIUuOwwwnr0xvYHgS8lWINj1pRScGDlRuKhNWWnl
	 nrcP/rD1XRdIXy+CTkvZXqVXqEq7astHFo/ST3LPGeVMeI13PSJdIHPnBdLrdCyCyDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=WgMQhoGL;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F4D606A33F
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 04:04:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8F4D606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=WgMQhoGL
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so1806767a91.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 20:04:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796702679; x=1797307479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GTmiVhL6gx0WE/glL005vC7Y+8nW8cNU7M2G3VamQB4=;
        b=WgMQhoGL3u2hsmQQyPpoky9xbkaMZnNfsghHb0HnHtVnqnGO6ptj7QzrkErLft4d7Z
         qNP6HUn7fw7BxHQfVoVNYHCx+pH/WEtKMnacPu69FiMx/+yMZnGWxc40yOKtXol94ZTT
         4SVYAStltfcMYwv1x3Znsb0SkcOWl0FcoHWDPeosYty6fQ2qDFZuKUHOodAGclv+JtnJ
         mmvr2dQ1+rej5Z0dwG2cHmTg+g208JLK24jFj/a60fQJeqaYqTRQxBut4b4qRKuhQW8v
         iIXBAPPjjQ+xZSPronvHZUWiR70KK8knaXdx5rsML6nW+Z051afgNB+EKJTw4Qpmo06Q
         7log==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796702679; x=1797307479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GTmiVhL6gx0WE/glL005vC7Y+8nW8cNU7M2G3VamQB4=;
        b=xRtCGXOVlEaLilx443YuIOBMJLjiGtGd+Tb/PhbGOuuYZ/t+9pMl13gu2cUvoER0Rw
         VgwkMiIQg3HgTpEjAAZS1p1bO2wmGOgwDQm5Ap/gPWR5gNys+SP/XMyLXS/0tD7rpVuV
         jPIu8PrXSIR9TuaRbC9iEQiq7quM+8LvA3d1wevaqVY3wRBqdCQ8xY+QKxKpQ1xoLWYS
         9D8CqISq12GS+j2VuPpd4g37PVa5SRbY6cPrtU7S6u2t7rDXPz3qN3ne/hs95L1R/Lo/
         uVHsLvpqUCFLA0/E92YFb7igMrtUUzydNUTp7JEnnRi320hU6oJttqvRLq2rTqxzRe0s
         vXow==
X-Forwarded-Encrypted: i=1; AL+hErHpLDl42tMcZkbWnuhbqdQVhTFbbTb63PG9lhDHtpG3x9QSlgyUGopKQcSQU9XS5tNncKsOE6M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoS3Ks9HW0ZvO16t9curUmIHjA0peEwjVxWW3moLYjVtdApJFO
	LdZvGl5ebfcbgzILIdhXQOafXCPXns4+8+g8CDDTpMXivE27xGwIuG/3imQO03j1eEgO+Ri6ewZ
	OU25ZS+zhwiJTgp4iek+tbHT077XxCm7RjAXby4M4kd5jwXtORoNc
X-Gm-Gg: AZFdTZcYD1yK0vQc/MOC6i2sS5i1s9wTyVVFNUd8vSv7W2V/3JqX6AgBDyR5iPNH2Hf
	pyNo7Oji32y5gwRNpHVSryWMH/sYtnAchpxORVlYFcr6iu+OQXeZk7RY6WRHF3gMiswYKktCWhJ
	RzWNPm7/IK4jCmxfuWS9pwZrKkM20qFEObKw8BUX1ddmxf3f4g9Y4CfgCl/h4Lewz4vHpM8empc
	0eP5xBRshHbmavS48jZBYMRiveHbJiSBgThRxUAKVFO3xM5+WK5Khv11TeL414B8Z+Itn0rS9l1
	FgckCLYOUyXNfYI4XLE1kdmhZjLYEA60HcUhAClGtbX6EJ+y40Wpo5/oARpo3bMuST+Rp/m2IdK
	IurR99mg/b5HEReUT1f/bPwpSN6c=
X-Received: by 2002:a17:90b:274b:b0:3b4:d22:85fa with SMTP id 98e67ed59e1d1-3b5e0600e4dmr10251566a91.14.1796702679122;
        Mon, 07 Dec 2026 20:04:39 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bd56ca9sm1017089a91.6.2026.12.07.20.04.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 20:04:39 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: netdev-bot+sashiko@kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Matthieu Baerts <matttbe@kernel.org>,
	Mat Martineau <martineau@kernel.org>,
	Geliang Tang <geliang@kernel.org>,
	Florian Westphal <fw@strlen.de>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] tcp: drop skb extensions before queueing a received skb
Date: Mon,  7 Dec 2026 20:04:37 -0800
Message-ID: <c429e697-0c44-4dc6-84d3-39f20fbdec6e@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20744b6a-6df2-4a80-b9ef-8c9f0cccc50b@mid.andrii.net>
References: <bd169df0-f88c-417b-91aa-c9b0f11a28b8@mid.andrii.net> <179608651264.3146.13590410168903598099@kernel.org> <20744b6a-6df2-4a80-b9ef-8c9f0cccc50b@mid.andrii.net>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

The v2 moves to Friday, 11 December. Willem de Bruijn asked on the UDP
thread for the UDP and TCP fixes to go as one series, with the
fragments on a reassembled skb's frag_list fixed too; this patch misses
them as well:
https://lore.kernel.org/netdev/willemb.2492d2d4eba8@google.com/

Andrii Tereshchenko
