Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928530;
	b=4ewvrivJ7ou9Y3+xqI/pixQ+9lcE40jTpR39akd3ePJ7NIyKKGhIItLZQw1cc+qgoMDj
	 4pxheq5/+HmM5/hDH2kOc3Zvo5L0VgawdPYqhLGg3n+P9c6UzL9VbqhTmFcYMmO6gBp+S
	 j8ohuZMoFLugHJfFpS/5M4pgdAFqyN08tPzcciG80Yl7ygWUVjP2WZC810xzO+CCWKhSs
	 DnAsiemBSJ/qMqygWgZIr1YFzLgFFyhmqmatcjTGei3aYETPBqrpq2apiH/ncS2lYGnmm
	 WFOau06CIgTFxcBelG1Z1bpkIcTnopdA2FpW2L+mBuWBKGMD4nvQJSzFIiZtJlbitcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sZQOZmz2P80XDIi9naSQa3sQuEJZr7dF06Eh1Zh6VZY=;
	b=gk7/mrMWTDNrGiSJoA4hIpOsgmlj+OssY5pYSVFT+CYhXOWRtDKNXzR7zGCaQZQJIhWB
	 1mp9Y7lfiF/BwD/QV9uVysdbSCZbo6zPsXlPMcIJVulaUp8+gUqJ27ge6DH+wxNUY0Ftl
	 /+iBXfqrBALOsL9wN0EfqzPDvXIzVyyDokdJ6TmIXJJ4HUHkWbfBe+qeDASDlTIU8gz/C
	 q1Fo4KkDIUnu69FMaMjEI9WnrkUX7uJhnqaPHE0sBe5gNh1EOMw1si4WyfWyg1yFPqQqo
	 uHB7ggYt3pF7nQmkfAqjdGqMeArdCSzkiIdqkMLjntgNK2xl9xYXKvfsqULVddbKQ9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=Iqoxj4MP;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B18C3606A695
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B18C3606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=Iqoxj4MP
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso36967a91.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:48:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796928529; x=1797533329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sZQOZmz2P80XDIi9naSQa3sQuEJZr7dF06Eh1Zh6VZY=;
        b=Iqoxj4MPVmcOHALzxConDqA+6MebBGt/PhilpJjyUBUQ7Tmv4uZYdOofPvc0SXO7Pj
         oVz0UKPJUAxh5afodCbLFUVaHnzKuj7ieOfxqpvqJ4zXGlA6GEJVqKsp4nq/d1T2EQ5b
         gnDOBlmbfG7jW7/irvx0tL57C/t0yop1Kj+KRnAuuKGcvYaVaTi0jmZHq9H3rSrQrdOl
         cmT4Ic+tmCeWKXqVnlfc417uQpEk6020ludCu8OcOZpVKe0CMCK+J2gODl9fgE2EKlUq
         cjEyVctROytqWO6PYohlV1FVFo+moJQSIyXWCBoxcLoxvwDtzljUhGMTUzBYAJthxQQW
         5o5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928529; x=1797533329;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sZQOZmz2P80XDIi9naSQa3sQuEJZr7dF06Eh1Zh6VZY=;
        b=Di2nOi7padLHgTHPM1Xa/YEL/h8mwj39NndGT36dJSo0TDfIRnOUKftyUhdCx7I/IR
         RrXb65NdJSBoII0FcE7MOtPqRRbWbpK/BCAU9b6qfWe5zo1JgJwsdlQXGlwJUnyA30k3
         Ad0KjKYasYTMw3hT1TKSHFNnuCl4ehNCyPKlFZuCaE/1ACkAKwIA1WuFvNXwhwNK2ocQ
         n6Y5tnzUeLAwZpxplMP3kv3CpGwgSBeAF74ZxaXumQd/VkaRDKBnvalWTCVPyPIepOnF
         3EpUWD8NqlBkRKNcFwmTKOWwx+HGkQezh3dtwDlOjQK1bapAaQ3uWTXtIFlkweq0PAw2
         1MxA==
X-Forwarded-Encrypted: i=1; AL+hErHnOS3gPUjcWV6OK0K8P/QIuReD7O4A/66E+kLvTdi4LzowlUpFrBsiVhW0QWWqTn+Mfx0S410=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpGyubMuJvboos60ECpwyeAbzBDLnGPeAkYyvmYRxoy/DUF6cE
	FXUSAmBNKj/a9nYYl7104+hAWypgikp+EJQcMCEGy5WnbK1Id41SuRWxZ9u3fgDroEHF78VSdfW
	b4O0btkss0sH2mnLJkysIUHDzwvMswvrtD353RrnAUJcQ25R3kxu5
X-Gm-Gg: AZFdTZcZiGbfNmUsyqUK7r+P+Kw770gWFGhS/4hsf8NiA1cx8bGsfqFd0aOxOLqfJzh
	vWbvW2G1DgjxB4TDs2zOssXHvcIugIeMv53DnbLMOvBTLRGkx69K2plRkgqdFbpv/OkYPtym6Wu
	HzfaDAqz3i2rhCrgMIn1RIf3pvnbAO/qSqMRXDgInrMUX27A8dJtQJAmxLvE1qMD3MYTS27xuOz
	lDPxGH6ooSxwdVY3mIVeVwXj5G7mHj53drMx7hYhUGDmcSL/gsOPFSsOlMMokh323g4es5FTLtU
	fZpNI7sx/3Qvrv1HrCW1ZDByDR2PmMn5YfWbjyjI18NnWxsjUJgw4+9nUZgpyJsCqIAm+yWWybL
	lOf24VKHD/YyYMaVYKiQ=
X-Received: by 2002:a17:90b:53c7:b0:3ae:6fda:78b1 with SMTP id 98e67ed59e1d1-3b86f72739fmr6573664a91.43.1796928528959;
        Thu, 10 Dec 2026 10:48:48 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([2620:125:9017:12:36:3:6:0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8b9630c51sm62483a91.2.2026.12.10.10.48.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:48:48 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 5430D400B7;
	Thu, 10 Dec 2026 11:48:48 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 514D1DCE176; Thu, 10 Dec 2026 11:48:48 -0700 (MST)
From: Rishikesh Jethwani <rjethwani@purestorage.com>
To: netdev@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	John Fastabend <john.fastabend@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Willem de Bruijn <willemb@google.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Joe Damato <joe@dama.to>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Rishikesh Jethwani <rjethwani@purestorage.com>,
	stable@vger.kernel.org
Subject: [PATCH net v5 2/8] tls: device: keep tls_sw_fallback() from encrypting its own output
Date: Thu, 10 Dec 2026 11:46:51 -0700
Message-ID: <20261210184843.1791918-3-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210184843.1791918-1-rjethwani@purestorage.com>
References: <20261210184843.1791918-1-rjethwani@purestorage.com>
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

When a TLS device goes down, both the bond and its slave can run
software fallback on the same skb. Encrypting it twice can expose
plaintext. Pass unmarked skbs through and clear skb->decrypted on
fallback output.

Backport "tcp: don't add TLS offload data to an unmarked skb" and
commit 7a4b2f431908 ("net: don't fragment decrypted skbs") first. Both
are needed to keep offload plaintext marked.

Found by inspection. On two mlx5 hosts (TLS 1.2 AES-GCM-128), the
idle bond bounce corrupted the echo and the in-flight bounce returned
EBADMSG. Both tests passed with the series.

Fixes: c55dcdd435aa ("net/tls: Fix use-after-free after the TLS device goes down and up")
Cc: <stable@vger.kernel.org> # 5.10.x: 7a4b2f431908: net: don't fragment decrypted skbs
Cc: <stable@vger.kernel.org> # 5.10.x: fc6d80eb5044: tcp: prevent collapsing skbs across boundary in rtx queue
Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 net/tls/tls_device_fallback.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/tls/tls_device_fallback.c b/net/tls/tls_device_fallback.c
index b547027cc879..80732be9a6ba 100644
--- a/net/tls/tls_device_fallback.c
+++ b/net/tls/tls_device_fallback.c
@@ -192,6 +192,8 @@ static void complete_skb(struct sk_buff *nskb, struct sk_buff *skb, int headln)
 	skb->destructor = NULL;
 	skb->sk = NULL;
 
+	nskb->decrypted = 0;
+
 	update_chksum(nskb, headln);
 
 	/* sock_efree means skb must gone through skb_orphan_partial() */
@@ -371,6 +373,10 @@ static struct sk_buff *tls_sw_fallback(struct sock *sk, struct sk_buff *skb)
 	s32 sync_size = 0;
 	u64 rcd_sn;
 
+	/* Pre-offload data and fallback ciphertext need no encryption. */
+	if (!skb_is_decrypted(skb))
+		return skb;
+
 	/* worst case is:
 	 * MAX_SKB_FRAGS in tls_record_info
 	 * MAX_SKB_FRAGS + 1 in SKB head and frags.
-- 
2.50.1

