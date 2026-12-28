Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798431917;
	b=MGBZh0FhJSNP67mzgmXTTklE1w+oNnXeBc5yb8p4++6S2vXGZTtkJwxkuP8lmQStWZ4+
	 JjRgl8qhbnN3f57OxhkM/yGw1ALZjUqTiAQCXSu9RvhIgBdurJ01Ocaq3R7CU5/USDUNM
	 qA4QH9Dly+Bdi8C25rhV4mhTTqudzxCUfDkTX2l/PY38ksA+8Him3K+te8vLUwsdr9BxA
	 rTUXA+7chvb/jC7nHyWz29stUq679MLCcVTM1CxxMF+FkiNb/DWH0zNR35Nhl+LJDAGqi
	 OiQTJXgcOMjD2AKW/Vnlml+eTWHz+BX/Toiz68fNG2Y4SLw3I/y4RIxpnyDfwwuk8qQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798431917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=ooFJnV+q4FoyoCQwv7R7+fAJmcGJrUImrVxRtCS++cA=;
	b=Ia2U5Yultk7MUQ45xHgjv465Fd68Qe1KR7HX4evgfm2PuEtbXyrVYSO/1Jj6URB+1WKu
	 xhmjLr6vIEVuRuWr02qaulyofvjDSCgQXzctiPMwfCyX3N2V4vg6Jd0qST65v2pGsuUl3
	 Mu6/JvlT8sy1ybN/3baIaCIcef16hJnsqxsRkHlGKaWHugJWout+QyBnyoBuJEW7duI9E
	 GQQb1raajzrFwd4LdO5ybNBWp/wHCB1B81nrAqvik3FjH9VfaVaumaMbsm9Ady1ly7mID
	 F9p5jkfQDRdyCzhIDoOZXxBJCdhOrtG2Qzn8Sna/rtPyKawHuXCK8esxwfkwMHbkK1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DS1BMFxH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8BE7606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 04:25:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8BE7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DS1BMFxH
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-68081eb31cfso3670865d50.0
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 20:25:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798431916; cv=none;
        d=google.com; s=arc-20260327;
        b=adlbKlDIQlytPACO24miQtd0cFTXlmea9Hnk47afuvNaedwjtoIDBjJha33UejoBYm
         J2R5xvlaVsPMwAW0y/2ibhMNFlT1s+j4CZDIBLFt7XV/MaF6KJEBqN/K7LzxX/4mBOgz
         O0NEzh3GzI6mGZ/zh5rRbun9npmSdv6iMzIyWJnTrfsmc8NW9MZAPHp4SMRbJZJCpCfe
         0H+ewnMJ+5vkEM+EOc9EUW3p9NN3gwzPMxd1zVMZC7UHQu0N7XuL5dhTaiJfA5Gn32ls
         TMFcIpfDgY54LWLg9aLj2SfCe0+m8ja+I15VlHpMJDVsk/hbZiYUl00rDKZWJ13CoRYh
         TayA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=ooFJnV+q4FoyoCQwv7R7+fAJmcGJrUImrVxRtCS++cA=;
        fh=tj16uX3j0NcfIASDEtCap3iP8pkZHVdUfEuG2pWuBYE=;
        b=TQOaVTCZ8cTUyudpWA334ulbm8DRPzoVKNKSCMKVdD6FmQ4LL/30hNekXyC+ZLD28i
         8D7H/AxYVaqVuoxtHdhW1bgQCaN1q/EA/I2oo+JV5lw8DQg4HfsmTrpKajvxLdIMdDBn
         eU+lW53duzR3FyHohavlZAXzXMiN7rqlUDnlEbvjjiofliDF8RS/VGChComHXzk1xtpS
         fywOY0xQp0HQIN0imGoRNVxIPzmRKePfXEEihw3KaNvETbcdXLIN8jwUZf4zPq2f1Wj2
         CadumhtzptLq4D6Di/wf+NIQNsVcxmQbhVVAUD8LsxPfMmG1ySSGM0temuRK5JRUTYZy
         MJyA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798431916; x=1799036716; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ooFJnV+q4FoyoCQwv7R7+fAJmcGJrUImrVxRtCS++cA=;
        b=DS1BMFxHOtqJZ4l8Mh1TyhQ+3A+dSPRKS9dvfVOPdmHUkHkfGpte+c1CufZ2PeYuXp
         1GNDtC2ZDuQNdmMxjZq5cBUGcMI5c8/+H92VHR9ctIZkfwV5qCpJUh/HWHGLDEfIU08T
         1uuVQgWjLs4+wE46MwwdnsJKY1TnBncI/Bd9DBpL8VV3+L7sV9tT9rKqSrMd+QUEXuIi
         abKYa5yeXB1LjDbIuasTTGQd27DPrmwznHOgVQQTNrebHydrmol4Dvz2BLOvCUa082Yh
         YP1q7ZtdKEXQtMQMyEOunykej45kioBOUpib2XmbNEerX5tt1UZl9bcwiMSGJUg3gOrP
         GkSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798431916; x=1799036716;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ooFJnV+q4FoyoCQwv7R7+fAJmcGJrUImrVxRtCS++cA=;
        b=jlBaVTpSwa5wcmz9hs80r88j5ZIoTiPRSyomc2EnNG0dX4B6n4IM8jJ+zbib9FLThw
         CAwm0MeGzUgNERVCY3iQtqkQnuAA7hITB93pXokxjuCamnEntnPLiFOh78ZmQL4ZWcmb
         W7ZFXJgAvb6keUe0dsK06DvWo5YrpejJQarzNpiVSCzlJavrjNO+QuhCpkYkho4tkHCn
         CB8opPQ4RooXN2bEMA+ts20oMa1rBz5SjXaCCybpAUvqx6LfNIDb7+4S+9OGgNbnmsv4
         Qp+lrsHHEs4SIeEpcKVENN6gGHFVy40gB7QjYgeBzfJ0rAtscajs+kumzu+ID8axDywd
         NYaw==
X-Forwarded-Encrypted: i=1; AL+hErEPVVcywRaSWtv6ViwOfbSxsuGtZqKVmxOjuf4kX/qJQrCSzh8ltkR5zEmUzrrjO00wzikO0EY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHl81QCW4zyZN0VfURQUG1qw+xuGsuve2tkUY8AaaiPQy1T1/HF
	Bt00nR5MQB5HR9vX0EhcULAYmZIGo40gzguyTcUqk6Jj9r1UZPG/KcCVL9NI+tCEFj0E3WaA9M1
	7BQB70nX6pjPvlyUUm+aA7dW9IwTsGCY=
X-Gm-Gg: AZFdTZdXG/bQb6bT/DZDvjYPWANb4KhAy0CKmmTh97JdAP9WkOuroHIGg+ahrcWKtcs
	0c3SMFF5OFr7IVWtqam1xw6LdcyzUFqXgI9bbrry9kEIhEXIW9niD8FjXSJG4qoy0hVsGxzmXDd
	xmqDZBaWus3083KNRCHnvyEP0qwc7vwS9uLskGHeWJQampPbbr3Ovi/32q9nLR88wrFyBoAQiuZ
	4Zx39Jp8PeDkBNcMxA+J5wYNXvTwgPu0shQnR3/hHX9Q5Ve5LuPwPdUwZj7x1pPJK/FK1GXZ/92
	ftsXOm10jhz9YZvIQnHit2aQ3y+rGf4nv1ZCYoS9MqCJuIpM5G+u0KbNnOpJIQJTcH7Hhet2hWI
	+u8Mk8xTIqAqTTCKrgPGABRkS5sfRI/23Z3DZSxOuyzw/cL9r+dOJ4vXaYAORMJQBZAPcGH2vr/
	Pww2O5SiM2Uqy2JAq5mtd1BUE2xFOTk3VxR7zrUmjTQMAXPvfbuCu5O1LcxWfwdrMgD20HvqOtD
	DgxmBwpVnCx0OZtyxvJkKVKhRYUvBORgLp5OuWlogQ=
X-Received: by 2002:a05:690e:a43:b0:682:565d:f584 with SMTP id
 956f58d0204a3-682565dfd5amr1026162d50.95.1798431915534; Sun, 27 Dec 2026
 20:25:15 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 05:25:14 +0100
In-Reply-To: <179828493221.3287.13577670663713795617@kernel.org>
References: <179828446712.377.14245712116673847307.ovpn-tcp-ulp-v1@b4> <179828493221.3287.13577670663713795617@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Mon, 28 Dec 2026 05:25:14 +0100
X-Gm-Features: Aa3M54porLGR-hpOUokpvUStOv9_WETTPYkJUhQ-tbkCQ21fMz7ZUmZnMBVO70U
Message-ID: <CALa7h7G4EGGL-VdRORkyUebHD=jb7Qm_yBCUUNr6d0x-5XXupQ@mail.gmail.com>
Subject: Re: [PATCH net] ovpn: disallow TCP ULP stacking on ovpn sockets
To: netdev-bot+sinfo@kernel.org, Bin Luo <luob87709@gmail.com>, 
	Antonio Quartulli <antonio@openvpn.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Neal Cardwell <ncardwell@google.com>, Ralf Lici <ralf@mandelbit.com>, 
	Sabrina Dubroca <sd@queasysnail.net>, Kuniyuki Iwashima <kuniyu@google.com>, Simon Horman <horms@kernel.org>, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This issue was found through static analysis and manual code review of
ovpn's sk->sk_prot swap/restore lifecycle against TCP ULPs.

It was reproduced at runtime on v7.4-rc4 in a KVM guest over loopback
by attaching an established TCP socket to an ovpn peer, installing kTLS
via setsockopt(SOL_TCP, TCP_ULP, "tls") with TLS_TX/TLS_RX keys,
sending a payload with MSG_MORE to leave an open TLS TX record,
deleting the peer via OVPN_CMD_PEER_DEL (which restores sk->sk_prot to
tcp_prot), and closing the socket.

This bypasses tls_sk_proto_close(), leaks tls_context, and reliably
triggers WARN_ON_ONCE(sk->sk_forward_alloc) in inet_sock_destruct():

  ovpn0: deleting peer with id 1, reason 1
  ------------[ cut here ]------------
  WARNING: net/ipv4/af_inet.c:162 at inet_sock_destruct+0x5d8/0x7e0,
CPU#0: ovpn_tls_qa/95
  Modules linked in: ovpn
  RIP: 0010:inet_sock_destruct+0x5d8/0x7e0
  Call Trace:
   <IRQ>
   __sk_destruct+0x76/0x6d0
   tcp_v4_rcv+0x333b/0x3d00
   ...

With the patch applied, both stacking orders (ovpn->kTLS and
kTLS->ovpn) and concurrent attach vs setsockopt(TCP_ULP) races are
rejected, and closing the socket produces no warnings.

Thanks,
Bin
