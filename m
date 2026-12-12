Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797067951;
	b=RKrrfpPstSgAZXdA6LKcopcTXO7ZnISKPDsFMe3Un/fwapvqco95tfd0KeutA2SifBfe
	 HmRTREBk3+QJPZSpaP8s23hVGfOG0OI6PtbA96W3rgY/ITyIHtAHrbST44c4bWWuHnRSf
	 Ind3JwSwSeU9dkcAf+ZBvg9Yc1mcWA/Yg6q29M9/fnOQp72mlKESchs9xrBi+oDkfoxFX
	 QGrkPjY1gqg8ot1WpNTs+zNPN8uOuUuYZfFFFn7dw/qGVev5mVMVHZIrnujCnkCANKM/8
	 q6Dj1Qh8xh8OByfoyDajU9K8RwQV14vW8sXSxEQ2+zsDQ8B5AIqVnCQEldvuLjItoKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067951;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RjM/zEb/F3pvTaG7HNHMZwVnSm7Mhtvc/OQt21nSej0=;
	b=BDzklBemmiexzwJETmLSVjSOfWZ3EFg131XviZ7GmlDh9o8pnr72BD3p09i35JPZ2VLo
	 jVu4al1lRybx3OSzdHPp5Armj4ldSKh6QhgHOqbmyx9CZUyFAbIPxN2MlrulORLe0HWZl
	 ePlU+d/EOdqk+4jDtf+vsV37AcDmjZjKgA6LJbmNyalr7i403xZL9apfXIa6TDhz8+bnK
	 Yrtquv4CYnrPtBGobPiaXHgzFkoQdEGp3IV+ZYmOjt9OhVbawgLiQw6xA5HH9iKtfedHt
	 qDOUZNjy2jArezrB+F9/urkHAOPMNtfs+V16sf2a5LM9YNutL1akYgUMSlgJw7xfOyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5kHikom;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 450D8606A68F;
	Sat, 12 Dec 2026 09:32:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5kHikom
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797067951;
	b=VriwLeQpgCzjiRYuAHy60tcvW3yudvUFimD83GcpD46r5rlOCuvRAPfthw+uKk44ufoG
	 dWTO022Wy4c1108f8Z+fS0vFgIEVbXXOZdguaJljATS5Ds/9u4d1oLKdslamzXErZgs5b
	 nw0zgu3nCOnj0zC6XbZp8R9po3lYOatBh1QWqLhz4Ek1yMstWkQr0Qbq12APwn8VvovmM
	 eQnmHwV95v1r5CpSY75XXNjgQ77vvc4zER3ZSfQAyZzCl1/cFc2xWeuL921U7TObovS+G
	 XBpTaLde9poIG6w7Je8zcPnftUeZDIF3ZesSYSc2KOYnd290ol6cOlzjMtME3hJ71Hw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797067951;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RjM/zEb/F3pvTaG7HNHMZwVnSm7Mhtvc/OQt21nSej0=;
	b=O0Jl9ECwKU3PhC2nJP2LmvbZ8BNW3Scr+6G9N7Paiur8zESkQdkWVt3xCsyHQTQlpiIh
	 OEnqB81CW/z4r4RbLmJI0b5fM71KM4kz7nWoPWa4+NKcttHYCjJn4iy5vzZPnvy/cmT0S
	 3SnaejkQB4YQVAdxeSJxz5NX63rVb/SOxHYiCbALIko9LM5GpV9NMUm9pmEdV396lgv7R
	 6CcQzbk+0GzehV7yNBVMTFyW3s9zLvk2zGwaHT8jMTgrVBwHiieb/dPMRlj1u5ENXwZ2I
	 zot0swQEAeawmU0aCKFDVNh2oDhZ3X9U/Fh4496fFqv4ywkybzAK0h7/ddygBJTjq8w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DD3F31F01566;
	Sat, 12 Dec 2026 09:32:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797067951;
	bh=RjM/zEb/F3pvTaG7HNHMZwVnSm7Mhtvc/OQt21nSej0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=j5kHikomxVRt9IDAg+FatMNOmmwADXt/pKqVu1WWh/RIp5wlyrA26tgTy6IW79aBp
	 KndBYlORCEAijVjKEL+jWYxCvBPY2+i+QbXF/jF8ea0FLwfUWWh9bON7ssR6sNcHHZ
	 oJsv9C/RfjOp2aZauxmftZdJtnU+M7tpnprMHaKuaRPz2X1xNwXvV6Jy/1c4knNnKm
	 j5CUMH3M3ZIUMefRJx0Ib6m42ZJN6W3KviLkLaf9iW4Ml3GFgAtxnH87nfxdABJ7am
	 FLj78FGtmhWtXN25C+HeRgi1xKD5NmFL6mhl46d3lDxPlfIDCfec24wdXNJDQ3qcE9
	 J+rQ3FTE2lxqw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6756B52D8F;
	Sat, 12 Dec 2026 09:32:29 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Date: Sat, 12 Dec 2026 10:32:28 +0100
Subject: [PATCH net 3/4] net: mctp: clean up mctp_dev when
 register_netdevice() fails
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-net-mctp-core-v1-3-3c9878fbb4fd@microsoft.com>
References: <20261212-net-mctp-core-v1-0-3c9878fbb4fd@microsoft.com>
In-Reply-To: <20261212-net-mctp-core-v1-0-3c9878fbb4fd@microsoft.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>, 
 Matt Johnston <matt@codeconstruct.com.au>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Felix Marti <felixmarti@microsoft.com>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797067948; l=1978;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=kCgjT6wmq4Jmsl8zquaBiaFOEDh+5pQXvIbk4ysrrUY=;
 b=1vYOhS0MBpyHnRnmQQyChmwfG5+Y2rdmSCjhPRd2z7vAnKjGW0WOyfaohOLkhOxLtrYfYKL/K
 VV6Z76VOq3CBSUTtSbd3trFIfxkubXJgs7Vk20bqV2PYTKnFUD7QNsX
X-Developer-Key: i=felixmarti@microsoft.com; a=ed25519;
 pk=hM3A8+GJsEIu770/9ZWbWxHKcxd9MHxxBWFymiHoSWg=
X-Endpoint-Received: by B4 Relay for felixmarti@microsoft.com/20261211 with
 auth_id=1850
X-Original-From: Felix Marti <felixmarti@microsoft.com>
Reply-To: felixmarti@microsoft.com
Content-Transfer-Encoding: 7bit

From: Felix Marti <felixmarti@microsoft.com>

mctp_register_netdevice() calls mctp_add_dev(dev), allocating struct
mctp_dev, taking a netdev reference via dev_hold(dev), and publishing
dev->mctp_ptr before calling register_netdevice(dev). If
register_netdevice(dev) fails before NETDEV_REGISTER notifiers run (for
example with -EEXIST in dev_get_valid_name()), NETDEV_UNREGISTER is
never dispatched, leaking struct mctp_dev and leaving dev->mctp_ptr and
its extra netdev reference behind when the caller frees dev.

Call the idempotent mctp_unregister(dev) helper whenever
register_netdevice(dev) returns an error.

Discovered by an AI code review agent and drafted with assistance from
GitHub Copilot (Claude Opus 5.5) while testing mctp_register_netdev()
failure handling. Validated on net/main with the in-tree KUnit test in
the next commit (all net/mctp KUnit tests passing under ARCH=um
CONFIG_KASAN=y and ARCH=arm CONFIG_PROVE_LOCKING=y; reverting this fix
under ARCH=um leaves dev->mctp_ptr non-NULL and netdev_refcnt_read(dev)
at 2 instead of its initial 1).

Fixes: 67737c457281 ("mctp: Pass flow data & flow release events to drivers")
Cc: stable@vger.kernel.org
Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
 net/mctp/device.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/net/mctp/device.c b/net/mctp/device.c
index 9f76ff092559..27067c490a56 100644
--- a/net/mctp/device.c
+++ b/net/mctp/device.c
@@ -480,6 +480,7 @@ static int mctp_register_netdevice(struct net_device *dev,
 				   enum mctp_phys_binding binding)
 {
 	struct mctp_dev *mdev;
+	int rc;
 
 	mdev = mctp_add_dev(dev);
 	if (IS_ERR(mdev))
@@ -488,7 +489,11 @@ static int mctp_register_netdevice(struct net_device *dev,
 	mdev->ops = ops;
 	mdev->binding = binding;
 
-	return register_netdevice(dev);
+	rc = register_netdevice(dev);
+	if (rc)
+		mctp_unregister(dev);
+
+	return rc;
 }
 
 int mctp_register_netdev(struct net_device *dev,

-- 
Git-157)


