Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563018;
	b=HVf3RheKWU708fKQkOZBVvNuPvczv5/1He1eEnvFRrJJrChzUzlksodG+Xigb8n1PtUe
	 sUxWyT93aXlUoptHoy7w/4qCz2BObojVQzjo0OZEV7tq+aQsvgpG+2jEnr5PGTY194qlp
	 zIu1Z3T3rZTJmJGiKCJ/m16UQcf+UBZvIMjtYEXxUsIXbTb9XG9mF710lmCPOBjGVp+KY
	 40DCYWYrp2er6H4pxcmG97DmAy6XveclhuCHPyuJW8r/hKWjIYiGUYzZ/q1Xd6ncntHvL
	 O3KpY+3FfZ4c33IMM0y1vLim2SKQXTGjZZSL/7mP5bCwmaXJvIiJjvzyaoqdPodfgJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BBM0jrHsld87+AGsgXDzyKUM2St9b2WQZl2t/CpTPOk=;
	b=yXSil/jeyNeW7PnScm6DY3OJu5JfyZzZhAi0hu+PQmMONiVpn/HXOXB2BaBfBIoLO4dn
	 FYLozMkpDgMJl78dQtD1o2y3kGVj1YNmbZ9DFfm/MiGWw9Ad9DQF4Cv3NllhY+TMcL/sH
	 3gV9bZkyi4RFDsSdEzVyAnelZe/SpuDMRmTeSWGtmdS4Kx4OEBwB+1jpSJSNOiJr8gpXT
	 ZVZELP4pAo/HFoKODFSZ47aYAwz13bMCB3IGYZ0qc4wtPUl7rf9udYu+kHQqKPr4fwE9o
	 7aqUdzJ+XAH5b19hTm4YfTFCF2basaH1WrSSNox/ielNsp29jIjpEX2ZnFBuHhnn2lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dFLMh1Vl;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70045606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 16:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70045606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dFLMh1Vl
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso6166625c88.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 08:50:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563016; x=1799167816; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BBM0jrHsld87+AGsgXDzyKUM2St9b2WQZl2t/CpTPOk=;
        b=dFLMh1Vl9BUcyoEk/1oxIZuvhkIk4+eumD/zwbnCQfgHm6VirVzcidIvGrhVSli3O9
         L2WyTwxlVgxYkgAZTpVSEgfzxGKjwqUgxfUye+JEajgHbiA0Shns492W1cIh+DrMBOLA
         B4Lug/+nXNS7cIgjogvD2XZ6fUDODhoGsdWT3JpZyHOn20dHT1Y3f7qMjxBTFJeAFAqX
         hoM+757OmbBaHnhtuiz8ntgKMBAleE9yzNcwm3l18Fdougw3LsKSsrAWR590j1RCXD0w
         LHGSu0zS0Vk5TqE8bty4LICvEAFa5FBeKXlbIEXiuB85i/Yc7bxb5Z28IcLlol/PkcNP
         ztyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563016; x=1799167816;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BBM0jrHsld87+AGsgXDzyKUM2St9b2WQZl2t/CpTPOk=;
        b=uZPZfHxPuri3zZ6jh/4PNOCKgy47VFQddDWDfOMhK8jG/7O8LLVTI6MjLTKBhGWNiX
         XBsVsXiD9Bx94Q6LHf6RtUwSPrxgarRWPFM2qudSraUWZ92s00FyB74/zW/LGf9IE//O
         liNy2yJf5xxwEypDbKnQWvk34oRHh4k+CLRVZfBHZNC3F+ay4HJD84QLa1R6oN0MU6nj
         HqYbYC9xrgwj+C3Xq3QiXH3UFYjlK1DngjdQmuhOWGxG7ctD0dX8Kp60SR+9OJnAS3pR
         o1xnq+p3zaW7WOr1ZHZb17M02sZr9AlatT6ZxaEZgoVafvXv7ek46Y5imwFxI+N693oU
         EB0w==
X-Forwarded-Encrypted: i=1; AL+hErGArr7dfMNcAzF+KFHwlaKyOv+ZXvxXIymhy/UOFJ07JBXsXwUvaxG2+HA9Y4LeE8p0fr6OQPg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxdbY+le1lbEEmDYoLpaBAsnoeW+5TubfXyO2qnVWqDMERvhfZ
	CCbqni2ybRwF2uDgB99SeqMyfX5aUOHxorMa0AJDH87ihMicgawPpFSc
X-Gm-Gg: AZFdTZfdHms1LvA8hOaVayfZJc0H7BUSLp1xP5U9Ayh07C+j3MHute1IT7PXL3lf5Q9
	cyjsz96e7NFIY5PZ3B82VVKNP1J0XJa24G73utOgOw895KBkZfHmethnR4NtpKL5frFPHpfabJG
	SFQrmc/eCdZ9xjXSF93p7nPokiryQAp+dAeNK7FJPDroE9rMjVPPgB9s4+Zz1ATPQbZIzPJSLNO
	A5Ek1SG9pA58jGVOCQo3HN41mTeUgIJGWMciFunFI79kPmQsxU+zPpv2dQNEDLOptTL9CLW7RcQ
	Dv4ZgX2peZZnerwOWgaLokX8qk3rl0sNx2o0Nn/53SxzTbkwwWVhXsFjlHUeQ+2x995MvVQ2SVA
	UGxa99UOuX54jI+Fio7LljLP7nsktzHuVpgK6TArS8Y2Mf41v9mJKOo0zoQEBel+hKGVvFFDRuX
	j3SDhlo7Y0uml7stsSl3XLoKsVyuYJJrdpNZ2crn6v45WkPpvmpdHmlTucXERBoUE50TS4/5yLK
	lpZIwJ27LBR3xqLocAs/RCGLVzwAorfy5mz9s+S8DQBnej4yia+8NkKvS0rdv+f6ZKCQDYXpdB+
	tEmtYhmkcAfsEUgrSYUN0k/B/n5hAChEt664XhG3WpP/cRvLCg8nLGqj1/2fY4svN1dH8NGGnQT
	FQIgUdG8FAz9bVnocb0+8GeUMboN2bmcy5TCt9TEY8f2dFwHHzp+T1bqM6oz0l5VpoIFNxLtsjV
	8F1qE6
X-Received: by 2002:a05:7022:b18b:10b0:1b5:ff72:bf58 with SMTP id a92af1059eb24-1c9b8753fb9mr22972052c88.28.1798563016320;
        Tue, 29 Dec 2026 08:50:16 -0800 (PST)
Received: from localhost.itotolink.net ([42.117.110.163])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm92518313c88.1.2026.12.29.08.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:50:15 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: dhowells@redhat.com,
	jarkko@kernel.org
Cc: paul@paul-moore.com,
	jmorris@namei.org,
	serge@hallyn.com,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] KEYS: bound the number of keyrings visited by a nested search
Date: Tue, 29 Dec 2026 23:49:16 +0700
Message-ID: <20261229164916.46379-1-ihopenre@gmail.com>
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

search_keyring_tree() limits the depth of a nested search, but not the
number of keyrings it visits. A keyring that is linked from several parents
is searched again through each path, so the amount of work can grow
exponentially with the depth. The whole search runs under rcu_read_lock()
and does not check for signals.

An unprivileged user can stay within the default key quota and still make a
single system call search for tens of seconds. In a VM with 2 vCPUs this
took about 25 s and triggered an RCU stall on 7.4.0+ (ec4bfec84). On
6.12.123 it took about 73 s and also triggered a soft lockup. The task did
not react to SIGKILL and another task bound to the same CPU did not run
until the search ended.

Count the visited keyrings and fail the search with -ELOOP after 2^18. A
search that reaches every keyring through one path only needs that many
distinct keyrings to hit the limit, which is far above the default quota
for non-root users.

With the limit the same call returns -ELOOP in less than 10 ms. Finding a
key in deeply nested and in 150 sibling keyrings, searching for a missing
key and refusing a cycle give the same results as before.

The problem was found with the help of Claude (claude-opus-5-6), an AI
assistant, which also wrote the fix, the tests and this description. A
reproducer is available to the maintainers on request.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 security/keys/internal.h |  1 +
 security/keys/keyring.c  | 12 ++++++++++++
 2 files changed, 13 insertions(+)

diff --git a/security/keys/internal.h b/security/keys/internal.h
index 4cf6b8070..6009eb9df 100644
--- a/security/keys/internal.h
+++ b/security/keys/internal.h
@@ -134,6 +134,7 @@ struct keyring_search_context {
 
 	/* Internal stuff */
 	int			skipped_ret;
+	unsigned int		nr_visited;
 	bool			possessed;
 	key_ref_t		result;
 	time64_t		now;
diff --git a/security/keys/keyring.c b/security/keys/keyring.c
index 5080047ae..092280854 100644
--- a/security/keys/keyring.c
+++ b/security/keys/keyring.c
@@ -31,6 +31,12 @@
  */
 #define KEYRING_SEARCH_MAX_DEPTH 6
 
+/*
+ * A keyring can be reached through many paths, so the depth limit alone does
+ * not bound the search.  Bound the number of keyrings visited as well.
+ */
+#define KEYRING_SEARCH_MAX_VISITS (1U << 18)
+
 /*
  * Keyrings are inserted at the head of @list, other keys at the tail, so
  * recursive search can stop at the first non-keyring.
@@ -638,6 +644,11 @@ static int search_keyring_tree(struct key *keyring,
 			      (1 << KEY_FLAG_REVOKED)))
 		return 0;
 
+	if (++ctx->nr_visited > KEYRING_SEARCH_MAX_VISITS) {
+		ctx->result = ERR_PTR(-ELOOP);
+		return -ELOOP;
+	}
+
 	if (search_keyring(keyring, ctx))
 		goto found;
 
@@ -717,6 +728,7 @@ static bool search_nested_keyrings(struct key *keyring,
 	}
 
 	ctx->skipped_ret = 0;
+	ctx->nr_visited = 0;
 
 	if (search_keyring_tree(keyring, ctx, 0) <= 0) {
 		kleave(" = false");

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

