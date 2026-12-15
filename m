Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355654;
	b=f/RiHURBEsn5prhTY3wuONkCoJA8wsNbplkhPFFeOFR1mmGlwz2gwZ0N3r27JU8oKzAs
	 kM+bnJw0EyYzaTAWPUsRHo73lDOySC7RKUAM7Plq7pJGaFbolBsTa3atlKaFV4L4L9iZO
	 T58cNjo7gRgk6AH0HrPKqWcaHsoMxOsMovInnb1qUGjsnN9NU+W8XznZS5VTBdGbm6GZ8
	 kyZgexaRRHT7RniBbxyE/z28Eb26uLdARbD9DNWWx9V6hPVdpOccEJbKEPVePigvP941I
	 +MsIFnLM+ShSi1YpANtfWM8RSJP4Y0T1JMsjlvI0kUMjpn6VUJQPcCtUV6nhvYpLjzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355654;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fpWIjhLYGL5eA+zUD2/C5auJHi4bYNJqluzCYQQEQAM=;
	b=3riqvyoJ6ikqF28Yx8fFqtXZU29TVpf3+strfbomv7n9/yaVxAlOZ8GTsCMA2bWy0p/d
	 Bq4WOjOpviDqCRGrn+8JRNq2SzN+7VviWc2+OEYMKlWpa89SqvgGWeAckA4BB8RW+pjvN
	 z/o/NSGwF+lIJ88ACp3mwtUtYKWzqzMgg7/4TcSmkaWL+t4pkASFoFgtQ0+8ykLEd3MZA
	 iRMZf05Fx5xclGqaGJhgFC44pkAl4b6Ke1xUD4+OAIQq90+WkVUcTvcMRrP7DudMSh4rl
	 pUvFuEMlVpaUcORkvIPl6snjXAsf21op3JbjaEfQsEPiEst2UZRD8x46X0PzspteTPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pNGmmZM9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66399606A32C
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:27:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pNGmmZM9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA2D31F01566;
	Tue, 15 Dec 2026 17:27:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797355654;
	bh=fpWIjhLYGL5eA+zUD2/C5auJHi4bYNJqluzCYQQEQAM=;
	h=Subject:To:Cc:From:Date;
	b=pNGmmZM9vH6+6lGvrurPxODT6sVA00QFvURVwx1xBn1YT9fz1mT+f9e07BglTiEs6
	 4PM3GfP7HNTU8SXoVY5r4KDkhsxtRtzPwIPuTgt+mWXYCWUQVAlOH/2pAUkVsGqczB
	 5xrvZclTyX1Dm8pafd/LkKmMQhgTKszb80+kW6Tk=
Subject: FAILED: patch "[PATCH] net: don't fragment decrypted skbs" failed to apply to 6.1-stable tree
To: toddfreed@meta.com,willemb@google.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 18:19:44 +0100
Message-ID: <2026121544-duke-hug-84c8@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 7a4b2f431908edcaad6a2f21afd1c8d4b1dc70d1
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121544-duke-hug-84c8@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 7a4b2f431908edcaad6a2f21afd1c8d4b1dc70d1 Mon Sep 17 00:00:00 2001
From: Todd Freed <toddfreed@meta.com>
Date: Mon, 23 Nov 2026 17:05:55 -0800
Subject: [PATCH] net: don't fragment decrypted skbs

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

diff --git a/net/ipv4/ip_output.c b/net/ipv4/ip_output.c
index d42d776af273..94a40e7ed534 100644
--- a/net/ipv4/ip_output.c
+++ b/net/ipv4/ip_output.c
@@ -770,6 +770,14 @@ int ip_do_fragment(struct net *net, struct sock *sk, struct sk_buff *skb,
 	struct ip_frag_state state;
 	int err = 0;
 
+	/* PSP and TLS offload need the packet's L4 header, which non-initial
+	 * fragments do not have.
+	 */
+	if (unlikely(skb_is_decrypted(skb))) {
+		err = -EMSGSIZE;
+		goto fail;
+	}
+
 	/* for offloaded checksums cleanup checksum before fragmentation */
 	if (skb->ip_summed == CHECKSUM_PARTIAL) {
 		err = ip_check_csum_start(skb);
diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
index 5887e537f662..0236d9947eb7 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -929,6 +929,15 @@ int ip6_fragment(struct net *net, struct sock *sk, struct sk_buff *skb,
 			mtu = IPV6_MIN_MTU;
 	}
 
+	/* PSP and TLS offload need the packet's L4 header, which non-initial
+	 * fragments do not have. Checked after the too-big checks above,
+	 * so that PMTUD for a local socket works.
+	 */
+	if (unlikely(skb_is_decrypted(skb))) {
+		err = -EMSGSIZE;
+		goto fail;
+	}
+
 	if (np) {
 		u32 frag_size = READ_ONCE(np->frag_size);
 

