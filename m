Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547705;
	b=PJOki9f37/f4XmbVlZvPBfmtZfWSaUezwgcOTpHno9x3emRSjzmP0CTM2xq5N+I2GwiM
	 lNgxIP8xQvK9MdvztUWbGkXEWtOLWNVbv+Bi6rmV78Yh4qfD7AlfwgXLABQo+g4Mc2KHJ
	 NwyBQcfEfg39JWWwAa/95xvu3obbw7606huqohvnwyVIV20cT4Bf9fFMcUPAuAuR6PDhA
	 Rv7T5b3j7aE6jc0wyMyVmVIHD112mRvEe7ZpJ3bEOavfOWFnKNnxP8LsqW9A6QjMdkV/g
	 keTcNLz/qro2iBF66nec+oOgGItsGvv4MQ2lRJSYEmNDsPXGBtvV48AfOC+9wsuHIHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547705;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:Received:
	 Received-SPF:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-PPP-Message-ID:
	 X-Rspamd-Queue-Id:X-Rspamd-Server:X-Rspamd-Action:X-NC-CID;
	bh=j1rdwCfDJ4tmFI4VcLogjA8yg6AmTZO5w0VpUpTwuZk=;
	b=dsFr72LGoSdzvNEM9c/WjRxLC4LJ+VjJz7wI/2QUoTh+OO0P5xxp2WvZHaNS/DxoAw7c
	 1A1y/k/rt8v6WW82Z2TK2pG9RdaZJt3I2Ys2CeTxP1G//bWXK3EdxtbwDJ29BfeEbXHpw
	 yP9J5vaxt/7U+sbMeMiZifKO3AlvqLhRNKQpXPDW2r0Wk6JnmaxbNCk04VW1aL38KEw8M
	 +s00MTlHBeJLXSdHyrrEzj7D34hlxPQwl1NtQvtRq1js1FSdHOkwMB+K/q4Fz4qO29VeF
	 P37jLPKOyMQofcTRNxRq7VUSjzTk3mdeVioK6wU2KcDS406NRDVNBJcfy/cfaNsR/fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phwe.de;
	spf=pass smtp.mailfrom=phwe.de;
	dkim=pass header.d=phwe.de header.i=@phwe.de header.a=rsa-sha256 header.s=key2 header.b=DCI7hCNv;
	arc=none smtp.remote-ip=188.68.63.162
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00537606A686;
	Tue, 29 Dec 2026 12:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00537606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phwe.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phwe.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=phwe.de header.i=@phwe.de header.a=rsa-sha256 header.s=key2 header.b=DCI7hCNv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=phwe.de; s=key2;
	t=1798547701; bh=j1rdwCfDJ4tmFI4VcLogjA8yg6AmTZO5w0VpUpTwuZk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=DCI7hCNvIure155DR1v15bumPfOXJUeX2dwpDuP8Liqu045OryqTkVk8SUuJ3W+UU
	 7hOOk6Y6eSRZDWBNcWxNkHzjkgpl+AFG1Ncvv5rWsT2dfFZAJU6FiuTIFNDq0z7dbv
	 Y8Z6GCl+aalTQ8oYrFcdGAlL6DW7XTUA9YIuVmhPOZ7N4RC31XCkyPBK/nzFwmDx2E
	 UcZIuKPMqEOw8A3Ag/6HBm1WqQkVJf3b9jcoNZY7kmLskkGcbSEYNvbC8+V4FFndUH
	 VK5UmPvFjbVG6ecw7zrYs61kIkYSIdnl7+pJsDqi2aYv48PAVQR33Jwfg45vRYs/Ce
	 Y3rht7r9U5yDQ==
Received: from mors-relay-8201.netcup.net (localhost [127.0.0.1])
	by mors-relay-8201.netcup.net (Postfix) with ESMTPS id 4jzCMn01Slz4S12;
	Tue, 29 Dec 2026 13:35:00 +0100 (CET)
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8201.netcup.net (Postfix) with ESMTPS id 4jzCMK4Hvmz4W3Q;
	Tue, 29 Dec 2026 13:34:37 +0100 (CET)
Received: from mxe95c.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jzCMJ5Xp4z8sZN;
	Tue, 29 Dec 2026 13:34:36 +0100 (CET)
Received: from mandalore (p5dd25616.dip0.t-ipconnect.de [93.210.86.22])
	by mxe95c.netcup.net (Postfix) with ESMTPSA id AB85C801D0;
	Tue, 29 Dec 2026 13:34:35 +0100 (CET)
Authentication-Results: mxe95c;
        spf=pass (sender IP is 93.210.86.22) smtp.mailfrom=kernel@phwe.de smtp.helo=mandalore
Received-SPF: pass (mxe95c: connection is authenticated)
From: Philipp Weber <kernel@phwe.de>
To: Minjun Choi <sbfmt06@gmail.com>
Cc: Subash Abhinov Kasiviswanathan
 <subash.a.kasiviswanathan@oss.qualcomm.com>,
	Sean Tranchetti <sean.tranchetti@oss.qualcomm.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] net: qualcomm: rmnet: fix out-of-bounds write in
 uplink checksum offload
Date: Tue, 29 Dec 2026 13:34:29 +0100
Message-ID: <20261229123430.390764-1-kernel@phwe.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228121530.1107-1-sbfmt06@gmail.com>
References: <20261228121530.1107-1-sbfmt06@gmail.com>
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
X-PPP-Message-ID: 
 <179854767615.3132547.10124934346319445751@mxe95c.netcup.net>
X-Rspamd-Queue-Id: AB85C801D0
X-Rspamd-Server: rspamd-worker-8403
X-Rspamd-Action: no action
X-NC-CID: EZLQOzrhzZnBeoxiYQnD44GyinQu4de6JU7Kze2RRA==

Hi Minjun,

I ran my tests for this bug with your patch, and the crash is gone.

On Mon, 28 Dec 2026 21:15:30 +0900, Minjun Choi wrote:
> Use csum_start and csum_offset instead. They were checked when the checksum
> was requested, and for packets from the stack they point to the same field.

There is one case where they are not valid anymore. This is a bug in the
ingress handler of rmnet, not in your patch. The handler trims a packet to
the length in the MAP header with skb_trim(), but leaves ip_summed at
CHECKSUM_PARTIAL. If the packet is then forwarded to a second rmnet device
with uplink checksum offload, csum_start can be behind the end of the
packet.

Your patch then inverts two bytes behind the end of the packet. They are
still inside of the buffer, because csum_start was valid for the longer
packet. The packet is also broken without your patch, because the hardware
gets the same wrong position. So I don't think that your patch has to
change.

I have sent a fix for the ingress handler [1]. It can be applied before or
after your patch.

All of this was tested in QEMU, not with Qualcomm hardware.

[1] https://lore.kernel.org/netdev/20261229-rmnet-ingress-trim-v1-1-kernel@phwe.de/

Thanks,
Philipp
