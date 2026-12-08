Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754025;
	b=s9Qx42mFQW94LT279vuHhCrjFyHAeGGbOanUQHRCr4PhXi/PMDWKkxblya3AHCn8OiLI
	 NglZhO8/C9GU8rjUn14XF13Kh1BhQn0w2H7hH+XQI82PXnP8+8ZztUFpahxQRM0SwaTMq
	 x7eghqwAJ/YqZ185Ig2iLURJIomeoQMSl3VbXlXd6TUA6lg1Nkq3PqyBNJ+JoSeKTAZFK
	 IKvcHdf8TcxM3EoTQgBwaPM5Vrqz8TROwq2FRJ1M7Z8uKMYCbjif+8khgXe4w7S/5S8RL
	 pEh00NUf6vGrwHCsFMszf4EKPoqA++d2j8jylV3Y9QqHeUOmYaXUr/3vWGo6pU26/oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754025;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/e7FRSXDJMKD7bDBFiX7NuS6JWy5XhDSKjbBzDVxdts=;
	b=NKdPxJqQkW+ZOziSjP9ky5XFnY71O9cBeKEk/iLyfnOzpe+GXXTjYWmPGNiofFdKYw7n
	 ek8Y7tET+Nd7YbfB1AviD7QHAMALnWephF3oMY5a/+gRZ1SlrAGX8/EguEEofVAeALKnO
	 G+9rj4LVwP0zcSLU6UYxeBW08+px30Z6TycQrBbScfq+UDWGesi2Rto/peTXjYLFbUd6x
	 1PuYQXV1hi7IeI99sBkOAuQvLWWPvGoWtmSSn2gBE22OTgWOOnbqVdl6EoDPkc8WKebMH
	 xdL9BrQmOBdMv4AFjFJF1S5LVaUHgScf6phlC5N6f1sIeYiMkN3sSmctfeuOc9QQFrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xm7JS5go;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5CAD606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 18:20:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xm7JS5go
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 354911F0092B;
	Tue,  8 Dec 2026 18:20:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796754024;
	bh=/e7FRSXDJMKD7bDBFiX7NuS6JWy5XhDSKjbBzDVxdts=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xm7JS5gozoT9FNP9xy3yMY1GoE5CsFe51LxsadgKHhbuPWodeSmLCMDIJSXNiz01c
	 KSilNrBj7j+Y2frfXxWYU40QM/8b8UycIldU/qXTHxfEct260lsadC2TVDYW6NnBc2
	 i8/PnT7dJKyxSqtvg8C2nGhwIkutf+g6PcSvU2owzAQq9OvesTcfNAvNOaLREx1SiA
	 NX+AoCX7BviicH+s63McgaO9eJVccKsiaIJHdnsr8zo77axWzufUbvaXqNdIaPLked
	 /CntDQVm471r+gq+eg52OaHfcFFSj5Z6vsz4h/nXHw2iCPAhOCv8/ukiee5uTGgIXr
	 JKDsH9jpkwkLw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Wentao Guan <guanwentao@uniontech.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 2/2] inet: reject unhashed sockets during timewait purge
Date: Tue,  8 Dec 2026 13:20:22 -0500
Message-ID: <20261208182014.3343368-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208182014.3343368-1-sashal@kernel.org>
References: <2026120820-jaunt-ebay-4742@gregkh>
 <20261208182014.3343368-1-sashal@kernel.org>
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

From: Wentao Guan <guanwentao@uniontech.com>

[ Upstream commit 780a1d2de86a923b0dd6fb8e1fdf4ab3fcf7b0ea ]

A shared ehash can retain a stale pointer that is recycled as an
unhashed SYN-cookie request from another dead namespace. The namespace
recheck alone accepts that request, and
inet_csk_reqsk_queue_drop_and_put() can then operate on an uninitialized
timer.

This is the inet_twsk_purge() counterpart of the validation added for
established lookups. Recheck the nulls node after taking the reference.
If it is unhashed, drop the reference and restart the purge instead of
operating on the recycled request.

This was found by review
commit 4e2b3ef19e0e ("inet: reject unhashed sockets during established lookups")

Fixes: 740ea3c4a0b2 ("tcp: Clean up kernel listener's reqsk in inet_twsk_purge()")
Cc: stable@vger.kernel.org
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Signed-off-by: Wentao Guan <guanwentao@uniontech.com>
Link: https://patch.msgid.link/F92442AF3AAD7C83+20261125023123.4185642-2-guanwentao@uniontech.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/inet_timewait_sock.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/inet_timewait_sock.c b/net/ipv4/inet_timewait_sock.c
index fc961ca4c7c2b..79697f30e0e41 100644
--- a/net/ipv4/inet_timewait_sock.c
+++ b/net/ipv4/inet_timewait_sock.c
@@ -310,7 +310,8 @@ void inet_twsk_purge(struct inet_hashinfo *hashinfo)
 			if (unlikely(!refcount_inc_not_zero(&sk->sk_refcnt)))
 				continue;
 
-			if (check_net(sock_net(sk))) {
+			if (unlikely(hlist_nulls_unhashed_lockless(&sk->sk_nulls_node) ||
+				     check_net(sock_net(sk)))) {
 				sock_gen_put(sk);
 				goto restart;
 			}
-- 
2.53.0

