Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628493;
	b=lSjNBjtR5fOIa0MiKq1JPNQ5qUmtwF2QrJjnPaDEJvuNqOwRq2eV0waLPeTFC103GKNI
	 OSiA4Zd93pmwcIdd1fJvAjCmqp/4KrAB037pMX9dBGVg0ldM81CA5N5hp099uQyTSubBf
	 Eb7TzAC1FJGA0/W7v72TTqdnPNlnz6Jv0QBrIpQYOpEAjNXH5PVaTi0tX7RCgl0hJxV6p
	 pNqercfUe60cujtSASS7PoFigh/U/3ZlOOSPTmfYz3bwmGp7WXIRzd9FTaM+H07dZoy5+
	 0mXUHOo+g+nd8E6OFkUJ3aVbyMXFuwXm989UEGD0EvlkaQ8ib16OPxXSnwvsi6C7WqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xdDKLSO9dYdV/U9XN/3uemXkwiSsiggmJoYXVNqv6/o=;
	b=wfx0STjA32gly7tXwf++IXL9UggNqBXKi6sHY9843UfcAm78fePHF678QSezk0KnqKSB
	 Whg8qxrlBXItCKZAt8lHsriuXzXsJZlIET3w2Ehfd0hKatqO1kZ4H4utBoGELkZaWhLaG
	 L+1rt2lzQ4aKhiFBG6WPs2xfB7VgSegXqC1v/cgAjAk8qSxBbRIE74aQ8h/YHCf05atkf
	 m9ZQssAED8JN7RX0aAAv44pAaDxmfXDd5rpjj+Kikk6e6y/IYCZ/PUbE5y+eVtoTVYh7w
	 jcdWzDUIvA9NIsAvmFsLfk57l2xc9XieMa9ckCbfN5cClMRAf/NM3TZpWRaao2OpMUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GgRciX7S;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1698606A32F
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 21:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1698606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GgRciX7S
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd999df950so17716755e9.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 13:14:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797628491; x=1798233291; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xdDKLSO9dYdV/U9XN/3uemXkwiSsiggmJoYXVNqv6/o=;
        b=GgRciX7S1PaZzKQngWW9LNd6xNX0UE0UQ+sREOjy+hKt1ixhcJYye9mGKhq0ql+Gzc
         NzMGJQWeEdb8SIosnlagZLc6teafap8y/FzVGSn91+rvQJY61pzwkN9aC+ef2VYDbTJC
         f39fr1Pe2NSfPHH+ETe1HJiLjxr9F7mAbP5uG/4Oj/mXSaovWg5OzezssKM+UFKvAfsc
         p39vLf3qA1VV3PjpMjLQozsty+vNqILKeNFePE/VJzviRasnB6wjwTULVNbp0SLkEYfI
         Fak0Ght/h4t4Yhbv/Ifz9FYu5FQoAlRa31I3QGQr0IyF204SAdXjZErlCzNhvdUpT56X
         vIyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628491; x=1798233291;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xdDKLSO9dYdV/U9XN/3uemXkwiSsiggmJoYXVNqv6/o=;
        b=MTtzj2YoF1NZ0fzV7LOJKBn7eUmxnW90/iLlLXs4sTyT7hvaeZ4GhXD03291UvnARe
         WIqPeGUrSgyfAJ39xILplxJpFVPZ6f1SRZDdHLppqAsJfdGEXk6jf10B7v1vfpCtHCzh
         ZxuS+Wor4KNAIQuRxJLFkK3ENKvcTQIjQUwPbkRW6aF9Ok7f69LvwZBCFlG1qWi4QoCq
         HFGFG6gPYwu1endPRWboG9FCA7zOUa2ZWZVKszVKdMnJnzIq8UHAVgPK2eu62bAJUKId
         32tdayZMJ7scPoBeABrZZALlRceAUsX1atcdz+eHVx9va6amJhT0lP8s94OK1LwuNs+i
         cyhQ==
X-Forwarded-Encrypted: i=1; AL+hErEJchPhGu1a8vi4o8RkDfQWzjTOfBP6ViFNXDjdWcK/YOwWHmMrXtFFR4qCSRd9CI9e8ZLiGSo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1uWm8A+c16NZWcxxq0izGVYdyYzh7T/MV0qdnK3NBwtEIPSHY
	iDKEGwTuwqSfZ5n/hUOXqKkLfTrxIcABConC5Ol9/Kl2Pc8YEOKVabU=
X-Gm-Gg: AZFdTZfDriHZ5DZWZBCEouQOFHL/SuC1YgHqxGgbH4ad+eVtwUdDHRwlI3evBe+MEsJ
	blmARrjbVTSfpdVkdTqKUWFhnNgMNQtwdE39yXRrORHmRahCxSo84FPR346qFNT9rHRo691wdko
	ZoIMhwFONAAwgJgzQyPQy80QA8Kp0tQK4L7AQd1+wSWoFaMk/9fDY9pTCS+r3b+g0ST04Cq446S
	hgtP0HgjvhlDkPjMcg1wryhitopqsSiXz4oruiZ13enLHcLH/Lsc7+C+gUAmikwna97oswhgsOi
	ZAnO0AdNz/iWJO3cA1NABZXmo1bXyf2wrMgE8Wg6hJJVPhUXrONxnsg1c/03q6yLUs8NbGWlNv6
	uCmNp1Y0EukbJ2JsUFwx2J/DmOwq7JTRB7f63DLwXwx4tI4XV4fBS/nmxDrX0p8Nk6vswDiyfej
	rh9L3PRRkm/ouIY3rYx6HMivX8bN7CKHJGS+9wJEoba3seDSo8TwAlWcsMJvx1okkKe9lagpEFO
	LxzzB16wLNxHxgIVnrW2gIEFDiox9LHUE2uJY13UOr4fGbxUMF2cTkDMMZdD3zIWjOw27m6c0t9
	qJqW5P/kaq2kWw8Zsq2YrLIQzNhLQJi2nroA
X-Received: by 2002:a05:600c:4ece:b0:4bd:9b82:b9d4 with SMTP id 5b1f17b1804b1-4bd9e0b0349mr130500585e9.8.1797628491017;
        Fri, 18 Dec 2026 13:14:51 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm13550916f8f.55.2026.12.18.13.14.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:14:50 -0800 (PST)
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
Subject: [PATCH v3 nf 1/5] netfilter: xt_owner: pin file with get_file_active before reading f_cred
Date: Fri, 18 Dec 2026 21:14:37 +0000
Message-ID: <20261218211441.2833814-2-tristmd@gmail.com>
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

owner_mt() reads sk->sk_socket->file->f_cred without holding a
reference to the file. Since the file slab uses SLAB_TYPESAFE_BY_RCU,
a concurrent close() may free and recycle the file object, causing
stale credential data to be read through f_cred.

Pin the file with get_file_active() before accessing its credentials
and release with fput() afterwards.

Found by manual code inspection; not triggered at runtime.

Fixes: cdec942ac2006 ("netfilter: xt_owner: no longer acquire sk_callback_lock in mt_owner()")
Cc: stable@vger.kernel.org
Acked-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 net/netfilter/xt_owner.c | 27 ++++++++++++++++-----------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/net/netfilter/xt_owner.c b/net/netfilter/xt_owner.c
index 8f2e57b2a5868..75fcff0ce21aa 100644
--- a/net/netfilter/xt_owner.c
+++ b/net/netfilter/xt_owner.c
@@ -10,6 +10,7 @@
 #include <linux/module.h>
 #include <linux/skbuff.h>
 #include <linux/file.h>
+#include <linux/fs.h>
 #include <linux/cred.h>
 
 #include <net/sock.h>
@@ -65,8 +66,8 @@ owner_mt(const struct sk_buff *skb, struct xt_action_param *par)
 	const struct xt_owner_match_info *info = par->matchinfo;
 	struct sock *sk = skb_to_full_sk(skb);
 	struct net *net = xt_net(par);
-	const struct socket *sock;
-	const struct file *filp;
+	struct socket *sock;
+	struct file *filp;
 
 	if (!sk || !READ_ONCE(sk->sk_socket) || !net_eq(net, sock_net(sk)))
 		return (info->match ^ info->invert) == 0;
@@ -77,14 +78,13 @@ owner_mt(const struct sk_buff *skb, struct xt_action_param *par)
 		 */
 		return false;
 
-	/* The sk pointer remains valid as long as the skb is. The sk_socket and
-	 * file pointer may become NULL if the socket is closed. Both structures
-	 * (including file->cred) are RCU freed which means they can be accessed
-	 * within a RCU read section.
-	 */
 	sock = READ_ONCE(sk->sk_socket);
-	filp = sock ? READ_ONCE(sock->file) : NULL;
-	if (filp == NULL)
+	if (!sock)
+		return ((info->match ^ info->invert) &
+		       (XT_OWNER_UID | XT_OWNER_GID)) == 0;
+
+	filp = get_file_active(&sock->file);
+	if (!filp)
 		return ((info->match ^ info->invert) &
 		       (XT_OWNER_UID | XT_OWNER_GID)) == 0;
 
@@ -94,8 +94,10 @@ owner_mt(const struct sk_buff *skb, struct xt_action_param *par)
 
 		if ((uid_gte(filp->f_cred->fsuid, uid_min) &&
 		     uid_lte(filp->f_cred->fsuid, uid_max)) ^
-		    !(info->invert & XT_OWNER_UID))
+		    !(info->invert & XT_OWNER_UID)) {
+			fput(filp);
 			return false;
+		}
 	}
 
 	if (info->match & XT_OWNER_GID) {
@@ -120,10 +122,13 @@ owner_mt(const struct sk_buff *skb, struct xt_action_param *par)
 			}
 		}
 
-		if (match ^ !(info->invert & XT_OWNER_GID))
+		if (match ^ !(info->invert & XT_OWNER_GID)) {
+			fput(filp);
 			return false;
+		}
 	}
 
+	fput(filp);
 	return true;
 }
 
-- 
2.47.3

