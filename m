Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034776;
	b=eMfqsoQOCLyizxuACLeBdkalZInJZsk5DwihWJe9NVoaV89AtbhXlkIRa/LJIbvm3l1b
	 PxvXD7GbWNME0xUEmhW9J7B2RDQQfuB2EavZumLvlvVbBazqUdir4yWzGCAlbg5JF/5KH
	 MLZ3SOgCbaB0Y9K7LOaztmluaFBprlJO/wiSAV4Z2cNZ9UQcsr+bcnrMqimJUFvJCuX2s
	 T4iJ+1sVViPtAX4u9m/wAhufIzBf2BsvL5tHkR3YgRLD9mLni3SKJAEc8cCYREhrMQH49
	 6Os0AjPxV66/5PqsJUPiWLuXifFhRdLJp1kKtIM0liH4wkubAzX9bA/h0AhQ1gID8Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034776;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=q8LXnlz3YhZeG6y1826RrrWFE8yo1zVLiGP2YNiEszU=;
	b=Fmp+vBgeg2Odzku67elz2KLv6qiaDlH0ZAC6RujI67rFYa9MYA99p8cexW3vnrMoP8E9
	 p9o+4zCUL/Yhd2XgRs7JPCbncuSFOCQ34D1m+42p1uMtmxvqfMjL3oRp5PJnGn3tT2wRL
	 eTeD0mh7jq2bN6cC2tcgDzyggOUvrR7f3C6ubcnepmiua9OnqJGmvr1fcEsCILPiRiKl1
	 fiGNyW8iPtUNrvzgtBJFNOSVk/ac+f4fDkZ7CEl2pW7LNGhRNGEAYotBZVddqvoOTJrb5
	 CpoN+Oa2VVFIp7uEpp87ZuWmAU64/YNj4HifXnFtAz4TAae6fvJzSzyw+qjwUAeSN7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Splx3QRI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 636B9606A33E;
	Wed, 23 Dec 2026 14:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Splx3QRI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4050E1F000DB;
	Wed, 23 Dec 2026 14:06:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798034776;
	bh=q8LXnlz3YhZeG6y1826RrrWFE8yo1zVLiGP2YNiEszU=;
	h=Date:From:To:Cc:Subject:References;
	b=Splx3QRIWkSuh4M5jtFbOOlwL5gZYgtT5ZyGpKyvgzpLcrKQZ/s3K9DNQeSbOto1k
	 R2k0dUUxiUCtSBOAaaFRvJ6VlNFB7sMa2cipT5h10ArpF+vVqPeTpRnjNQh3tfXzHx
	 cOVEk4kCkHWwBp1YjQt7RdryMvkYeKPJPVECEP15KoZdOABYi8X+OyI/jzTU/N6xHQ
	 vCGhF63/Y8RyapUFbh2bdcwYTIMDgF4CHB8Hf2nCfDDbgW1//Ik8hFOqXJG1DScq9b
	 UiRp6S/0Sb2t0OT75ODzHZ0dWx6qGe3t63zGDQCrGLssFeQ0Bmi40sbXogBQjllwxS
	 z3bxsBnqyF/tQ==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xgMyt-00000008hH7-24AY;
	Wed, 23 Dec 2026 09:06:15 -0500
Message-ID: <20261223140615.300066323@kernel.org>
User-Agent: quilt/0.69
Date: Wed, 23 Dec 2026 09:02:02 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: "John Warthog9 Hawley" <warthog9@kernel.org>,
 stable@vger.kernel.org,
 Steven Rostedt <skippy-the-bot@goodmis.org>
Subject: [PATCH v2 3/8] [PATCH 3/8] ktest: Stop patchcheck when PATCHCHECK_START is not found
References: <20261223140159.377654387@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8

From: Steven Rostedt [BOT] <skippy-the-bot@goodmis.org>

patchcheck() collects the commits from PATCHCHECK_END back to
PATCHCHECK_START with "git log", and fails the test if PATCHCHECK_START
was not among them. But it does not return after the failure. With
DIE_ON_FAILURE = 0, fail() returns, and patchcheck goes on to check out
and test every commit "git log" walked: the whole history reachable
from PATCHCHECK_END, from its root commit onward, leaving the tree
checked out at whichever commit that stops on.

Return after failing, as the other callers of fail() do.

Cc: stable@vger.kernel.org
Fixes: 2b7d9b21426f ("ktest: Added continuing on success, clear log and timeout")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Steven Rostedt <skippy-the-bot@goodmis.org>
---
 tools/testing/ktest/ktest.pl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/ktest/ktest.pl b/tools/testing/ktest/ktest.pl
index 285ff07..57c1f92 100755
--- a/tools/testing/ktest/ktest.pl
+++ b/tools/testing/ktest/ktest.pl
@@ -3616,7 +3616,7 @@ sub patchcheck {
 
     if (!$cherry) {
 	if ($list[$#list] !~ /^$start/) {
-	    fail "SHA1 $start not found";
+	    fail "SHA1 $start not found" and return 0;
 	}
 
 	# go backwards in the list
-- 
2.56.0
