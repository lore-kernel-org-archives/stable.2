Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034777;
	b=vbJgDOWF+KafhPFV43lyfxPgpWM/YPUFBbcAG+hJHrXhvbji0gI8UiNO+S/u3gR60v5n
	 j1qaejftOa7rXvdpm47pyS/2qkG8mxfePLQ8gq6klgh3+0E2/RGrM2HMr5RS4il/tSCvU
	 PwzAJe7AzPhGK2Rt2CF+1+5jshSRk94hHSAtXpoDpC+dCY4LE93rHliEpK3d90w2XjGKf
	 aCGE9Gu/0yiXjc+6Ff4O3Dma1DaNT2EMOOtVSi92TCjh/qJxmI69189/1qVCLzQ5L3Bu8
	 yE7POaPcQGcXjGW6W0L0Tr3bWNIlMc2jZGKk1NLq9oHffxbzdVmkvOhPajt+kCFGRDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034777;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=TCy7docR48CvNDNgWLjzIP76L81n1EpcqdMrTJkGtxs=;
	b=MKEDfABq1SOdJelyGl0bEYe5OFqIM5FCsoLS8Lev3ilfSOzmGKSNqmfTm07hKvbytedA
	 m+JWdOdTm/Njqfa4IAIwzyTXguhE7m7n5CtGhyKK/NRd4nHGbeX9FX/L6AgI7dgmp0Rk3
	 ynhzutI93o84XNL+iqKMNkBEjYtdmawSVLDJwaTwyIWF4vQN/y3eOkWQT2Sjx7QiYsXPe
	 RHDpVbyFbqbr0rslInLTFgNcoTn/ybR68BdfuULEW50j01NsdWbczupSaH20gbvWdQunX
	 LX3EF5vkZbwqM2DGcxPAA0vCT10Q/gHfiTFRLvH7T3KUHphCDAfmCWWwEVxkg8jLEXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YVQzMv75;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5114E606A6A7;
	Wed, 23 Dec 2026 14:06:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YVQzMv75
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39D0B1F00AE7;
	Wed, 23 Dec 2026 14:06:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798034777;
	bh=TCy7docR48CvNDNgWLjzIP76L81n1EpcqdMrTJkGtxs=;
	h=Date:From:To:Cc:Subject:References;
	b=YVQzMv75f9CI+G5+f2MxR+dCyWThXAvbhnnf4yWN+NRufcgnHUhsiR/WCHBHmzYqP
	 NNgIuO3zmm876wxeJxHmdaPoXU9AMbgRrx2y2677aGWAjTqqVbHDNdpuaiJi+zMTAe
	 omUb5RwPPJCexdtOOoFw5XmHLC5I3G6sxXGlE4pU0R9m913fCS65ZSnrA4o0qeCMkK
	 IarGIJxJE5ZnmqaREr1JshJZMVuKMbUvnObSoOiEUHZXnB7LZo2ZWtDzxzhk2sVah5
	 gcu/1NlR1JUMndxfi00cbblQnKIzwCAbtAr+i3O4XsFqylG0F/Bf0EzzvPb9vkaOCq
	 7Dva5ABSYGhYw==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xgMyu-00000008hJv-2D5O;
	Wed, 23 Dec 2026 09:06:16 -0500
Message-ID: <20261223140616.345288004@kernel.org>
User-Agent: quilt/0.69
Date: Wed, 23 Dec 2026 09:02:07 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: "John Warthog9 Hawley" <warthog9@kernel.org>,
 stable@vger.kernel.org,
 Steven Rostedt <skippy-the-bot@goodmis.org>
Subject: [PATCH v2 8/8] [PATCH 8/8] ktest: Do not require the mailer when MAIL_COMMAND does
 not use it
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

do_send_mail() looks for $MAILER (sendmail by default) in the PATH and
/usr/sbin before every email, and dies if it is not found, even when a
MAIL_COMMAND that sends the email some other way is given. As emails
go out at the start or end of a run, or on a failure, a run with such a
MAIL_COMMAND on a machine without sendmail dies at its first email,
after its tests have run.

Look for the mailer only when the command uses $MAIL_PATH, as the
default commands do.

Cc: stable@vger.kernel.org
Fixes: c2d84ddb338c ("ktest.pl: Add MAIL_COMMAND option to define how to send email")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Steven Rostedt <skippy-the-bot@goodmis.org>
---
 tools/testing/ktest/ktest.pl | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/testing/ktest/ktest.pl b/tools/testing/ktest/ktest.pl
index 9b5eb24..fdb71cc 100755
--- a/tools/testing/ktest/ktest.pl
+++ b/tools/testing/ktest/ktest.pl
@@ -4373,7 +4373,9 @@ sub find_mailer {
 sub do_send_mail {
     my ($subject, $message, $file) = @_;
 
-    if (!defined($mail_path)) {
+    # A MAIL_COMMAND that does not use $MAIL_PATH needs no mailer found
+    if (!defined($mail_path) &&
+	(!defined($mail_command) || $mail_command =~ /\$MAIL_PATH/)) {
 	# find the mailer
 	$mail_path = find_mailer $mailer;
 	if (!defined($mail_path)) {
-- 
2.56.0
