Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798674166;
	b=f93920iOvBx5yhuJ8HHmSz+t5R4/7UVLDMET4EOIs3EwyT23Bp5CZfymlN+V9ZCHPAtY
	 TSKW2uNoj9qly6gOOzgu3mrN0vMF81axqgrkVt1w2QUAffXSRxwdEQAErzMLfL2NPus0G
	 mzPvo6KfSmGwMyj1vHJxeR3DNqpImgfwYzlGwcTGXEnfRncU176fKLqL/FmS2L2baZOIi
	 Vh4liaIJuCnr7IZDeNSvfQk3wXfO32LIcTJkp6nyg4jssj8TUoKfakXJkUHHjpSlqghRf
	 XUYn6B0OO579zPk60C2z4yT9P0KdT6AMNgfutBMIM64sAClVtBl+WdOyLk5s4dD6s8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798674166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t5i67QSf0ZY70LeLf8TJVNYqpGZCCBmjAbUDJSRPPzE=;
	b=DE8Vdwik9kD5tQqWqAwZfBtO/ItsbVMJeVM1/fE7iUkDuAUWLxGFKzTCB4Y3RXpBf9zT
	 WFYavA+XM4+JMczQxC5M3fdyGe5n0jUHLrKf5jWJHMGz8S9PheLFihkbh/Wgxoirly3G/
	 fygU16tJFobo84DJL9QA7i8bvKvYbNnpt8ESuss3BMJupLPNBDXW4AqZAsIJEDpR+rBll
	 7xNw2JlseidJ93yE6oExLEyCHOzlPZ4gwhZoWs//SLQjt95P5qUUQcArnsWzgemgj3Ouc
	 CXWdWql43fC0l7YLnk7LHXs9/owViRqqHCw/heDMKgSM1kBrX8OCGwwik4K8NYLEUjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jyPkLGGM;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8489606A684
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 23:42:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8489606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jyPkLGGM
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so69198185e9.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 15:42:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798674164; x=1799278964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t5i67QSf0ZY70LeLf8TJVNYqpGZCCBmjAbUDJSRPPzE=;
        b=jyPkLGGM6oa7WEnU553O8nvYJ5QPf0jJ0+rw0Jd0HIt1eymaD2hfC4dgg1m56h22ID
         0yBJ5asywL+it7sjy8I4JVE9KWIJhTKbtlVRQv7tzvSZhUGBcsO4syHOaoNMgDpqZhnN
         MvJExw4EyDiBo5jIoOrlzdFc1yHPX3XzlthJgjYa3oBSz5lXKcaQ9NT+1NlUJeWfYPZH
         Fa2eCqkXi7QcJILGDGRVSW63vxuaD3rMwz9WrTM8ZtRuy2rqom/V10NhsglG4cqSHrZe
         s7iqwTWwAMMwrZ5PMcQTbG+3Q8YRnCy1OQ8pnbsQyxD9eUZoLEurgNQ1oatdiH/MfgCU
         g1Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798674164; x=1799278964;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t5i67QSf0ZY70LeLf8TJVNYqpGZCCBmjAbUDJSRPPzE=;
        b=e0Bo5WVIYn05nZMpbUQDXJ2t/WNH9OX/w6Fmb+5R6jh93WGAMYnO4/kMef/USvH10d
         pxiM3FBuUeg5nOO3+lh3OK1Q4mgji3XlcK516Bwc5ORpfayzMtNv33E0248C+QdtW1gd
         PyNF5IwRBLcuejslxcI6ELmiNl9jOUGwJDAJdVGWx1Nuo7Jve5SxbAaGv72MCA5lTzOM
         RwDJDtNxyrxFU72H1P3F0836VJhZwhR9X7rKRcJv1da31oU6394pZMs+WhZEznBkGUjH
         EmHHoTpJ2MujG0mh/uICy6pD1LODsGQGxTd1t22G8JdBNFxj1zAybNHi5tyMiQ2exe9Z
         ctFw==
X-Forwarded-Encrypted: i=1; AL+hErEZokvViqNiJHRayAw0a3JBrMWfrCl9dV+VccrZP+89uiJOshYz5M3LkiQVhdxZYuvj/8GUoOo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhgwz6hgocMgeMrKmVGTazuTUCVPKAwaZRXGDN20ZlAiAsCqO6
	YLoIpjR3WuxE8qo7IBHY+nSaHO/nqeeUl1SaA2lWUYoWFNm6T+QR4M0=
X-Gm-Gg: AZFdTZfy08kpaPujKebat0lYWOX6ICNAKKEvknxpFzVzFdpWEEEwokS71seGyEz7As9
	Kcg4D83XjrHISB60glgN6TCzAfmv1xtk3MgBdESR79GS0mWFQUSgV2lS+xR0TpLZ8PSx+n2TWgw
	CqwE63kgAdQ6/EhHxvpIh36jA7g8hgnrda3lM3VLtPmwJM1h/hODD7ktaUaV6bcErgZ5URw9+FV
	Akpq075wRp6f1G2DhgmoZumG1L5Q7HTAsCz187oJyN4XULAJSvjrRmRVeJhFmKGapZrzNAzs6Ss
	7LVKLGXfbbxWIJ45mdE7MNT9ZOnggSAurvmhNEqEngWYOQ+tssYWWWD1PrMK9qPDnyoNJXVnoe8
	crrtRqz4XoBpabxPpNPOqNvjdPY+4SGZ73hI7eMyJSEFnlgWc/+zbqVEV9KNsoptC0jEIhVP8mb
	uzcaHifKCtbDU9qcYYgj076vGbZxEC8dehFfGPq4nQ0F1CkbL/ee/iwW0JoFrX6L2f1p2g3xauV
	VICoiy0zd9W2TIFyer4AdaHLip/b2jaddzsxl4t2IQLeZ14aJJszLzcWVXNj23oGwdVHhmHUFkp
	czBAI2QHKf+6KggZMn79ZFvE5kU1NOC4Vp06fOo6ZuYXGpFeNz4=
X-Received: by 2002:a05:600c:4ed2:b0:4bd:acdd:b37e with SMTP id 5b1f17b1804b1-4bdcf8c6ademr428328075e9.35.1798674163946;
        Wed, 30 Dec 2026 15:42:43 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm520979555e9.0.2026.12.30.15.42.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 15:42:43 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
X-Google-Original-From: Tristan Madani <tristan@talencesecurity.com>
To: jhs@mojatatu.com,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org
Cc: brauner@kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v4 net] net/sched: cls_flow: stabilize file credential reads against recycling
Date: Wed, 30 Dec 2026 23:42:34 +0000
Message-ID: <20261230234234.3472078-1-tristan@talencesecurity.com>
X-Mailer: git-send-email 2.47.3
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

flow_get_skuid() and flow_get_skgid() read sk->sk_socket->file->f_cred
without stabilizing the file pointer. Since the file slab uses
SLAB_TYPESAFE_BY_RCU, a concurrent close() may free and reallocate the
file object, causing a stale credential read through f_cred.

Take a stable snapshot of sk->sk_socket with READ_ONCE to prevent the
compiler from reloading after the NULL check, then read sock->file with
READ_ONCE to capture the file pointer. After reading f_cred, an
smp_rmb() followed by a re-read of sock->file verifies that the file
was not recycled between the credential access and the check. This
avoids taking a file reference altogether, so the fix introduces no
atomic operations on the fast path and cannot trigger fput() from BH
context.

Found by manual code inspection; not triggered at runtime.

Fixes: 0ede61d8589cc ("file: convert to SLAB_TYPESAFE_BY_RCU")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Changes in v4:
- Replace get_file_active()/fput() with lockless READ_ONCE + smp_rmb()
  re-check to avoid fput() from BH context, which could defer socket
  release to the shared delayed_fput kworker (Willem de Bruijn)
- Remove linux/fs.h include that is no longer needed
- Eliminate per-packet atomic RMW overhead on file->f_ref

Changes in v3:
- Use READ_ONCE(sk->sk_socket) for a stable snapshot instead of plain
  dereference, preventing compiler reload after the NULL check (sashiko)
- Reference the parallel netfilter series that fixes the sibling sites
  with the same pattern

Changes in v2:
- Use get_file_active() instead of get_file_rcu() since socket->file is
  not __rcu-annotated, fixing sparse warnings (Jakub Kicinski)
- Include discovery method per sashiko-bot request
 net/sched/cls_flow.c | 58 ++++++++++++++++++++++++++++++++++++--------
 1 file changed, 48 insertions(+), 10 deletions(-)

diff --git a/net/sched/cls_flow.c b/net/sched/cls_flow.c
index 2e1825f09ea17..8183a24fc7fe8 100644
--- a/net/sched/cls_flow.c
+++ b/net/sched/cls_flow.c
@@ -208,25 +208,63 @@ static u32 flow_get_rtclassid(const struct sk_buff *skb)
 static u32 flow_get_skuid(const struct sk_buff *skb)
 {
 	struct sock *sk = skb_to_full_sk(skb);
+	struct socket *sock;
+	struct file *filp;
+	kuid_t skuid;
 
-	if (sk && sk->sk_socket && sk->sk_socket->file) {
-		kuid_t skuid = sk->sk_socket->file->f_cred->fsuid;
+	if (!sk)
+		return 0;
 
-		return from_kuid(&init_user_ns, skuid);
-	}
-	return 0;
+	sock = READ_ONCE(sk->sk_socket);
+	if (!sock)
+		return 0;
+
+	filp = READ_ONCE(sock->file);
+	if (!filp)
+		return 0;
+
+	skuid = filp->f_cred->fsuid;
+
+	/*
+	 * Ensure the credential read completes before verifying that the
+	 * file has not been recycled under SLAB_TYPESAFE_BY_RCU.
+	 */
+	smp_rmb();
+	if (unlikely(READ_ONCE(sock->file) != filp))
+		return 0;
+
+	return from_kuid(&init_user_ns, skuid);
 }
 
 static u32 flow_get_skgid(const struct sk_buff *skb)
 {
 	struct sock *sk = skb_to_full_sk(skb);
+	struct socket *sock;
+	struct file *filp;
+	kgid_t skgid;
 
-	if (sk && sk->sk_socket && sk->sk_socket->file) {
-		kgid_t skgid = sk->sk_socket->file->f_cred->fsgid;
+	if (!sk)
+		return 0;
 
-		return from_kgid(&init_user_ns, skgid);
-	}
-	return 0;
+	sock = READ_ONCE(sk->sk_socket);
+	if (!sock)
+		return 0;
+
+	filp = READ_ONCE(sock->file);
+	if (!filp)
+		return 0;
+
+	skgid = filp->f_cred->fsgid;
+
+	/*
+	 * Ensure the credential read completes before verifying that the
+	 * file has not been recycled under SLAB_TYPESAFE_BY_RCU.
+	 */
+	smp_rmb();
+	if (unlikely(READ_ONCE(sock->file) != filp))
+		return 0;
+
+	return from_kgid(&init_user_ns, skgid);
 }
 
 static u32 flow_get_vlan_tag(const struct sk_buff *skb)
-- 
2.47.3

