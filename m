Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692711;
	b=pN8vHs0vcvD6zTpP2MxXCMukwFVzJzzLtlKeTobA/b+S9itPl32iNgWolbpD3iPXtgrY
	 wZOvzkrFCLZM42q4LGsVR/MKenfI982Swlbp4ZUtbcEsCi42oE7ssd047oGger7anfbPx
	 h6Ja4Z0i9NZdjbf8EqLDtcUpECyHBY+8Gh/CGe45k9ssiNUqmqHXd0mghnUK3MbywkxhZ
	 ugsi2OthnpgIsoQ1LOBaIUYpSupkt7+ZWQmCBjoQEJWw56wtWTvyxhLuNEb86fW/g46Zz
	 +HJy97k1c1FsS72Yrgn44JCOxmSt99aMTa2Q3GBLhOKPMKoiAQrt70w4x7Yl9//OjFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692711;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fPHV8RBAnftVMSNLklW9vfNg/fz3Cq5Xsdp522xGQrI=;
	b=jZQ9y6IUdYrfNp98vKa0YMDbL+qYdW1rT0MvOrFCIUNGrK1NeADpuq5czuf5IQQNooHN
	 CMpJMkPjSf+qrdIa9i1PrZYWSPR3kzBI6nAgSFBgGVqgu1+9rS6l2D0uZhZjCoDWGHFe/
	 7wEu3FRUMWPQFV4rcqlVvZ7IoXQP2kS2Yd/8WIB1DPgEdGrXg9nW5dFcv5c4XJ2Q66fPh
	 0gwaNYjuIM/hw1wmnQ3HfXBzeYP3wM80wD0pR2OguRKbr36U1ezLdc91+AQwaeapB60jd
	 1yzHAmVBRIalm5halmLwkxd+ykRj3V6wjUbKIarfFNO12oM3dLrx9MeNcH5YEHHy4/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W4jvThe6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F17606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 01:18:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W4jvThe6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED08F1F0092B;
	Tue,  8 Dec 2026 01:18:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796692711;
	bh=fPHV8RBAnftVMSNLklW9vfNg/fz3Cq5Xsdp522xGQrI=;
	h=Subject:To:Cc:From:Date;
	b=W4jvThe6CwCHCZCTvSImdu4cIocHwI23vFdAJ4dMvbiwW+u29UuFR6WlNDitA8fz8
	 xsBYmW5z5uTXT0aMgmpYN075rSz+EtKj162BnHajfWrD/6YedXVsT9fMLq8a66zS2X
	 T0UUEQsFI/c3r3q/cWtije6tvD5i9mBFu0RQGsYA=
Subject: FAILED: patch "[PATCH] inet: reject unhashed sockets during timewait purge" failed to apply to 6.6-stable tree
To: guanwentao@uniontech.com,kuniyu@google.com,willemb@google.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 08 Dec 2026 10:18:20 +0900
Message-ID: <2026120820-jaunt-ebay-4742@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 780a1d2de86a923b0dd6fb8e1fdf4ab3fcf7b0ea
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120820-jaunt-ebay-4742@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 780a1d2de86a923b0dd6fb8e1fdf4ab3fcf7b0ea Mon Sep 17 00:00:00 2001
From: Wentao Guan <guanwentao@uniontech.com>
Date: Wed, 25 Nov 2026 10:31:24 +0800
Subject: [PATCH] inet: reject unhashed sockets during timewait purge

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

diff --git a/net/ipv4/inet_timewait_sock.c b/net/ipv4/inet_timewait_sock.c
index e256c55ce9f2..5601bd03b138 100644
--- a/net/ipv4/inet_timewait_sock.c
+++ b/net/ipv4/inet_timewait_sock.c
@@ -333,7 +333,8 @@ void inet_twsk_purge(struct inet_hashinfo *hashinfo)
 			if (unlikely(!refcount_inc_not_zero_acquire(&sk->sk_refcnt)))
 				continue;
 
-			if (check_net(sock_net(sk))) {
+			if (unlikely(hlist_nulls_unhashed_lockless(&sk->sk_nulls_node) ||
+				     check_net(sock_net(sk)))) {
 				sock_gen_put(sk);
 				goto restart;
 			}

