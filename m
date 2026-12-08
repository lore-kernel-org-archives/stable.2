Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796720718;
	b=Kf032VNKL6K28Vv05HH06XPFeoggga6QYgRTTyPz9h26WGf+QPTnAY79H7a+nwqXAevN
	 REa4GuB7DTTMTiqVDYNynpZkI1MVvQLj0mqtCPmiyUx01BJTMBAAa/nd1aC1hEdtxc3vV
	 ItgcBcGbGQNZvecIKGnHh4K4YcSXeaxP2sB/0oBqIjyUZCT6taAUmPGgqIfPthhrJSina
	 lDnzbYzZDhNgluCif1YEzI/u52kj3I57dtB2X6ryRlWbwNdWmT7SdM9PdiPIWjrhkegNu
	 RfmT1PIU8U/4pLAVPlFCpFDGxFwEjETgb9aYOuBRHe++KJ2dlAzWe1Xg0in4zLfowIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720718;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Wdr8pAeeFFpLv0z/aJyJBrP6RCVY1f6JCGZvU0tPGvU=;
	b=GQeG0GykEB+Is4kdMU2CVway66IrV9nfCgTTe4+5NCtbmgo6q7KGVPTf1ypKvPZ0clIs
	 469kfh3vJO+1bxOX9OlXLWVrdhxVdAT4VRh2WmGAk7o2QIQrgOrKZU9+cdNqFJOpfcP1t
	 D9W8VnUNPmDPeRoOQQwM/5T64j9qBQfgej4SjKOxkMP1lksAQ2dEe7B30uhBgASZyPqMB
	 7jnw2llgKkPVm7JLFM8zlY6wshm0sccbZH9GU204WgGRtCUnQ4dplm+0ymqxYDJNJ+qvO
	 zccff0Od6aMfP2J8wLJPXtNQawibm+iZMbRyKTkaznj7zpCK8I0sV9YZTeFv3gOY78Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=agYWycmE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3BA8606A334;
	Tue,  8 Dec 2026 09:05:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=agYWycmE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796720718;
	b=0+z482uxU9jX/JnpVoGjTB+OG4B3Ihj2s/1VMJ8ty327r/zlY7W1yTSBDmipSIvKciwE
	 g3ivBOYYJduDWHxt6o9oTiLi3ZYiv9G6K0uChJUGXv9XdgCIb8RdPG1vzYtPPSPSTfOwf
	 +tZu+gxa3pLSDfnG0SNeBKKqfjFbBivfoKOP4EMX5pbl68xGzmL+O9mBb6SNkTqkn7c96
	 YspdWb0eU5oPKX+gianpbnnntV5wkNPy7vKtUutlb+2ig3W9r46G4BSLVmAc8JXdo4Qqu
	 l2L2+WrBjFQHrLxGHpgS1r1FcYT6p4kuioOFFLU2wIIA592KvUeZc9boZJoETTmyFTQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796720718;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Wdr8pAeeFFpLv0z/aJyJBrP6RCVY1f6JCGZvU0tPGvU=;
	b=gobZ5cjjIJi2flZkryHD8Jspv4VONRxIuA8LiRhzAzRYtUJ1S19lvQgTfqJH4//2Txef
	 gXHA1H4/1macu8ZGbgnQB5l0kU1XavHwvD0NE4wobVTveJyr1BQIBt02BZZdUHFHXlSq+
	 bk7aHPPoa6yllKE73SVBCfQGg55RC04CgZhlF3aQtGBkCXODHgWlYqXLs96mn2QHnEInp
	 GuaPzQ7hFSlEtwgwb8SxOJrklKIBw3ofro1wbmI6DI/D0JyxRyBJwqCvFeIgDc6nCYdFR
	 ot6Tz9KGL4HmxDdiFRbmkzmHDhRNlYUncdrqSrs6klri9hjaHAF4eUYQlkZEHp5nuVw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 20C7F1F00A04;
	Tue,  8 Dec 2026 09:05:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796720718;
	bh=Wdr8pAeeFFpLv0z/aJyJBrP6RCVY1f6JCGZvU0tPGvU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=agYWycmEdeu9PwoJSAiAUDl/FbWuLvCw9ol1mNKewYDQcKiIX2HafmPJiknt96zM3
	 nLRKKzrOeP0Edbe1CveEFbE5kl2NHKxq0UMerXbM1glO8h9MJGZTsqU+rsn14TKrxC
	 4gWuT1tqzDAL3oKEur+K4yUyUMac3M+CGpjF6cuzqMIzWTWLO57JobUlAqjfKPLP6k
	 V/XeWXrfvbUflU2/woJOr/UOmTEjls36IILB7ylfD/mgIO/f1y9X2B4RUpnUsiu8K6
	 6IlH1suzo2JddcXHLtTV5WPWChZNRZfXkjTlco9CBdw263XZiw7aVrsVNKvVyqQ6pe
	 ywgj/YXaVBclw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9E18951237;
	Tue,  8 Dec 2026 09:05:17 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Date: Tue, 08 Dec 2026 17:06:02 +0800
Subject: [PATCH v2 2/3] kunit: fix NULL pointer dereference when filtering
 on module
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
Message-Id: <20261208-kunit-attr-v2-v2-2-f40884465e4c@qq.com>
References: <20261208-kunit-attr-v2-v2-0-f40884465e4c@qq.com>
In-Reply-To: <20261208-kunit-attr-v2-v2-0-f40884465e4c@qq.com>
To: David Gow <david@davidgow.net>, 
 Brendan Higgins <brendan.higgins@linux.dev>
Cc: linux-kselftest@vger.kernel.org, Shuah Khan <skhan@linuxfoundation.org>, 
 kunit-dev@googlegroups.com, Aveline Noir <jm5905938@gmail.com>, 
 Rae Moar <raemoar63@gmail.com>, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796720760; l=1335;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=3A4HSo8hElU+PTfSrxlrstQPbYWIyO8dWM6yB40HxA0=;
 b=Ik76drPhecEIpRiXSdhwEns8EERSis14AbhjFcefoYRjT2hp9+YMLBGD0xq1/EXVOjl63P11q
 Ek4cObF42bGBCu+0meR0sIofwo1RkRdSVu7DcbkUSQMkyFqv9TPSMQk
X-Developer-Key: i=3514767322@qq.com; a=ed25519;
 pk=VaXiL+9MRiErF9XrJB+1t1IDrfFIVne11twJP7ImNgY=
X-Endpoint-Received: by B4 Relay for 3514767322@qq.com/default with
 auth_id=1791
X-Original-From: Miao Tianzhong <3514767322@qq.com>
Reply-To: 3514767322@qq.com
Content-Transfer-Encoding: 7bit

From: Miao Tianzhong <3514767322@qq.com>

kunit_filter_attr_tests() looks at the attribute of the test, the suite
and the default value.  A test case without a module_name (or a suite
whose first test case has none) gives a NULL value, and
attr_string_filter() passes it to strcmp(), which dereferences NULL and
panics.

The handshake tests and the Rust KUnit tests in the tree leave
module_name unset, so a kernel with those tests built in panics when it
is booted with kunit.filter=module=<name>.

Treat a NULL string attribute as an empty string, which is the default
used for the module attribute.

Fixes: 529534e8cba3 ("kunit: Add ability to filter attributes")
Cc: stable@vger.kernel.org
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Tested-by: Aveline Noir <jm5905938@gmail.com>
Signed-off-by: Miao Tianzhong <3514767322@qq.com>
---
 lib/kunit/attributes.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/lib/kunit/attributes.c b/lib/kunit/attributes.c
index d430fa198bb0..0e823ba32acd 100644
--- a/lib/kunit/attributes.c
+++ b/lib/kunit/attributes.c
@@ -159,6 +159,9 @@ static int attr_string_filter(void *attr, const char *input, int *err)
 {
 	char *str = attr;
 
+	if (!str)
+		str = "";
+
 	if (!strncmp(input, "<", 1)) {
 		*err = -EINVAL;
 		pr_err("kunit executor: invalid filter input: %s\n", input);

-- 
2.56.1


