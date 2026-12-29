Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798548440;
	b=VGYSOyPXvuuZ6PwwFQgYREgMMFIz5FF4c+v0yBc7sjjiKTJuzPRdIO8Wjj4WhAcFkX9l
	 ka5KUBI2Nu1C2A9OGkmwyabL6NHw2MmNiaB8xp+jVmL2oUToGHvzD/XiYQNFU1FyVwmuG
	 3qIrNDnwKLyhP72ygzTMB3iahODsYn2fGDBZFuzuwQ1LSJ+wBWthH77BSEfxhJSQY5kkz
	 3GBXmaTDA5vJMbvN5D95nsk0ITKw+ocn2GaWPQ9KfV1rtdxb3xWa6H4KkSXi4bkYdeVvu
	 pekXwPjPWN8LKS/YGWMkYkrBiq7C9aPZiz/6iHXUcQ+DSOHGXnxX074+omj2c/yr35w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548440;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=t7UTCfMl4gfcergY31Fgs4fZN0m6E9Tdy4a6Mdn+udM=;
	b=WOH7tSKtne+O7CiEvexFUGxlgYufFtjuHCqKMuUFl94+Aw5yrHhXdHrZ/m7K87v8r9fr
	 RrV0WZPY0IxD2tVWlXGbuyewQqQ+LDkmcnVu3K3jXep4GgHB/L/GHHt9i/OOvw8mxm9WP
	 /Xmj7xGqDKXd2/n1Zozoj9GMfGT5xIEc/BuTQk6d1hKecnBMtguTPSveG4uow3UD+/mPd
	 vvtiqWYBgMHi0iJjuLQO/e3QIw0RpwMDPpDTlEFAP25zhCUsea4O7mtMKrooUV0gb2d70
	 we0nsU5xEoZKml54azj3MFg1zaC+TgrNz1+kisABOt4A+UyuSWo/Qy1GjCGjJuDwyEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="emwue/g2";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0461606A330;
	Tue, 29 Dec 2026 12:47:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=emwue/g2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798548440;
	b=NZCTh/R/vn1qaGJxOSG5ThwTb0xIh43aTkXArgpkzuYjrpkJvCJnWoy9YG1QoOXfEn5C
	 97hbXvLbt/ZcKpl7gexoqBtpC4hjseY4CHikQkoXz/xqV6mwavAKWugj8izlN1talripu
	 yrWr4lAP0tEKsKfv3nsf61JUenBp5bpWSaobsYcxehim8EV/q2HWrTpBpeKMk64ph8coG
	 iBxawxXTtJV+aOM7Q/x96/6GWfDx/H5nKC5k+n4FKw6xWt8lCKK/vDAvbECXO9ctO83GP
	 y1j/nrw9ChSo8IMULJx9zGShiIu3OPqufaxjAiIzqsC8qVz0MBIEmtLGA9jn3OgTKUw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798548440;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=t7UTCfMl4gfcergY31Fgs4fZN0m6E9Tdy4a6Mdn+udM=;
	b=aIL/RUoNDiXufkngrXb80VUiPe17gqRzLSx6sBo2Z5vrYiovcEIhWEq2+0g56gV5OCs5
	 1xrK66/VbNsN3PC1gilaKLNhqSNeG/mbieVNmbvV6bYh1vVsfHtKqE+x1ArxhiUDTdpLP
	 pyebwrHqK8ASHaW021dWzs5AKXW/yjyCHDU+r4iU5rgpCe6Kp/d5nXx3Ye7HwWnzzDd45
	 B6WNj8vhUCVmpxb+lDwD5sEoVdAaPCmyL9yR/OBcc0TLhsXcZFmy7USPsvDG74AexQ3ej
	 LgwIWaaV2kQ4/mV8ReGxVbfiZsrXdeP4YDmNjES6suRZa4aNHzTPVcKwXXxHQTeKLUg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2BA581F000DA;
	Tue, 29 Dec 2026 12:47:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548440;
	bh=t7UTCfMl4gfcergY31Fgs4fZN0m6E9Tdy4a6Mdn+udM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=emwue/g2Ci5+BzHetWidSaazw6OkfhswAuX0uDwJt70OwlTUInUUQuHAT0dv5FKqE
	 PGqTH3Xw6E1w9YfUtfc49I/FWD/ySAxDtMFqdHcS1N58LkYmVymB+Ji6YikS6K4IOu
	 oujVHTn0nXcwZxr+kNOGN+vFjyVa9rq01jw9bW+YKvqlFoUBQoAqM9zhdD/asgATPO
	 tXZBsZMgxGUmnBwzlX5n+CoRY6q5J95HzEH6Sc925y9L4vKxYQIlmm0NEsPtJRUFqm
	 svI+1uh+ik/N7Tlb7PyL6JJkBLwnGLEAwsQGkKbrcWByEfxhFo4IxkVLEtiYvdprFh
	 BnIY/aeaiw4yg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 804365865C;
	Tue, 29 Dec 2026 12:47:19 +0000 (UTC)
From: Shahak Morag via B4 Relay <devnull+smorag.akamai.com@kernel.org>
Date: Tue, 29 Dec 2026 14:47:18 +0200
Subject: [PATCH net] ppp: look up PPPIOCBRIDGECHAN target in the channel's
 netns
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
Message-Id: <20261229-p-22-v1-1-77aac5437420@akamai.com>
X-B4-Tracking: v=1; b=H4sIANWrM2sC/yWMQQqDMBQFryJvbaD5gaJeRVwYfba/iyiJiiDe3
 bRdzjDMicSoTGiKE5G7Jp1DBlsWGN59eNHomBnykKcVqcxiRAxZ+cm72vXWI6dL5KTHb9MicEX
 3l2nzHw7rd4DrugEW8EuEbQAAAA==
X-Change-ID: 20261228-p-22-ee8bfb393a1b
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Tom Parkin <tparkin@katalix.com>
Cc: linux-ppp@vger.kernel.org, netdev@vger.kernel.org, 
 Arad Cohen <arcohen@akamai.com>, stable@vger.kernel.org, 
 Shahak Morag <smorag@akamai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548437; l=2310;
 i=smorag@akamai.com; s=20261228; h=from:subject:message-id;
 bh=rKyz9MwWW4Z+1lXWIFNlbh5v6+46NjH71R18CWKVMnA=;
 b=Le8Zr/8ZRZcfYVKM+IDXwW1t7DqEGkyPHXr6gp0JmATx4nrePQehtGgd+iGTQaLTeaDJbxNqe
 IRAOB722gASCmfHmNqKJDaAJFRcq1hnqg54HBKa6Syfxh7YRkZLekhv
X-Developer-Key: i=smorag@akamai.com; a=ed25519;
 pk=q1prGq9QL1BKPmff6tqQEAiGPqJMbq6axbIXMryVotQ=
X-Endpoint-Received: by B4 Relay for smorag@akamai.com/20261228 with
 auth_id=2027
X-Original-From: Shahak Morag <smorag@akamai.com>
Reply-To: smorag@akamai.com
Content-Transfer-Encoding: 7bit

From: Shahak Morag <smorag@akamai.com>

PPPIOCBRIDGECHAN is issued on a /dev/ppp file that is already attached
to a channel, so it never reaches the CAP_NET_ADMIN check that
ppp_unattached_ioctl() does for the target namespace. It still looks
up the target channel in current->nsproxy->net_ns.

A user with no privileges in the initial namespaces can attach a
channel in its own user and network namespace, pass the file to a
process in the initial namespace and bridge it to a host PPP channel
that is not yet connected. It can then read and inject traffic on that
session, and the owner can no longer connect the channel.

Look up the target in the channel's own namespace, as
ppp_connect_channel() does for PPPIOCCONNECT.

Found with an AI-assisted code review.

Fixes: 4cf476ced45d ("ppp: add PPPIOCBRIDGECHAN and PPPIOCUNBRIDGECHAN ioctls")
Cc: stable@vger.kernel.org
Co-developed-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Shahak Morag <smorag@akamai.com>
---
Retested on linux-next 20261221 (x86_64, KASAN, QEMU/KVM): the bug
reproduces without this patch and does not with it.
A reproducer is available to the maintainers on request.
Tested in QEMU with the reproducer (PPPoE over veth, unprivileged user
namespace); not tested with pppd or L2TP daemons.
---
 drivers/net/ppp/ppp_generic.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ppp/ppp_generic.c b/drivers/net/ppp/ppp_generic.c
index 040f7f216037..430f82780ec3 100644
--- a/drivers/net/ppp/ppp_generic.c
+++ b/drivers/net/ppp/ppp_generic.c
@@ -765,7 +765,11 @@ static long ppp_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 			if (get_user(unit, p))
 				break;
 			err = -ENXIO;
-			pn = ppp_pernet(current->nsproxy->net_ns);
+			/* Only bridge to channels of the network namespace
+			 * this channel belongs to (and was authorised in),
+			 * not of the caller's current namespace.
+			 */
+			pn = ppp_pernet(pch->chan_net);
 			spin_lock_bh(&pn->all_channels_lock);
 			pchb = ppp_find_channel(pn, unit);
 			/* Hold a reference to prevent pchb being freed while

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261228-p-22-ee8bfb393a1b

Best regards,
--  
Shahak Morag <smorag@akamai.com>


