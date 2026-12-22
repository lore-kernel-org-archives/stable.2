Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974823;
	b=3FQkeU84DJSDJPsxC6rr6gflUVqXLIRBjhEHFoD/QFO84ZZu/IOzIOfaTvA1jvnrIkRN
	 WdBrGKay4ijTDrDy6EVmz0YR1ULLyqO7jEYDuJ+KH9hWKTWOH1zBMqu+s6PvNlnvLygAO
	 xLGRb/nEncOdaiPkK8TW7B40dHHxAsdBSuOM85DXAYyPhLwqB5g8XZv0e9MXiEHfW0SEG
	 MYHqv7xM67hQawF3KtyrEG9CG9YmRji5mbFrQ3baFR3IQOVUcYwgSm5aRmE/W+AM3JnX6
	 eQbxba8XTEXuvwlWZUJBsCqRxnqQa6QmvOGozrj2IFqB7P35ZRAMX0SbJYOA8UDbN6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974823;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=89Z4vph6gVIDHH3KDON+BALuUUixzfvcPlI9APBz1ZU=;
	b=mpCkrt5vGe2L4e9U/N0LDdkTbhueue9SbWazdooQpfx06r5W+PzMYeGqznkVZnsMtkIs
	 IxZRJoCtvizfjqckc4VuluaZ8kfJeVN7du1ThZzu72r7PzCue7mGY9Y0h2q4oJWI8fAMv
	 kZ4Txib/Amr3qkgQaiEkABAFkCcRt3aTDSYSUPJ00IkVPInQYiOEqDc4n4bvWQiCz/CHf
	 4CNA62sOrDWF5XBwBWBL48IPC/xULah5/yfWN7tsSixjGbQwd60Lx4j9r8TnUx0v206kG
	 2algdyg3akBW1P/l8d6iFQlhjqx/aFgiprx0lskQm2npewXOPZ2dpLtWo1uRHfcCDog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4KTa6cX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57003606A685;
	Tue, 22 Dec 2026 21:27:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4KTa6cX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 321BD1F000DA;
	Tue, 22 Dec 2026 21:27:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797974823;
	bh=89Z4vph6gVIDHH3KDON+BALuUUixzfvcPlI9APBz1ZU=;
	h=Date:From:To:Cc:Subject:References;
	b=j4KTa6cXMPBSoY24Njim1gvtY2zQACcUvoe2aIv7ST0uLm9ItpFfrJZOCe0cBbGQx
	 uOdLnQG+MbglCfvU+S6Gpvh7cpTTkGT/rJXDZ5+LdMT2Vow9MPflHZ+vCig7ljEuq9
	 pzq/n0M0hEZ5Do/1wwyTQl5BPq3zvQRQgmoNDGMMWm6mokC9qu6BxbgfIQ6IKTyw4y
	 L806dJzajxPDuP7GyTFksVfIg4YU5vTL0pdd7VhhWh5Vnc1V5Qvb7pqIvAjHkJXo6K
	 EdwIjGghb1XB13pOp+O+YOiluz8JONJTM0MBkm3LLfVYDSr0EhpYv8q63reF+SfXv1
	 7Wydf0kNAoayw==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xg7Nu-00000008DHS-1sYO;
	Tue, 22 Dec 2026 16:27:02 -0500
Message-ID: <20261222212702.273259733@kernel.org>
User-Agent: quilt/0.69
Date: Tue, 22 Dec 2026 16:20:40 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: "John Warthog9 Hawley" <warthog9@kernel.org>,
 stable@vger.kernel.org,
 Steven Rostedt <skippy-the-bot@goodmis.org>
Subject: [PATCH 3/5] [PATCH 3/5] ktest: Stop patchcheck when PATCHCHECK_START is not found
References: <20261222212037.838167876@kernel.org>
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
index ae00dba..fe0a163 100755
--- a/tools/testing/ktest/ktest.pl
+++ b/tools/testing/ktest/ktest.pl
@@ -3601,7 +3601,7 @@ sub patchcheck {
 
     if (!$cherry) {
 	if ($list[$#list] !~ /^$start/) {
-	    fail "SHA1 $start not found";
+	    fail "SHA1 $start not found" and return 0;
 	}
 
 	# go backwards in the list
-- 
2.56.0
