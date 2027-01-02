Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798885469;
	b=Y6tErRxqEuDIHAnwTqOxM7r8BmqD0XM/9LpcMKbvhlfiHZdSzTrILO1IfCfAmkwX7eYu
	 5/ExuXUFIjWYHOmG2rxzRwE9uvDMhjXBXsgYCH6xsoMnOEdaBIVxPM0BXY/m9cU+X5xYL
	 1LB61i9HAZ6N3WbMemCIAWb9mwnrOH65tB1hipY73qAlDMK41wgQc5QO8oIzkXOQ6YAIs
	 N0vNGtHNpg1dtpRHz+BWnwNX1D6oMEfVjdob+rKDBuiv23pFSQtiP+T2/y2JaEEv1cGYk
	 c0KAn5iZpQHgdcW4edo/szy4HlKHoOdd6nPcvrLqH8rSWKNXzAZpJT/hBiV7RIja/bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798885469;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=WFI/5mqYw6Slb+u+UXdEm+q16rwUUANXbcWNVe11jhM=;
	b=oDoJeYuY7FC/SMXOtBbGDKDudAWHGKoDqJCBy4f6jaM58ne2T11gWabr2jB0to7NU09p
	 qpuXOtmoBhxhfB00+9LnAkrI4tnLSttk7nJpeHHCtJ/5RRVVO6STtm3nsD6nx+Ow58Lht
	 yqo++C6LRf3kscXFrflmnanUGilN8xp1QX4VlRsNM8AmJyojjTCjoytOgkmTgvMhKdBu1
	 8cu8Q5HbDMem3dL6l3uiKxEFuayYtruv6S3ljlWeP7RgxK2iQdT0pkbM1YgjgfvVBzbo8
	 YU9eRf5KmadafDnAXfsVLzg7jXV8ycN0SRKSGSgXjf6m3LrUftMb1wh3WdzbIJb8tMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=hRBEkgDU;
	arc=none smtp.remote-ip=195.10.208.61
Received: from mout-b-201.mailbox.org (mout-b-201.mailbox.org [195.10.208.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 051A4606A31F;
	Sat,  2 Jan 2027 10:24:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 051A4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=hRBEkgDU
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-201.mailbox.org (Postfix) with ESMTPS id 4k1cHD4NPKzLmgn;
	Sat, 02 Jan 2027 11:24:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1798885464;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WFI/5mqYw6Slb+u+UXdEm+q16rwUUANXbcWNVe11jhM=;
	b=hRBEkgDUKW4IzWAiWpAMb5O3LcDaax4Uyr7e5BKbTdEo5PoopFza8WbGviJ5+PQ5ectjlh
	++q6Dxrrq5eNLZbaKjYM05PzhrCcno3jaNI4mnRtskCf2JMEqGIHMgGmNKVJFwX2xLzh2G
	ddogYZNDsWz0QtCgb/Wu6Q6ryeHjoh8MIjjwuDWBKg51fIHYdzsB23O5TGs8N9lDGO7XGI
	YkHH38/ksmcFMZbpwPA7kzOfMnafsIgJCj5eZxgyczLszjiReMDe0EHazwi3eEy8LzH2mO
	uEFrQEHkNgmsObpib6obTpq/1eR17xowlv8XwBo/Pl1Vo/OkRuUEtIiUYAc/Cw==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: Ahmad AG <ahmadag1001@gmail.com>
Cc: Antonio Quartulli <antonio@openvpn.net>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	openvpn-devel@lists.sourceforge.net,
	stable@vger.kernel.org
Subject: Re: [PATCH net] ovpn: don't send SIGPIPE to a random task on TCP transport errors
Date: Sat,  2 Jan 2027 11:24:13 +0100
Message-ID: <20270102102413.279855-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230152433.1014367-1-ahmadag1001@gmail.com>
References: <20261230152433.1014367-1-ahmadag1001@gmail.com>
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
X-Rspamd-Queue-Id: 4k1cHD4NPKzLmgn

On Wed, 30 Dec 2026 18:24:32 +0300, Ahmad AG <ahmadag1001@gmail.com> wrote:
> When a write to a TCP socket fails with -EPIPE, sk_stream_error() sends
> SIGPIPE to current, unless MSG_NOSIGNAL is passed.
>
> ovpn passes the flag only when the owner of the socket asked for it in
> sendmsg(). A packet sent through the tunnel has a zeroed control block, so
> it goes out without MSG_NOSIGNAL, although current is then whatever task
> runs ovpn_net_xmit(): a process that sent a packet to a VPN address, or,
> for forwarded traffic, the task that the softirq interrupted. SIGPIPE
> kills it by default. A FIN followed by a RST from the VPN client is
> enough, as the RST sets sk_err to EPIPE in CLOSE_WAIT.
>
> Set nosignal in ovpn_tcp_send_skb(), which every tunnel packet and
> keepalive goes through. Set it as well for a message of the socket owner
> that could not be sent in full: the rest is sent later from the TX worker,
> from release_cb() or in front of the next tunnel packet.
>
> Do not pass MSG_NOSIGNAL always: since commit 36bb1d713a15 ("ovpn: add
> support for MSG_NOSIGNAL in tcp_sendmsg") the owner of the socket chooses
> the flag for its own sendmsg(), and that does not change.
>
> Found by code inspection with the help of an LLM and confirmed on an
> unmodified kernel in a VM, without error injection: a TCP client sends
> FIN and RST, while an unprivileged process sends UDP packets to the VPN
> address of the client, or an unprivileged process with no socket runs on
> the CPU that forwards packets to it.
>
> Tested with the same program: while the peer was not yet removed,
> SIGPIPE killed the process in 20 of 20 runs in both setups before the
> change, and in none after it. A second program leaves an unsent rest of
> an owner's message in front: 12 of 12 before and none after. The ovpn
> selftests pass before and after the change, run with a small TCP sender
> in place of iperf3.
>
> Fixes: 11851cbd60ea ("ovpn: implement TCP transport")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ahmad AG <ahmadag1001@gmail.com>

Reviewed-by: Ralf Lici <ralf@mandelbit.com>

A net-next idea (after this is merged) is to get rid of
ovpn_skb_cb(skb)->nosignal since MSG_NOSIGNAL is really a property of
the calling context rather than skb state. Once -EAGAIN remainders also
require MSG_NOSIGNAL, every call site except ovpn_tcp_sendmsg always
wants MSG_NOSIGNAL. Having ovpn_tcp_send_sock(..., int flags) avoids the
ternary, removes the -EAGAIN special-case mutation, and makes forgetting
MSG_NOSIGNAL on future skb paths impossible by construction.

-- 
Ralf Lici
Mandelbit Srl
