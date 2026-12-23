Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034777;
	b=lWb3R0/tD2lFER/algaLPHFVDYgIbMq3AodJ6IR9MhTKgxhSDFhwdnL33r/TBsELUWX3
	 FoiEnBF/Dq4ym2w5K7y27LjjcySIcvW43wqqJjk15DJ8t3iWuhGrpWa8bpQx/WQPlTfJ3
	 tupqaCr4u5qdJ0WfUzD/h9JfdHqeSB4Fi+zpmE82ryOqxlcCSTJnf74Wyp3H4FHbW3S1V
	 VPlfBV00ZemR1YDbYn6QmIHVpAKY3G145TtFoDB79vU/6NkSeM1SPqFhZ0N2C3EuN7/s6
	 WtphGYkz0htoZnONtc+XstZYpVrisuUANAo4xXiDgjXRG4KIh42MaChYAUEE1o41sgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034777;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=PM1ULBoYWc9bhE1HvDP3/GkLYwEudR/y0oqBbqWOBjU=;
	b=vzdOumckyIODhWHar01gOTAUQ5bl45EY5wQCc7NVQYkZeyQ6+8MESdm9bOKOMmcEethN
	 EgQhlrYXYGyMFhE4UOnHSfZabfdtSPLIdho0hn9Hcr3qet23N0ctfPTnG/w4VCTbSkOWy
	 t4k0i88IVB7mCT7dvXSYbZrPkny9WvR9qoEfksrCXGpqj7DrXyiHHHMAB+O6YTLa0PHhG
	 9awj/Zn/Zo1gVrSgOrQjaGqNDa2KYmFULfQs7hY+SF7bF1Fyphrho464sUKkumdETr9Im
	 b4i2Lr1ELI6n0vUJWA1To0kPs/MD8XCX64Vz67CHbitRgIq4bAK3TsvQOTFi73HPKqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZW10jKXk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 323FA606A6A2;
	Wed, 23 Dec 2026 14:06:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZW10jKXk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D44771F000E4;
	Wed, 23 Dec 2026 14:06:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798034776;
	bh=PM1ULBoYWc9bhE1HvDP3/GkLYwEudR/y0oqBbqWOBjU=;
	h=Date:From:To:Cc:Subject:References;
	b=ZW10jKXkb+9W33qwpldx04V3ygnuCWppTk/7EEpuVvUDA+tp1VACgrJTPK8hiP2/k
	 hdE6Fdbs+PMIN21I2SbuMGgT2L4QZyvKdHFjNV1gCX3PPFUE8FMdA8uTKHf/V6zw79
	 yuSKJpQb6v+fkOYvTw67rllHBu3He6j/FaUohuvvngm0mQwB/RqAjppGSUHmRamr2Z
	 Hhu4o/2IKUSn77wrykDCotsy5lBZ7mh717wk6Qo7BfRSpJzj2Ffbz5/reaPMt73xf9
	 z2pM2Of7FoTddg2oJ0Vb3HiMzgqh1sbxPjjHEy/jGLOOjCcEuLxETDg3QZJZKnxp2O
	 57maHRA9U3Z/Q==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xgMyu-00000008hIn-0Y4h;
	Wed, 23 Dec 2026 09:06:16 -0500
Message-ID: <20261223140615.941719758@kernel.org>
User-Agent: quilt/0.69
Date: Wed, 23 Dec 2026 09:02:05 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: "John Warthog9 Hawley" <warthog9@kernel.org>,
 stable@vger.kernel.org,
 Steven Rostedt <skippy-the-bot@goodmis.org>
Subject: [PATCH v2 6/8] [PATCH 6/8] ktest: Do not reuse the first emails command for every
 email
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

do_send_mail() fills the variables of $mail_command ($SUBJECT,
$BODY_FILE, ...) in place. The global then holds the first email's
command, with nothing left to fill in, so every later email of the run
is sent with the first one's subject and body file: with
EMAIL_WHEN_STARTED and EMAIL_WHEN_FINISHED, both emails say the test
was started, and a failure's email after either carries the wrong
subject and no log.

Fill in a copy, and keep $mail_command as the template.

Cc: stable@vger.kernel.org
Fixes: c2d84ddb338c ("ktest.pl: Add MAIL_COMMAND option to define how to send email")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Steven Rostedt <skippy-the-bot@goodmis.org>
---
 tools/testing/ktest/ktest.pl | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/tools/testing/ktest/ktest.pl b/tools/testing/ktest/ktest.pl
index 619aea2..048891b 100755
--- a/tools/testing/ktest/ktest.pl
+++ b/tools/testing/ktest/ktest.pl
@@ -4403,20 +4403,23 @@ sub do_send_mail {
 	}
     }
 
+    # Fill in a copy: $mail_command is the template for every email
+    my $cmd = $mail_command;
+
     if (defined($file)) {
-	$mail_command =~ s/\$BODY_FILE/$file/g;
+	$cmd =~ s/\$BODY_FILE/$file/g;
     } else {
-	$mail_command =~ s/\$BODY_FILE//g;
+	$cmd =~ s/\$BODY_FILE//g;
     }
 
-    $mail_command =~ s/\$HEADER_FILE/$header_file/g;
-    $mail_command =~ s/\$MAILER/$mailer/g;
-    $mail_command =~ s/\$MAIL_PATH/$mail_path/g;
-    $mail_command =~ s/\$MAILTO/$mailto/g;
-    $mail_command =~ s/\$SUBJECT/$subject/g;
-    $mail_command =~ s/\$MESSAGE/$message/g;
+    $cmd =~ s/\$HEADER_FILE/$header_file/g;
+    $cmd =~ s/\$MAILER/$mailer/g;
+    $cmd =~ s/\$MAIL_PATH/$mail_path/g;
+    $cmd =~ s/\$MAILTO/$mailto/g;
+    $cmd =~ s/\$SUBJECT/$subject/g;
+    $cmd =~ s/\$MESSAGE/$message/g;
 
-    my $ret = run_command $mail_command;
+    my $ret = run_command $cmd;
     if (!$ret && defined($file)) {
 	# try again without the file
 	$message .= "\n\n*** FAILED TO SEND LOG ***\n\n";
-- 
2.56.0
