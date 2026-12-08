Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796702602;
	b=Pto7HxBBeQArCUdbRMjCKkjF2qiEfPJx0+1ToM0phCOqlKq+mM6bWs5HFMxxt+BSpl9k
	 XvJ5nWHPW//rwIVu9YjEH5qp3t7vOmIbJDtvv2fIz1bGngDH1MctoLqnA/XKepJac34Mj
	 4E0NBLiRnQnUa4hQQgju/KIGX2kKoOTPW7q+/WNemNG0S1JNGbS2esdr5o4HyAXyFDiD+
	 fNsyFno/CebCc+nGoChj5H/m8DZGYGFsQrBXnbBOBjgNkIGtOYO8s7vjTZVn0KROgYXKH
	 HMfFcRGvqiNM03w/bn5Ux3CD+nZNOoT4dnUuTbHQDldRm3dUWHFZS9vqPSr8R7B+Tfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796702602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/OBNI02v2WdSQGUg3untCdzptwSosuP+YxI49143Gec=;
	b=Axefn3Lfn1OapuppU+mjr17JXGLc2ZtG/wuHe/xWcabh0h6ZA636dAu8EYTEUr54MLq0
	 NuGTS634vCuK3EuE5vl9Yb7RsUTI87vEKoNu9BiD7rq/ozTv9Y0y6BOzwdFmyP/XcFwkg
	 zPcil79oPOfHoktENe7FcX9+6bK1O5pbbqZhYdoyDPgQG4vZw0sOuvzaY+2wJYa/ni1zj
	 cTa1PTvoRS/FKmOs5GYpKkYS+Pp+jL31F/JaIQhI6PUfxF5iiGeJDw54pGWxzSJ9IRq/v
	 BU2lsr/1gWG9XKk+TRAuYXVDF1NkCH0hCg6gy7kGkmQk2Zme+5Dj7mChcMwYahE/RTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=PHIxZPtG;
	arc=none smtp.remote-ip=209.85.210.228
Received: from mail-pf1-f228.google.com (mail-pf1-f228.google.com [209.85.210.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D83C3606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 04:03:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D83C3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=PHIxZPtG
Received: by mail-pf1-f228.google.com with SMTP id d2e1a72fcca58-8e18dfa8957so1586953b3a.3
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 20:03:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796702601; x=1797307401; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/OBNI02v2WdSQGUg3untCdzptwSosuP+YxI49143Gec=;
        b=PHIxZPtG27puDU7tU+xoX5deMpNwCyhN6rF1n7qfH+8xAae/v1wL2YYsmUdENnvlDs
         BGXL4omWY16KT2TPJcEyRW2I/HmSKrw+QNiVSlgwInTWOkq3tTrWVgqExBB5Kfvv/9SV
         u7TffwpsnVAnWdi3Bmo1ow+CDYOvnLIBbAKUJh/SKN5lVBiU+pSw2lcJxSRqeZ/EBIkr
         azl+QmlUuoeO03yObSrvZ7aIKE9agih6tLxnsn4QGJ51IuJtuSRRE6RmZFwHdzJ9317y
         Qjesq3S5bDx3qtUoYw43SN2YwSz3EazuU/DC3WifUidSXWYTbEKLVKxKObeC7n27DxOO
         eFLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796702601; x=1797307401;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/OBNI02v2WdSQGUg3untCdzptwSosuP+YxI49143Gec=;
        b=KDLQRiRStTR24lAG6Z8MslQg43C/JwD684Hp25+QYXAG7FyDyGS8GJvqM1PKwBCceg
         U44XY1nIjHCoUl2ojh1QpFtHoXHgzBAMx/ajpQnWM7Lplv+E2SK32Af1swT0Vsqf9BSm
         q00r1Gdvtkmcx/t7povHd0PzPrvxOzXaIsEijT0iBDtbKBXGFkgwBRT7Xy7nr+1nS5AX
         bnUWd07vssNJkVRgtaqqnL3wz+x2y7k6YXEOin07DRDvVCBdJfqXxYtCw/tEIAauw0Eo
         FnD4dePRIws8nv84Mh77ZmlGj2EkhwPlD7riZWOL/xOQYGobv8xbijZp8fZYiMC+xizE
         BMZg==
X-Forwarded-Encrypted: i=1; AL+hErFQe81z74EWIiyBvnhqsuNAu4pnoapWea0uZigM9xe4uuBE2+pqFsfcpoXTp5wsW4VNJhWn/xM=@vger.kernel.org
X-Gm-Message-State: AB4q+uErTdw1b5hT91Wjhw9xgfKaaOGFb8i6NhH/ybvjTI4g9u9jB1l0
	udZdmqEwT6UFgzKmeC8FohNSRMxqR6L780ZA+3GUzSLeo+bBH583U9F3hT4OmG1TUOKY7NxVlA4
	9e/63I6xDeYj93SDmkfONC06FnVZbN+Obt31SfPDOzRqqmCXZHqZA
X-Gm-Gg: AZFdTZdq9B+E/y3yPr5NM7Dv6VtKKPwMEHE0+FX6FF3PwX0RpTCqKGIMjxL7vWU9PzC
	epgUzLy1BsXOugzExEqIF/qkUc2oxdjhlWRpp26MLDYt9Zv0y/NzMM3HbdkljpUTFdEdK55+yY7
	vCCdAQ8Z5CtXZ7zyMWcqL+Gp8P/EXDFDv1AHZZX5iw/+8BvPNiLcgGV0owEmF/RbwtvSkbb/iDK
	5RuqlnCkcG7LH7wLwPqLctssF2igMY7Kt2hM1hDYB+S8bKHpE4re60J0LqQ0wFskkB1cuXyNy20
	TqVnRWcwBOboCGgX4elFt1fQWoICYDJYB0GpsnyyZYSjKr4Oaj7F9X+dOQLAdrVGWgTckyivb02
	gPGFioc+J/bZqQJnpszLxyhdYKMM=
X-Received: by 2002:a17:90b:5242:b0:3b5:a3:442c with SMTP id 98e67ed59e1d1-3b5e069791dmr12076802a91.48.1796702601262;
        Mon, 07 Dec 2026 20:03:21 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84f7acefdsm299555a91.2.2026.12.07.20.03.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 20:03:21 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Willem de Bruijn <willemb@google.com>
Cc: netdev-bot+sashiko@kernel.org,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] udp: drop skb extensions before deferring the free of a consumed skb
Date: Mon,  7 Dec 2026 20:03:20 -0800
Message-ID: <8c40a433-901b-4e6a-8852-24202501eb5a@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <willemb.2492d2d4eba8@google.com>
References: <c3d49b69-bd8d-4c34-b02d-60b64d175610@mid.andrii.net> <179608303318.3146.3152537105022972219@kernel.org> <willemb.2492d2d4eba8@google.com>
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

Willem de Bruijn wrote:
> You responded that that is not reproduced. But if it is reachable,
> let's fix this in one go.
>
> Also since the TCP patch is getting a respin. They can go in the
> same series.
>
> Unless there is a smarter way, detecting a frag_list and doing the
> same for those skbs is straightforward loop.

Agreed. I will reproduce the reassembled case and fix the fragments in
the same patch, and post UDP and TCP together as a v2 series by Friday,
11 December.

One catch with the loop, going by the code: a reassembled multicast
datagram reaches each socket as a clone sharing one frag_list, so two
readers could reset the same fragment's extensions at once. Not
deferring an skb with a frag_list avoids that; I will compare both.

Andrii Tereshchenko
