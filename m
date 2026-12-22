Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974823;
	b=YJP91IIv64wchbizO5hlaurpc+17VtMST8fKgJvJC09qt8ubEfCsO6ih84RHN8KRM9Ii
	 LJ/1ZkeIQrifWqtNLmfaNnRFDqe2OaAEenmz+2lnz09h3bybA1tbou++Blhj0alpz+SQ8
	 BlC36oqORbibkgD4Edj8+AwQuP21XnhiiaWoTz/DXS4rCNxtTY1DUxiE9s7Adl0AJY4py
	 uP4S2eyZHHk0YOSd+iyvRR2FlE4z0zC/0g4z8T/XjjeSrCHXrSykomaCd6Z10YgYUq8/G
	 3O9WJL9ugvmyEChMxbONrEeU8b7rMLtY7GA9YAx9S61NAUasonEVZuz6oIMQrUHFXDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974823;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=o7Gwd0UkjdXsSis5H6pTV0v+/eC7HEt/IxMVJsKiyMA=;
	b=e83AefgNNJwDAxmonufRpLx04e4evRXDuw1P5M+8pjhe3MTIrHK4O3aeXq9CvdG7Wpkb
	 yHx0M4vALWNt1CyS5/javVlElueUEc3b2dBP38jDeBWyZAf1lLxf4lDDyuwk1GbQc/UjY
	 4PdHnObBrbdF/8W0rzLPWUZ6mBElgCxcld/qCJvoZUKNi5GZpExYlqpJWsiwiVL0TEagx
	 fzOorTCU/ZgSRhXngAuVLz0RzAj86pddjJr49qvth0jkwd/K8iMofWxoJ77N6Gzp/ZR7G
	 T+17qEVqFFRhoanIHT6a9O4QWTMEPEMe8fQlCqLHHewuyESDCBaW0KmfPSMwhaqnkgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E8m0KrzP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F8A2606A33C;
	Tue, 22 Dec 2026 21:27:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E8m0KrzP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C642B1F000DE;
	Tue, 22 Dec 2026 21:27:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797974822;
	bh=o7Gwd0UkjdXsSis5H6pTV0v+/eC7HEt/IxMVJsKiyMA=;
	h=Date:From:To:Cc:Subject:References;
	b=E8m0KrzPGgb2lyTZUDMyvvN5i8zo7JJ6nfyhMFwQ6AbvQ/Bt/F5cYh+hfcdZ7APWa
	 FTgq23eoCD2gbcXwIs/lx/YAOzjeCzAgN/ljph6D6D/qe9iPW75giakDh65hA2UNUk
	 ZIXaPJA+rberiQqDEE/4YZt2Up66tIC0jAiXYfTxwwg285PQYirSEeqGe2OXrISKZV
	 z+l+Y/+JXlLKcGAhHbTixOYMBHYVlPhl2sLA5iJW32zIAG3idwr3I4ynB79ZGAvl+a
	 o8FoZSWXE1hL9qQMn5qVi8PI96HiBaqQCqRQik2HufhkHg8l/7gwhYdLxrd0iIExwb
	 iDRUP593p39nQ==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xg7Nu-00000008DGL-09uu;
	Tue, 22 Dec 2026 16:27:02 -0500
Message-ID: <20261222212701.848040379@kernel.org>
User-Agent: quilt/0.69
Date: Tue, 22 Dec 2026 16:20:38 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: "John Warthog9 Hawley" <warthog9@kernel.org>,
 stable@vger.kernel.org,
 Steven Rostedt <skippy-the-bot@goodmis.org>
Subject: [PATCH 1/5] [PATCH 1/5] ktest: Stop spinning when stdin reaches EOF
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

wait_for_input() select()s on STDIN as well as on the file it is
waiting for, to copy what the user types to the console. When STDIN
is at end of file (ktest run with </dev/null, from a script or cron,
or after the terminal goes away), select() reports it readable every
time, sysread() returns 0 at once, and the loop goes around again: it
spins a CPU until the file has data or the timeout passes. Every
run_command() waits in wait_for_input(), so it spins for the length
of every build and every console wait.

A 5 second PRE_KTEST took 5.08 seconds of CPU with stdin on
/dev/null, and takes 0.10 with this change.

Stop selecting on STDIN once a read from it returns end of file or an
error.

Cc: stable@vger.kernel.org
Fixes: 9d2f7f051b89 ("ktest: Enable user input to the console")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Steven Rostedt <skippy-the-bot@goodmis.org>
---
 tools/testing/ktest/ktest.pl | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/tools/testing/ktest/ktest.pl b/tools/testing/ktest/ktest.pl
index 66fd98b..fcca2dc 100755
--- a/tools/testing/ktest/ktest.pl
+++ b/tools/testing/ktest/ktest.pl
@@ -2190,7 +2190,12 @@ sub wait_for_input {
 	# copy data from stdin to the console
 	if (vec($rout, fileno(\*STDIN), 1) == 1) {
 	    $nr = sysread(\*STDIN, $buf, 1000);
-	    syswrite($fp, $buf, $nr) if ($nr > 0);
+	    if (defined($nr) && $nr > 0) {
+		syswrite($fp, $buf, $nr);
+	    } else {
+		# EOF or error: select() would keep reporting it
+		vec($rin, fileno(\*STDIN), 1) = 0;
+	    }
 	}
 
 	# The timeout is based on time waiting for the fp data
-- 
2.56.0
