Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642383;
	b=jxjfm8jXyrNwas+qUoFC/iB3qT1hZzpWIQ7W+5iYezLp4RDQW/JGdo838PbXu1K3ppZo
	 ajCzTCItEj3aDidx107II1XZBG4tBUMPPJSuFSXOgnVBGuYjLnpPf9R4DSr93NYhwuOcq
	 pvsuF4iiQFfbC1HJAA150eIsdly67UZuSkgd3DNlVLskf9xlXKlzZyCMkJ+V8fNUyUqvs
	 YxMZqfpNSzj94NTemb7wJtiXVhpAHsFCdpkkC2sJXQtmA3TL1aGwcS6ObUThH0vyGCqia
	 yvpztkPYoH1OsM0WtFefVudL9lchiN3+c2teemW+UqlOBJbTPsZSIH57F574lZ2dGdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dsb+gaQfTZIT0cue7QNUHECBGC16E7O7yWDZU74heJk=;
	b=s8iResCbwEOD+Ea19s2GJV+mU47ydh7hSckh4UaU/ZC5mAS8G0tOEL2ew8w38mk+PHiI
	 6Rm1JwMtQ+DCr0p8irEABNBqqQFmPCp6oBCzyDSzf0z8Gh/mmHVFavzEMrTgO6WYOGMDD
	 ocgsiUK8R4KsTPtZ7U9jMlbaPC2z2OBwgJMXzbtm4/ibtdPs1SeqF9aObkN3iCHgsf5Lv
	 0OwrPZH8bBAuAIDLWi8fnUtvXeoiA2Yl7zrCXWU6yL+yfl3Cbjm44p3USjjAuNj5mSwG2
	 vjsE1PRdPEL7aGEqSY3YRBF5HP0c8/hMbvhB9PRazTpJfc7QWnhSG39q5xJeCHLtQBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iWR6haNb;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38347606A32D
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 01:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38347606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iWR6haNb
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso23797945e9.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 17:06:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797642382; x=1798247182; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dsb+gaQfTZIT0cue7QNUHECBGC16E7O7yWDZU74heJk=;
        b=iWR6haNbIV5LfJ6It9KCFSOlyh7qP2hbTiGdzW8hW6xH05blpc2Xzs5y7FocUOMdSD
         hjgvdNf/qAruBauWxCVsIsvm7QQdGG1cyeMrPNTgARufirKOaLbah5HM/baHd/mrh9PI
         gMmZn3feRd64WfGAWSTbHLkSKCEoMVdxyh/JjTwaXRNTNICuDJfqA4qyFRkcFbFhnzok
         7yByxNSfuPhjDYfFdmemGCWPgXYGgtdwAE1MFdU+Stm4aOPP0j3YN2LoO4Ra0TyVYICt
         M2wwZm9ddi/Fr2Iwq1t64cqF42YSa0VACGvIGIVhtg3LT/nMrbTj6YIck2uXfptLyZbn
         XURg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797642382; x=1798247182;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dsb+gaQfTZIT0cue7QNUHECBGC16E7O7yWDZU74heJk=;
        b=ebboP/Musu6g9jJnkotmpts736zfa+UVZN4I3zbGFU9WsLHrqqkkG3jKs4D2DajINn
         mSqXk6rpiRAmkltjroKbT+hjV/drJOQ0mUy8WWnRnBeDwsnVpJgXNsderQpmxKmpejLp
         veV9KThmCTlZ38QSZe8KP4rEaPpIh7zeJTt9OZj9KFKnJMMCK3GzwuLRe4TuKn1KNHfR
         kTdVKMnnpcEEdeAvIIsrwPSwNactk5vCrkXCRa+VZX7z3gT/8SVc9hGAjXmNoj4klKUt
         Q2bKZYPuXvTUSHGgH5bgWXInza85p5BUaQhsSL4XiIl9s71ybL5/Bn+gmr28DJ76xubE
         NqrQ==
X-Forwarded-Encrypted: i=1; AL+hErE0+gSj7HjfSCb40YKg4GnqRiWcBbZGZCbPpPV2SwMDosw+qxUMYliyWBskDMNdTMjUCAy4tbs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZTFk9JHA1jW9SgGr6E3UXAg2ulFB2XwkL7BupQesMOPaR+mm6
	GIZ2ejyuJVyGtHTdzsJHmHx/yKr6FwiFID3QSSAMPCcXUWuTeR/pnwQ=
X-Gm-Gg: AZFdTZfAbtpPJggMMJUhoSbSHu2fVcs1cCnmDRoGk5E9u2KQsc075nfxl4khR6uT6yR
	3HA/1cX7JyYi1/KCZ1QPin4IJCtmpewjhRBJTqK3kld4AmqWdJ2oHYNO3exr/0kNiIV9TQu0aMs
	vX/9s85fpalLSpAQ5BMtRdyRrl6ugjcrgvoGyGOIGomtcoZd3z53pSlWMOFIKPHGoOK4790xEyg
	I3eGJsmSHm/FlfJbxPmg+k/y75iEMJ0crkDbPWhKrDeqIQnX0HmqkLbTPsWgaTzcFUO7qhzHlbl
	8LDaeeXs2gdJ6HrDsgdKYPtjjs/ZbZ9dRP7zejbao+nfcqxnaVdIlQ55cbJPUL7DP9OgXw1Jdzc
	Ad2aLpLUI39/MKhP3ll7PrOtkRX9m+hRymttIsUlzyCFTNbVOaakbeY1HtoLuhKRet9Ez0Uonk/
	rjuHKDVK08bviyemyg99Xc6xJ7XBdmJm1p5j+Rs/B2Qnkmx4vEXgv8+0exWHng0LY6fAsVDgTaz
	beNI1A3BNh47996xm4RTe7dkR6EqP+kZJEEQyhfp8G94kBqO6cOABMnq68+LQcsbXhEUMxQGPuy
	c8vl7tC8NsBxIQgyOQ1IP6i3vIiFpNth2Qjd
X-Received: by 2002:a05:600c:8b65:b0:4bd:93ff:caad with SMTP id 5b1f17b1804b1-4bdb25a2bcfmr377745e9.33.1797642381400;
        Fri, 18 Dec 2026 17:06:21 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm6620215e9.14.2026.12.18.17.06.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:06:21 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v3 net] net/sched: cls_flow: pin file with get_file_active before reading f_cred
Date: Sat, 19 Dec 2026 01:06:12 +0000
Message-ID: <20261219010612.580663-1-tristmd@gmail.com>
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

From: Tristan Madani <tristan@talencesecurity.com>

flow_get_skuid() and flow_get_skgid() read sk->sk_socket->file->f_cred
without holding a reference to the file. Since the file slab uses
SLAB_TYPESAFE_BY_RCU, a concurrent close() may free and recycle the file
object, causing stale credential data to be read through f_cred.

Take a stable snapshot of sk->sk_socket with READ_ONCE to prevent the
compiler from reloading after the NULL check, then pin the file with
get_file_active() before accessing its credentials and release with
fput() afterwards. The same fix pattern was applied to the equivalent
netfilter readers (nft_meta, xt_owner, nfnetlink_log, nfnetlink_queue,
nf_log_syslog) in a separate series.

Found by manual code inspection; not triggered at runtime.

Fixes: 0ede61d8589cc ("file: convert to SLAB_TYPESAFE_BY_RCU")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Changes in v3:
- Use READ_ONCE(sk->sk_socket) for a stable snapshot instead of plain
  dereference, preventing compiler reload after the NULL check (sashiko)
- Reference the parallel netfilter series that fixes the sibling sites
  with the same pattern

Changes in v2:
- Use get_file_active() instead of get_file_rcu() since socket->file is
  not __rcu-annotated, fixing sparse warnings (Jakub Kicinski)
- Include discovery method per sashiko-bot request

 net/sched/cls_flow.c | 31 +++++++++++++++++++++++++++----
 1 file changed, 27 insertions(+), 4 deletions(-)

diff --git a/net/sched/cls_flow.c b/net/sched/cls_flow.c
index 2ef449706638b..6ff6f2064b35f 100644
--- a/net/sched/cls_flow.c
+++ b/net/sched/cls_flow.c
@@ -17,6 +17,7 @@
 #include <linux/ipv6.h>
 #include <linux/if_vlan.h>
 #include <linux/slab.h>
+#include <linux/fs.h>
 #include <linux/module.h>
 #include <net/inet_sock.h>
 
@@ -208,10 +209,21 @@ static u32 flow_get_rtclassid(const struct sk_buff *skb)
 static u32 flow_get_skuid(const struct sk_buff *skb)
 {
 	struct sock *sk = skb_to_full_sk(skb);
+	struct socket *sock;
+	struct file *filp;
 
-	if (sk && sk->sk_socket && sk->sk_socket->file) {
-		kuid_t skuid = sk->sk_socket->file->f_cred->fsuid;
+	if (!sk)
+		return 0;
+
+	sock = READ_ONCE(sk->sk_socket);
+	if (!sock)
+		return 0;
+
+	filp = get_file_active(&sock->file);
+	if (filp) {
+		kuid_t skuid = filp->f_cred->fsuid;
 
+		fput(filp);
 		return from_kuid(&init_user_ns, skuid);
 	}
 	return 0;
@@ -220,10 +232,21 @@ static u32 flow_get_skuid(const struct sk_buff *skb)
 static u32 flow_get_skgid(const struct sk_buff *skb)
 {
 	struct sock *sk = skb_to_full_sk(skb);
+	struct socket *sock;
+	struct file *filp;
+
+	if (!sk)
+		return 0;
+
+	sock = READ_ONCE(sk->sk_socket);
+	if (!sock)
+		return 0;
 
-	if (sk && sk->sk_socket && sk->sk_socket->file) {
-		kgid_t skgid = sk->sk_socket->file->f_cred->fsgid;
+	filp = get_file_active(&sock->file);
+	if (filp) {
+		kgid_t skgid = filp->f_cred->fsgid;
 
+		fput(filp);
 		return from_kgid(&init_user_ns, skgid);
 	}
 	return 0;
-- 
2.47.3

