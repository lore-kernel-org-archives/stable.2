Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.154.239.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654098;
	b=cV238IIRObfPO/wumQkH9U+SiOkX9dVEKVHXLRqB1lLDi7A5mJ9+m+Iti1SMQ6hKALrN
	 HoFuErN3v16bDWsZgI6NBpe0yW6ZIb+Ivd7Ak6yv9ov55OSJBEy/V85avH47Tz0H3hND1
	 H9b3wNQN+PuOLtaWUwUDRomKPUrNyRyFu2+1wqwIIiCLMytQdN6vxp6dBh1UIM9cPVx3X
	 YJhYkQD4leqWUU3BxWH0BzJGd8d2Qyu756JpelxgzBSe7yFO0THjeoArOO9530RlYohqW
	 sT8Do5dbfgusrtLgJqvVJ15Ae5sL6NVanmpxgx8dn+yw7I5SRkM6i5YUEvx6khWHpYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654098;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=Msvim3kQi35KtXEw48PFBfTRSnhFbqQeBNMTpOghDwY=;
	b=AkJ928QXbRfZmWB2fWjxvQaAxl+lXQ++PzQ+b/tX+gLKfvsUyn8QHkpeRIGKvhrYaKww
	 WwlpFOrVsXplSK2piR+BEhDL5VgYfXho/+dMSnx2EBeTXtr1ayIaEvxi1XYCeq+WmFlQd
	 AGfruJWpWFPv7fGHbLro9PVwQ6q/xvLnpryaJcR6lAPjw/Lf28UjQEiFZ1Pr+/7XPVVO+
	 EHCWrlY+paN77IlzOgwVHaInpD2awoa5SjjR5nbVdgVDPVuO0kwdK9wUQojpMuXUG8DYU
	 WcIB+R7O3bCwuCRbHLFQpVFHu86CahIa4S8LOdGZ+pzOR8qIFGCaRJYBKbwDVdl2pMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex-team.ru;
	spf=pass smtp.mailfrom=yandex-team.ru;
	dkim=pass header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b="muOv30M/";
	arc=none smtp.remote-ip=178.154.239.207
Received: from forwardcorp2d.mail.yandex.net (forwardcorp2d.mail.yandex.net [178.154.239.207])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD8A606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 18:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AD8A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=muOv30M/
Received: from mail-nwsmtp-smtp-corp-main-57 (unknown)
	by forwardcorp2d.mail.yandex.net (postfix) with ESMTPS id 21BD6808D0;
	Wed, 30 Dec 2026 21:08:08 +0300 (MSK)
Received: from [127.0.1.1]
	by mail-nwsmtp-smtp-corp-main-57 with ESMTPSA id 68s9pY3tLqM0-E3GpdcNw;
	Wed, 30 Dec 2026 21:08:07 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
	s=default; t=1798654087;
	bh=Msvim3kQi35KtXEw48PFBfTRSnhFbqQeBNMTpOghDwY=;
	h=Cc:To:Message-Id:Date:Subject:From;
	b=muOv30M/ravKBTR/ecA45wldsGHw/tJTwigwJ7noRFQe0caYShb4WmOO3b7RNI9/3
	 p4HEwdjliB4AbdCo76OkhYVoYeSTBT9V+bKx2lFpmGYTlyVpwa+lM+AOaPSTNnA86h
	 xIydW0CvsItkg5UGpijtuw3m+oIZ+mxSm4W8l5do=
Authentication-Results: mail-nwsmtp-smtp-corp-main-57; dkim=pass header.i=@yandex-team.ru
From: Mikhail Rudenko <xyzzy@yandex-team.ru>
Subject: [PATCH 6.12 0/2] selftests: cgroup: Fix the test_core build on
 6.12.y
Date: Wed, 30 Dec 2026 21:07:49 +0300
Message-Id: <20261230-b4-stable-6-12-selftests-cgroup-v1-0-139c58168f19@yandex-team.ru>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNQQ6CMBQFr0L+2m/aYgrxKoZFWx9YQ4D0F2NCu
 LsVljOLmY0EKULoXm2U8IkS56mAvlQUXm4awPFZmIwyVptasb+xZOdHsGVtWDD2GZKFw5DmdWG
 4pmkVWq9qS6WyJPTxexweZK/aUHdaWf0bIf/jtO8/VWuAPYkAAAA=
X-Change-ID: 20261230-b4-stable-6-12-selftests-cgroup-ea7780e8b036
To: stable@vger.kernel.org
Cc: =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Tejun Heo <tj@kernel.org>, Mikhail Rudenko <xyzzy@yandex-team.ru>
X-Mailer: b4 0.15.2

Please backport the two missing prerequisites for named cgroup v1
hierarchies to 6.12.y.

Already backported in Linux 6.12.119

  selftests: cgroup: Optionally set up v1 environment
  upstream d74cd7864ffa -> 6.12.y e7ae727fa6c5

The backport added a fallback for systems without a mounted v2
hierarchy. It uses two definitions missing from 6.12.y, so test_core
fails to build even on v2 systems. GCC 16.2.1 reports these errors on
6.12.124.

  test_core.c:873:14: error: 'cg_test_v1_named' undeclared (first use in this function)
  test_core.c:906:61: error: 'CG_NAMED_NAME' undeclared (first use in this function)

Missing upstream prerequisites for 6.12.y, in application order

  1. upstream 0925275a173d07786bfddf453f629f78d7fc4278
     selftests: cgroup_util: Add helpers for testing named v1 hierarchies

  2. upstream dd7588e455f847d3b0108d9981b1fcff4441f77b
     selftests: cgroup: Add support for named v1 hierarchies in test_core

Patch 1 supplies both definitions and selects the thread membership
file for each hierarchy. Patch 2 skips v2-only tests on v1 and avoids
writing cgroup.type during thread migration on v1.

Both commits cherry-pick cleanly onto 6.12.124 and test_core builds
with the pair applied. Both are already in v6.18.

---
Michal Koutný (2):
      selftests: cgroup_util: Add helpers for testing named v1 hierarchies
      selftests: cgroup: Add support for named v1 hierarchies in test_core

 tools/testing/selftests/cgroup/cgroup_util.c |  4 ++-
 tools/testing/selftests/cgroup/cgroup_util.h |  5 ++++
 tools/testing/selftests/cgroup/test_core.c   | 37 ++++++++++++++++++++++------
 3 files changed, 37 insertions(+), 9 deletions(-)
---
base-commit: 09a2004a91529cb0d1d87b7b0b10c9c344595113
change-id: 20261230-b4-stable-6-12-selftests-cgroup-ea7780e8b036

Best regards,
--  
Mikhail Rudenko <xyzzy@yandex-team.ru>

