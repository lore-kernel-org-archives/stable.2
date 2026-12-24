Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798136524;
	b=kNWYy5eQA35tHwio7JaL3UaRl1TUjkTWXCvIxnyey6epv4575xf7PvFmpRXolgW2G4rI
	 jJfv2vfqHyJV2iiTokMyyIhBql3ri32i1XfnSwRzJNxA3DYaKQoMnGyVhMfLu2fBe98pB
	 IaRT09+n81LFm7XQAuAIjaSh6f4AEzxPKEG1PSl5qh+8AuPvK1vhsFARtICyezTUhPJdZ
	 nbntbtmgFdrWIQVgoY3UI+3vT9PbcOTrEeCaC51ZQL6+QN88hp33nxSP5m/+WwYvvaltX
	 extQ6dN8gy43SYl0heygDwIRwHkAtRvlY6N+UMepZQtmiBLoyJcYGFMsZDtOQ2HuTjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798136524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oi7Rg545PLCI4PQ8PMU/EcNe0rSWa430PHh6yoeA+BA=;
	b=XTLl+6+O4NEwgXwCkAqbBuAn47ZixZTLdUWPjZzUHEO/Rwswv47QpefzlAaRIYl0sPLW
	 KjCg28L8YvqdXGtrJMoJVHSqg0khKGI0DaoWqFVWjG/7+up12xugFiFOECTmdGWxUC5HM
	 1YLXH34rqkGm4pQa+29mSg5Y7oGJyFzqOU20lgxUF6aysX8AMO9DAf1eWTv8lP91ew+z9
	 2EDfd/4I0gZsu37Unf2yBXSdisTj4DrIGAjrrF24Tn6erbeKfyhxFp9aRfKIgOvjjGeho
	 BBz4sNXDysnUl3Ga2hLezEWK1kO0XnHGE0rCLI7kJPhEdNUryLVdGsZhH/zufNRIhlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensec.in;
	spf=pass smtp.mailfrom=opensec.in;
	dkim=pass header.d=opensec-in.20260707.gappssmtp.com header.i=@opensec-in.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LelN513k;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 232BA606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 18:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 232BA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=opensec.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensec.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=opensec-in.20260707.gappssmtp.com header.i=@opensec-in.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LelN513k
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-46556b9e02cso2394603fac.1
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 10:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=opensec-in.20260707.gappssmtp.com; s=20260707; t=1798136523; x=1798741323; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oi7Rg545PLCI4PQ8PMU/EcNe0rSWa430PHh6yoeA+BA=;
        b=LelN513kiJQHvJrd9xM4W+kXiu76AVzWe81fRysGe3uYk0tRDT3GUZ4/aDcmPZQ68l
         Mlz+0R52M8tAo/XsI5zLqSLZceb8twPOlCYbT8Yiy7HZ6EwVrBjUb7Li+3YoQB0vIQzy
         4TcqxS8qf93djEvIE9VVKLLSVNuDmE8dCqLLWDy6m4VzL6KLDzMZv3v9UFDfT36GaU3Z
         iFjJ9/l+Q8vcmC/+XU4wytj/UmoSBpge3HJUVsDls5/Pr1sSwtqbpWFrvNEOmJUFVojT
         dWD9x63/6OdIJctcoOYytptQ0ZLJQrsIfR0D74nEaC3eFE+5e6REDZZUuVYWmmllIft6
         VD4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798136523; x=1798741323;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oi7Rg545PLCI4PQ8PMU/EcNe0rSWa430PHh6yoeA+BA=;
        b=mjMwPYZV2AL6VhmkbzEgApxgz9S41ZWTrQAPap6gK+VPffSY0aCPgQFKRfdx1taj0g
         gTMHhfcvUifrsSuBrwagg6JsRfFZ8DSfAUw19l3uqxmljFW1m+uOlsOeB3X0MPv+GXmP
         HyCRCcpDsWKqPkpP3VcJe5BTi/uM9FRpaLGUXGaQkZYFbyVDjkwUPoPodsgPelxMbvPR
         /nXUw/np1uMY8iMZKj2GRC3gbecoTYDIWBkhiz5bsNgytfon5MVadSMIBl924CLRqymU
         Ilph79eZP7PuFXPcoqC8M5aQ3liiC6zoBOjboAt2v6HDv4Zpx1aPDr7qImzv15NNkVG5
         BuIQ==
X-Forwarded-Encrypted: i=1; AL+hErEo3aoZXceTGsifqZTC1ZT3tUFGePg9rnlXyMiHtlNHRakkd8un/Mu1fMhzvv9zOKivXoK/j7E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBTBT/MtrgeVsqcBWUurKnSnzxxLEo6+CXvvedeBJBQ7++303n
	S6B86c96D7UPUjdyxafTYX6r2YqASOAcwYQnEmyZwaSjK5G0zOlggc27oIeaCP0gLGj6
X-Gm-Gg: AZFdTZc97lG6jn2BwNs6o4ZQVatjf/gC6rZLtnqmGiW0u5Gpl1xH2UEmtq2F8H5EIMn
	EIyvUrdi77PLY01uqEPWmy+RPW4UQQsfUMxEZU0uPxb+g1nyRjj806RbQLbueiaMTwHS4yUhpPA
	m9aIT9H8OiwKYjwohamFP3QAwPvVFeQGP52eCqS9RFb34pH3/SuIkIQjJHE9V0EFmUWxH05SQck
	nY4tOXcH6+7uKumgomBi0yyzHpLJyCIYbeOlzgqNXztHd5s1fXmMSNfqEaqeUQXKohUbuOosnk6
	EKMGRT+lSZCKhNrAhp84KWBY/59EKd3F3GMdBoIhNjjBhH3AtMN7nzuXaEZ0JKj6z6WylZKO6l/
	ZRsksh49xsBmaO/BW4o/xvsdhyQh5qM0f8H2e4n9K67dSTO8EhO8ssTTRQt3/Jq9rU+RAiwDF31
	6309dNbjj+QtjVUU2e5u8Dk5b8zyth7ZL1UHImFhqzfDEWkVlZyzfLMUQCDmo5BUZeDjNHi8NEK
	R42/36R7L5YuDrvLF0GIQXib+a+zu5TolFW3f3TVBeclulrGJLKsTBdbZbs1jbjUuoQYt3ibTdj
	ScqQ1+jztCARLBvA2ymzzPqoSpAvyStBxWlRvnn4xKdRTB6eLJpxaJvwrd0052SWJIUaSKIoBJT
	FBreNmLHTHoMYytA=
X-Received: by 2002:a05:6870:3189:b0:4e1:9e43:ba52 with SMTP id 586e51a60fabf-51a77bf6c80mr6782316fac.22.1798136522713;
        Thu, 24 Dec 2026 10:22:02 -0800 (PST)
Received: from m66706.contaboserver.net (m66706.contaboserver.net. [207.244.246.6])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-519b4a6e261sm8843146fac.11.2026.12.24.10.21.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:22:01 -0800 (PST)
From: "Kushal Khemka (OpenSec)" <security@opensec.in>
To: netdev@vger.kernel.org
Cc: cel@kernel.org,
	kernel-tls-handshake@lists.linux.dev,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	"Kushal Khemka (OpenSec)" <security@opensec.in>,
	stable@vger.kernel.org
Subject: [PATCH net] net/handshake: require CAP_NET_ADMIN to join the tlshd multicast group
Date: Thu, 24 Dec 2026 12:21:47 -0600
Message-ID: <20261224182148.3562938-1-security@opensec.in>
X-Mailer: git-send-email 2.53.0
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

Any local user can join the "tlshd" multicast group. The kernel takes
any listener on this group as a sign that a handshake agent is running,
and then waits for that agent to answer.

On an NFS server without tlshd, each AUTH_TLS call then holds an nfsd
thread for 5 seconds instead of failing at once. If the server has few
nfsd threads, a few calls per second slow down NFS for all clients.

ACCEPT and DONE already need CAP_NET_ADMIN, so a listener without it can
never act as an agent. Require CAP_NET_ADMIN to join the group as well.
l2tp got the same change in commit 41055751bb7b ("l2tp: require
CAP_NET_ADMIN to join the l2tp multicast group").

genl.c is generated from the netlink spec, but ynl_gen_c ignores flags
on multicast groups. Add the flag to the spec and teach ynl_gen_c to
emit it.

Reproduced on an unmodified mainline kernel with 8 nfsd threads and no
tlshd. uid 1000 joined the group and made 4 AUTH_TLS calls per second,
while another client ran GETATTR in a loop:

                     nfsd threads waiting   slowest GETATTR
  before this patch  8 of 8                 3.5 s
  with this patch    0 of 8                 0.02 s

With 16 nfsd threads on the same machine only 8 were waiting, and the
other client saw no delay.

With this patch, joining the group as uid 1000 fails with EPERM. tlshd
running as root still works, and a mount with xprtsec=tls succeeds. The
handshake KUnit tests were not run for this change.

Fixes: 3b3009ea8abb ("net/handshake: Create a NETLINK service for handling handshake requests")
Cc: stable@vger.kernel.org
Signed-off-by: Kushal Khemka (OpenSec) <security@opensec.in>
---
 Documentation/netlink/specs/handshake.yaml | 1 +
 net/handshake/genl.c                       | 2 +-
 tools/net/ynl/pyynl/ynl_gen_c.py           | 5 ++++-
 3 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/Documentation/netlink/specs/handshake.yaml b/Documentation/netlink/specs/handshake.yaml
index 0498ada2dd97..6c55e5b8a42a 100644
--- a/Documentation/netlink/specs/handshake.yaml
+++ b/Documentation/netlink/specs/handshake.yaml
@@ -140,3 +140,4 @@ mcast-groups:
       name: none
     -
       name: tlshd
+      flags: [uns-admin-perm]
diff --git a/net/handshake/genl.c b/net/handshake/genl.c
index 26e3efec64ca..9b7576b0d515 100644
--- a/net/handshake/genl.c
+++ b/net/handshake/genl.c
@@ -44,7 +44,7 @@ static const struct genl_split_ops handshake_nl_ops[] = {
 
 static const struct genl_multicast_group handshake_nl_mcgrps[] = {
 	[HANDSHAKE_NLGRP_NONE] = { "none", },
-	[HANDSHAKE_NLGRP_TLSHD] = { "tlshd", },
+	[HANDSHAKE_NLGRP_TLSHD] = { "tlshd", .flags = GENL_MCAST_CAP_NET_ADMIN, },
 };
 
 struct genl_family handshake_nl_family __ro_after_init = {
diff --git a/tools/net/ynl/pyynl/ynl_gen_c.py b/tools/net/ynl/pyynl/ynl_gen_c.py
index 3fdf5efb618a..cc9579e23a7e 100755
--- a/tools/net/ynl/pyynl/ynl_gen_c.py
+++ b/tools/net/ynl/pyynl/ynl_gen_c.py
@@ -3140,7 +3140,10 @@ def print_kernel_mcgrp_src(family, cw):
     for grp in family.mcgrps['list']:
         name = grp['name']
         grp_id = c_upper(f"{family.ident_name}-nlgrp-{name}")
-        cw.p('[' + grp_id + '] = { "' + name + '", },')
+        flags = ''
+        if 'uns-admin-perm' in grp.get('flags', []):
+            flags = ' .flags = GENL_MCAST_CAP_NET_ADMIN,'
+        cw.p('[' + grp_id + '] = { "' + name + '",' + flags + ' },')
     cw.block_end(';')
     cw.nl()
 

base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.53.0

