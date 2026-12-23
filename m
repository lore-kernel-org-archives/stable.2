Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034777;
	b=QQo5/RhivtUd+gx37ZNULYPdnWt6uEkCRbfe21JbmfEqCBR0SlsmVJSu3fzNAWwkNIjs
	 6yCQcTPH2FDA7Mh2LyGIHCM/6SuaLY2F+ktTIC8wS7M2+dT698db/RQYp2Y9jCLMxAobL
	 R/QzI6+j+EVxsqKg0J6iC4x0jfZCisT8DYiuZ8YAFXPeUNDlFFsnXtJe8AAO1wUZJ6L5t
	 zdzPAa/4X24/W0u44ez/vUqiVKipeo+DAw1tXyGys2269uKJKQyQFfXIlyUqvimSkDFKp
	 k2l13tC5kG9v5rQjCJb9Htghb+ixYfMuzcbr/B/zVUEkmL8E92BuG0s6apXK+MdKbww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034777;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=xdYyyfOW7vHYyQFHErmlNShbhlkuhYwQNQ/SK9xsq48=;
	b=YYXDMApPZ3gb/Mh0CWFQ/q40usNNqUCHSB8CRVskjlPrJQJJ5BmVpTjfwpowkawKIHvs
	 D/imNQq7t/aVu4Sbv9onw9l2RZI92kZRDHUHdMjIVxhtqbfxHy1Ch1L7mlvBiJHDGU0gD
	 DQ54ObuJFcnfO/86X1s5rbs3R5Ug1zMMZPgZPD29zFAZmV1jKBTRg9bOkwgdltBR7MhT0
	 GPS9d9f89WC7v56DkuKLBT3zWvcgAo0gvJ5UtfE26BVj7mwyCaieaRHcoa2evzUOQBQtM
	 J/Qnzp22fqV7yYBDxrkXSipNR2oTJJEmbclOzP/puUR68YUv4ZnOJXy4Q9MD0BQy7xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L6pnLLrI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F250606A69E;
	Wed, 23 Dec 2026 14:06:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L6pnLLrI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0836F1F000DB;
	Wed, 23 Dec 2026 14:06:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798034777;
	bh=xdYyyfOW7vHYyQFHErmlNShbhlkuhYwQNQ/SK9xsq48=;
	h=Date:From:To:Cc:Subject:References;
	b=L6pnLLrI8KMtOlRFhdjpv/gCJdsZby7Qvzj0/fNGHqhER5I9Gc1SJCV+Z4/Tq4OGU
	 bXk7hfUQfwh2deu1O1Sq3BCD8KqabXTBTMW1qddLerA8nO22D62qWC3ZA8Kre5vICW
	 q4y16IYJVvoqYgq7eD3qxLSUIz4zc5TobCCj1Bt2ZEpYOGocOiwJhkW7G3EWSw/ecR
	 tL9D8v8qCgazz+UfKhS5rQAoJuAtL7guFxMVoxRx5ClNP7HpQsvutCh9h0E/oH22F0
	 1P/g6DXtCF6A1g/rEbg0mJ1OkPaxEQwIlLTG8bY/GmBYkuz3jSq0ourMDXmDJ1cbc3
	 ztUH3mu52t58A==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xgMyu-00000008hJM-1Mh3;
	Wed, 23 Dec 2026 09:06:16 -0500
Message-ID: <20261223140616.150550795@kernel.org>
User-Agent: quilt/0.69
Date: Wed, 23 Dec 2026 09:02:06 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: "John Warthog9 Hawley" <warthog9@kernel.org>,
 stable@vger.kernel.org,
 Steven Rostedt <skippy-the-bot@goodmis.org>
Subject: [PATCH v2 7/8] [PATCH 7/8] ktest: Fix the name of the function that resends an email
 without the log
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

When sending an email with the test's log fails, do_send_mail() tries
again without the log by calling do_send_email(), which does not exist.
Perl dies with "Undefined subroutine &main::do_send_email", so no email
is sent at all, and as this is on the way out of dodie(), POST_TEST and
POST_KTEST do not run either.

Call do_send_mail().

Cc: stable@vger.kernel.org
Fixes: 8cd6bc0359de ("ktest.pl: If size of log is too big to email, email error message")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Steven Rostedt <skippy-the-bot@goodmis.org>
---
 tools/testing/ktest/ktest.pl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/ktest/ktest.pl b/tools/testing/ktest/ktest.pl
index 048891b..9b5eb24 100755
--- a/tools/testing/ktest/ktest.pl
+++ b/tools/testing/ktest/ktest.pl
@@ -4423,7 +4423,7 @@ sub do_send_mail {
     if (!$ret && defined($file)) {
 	# try again without the file
 	$message .= "\n\n*** FAILED TO SEND LOG ***\n\n";
-	do_send_email($subject, $message);
+	do_send_mail($subject, $message);
     }
 }
 
-- 
2.56.0
