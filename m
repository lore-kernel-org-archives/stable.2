Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628494;
	b=RD3q6ve8Z7lOCIgJ6nRBK/3HXQk5X1QZxU8o0X4PoBgiGdiCIT7Ayx0cFayg92vXS14x
	 1m7D3gACUJ2n2gCPfcu5oWiPjDMW/FRaxrJPVPxmPG6ukpJfk5zpOxjv9PpSkob1TpIB2
	 P4J+IjqdrWNu8k8SeGKN99FroBALF3lnEiyHkrhTJH/ISp8NDfpb9RIr6/WkafYteMecc
	 gQ7LR8qsCciudNP9favGeUZPG51PlhiX2N9VgdPr5YAj2VkJzF93C3H3tXCTkwbMTHuSY
	 IMLl9mUXKfhrYMXfn0zkDr36rsfnuOXOO3SQvS49KwKCenLA1Oggt99ATqm4Xx50cnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tphHLi50L0OAJ80CnA8ogw1Bd6+ZNUL2byKFsenSCsM=;
	b=NVjD71FufbqMUk6h9CqFgEY7cZgBcBhMh0Ap+Ll2oIsbBeX6PiBFpx5VHsZP7tDzZGRB
	 RbxB/g+mYGE/D1Kd8Och2iYXNHe7DLBGepyAP0uMO4MXsxBuv+gJV13LHr4EKx3cJWVhO
	 6z/3DoFaVBKYvzLhu3rCf0QTBOkEq7q4V29MPAo+NbqSE59dTpckbp5YMP0+17ALg1ify
	 BbARX6jpG0ZZRUzAhscqHtiTFipVXEyOa1l2rECg00+qf4oHEoHgAs/bsjzfp+ZwZcBEN
	 ptOW+Cg24KlYv8Yqr646WpYx+WX3Jo2Wqm3ptOecJ8WzLy0/j4T1jeL4PUEctsCj4TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zR8LhT+8;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23EAD606A697
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 21:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23EAD606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zR8LhT+8
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so10420375e9.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 13:14:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797628492; x=1798233292; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tphHLi50L0OAJ80CnA8ogw1Bd6+ZNUL2byKFsenSCsM=;
        b=zR8LhT+86EB2ZhH59HhzfHHkmCAEa82SR5020AO2fbkW/lUlsDl4D5vnbJuC1+arin
         /XrXyEP+mttjx3Hjx4dOFOjeYob7h7g5WK5HYKAPKyOF0y7jYqTjj8ENr9uoZW63aB+w
         rBF6MrbKuG6ICMbd5zNQFOa9DiORFyZpG3WmGxFlH/aDnaJrreFkYhuiFfPy7WhTHwjY
         EMpUYUcu64IMVvkFgVeWq5nEb6ER+bZraDj1f284/xqH5HAb4g8zIGbx37xD8fTTVy/l
         U//7D353uHR6KoEPxfe5d7hHTNQrVV1Yvfrjzr9nbGbhaMUGLHU4tPg3Goq/qsW/GTDs
         xFsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628492; x=1798233292;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tphHLi50L0OAJ80CnA8ogw1Bd6+ZNUL2byKFsenSCsM=;
        b=X7WTC9Bpif1dHgeTVCJRcRIBR0ZUHYvaxIR0DEIviiu3BKtyVLUm/OX4wnYKEYZKE7
         MC4cpKYxk07pYp1yHwFLbnogOce27sK9HDIr5LFw/6d3gl9LL6jYXTGJ6peE9XygkZNA
         4iWwd7U9bZ0IJE/WdBv7r2qJdmgr9/DH3dUVfJFF3pxFdsteRq7CIkAvF9tDOXSV8nlx
         Ugqn5ogOyWCAEIXO4hWVVEfnwVR0cpYHHAKjWpyXJrkyUxAnouUErOai4F3VkI+ZRkMl
         QAY18nuA0W/9qjyjkSFy7nNU/GDVDDDd3BfCCwTv3CWm2z3+MsVTRuTxx+5N1rkg85+Y
         cKDA==
X-Forwarded-Encrypted: i=1; AL+hErEJdU8kYULcoAwoi4GU6sZ+dewQ7dNYWnCBNx3iOH4N3e7Bs8c3bZqgMSw/YNQi9WWIo86ifwc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHq4kEetN/qyKAJ1NSttryquVMHefFglyg2ggpIvlfZG4nI9XS9
	SBzLS9IWSCzFrSV4L8Z6HB5qqVNimaLkE6n6O/WytLsQi22nf9kTb3E=
X-Gm-Gg: AZFdTZe6Z5CevbAshfFtUtwR1UHzpaHTC9X4QXzT81uARc9iipvIPsBS1Zc17ExGt4u
	j3SuSYABTYY0xIHYbnRtTeLTzVXpWKvF43FnBO8Kcu8d4V0vunpqEn2zB9Ie68ZvM23WG/J2p86
	VIbWI8BwUa6BtLSi5FNGBDMQZlgZBJgLxUexvyPxaP0O4RHnCWUMesgnNPdYq+h9z/ElZaALeiw
	EfYryiRDfZQazqxPbUsBFhTJZGvDuOM+JACrh6u9VnW1vHpxGdvM2hbs34hUWIEoZERVTtLg0VF
	BtDEtYLBx1HwlscsgjRG/p9ckWdMrHHVGwT9Fp0vwE7w1bH+4XgvfnRSzez+RYWqcYTgiTU55cj
	UpX0/svcRtVKTjIr6YkMloKpUMBryAYo+gpyH7JPhToF7F5cQPEHyG63Bvsk/RwFJY5MBLDPT1q
	VDt6+l2TEKqbKdm3icczeL/3O1v5731EDcLNOTcRuM0TzC3sRhZDNCSoTMwN7XOkmStS5Vgkcpt
	vOg6VIEmdlB3+ZlgtBjVUBXZILG5JUu7gGZSDW09tWj2MFU4JIBBJG0fu79tbengMjIet+bFPA0
	RGIDugsF2LDA2bQ/h8GMn0/7MwyhO1PViTlE
X-Received: by 2002:a05:600c:3154:b0:4bd:991f:a67d with SMTP id 5b1f17b1804b1-4bdaddd9bedmr25867365e9.7.1797628492523;
        Fri, 18 Dec 2026 13:14:52 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm13550916f8f.55.2026.12.18.13.14.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:14:52 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	Eric Dumazet <edumazet@google.com>,
	Christian Brauner <brauner@kernel.org>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	linux-kernel@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 nf 4/5] netfilter: nfnetlink_queue: pin file with get_file_active before reading f_cred
Date: Fri, 18 Dec 2026 21:14:40 +0000
Message-ID: <20261218211441.2833814-5-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218211441.2833814-1-tristmd@gmail.com>
References: <20261218211441.2833814-1-tristmd@gmail.com>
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

nfqnl_put_sk_uidgid() reads sk->sk_socket->file->f_cred without
holding a reference to the file. Since the file slab uses
SLAB_TYPESAFE_BY_RCU, a concurrent close() may free and recycle the
file object, causing stale credential data to be read through f_cred.

Pin the file with get_file_active() before accessing its credentials
and release with fput() afterwards.

Found by manual code inspection; not triggered at runtime.

Fixes: 013e2f91d0a4c ("netfilter: nfnetlink_queue: no longer acquire sk_callback_lock")
Cc: stable@vger.kernel.org
Acked-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 net/netfilter/nfnetlink_queue.c | 35 ++++++++++++++++-----------------
 1 file changed, 17 insertions(+), 18 deletions(-)

diff --git a/net/netfilter/nfnetlink_queue.c b/net/netfilter/nfnetlink_queue.c
index 5eaa314ed59f5..acdc242f59495 100644
--- a/net/netfilter/nfnetlink_queue.c
+++ b/net/netfilter/nfnetlink_queue.c
@@ -22,6 +22,7 @@
 #include <linux/netdevice.h>
 #include <linux/netfilter.h>
 #include <linux/proc_fs.h>
+#include <linux/fs.h>
 #include <linux/netfilter_ipv4.h>
 #include <linux/netfilter_ipv6.h>
 #include <linux/netfilter_bridge.h>
@@ -578,29 +579,27 @@ nfqnl_put_packet_info(struct sk_buff *nlskb, struct sk_buff *packet,
 
 static int nfqnl_put_sk_uidgid(struct sk_buff *skb, struct sock *sk)
 {
-	const struct socket *sock;
-	const struct file *file;
-	const struct cred *cred;
+	struct socket *sock;
+	struct file *file;
 
 	if (!sk_fullsock(sk))
 		return 0;
 
-	/* The sk pointer remains valid as long as the skb is.
-	 * The sk_socket and file pointer may become NULL
-	 * if the socket is closed.
-	 * Both structures (including file->cred) are RCU freed
-	 * which means they can be accessed within a RCU read section.
-	 */
 	sock = READ_ONCE(sk->sk_socket);
-	file = sock ? READ_ONCE(sock->file) : NULL;
-	if (file) {
-		cred = file->f_cred;
-		if (nla_put_be32(skb, NFQA_UID,
-		    htonl(from_kuid_munged(&init_user_ns, cred->fsuid))))
-			goto nla_put_failure;
-		if (nla_put_be32(skb, NFQA_GID,
-		    htonl(from_kgid_munged(&init_user_ns, cred->fsgid))))
-			goto nla_put_failure;
+	if (sock) {
+		file = get_file_active(&sock->file);
+		if (file) {
+			const struct cred *cred = file->f_cred;
+			__be32 uid = htonl(from_kuid_munged(&init_user_ns,
+							cred->fsuid));
+			__be32 gid = htonl(from_kgid_munged(&init_user_ns,
+							cred->fsgid));
+
+			fput(file);
+			if (nla_put_be32(skb, NFQA_UID, uid) ||
+			    nla_put_be32(skb, NFQA_GID, gid))
+				goto nla_put_failure;
+		}
 	}
 	return 0;
 
-- 
2.47.3

