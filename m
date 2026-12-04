Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374888;
	b=uA3NoqgK8UveyLPf/7y3Tr89hYHC22BPHCbFt4/uEUSazT66OYd6J02bFYrLMya9+6rH
	 j9b2j1diXRu08YSd0NLLLE6uK6LRfpx/KzxKkk+wX9yPrlvlkkx+j0PkkvcW0fF2eqZlI
	 3/YSHhU55zW/Q6UxuCxyuHkKWnYgRKbzoVDvvJ9zsgDmHskd1VUmcHQwBGUGdibEDd359
	 B6pc91Xcu8kcvuCGaUFcZgaqY6rfFelqrohb3NngMayqLMhHJ57non3xNwje8lOQmcROb
	 KX4pLtmh2zZfHm7e4YUTa1Pq8n3NTNPqMQCLL/Coao63QhMpSThb398wpChnlFGtiUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374888;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=9dd+W3jHw7guJm5No4SnjLe1NdhAxm7qSDdhm35Q0t0=;
	b=c5VruVoTyarXc9guTogOWAkXYngXlzWGqAWJ/4+H2bPsHCu4iMvCFmxVwLju3XCq6JEb
	 X6FARl9LaZhw7fp/AQVjsEqZaJXi0ribTjQw6fGcpUx8TFURRjzUoLSbVcD+0O6KXrAFy
	 OhiWZFjF4osdxiRCyqPafPVV3wGma0VwdC9p4c6ww/7TJSHIOlrwQb5BHrhRDvWd+2izC
	 ImJJQGyRyrReTkWECbPhoQkB75J+hTkJBBGAa1pPYuxSW+C8NeaumAq1VwJELlMRxSuyg
	 MmeCutL4WUx0mJFnE8pRb8icjD9VSOCXbFGJ8uH8TZ6aPdDUinIKBJ19JCmRi4mo2aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1g4.org;
	spf=pass smtp.mailfrom=1g4.org;
	dkim=pass header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=g87IVmqy;
	arc=none smtp.remote-ip=79.135.106.105
Received: from mail-106105.protonmail.ch (mail-106105.protonmail.ch [79.135.106.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1EBD606A33B;
	Fri,  4 Dec 2026 09:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1EBD606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=1g4.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1g4.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=g87IVmqy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1g4.org;
	s=protonmail; t=1796374885; x=1796634085;
	bh=9dd+W3jHw7guJm5No4SnjLe1NdhAxm7qSDdhm35Q0t0=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=g87IVmqyOGa3WBQoop5eGpvTEzqoVpFPdLU7LdYsT282csKXtab4OzlriTMkLd1AA
	 /wa9SzmGjuSxdkd/BASEvgTDN0zG/TyqxJKJC+zotDVh3qD+/iMRwIX4+rwlTTiOdR
	 MJYPDK3dofYyKSFAVKe2z2CHVRULiylImacthAH5iKWfrMgCPxaguFuuYj/+dFHOaA
	 Kg8995lmolAA1+FqTK5SGKi8FQiAStGgFG/y9t8iUFS0XYo2uN8gDOTWREOQaE3oPo
	 Q+FZQ9cN7+H996Ir/3vLfA3xqt6eDT6eBLBZrhmcO2JOzeTECrl9eyUcpGPiylRS/g
	 Glf+5jnlZ7EFg==
Date: Fri, 04 Dec 2026 09:01:20 +0000
To: bpf@vger.kernel.org
From: Paul Moses <p@1g4.org>
Cc: netdev@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net, martin.lau@linux.dev, edumazet@kernel.org, ncardwell@google.com, kuniyu@google.com, jiayuan.chen@linux.dev, Paul Moses <p@1g4.org>, stable@vger.kernel.org
Subject: [PATCH bpf v2 2/3] tcp: clear inherited congestion-control state for a cloned child
Message-ID: <726e54bee47e15222edbda266feae794bf0982d2.1796374535.git.p@1g4.org>
In-Reply-To: <cover.1796374535.git.p@1g4.org>
References: <cover.1796374535.git.p@1g4.org>
Feedback-ID: 8253658:user:proton
X-Pm-Message-ID: b8d0733987c4e51ef6f3cf89ad8661dda16bf49d
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

tcp_create_openreq_child() copies icsk_ca_priv and icsk_ca_initialized
from the listener. tcp_ca_openreq_child() can select a different CA
for the child without clearing either field. If the child uses CDG,
tcp_cdg_init() allocates a new gradients array but leaves the copied
tail index in place. That index can be outside the new array.

Clear icsk_ca_priv and reset icsk_ca_initialized before selecting the
child's CA and calling tcp_set_ca_state(). Do not run the listener's
release callback on the copy.

Fixes: 81164413ad09 ("net: tcp: add per route congestion control")
Reported-by: Alexei Starovoitov <ast@kernel.org>
Link: https://lore.kernel.org/netdev/DNASOXUN4KAE.1IJL3LGF4E1DO@gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Paul Moses <p@1g4.org>
---
Backport prereq: apply Jiayuan Chen's clone-hook ordering fix
                 first, so the child cannot already own CA state=20
                 at the reset below:
https://lore.kernel.org/bpf/20261130041156.295524-1-jiayuan.chen@linux.dev/

 net/ipv4/tcp_minisocks.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/ipv4/tcp_minisocks.c b/net/ipv4/tcp_minisocks.c
index 934012cdac27..2f9f84bf8768 100644
--- a/net/ipv4/tcp_minisocks.c
+++ b/net/ipv4/tcp_minisocks.c
@@ -500,6 +500,9 @@ void tcp_ca_openreq_child(struct sock *sk, const struct=
 dst_entry *dst)
 =09u32 ca_key =3D dst_metric(dst, RTAX_CC_ALGO);
 =09bool ca_got_dst =3D false;
=20
+=09icsk->icsk_ca_initialized =3D 0;
+=09memset(icsk->icsk_ca_priv, 0, sizeof(icsk->icsk_ca_priv));
+
 =09if (ca_key !=3D TCP_CA_UNSPEC) {
 =09=09const struct tcp_congestion_ops *ca;
=20
--=20
2.56.0.lol.gf7de81456940


