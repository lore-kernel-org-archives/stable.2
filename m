Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511096;
	b=YLi5IDe8FexsWOz7F542qWvv8CwHAPcYugljK5r0mdYM2RI1yI8todkZv4qOHm8r6BmI
	 ScpLecLaiNBL+Sql/6SSBHg99KqgY9Li1C6HieYd2w1Md2sxKXHIgnJ7aogwLc70i3tpL
	 1V2f1aoe7qwVy2skycotpD8UPVNfTredPXF+Zp6n4iCmiYZwKEpizPtiF2ydxjODb1E1z
	 G2ilZYw43+mvUwjW/qKQ0d9NuyhpptR0xxDaaqPZ21IRbSrzZJi/zhxJSfqj9r6HxV1V/
	 IzgjIG3DzptD75Ji41gJX5bOdfwo1kHXHftKH9zHC7hb33T/lgPCdp/c13BgvsNPaDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511096;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=c6YKF6RIa5e/pjjDYwa9CKZaI5t10pWCCEVYfYJkULg=;
	b=JR2b9hHYtvb4b5v1IdwWlxGNP/yY49cIeN0NYrKp5tFGTw/ugYlw8CgtlY/0+4M/8y/g
	 mSYkcKJZ5NDM300T9f3j0zXetxH/bIp0o2m18N2oN1tFuRhZ8y+Rfw7SnU3kTsOCaIpLc
	 dBr2FGBXgIVW6iPpTy7Ofh4NLGGUj7lMMN3Q1dHIkPg4YR1KgpaQxV6WNPtEQHlivHuov
	 xtBdU9W3CArXOjD7agCoUtwQqlfew6vbr966uJOarsvR6L9aMLI3Ns15IDVN5FAPqQ/pz
	 xhdFx0kdgqaQKji6WRgynMw5CqWIqdo2XjnqgA/pPrp1ZiF0ZAY+D3dPBW2AoZZhdWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RfzW+O6F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 040C9606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 12:38:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RfzW+O6F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22BE91F00936;
	Thu, 17 Dec 2026 12:38:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797511095;
	bh=c6YKF6RIa5e/pjjDYwa9CKZaI5t10pWCCEVYfYJkULg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RfzW+O6FEfsDdDpuZjZHyqIhq6mvEka3tzizCn0SXh4stYc3N1/022fto2nzVcAEh
	 BS2UKne3cHx1SRwj3YlPNpMGy2kby+LdqGm8kQsQ+pwh4GrxxBTe9WNmh/hXxFCbRY
	 2MGXu82Wc00KSmnOpmSC9b7Sxe9xngfJc/v1xfPRmzLmxKozJoEkmrcmCLyp8QKNZL
	 Ofa8AqWg3/XL9Vjojt5n+0ZvdqBO84ddd8n+TGesWVrEKO8vDYeCGaT0ryfZVIvGoz
	 dCqwgsCR2S4Xe8TI4NzKsu1cXMxPYV4w838z2o2+eZ2VdPQOvONiPDd5zvKFx19PPZ
	 zhNvGG9kAgZ9A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Todd Freed <toddfreed@meta.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] net: don't fragment decrypted skbs
Date: Thu, 17 Dec 2026 07:38:14 -0500
Message-ID: <20261217123631.1653664-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121544-duke-hug-84c8@gregkh>
References: <2026121544-duke-hug-84c8@gregkh>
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

From: Todd Freed <toddfreed@meta.com>

[ Upstream commit 7a4b2f431908edcaad6a2f21afd1c8d4b1dc70d1 ]

On transmit, skb->decrypted means the device must encrypt the skb.
If it can't do that, then the packet should be dropped, not transmitted
in the clear.

ip_do_fragment() and ip6_fragment() on a decrypted skb produce
fragments which have skb->decrypted unset, and can be sent out
unencrypted.

Tx of individually encrypted fragments would not work anyway, because
encrypting needs the L4 header, which non-initial fragments do not have.

kTLS could encrypt in software before fragmenting. That would not work
for PSP offload, which does not have a software fallback path.

TCP sizes segments to the MTU, so PSP and kTLS socket packets normally
won't reach this path. An IPv4 TCP socket can be made to send fragments
by setting a route MTU above the device MTU and disabling PMTUD on the
socket (IP_PMTUDISC_OMIT). The selftest later in the series does this.

Emitting fragments from an IPv6 TCP socket requires more steps, but is
also possible. The test setup here uses IPVS, which sets ignore_df on
forwarded packets. In ip6_fragment(), check skb->decrypted after the
ignore_df and frag_max_size too-big checks, so that a local socket still
gets PKT_TOOBIG for path MTU discovery.

Tested with TLS Tx offload on mlx5 (ConnectX-7), over IPv4. Without
this patch some fragments after the first go out in cleartext; with it
they're dropped (IpFragFails) and the connection stalls.

Tested over IPv6, with TLS Tx offload and PSP on mlx5 (ConnectX-7),
through an IPVS DR service with a local client. Without this patch,
fragments after the first go out in cleartext, and the peer reassembles
them; with it they're dropped (Ip6FragFails).

Fixes: e8f69799810c ("net/tls: Add generic NIC offload infrastructure")
Fixes: 659a2899a57d ("tcp: add datapath logic for PSP with inline key exchange")
Cc: stable@vger.kernel.org
Signed-off-by: Todd Freed <toddfreed@meta.com>
Link: https://patch.msgid.link/20261124010601.3995693-4-toddfreed@meta.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
[ sashal: Replaced skb_is_decrypted() with direct access to skb->decrypted guarded by CONFIG_TLS_DEVICE. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/ip_output.c  | 10 ++++++++++
 net/ipv6/ip6_output.c | 11 +++++++++++
 2 files changed, 21 insertions(+)

diff --git a/net/ipv4/ip_output.c b/net/ipv4/ip_output.c
index 892659ff57322..a9bca7dbb1cca 100644
--- a/net/ipv4/ip_output.c
+++ b/net/ipv4/ip_output.c
@@ -775,6 +775,16 @@ int ip_do_fragment(struct net *net, struct sock *sk, struct sk_buff *skb,
 	struct ip_frag_state state;
 	int err = 0;
 
+#ifdef CONFIG_TLS_DEVICE
+	/* PSP and TLS offload need the packet's L4 header, which non-initial
+	 * fragments do not have.
+	 */
+	if (unlikely(skb->decrypted)) {
+		err = -EMSGSIZE;
+		goto fail;
+	}
+#endif
+
 	/* for offloaded checksums cleanup checksum before fragmentation */
 	if (skb->ip_summed == CHECKSUM_PARTIAL) {
 		err = ip_check_csum_start(skb);
diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
index 60d793810d344..c79eb80d956e6 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -909,6 +909,17 @@ int ip6_fragment(struct net *net, struct sock *sk, struct sk_buff *skb,
 			mtu = IPV6_MIN_MTU;
 	}
 
+#ifdef CONFIG_TLS_DEVICE
+	/* PSP and TLS offload need the packet's L4 header, which non-initial
+	 * fragments do not have. Checked after the too-big checks above,
+	 * so that PMTUD for a local socket works.
+	 */
+	if (unlikely(skb->decrypted)) {
+		err = -EMSGSIZE;
+		goto fail;
+	}
+#endif
+
 	if (np && np->frag_size < mtu) {
 		if (np->frag_size)
 			mtu = np->frag_size;
-- 
2.53.0

