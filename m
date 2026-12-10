Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930567;
	b=4RXHLuQy5YUZuy3ACJSfoDULPyq5wd5X2/SWYXKw1mQDV3yZPJNsdVYtKkUQ8pMtx9UA
	 h57mf6KRQUJVZidK8zv0E7xAC1OGrMn4VqeetWzQzAlgjqj51TmzeugPlgZ5c4FlygInt
	 cd7cvM5kjXVGYDveE5EFt8vQdkwvX679Tf1OyP97cMTFxQnRNUfN5SGtZKfu7LMR8qP/N
	 Wu+hSW9+5nYsWSJsRWSHpXhr3NlcmmkEMbjoBTz0xscFVToBtPeJ5ukuOQgr8/Q/PSct+
	 yEMAC0zdDAc3bHH5RPWTCu27Y46WjpWlaeOjeEv7QfvbOaamicEljZwzkoMRJxZVFbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930567;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BzQQG/1DOhaxEDd/OspTxhv0LTDtvB6lmXppKOwbD6A=;
	b=F/GVQYAVkPUCYZv72sESzozf1Nz6hbbVd3jLPSts1nrFq4sWX7DS/8azk1nLNjooONue
	 pVgIkFgHxKAsQixZ7l+Pjl4o2HhJI6DSNQQ0HBlMEmJfCZbzNNWcKYpPYqV9KcXMxYlrd
	 XZYgo1hiHRxj/W6NfvQJxSyGiDCr6Y1ALz95CHO2qqMF6qBmAnzF2YiQAGOq6NYhjgbb6
	 IiL5bBAjhFRbL3aE0K/B1AuIz9Qn6rZPNoJy/gSYtzCnIXHBs6/Wk1CA1Dz5MNSh8wf9u
	 dtaJ8ILIK4FDCsXMYUSlCUCvbWyX3wWLYHurZ+K0ZUk/dkC/Rd6CLFA+QsDIhrGJ2og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="K/fqtifG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E05606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 19:22:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K/fqtifG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 894B21F00936;
	Thu, 10 Dec 2026 19:22:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796930567;
	bh=BzQQG/1DOhaxEDd/OspTxhv0LTDtvB6lmXppKOwbD6A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K/fqtifG29basc/leNXVNQBmo1FZe7IGJGhiU4spJEiYOLKsYlceFKRBehz9oywkg
	 tuWisUOKgYScDcvYi5Da1VXmU8Vyf+OfNUxa7UCqYCM0Aeatr6isGqdlUdlewP5kUE
	 7RU6C4gmZ+6hh/NPQWfiplG3xWv/kXFuEpEOiJPcpZ/Vx3Xm7mxbVxRfFlGXe7Wc+/
	 4W77uM7eS9qXZcFuTsWolx9JVQ0UubtU48Hz27GN0qVMea26ARVEvqe3FraucFNO9i
	 xAA20xy36QaESVAvQIAkuNvqfgGUmqmpVXLY6q283XjyIFykeKJsjKIrkbhhCr0FQP
	 3A5wkUQqWhTLw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Kees Cook <keescook@chromium.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 1/2] overflow: Allow non-type arg to type_max() and type_min()
Date: Thu, 10 Dec 2026 14:22:44 -0500
Message-ID: <20261210191924.4107629-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121056-litter-islamic-e03a@gregkh>
References: <2026121056-litter-islamic-e03a@gregkh>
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

From: Kees Cook <keescook@chromium.org>

[ Upstream commit bd1ebf2467f9c5d157bec7b025e83f8ffdae1318 ]

A common use of type_max() is to find the max for the type of a
variable. Using the pattern type_max(typeof(var)) is needlessly
verbose. Instead, since typeof(type) == type we can just explicitly
call typeof() on the argument to type_max() and type_min(). Add
wrappers for readability.

We can do some replacements right away:

$ git grep '\btype_\(min\|max\)(typeof' | wc -l
11

Link: https://lore.kernel.org/r/20240301062221.work.840-kees@kernel.org
Signed-off-by: Kees Cook <keescook@chromium.org>
Stable-dep-of: ccdf17db1bca ("selinux: reject a 65535-byte xfrm context that ctx_len cannot hold")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/overflow.h | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/include/linux/overflow.h b/include/linux/overflow.h
index e1e1c29abb561..4d8036015b7e9 100644
--- a/include/linux/overflow.h
+++ b/include/linux/overflow.h
@@ -31,8 +31,10 @@
  * credit to Christian Biere.
  */
 #define __type_half_max(type) ((type)1 << (8*sizeof(type) - 1 - is_signed_type(type)))
-#define type_max(T) ((T)((__type_half_max(T) - 1) + __type_half_max(T)))
-#define type_min(T) ((T)((T)-type_max(T)-(T)1))
+#define __type_max(T) ((T)((__type_half_max(T) - 1) + __type_half_max(T)))
+#define type_max(t)	__type_max(typeof(t))
+#define __type_min(T) ((T)((T)-type_max(T)-(T)1))
+#define type_min(t)	__type_min(typeof(t))
 
 /*
  * Avoids triggering -Wtype-limits compilation warning,
@@ -130,10 +132,10 @@ static inline bool __must_check __must_check_overflow(bool overflow)
 
 #define __overflows_type_constexpr(x, T) (			\
 	is_unsigned_type(typeof(x)) ?				\
-		(x) > type_max(typeof(T)) :			\
+		(x) > type_max(T) :				\
 	is_unsigned_type(typeof(T)) ?				\
-		(x) < 0 || (x) > type_max(typeof(T)) :		\
-	(x) < type_min(typeof(T)) || (x) > type_max(typeof(T)))
+		(x) < 0 || (x) > type_max(T) :			\
+	(x) < type_min(T) || (x) > type_max(T))
 
 #define __overflows_type(x, T)		({	\
 	typeof(T) v = 0;			\
-- 
2.53.0

