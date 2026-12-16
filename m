Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420706;
	b=XM7CXKA86x6tftCN92sPuzWY8jqtjZ2umhEzKvjcHoKReNk5jr0kpUm66ISOccdtPLxI
	 G2i69ctdCX1FWaVE/jaZjrc5tb6AI2+YFGA4F45XowOgkYcaFWIwI+oCURlTgWDQ3Wi16
	 5YllNLRNtiBzfFbkozMVLdmgldENIrcRaNms0CzIxz3+Qia48qj7Gq1CwrawQraI6+nGN
	 3WwrLdLCPXgVzOG2ozK0ShprtCstpInaNRLExKjQcFV7Pbz+IY05ME57TA6vdeIItipQg
	 vDvdtz9+dUTfEKyrGgcKqVnoLglSg8ml/tnYfYcUvL890YZ+Q3VcjVTL8CfwevtsjYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420706;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UjXS7corz11H2DjaodzM7Zqf7haz+b0Qu7iaFb9YC64=;
	b=VJ8aRz0H9GK5K0p/j9DTT+DCTS/St9giC+ovXV94SQQolkOFqxKomRp8b93Hab5mMu9R
	 2qiTqyTNGv4PCO6QGL7olCjjAl0K3kuHaHPTrSQq0F+an4u3p99RC3jr19Gft9gZMH8tr
	 Yl0CT5Kr3jRxIpFY9WQaDJ5xZT99ImSoCagyE97qnMScry7Q3zZp683xRcURpJQqrU4Yl
	 hmoBf0coWvHWYCQCcQ/kUWE1/S8L78qSFhbVQhSdcAmbd6yDcJ/q7PVdYDvYBaHfS5Szn
	 tXHxH5t8eRe8ZACDany/lpthGzwUeQR5bywuPjlA+uLxGoF0lVlyzL/jkmD4pukqIkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X+MHXLS8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E84606A321
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X+MHXLS8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC62B1F00936;
	Wed, 16 Dec 2026 11:31:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420706;
	bh=UjXS7corz11H2DjaodzM7Zqf7haz+b0Qu7iaFb9YC64=;
	h=Subject:To:Cc:From:Date;
	b=X+MHXLS8sSKFiFsr2ocrkC7XAbfIbge2EjXxqBz+9Fd0nYhLAkZCgk2Gj1DLsUN66
	 SPyhfgHilapxnaGnULo6g6URmvPJuiyWf12tjXJACrrsH0+VZHcHLvSOm91t++fFLo
	 yTzFY6NDBGgaUB4nhIFh+FQgnE4pWIVg+wFJSaRc=
Subject: FAILED: patch "[PATCH] perf/core: Drop css refcount on perf_cgroup_ensure_storage()" failed to apply to 6.1-stable tree
To: wangqing7171@gmail.com,mingo@kernel.org,peterz@infradead.org,stable@vger.kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:54:01 +0100
Message-ID: <2026121601-richness-edgy-37d0@gregkh>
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
git cherry-pick -x 5637dd68129a35e0935eda7e7989a86e6d17ff52
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121601-richness-edgy-37d0@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 5637dd68129a35e0935eda7e7989a86e6d17ff52 Mon Sep 17 00:00:00 2001
From: wangqing <wangqing7171@gmail.com>
Date: Wed, 2 Dec 2026 16:53:12 +0800
Subject: [PATCH] perf/core: Drop css refcount on perf_cgroup_ensure_storage()
 failure

perf_cgroup_connect() takes a css refcount with
css_tryget_online_from_dir().  If perf_cgroup_ensure_storage() fails,
the function returns without dropping the refcount, so the css is
never freed and the cgroup cannot be released after rmdir.

Fixes: c2283c9368d4 ("perf/cgroup: Grow per perf_cpu_context heap storage")
Signed-off-by: wangqing <wangqing7171@gmail.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: <stable@vger.kernel.org>
Link: https://patch.msgid.link/20261202085312.3185133-1-wangqing7171@gmail.com

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 4ab3919ac78e..f8bf01479f8f 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -1148,8 +1148,10 @@ static inline int perf_cgroup_connect(int fd, struct perf_event *event,
 		return PTR_ERR(css);
 
 	ret = perf_cgroup_ensure_storage(event, css);
-	if (ret)
+	if (ret) {
+		css_put(css);
 		return ret;
+	}
 
 	cgrp = container_of(css, struct perf_cgroup, css);
 	event->cgrp = cgrp;

