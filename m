Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798820214;
	b=e+YYHbc7TdUJ8eT6ADAY4Gy2rLvjpuz08sC2Ddp/LD92atRaw0Highhswb/6io9xb2QC
	 kVAJmqfxslR87UcBIx0468hswc03xYM1WTN9Yq1y7BYO3td8KkgHN+6BoO9HOPAnOHaWB
	 ot79aStsuMtFROhcnEFgXSOFJm+Og5SaxomxhctezMpKls4ZaN7nilMuQ+fyl+dN2557m
	 Vpn0b3GzqDnPO6OGvauHz24v4Z7Qe27c3k0JfFvVjH4tNns+LyI1JAWYQCfvdEg6XAhuw
	 MTwcTmNCutIfc2p+mxDjp1SCADEnrUMmJQ0PgnoOZbWzqIIsmeHCQjjhPoIa3kIFEVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798820214;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SoOp0UYMpi6BIV4xBAZtBvRnohX0y9OR/7yQ8H+8E1Q=;
	b=kqTwVDMJVJYDmTCcG8EZj48xXC97/k8RjNg9Wftmi5IL7yRI8S8QTTbFasO+6UwcglFt
	 7j2QCnPcCgqdZC5eZ3t0r9+1J3GxP/nKxUimSIMB+cVmsf577FPad2vYsQFwCrw0p2KFJ
	 rIvOt7sEIa7FbL8V1RAILbEzhALQy9NySE2o8t/oIzV5msTaQ/51ePR4OYTlXu4lKFDbm
	 qqDIsmjB31MMM/eAg8woeZetL2poyKHhpsVSXkXi6kIho+/H8nkCH3wI7G/BwYF2/PEWc
	 E1sqwYAuBU/xVOZalnb7SBDSzCNFOmQ6KHDIz4hFUA5Tu/RNN27BVfkTwvEwfbCvzOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=yC8jxk7p;
	arc=none smtp.remote-ip=109.224.244.18
Received: from mail-24418.protonmail.ch (mail-24418.protonmail.ch [109.224.244.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BB2E606A689
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 16:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BB2E606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=yC8jxk7p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798820211; x=1799079411;
	bh=SoOp0UYMpi6BIV4xBAZtBvRnohX0y9OR/7yQ8H+8E1Q=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=yC8jxk7puamp/Cgb+IF5bWcPVrQguMKYMxHChB/nnH22G8MLW1QBkZaqcLOHgJFrF
	 Whi0N+niNUl9YYElXq/+ZT53smZ8gx/QcFvGMc/BT/Ne1ZV8Ec0eCUZwfkaqI954Sl
	 Z3Q0n0Xt29QOEudSzewiUvmWF4zjMWb4AZVORI7KxdGF+KA/FHrCTN3utOzYIULndh
	 rHaF6yfopCmQUrQc87EqohLOS2fM1Qb/vGD+Vzvk8HQKDbt/NeIz7AX4XSFz2KnnSc
	 g1MB0fTFzXTeRDtAPrUTUeoBbEuje7ORGZVKYiUC6EVv5DHRaUduua25ZY1/epAa17
	 xFTSBq+QTkb7w==
Date: Fri, 01 Jan 2027 16:16:44 +0000
To: steffen.klassert@secunet.com, herbert@gondor.apana.org.au
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Ryan Prinz <rc4d5a@protonmail.com>, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, netdev@vger.kernel.org, ipsec@lists.linux.dev, stable@vger.kernel.org
Subject: [PATCH net] xfrm: state: fix packet offload fast path bypassing state checks
Message-ID: <20270101161631.92061-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: 27d1173092dc8b3ebda181be6ba3b711319520ca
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

In xfrm_state_find(), the packet offload fast path breaks out of the
bydst scans mid-iteration when it reaches a state that is not in
packet offload, leaving the loop cursor pointing at it.  When the
policy has XFRM_POLICY_CPU_ACQUIRE set and no state bound to this CPU
was found, the assignment "x =3D best" at the found: label is skipped,
and the cursor value survives instead of being reset to NULL.

The unvalidated state is then returned to the resolver's caller:
xfrm_state_look_at() never ran on it, so the state's own selector
match and the LSM state/flow check are bypassed, and no acquire is
reported to the key manager.  The flow is then encrypted with a state
whose selector does not cover it.

Discard the stale cursor so resolution fails with -EAGAIN and the key
manager is notified, as for any other unmatched lookup.

Fixes: 1ddf9916ac09 ("xfrm: Add support for per cpu xfrm state handling.")
Cc: stable@vger.kernel.org
Tested-by: Ryan Prinz <rc4d5a@protonmail.com>
Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>
---

Verification notes:

Verified in QEMU with a mock xfrmdev netdev whose xfrmdev_ops accept
all offload requests.  Reproduction:

1. Create an ESP packet-offload OUT policy on the mock device with
   XFRM_POLICY_CPU_ACQUIRE, and a software SA in the same bucket whose
   selector excludes the test flow but whose reqid and peers match the
   policy template.
2. Send a UDP flow covered by the policy but not by the SA selector.
3. Observed result: with this change reverted, the flow left the
   device as a 118-byte ESP frame carrying the colluding SA's SPI
   (0xdeadbeef) instead of the template's, with no acquire sent; with
   this change applied, there was no egress and an acquire was
   received on the key-manager multicast group.

Reproducer sources available on request.

Security impact: a flow is encrypted under a state whose selector does
not cover it, silently bypassing the selector match and the LSM
state/flow check instead of dropping the traffic.

Caveat: only the sending side was exercised; remote peer acceptance
on hardware is untested due to lack of availability.

Config scope: CONFIG_XFRM_OFFLOAD (via INET_ESP_OFFLOAD/INET6),
CONFIG_MLX5_EN_IPSEC, and XFRM_POLICY_CPU_ACQUIRE on the policy;
mlx5-class NICs are the only in-tree xdo_dev_policy_add
implementation.
 net/xfrm/xfrm_state.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/xfrm/xfrm_state.c b/net/xfrm/xfrm_state.c
index 354108bce390..24401e49e2c4 100644
--- a/net/xfrm/xfrm_state.c
+++ b/net/xfrm/xfrm_state.c
@@ -1535,6 +1535,8 @@ xfrm_state_find(const xfrm_address_t *daddr, const xf=
rm_address_t *saddr,
 =09if (!(pol->flags & XFRM_POLICY_CPU_ACQUIRE) ||
 =09    (best && (best->pcpu_num =3D=3D pcpu_id)))
 =09=09x =3D best;
+=09else
+=09=09x =3D NULL;
=20
 =09if (!x && !error && !acquire_in_progress) {
 =09=09if (tmpl->id.spi &&
--=20
2.56.0


