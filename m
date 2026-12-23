Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034776;
	b=PxgcU+dVBwN0C3UZw4QBztRmJiKGBNa+tzK/1UFge/K0DA2lJnmUjOlnFkGuJ6DBAShl
	 h62bKS0YvGpCgSohcWe9rBN8UbMrn/y/DqLPK0pMqUDQ9PqQWG+zvolM2PxVhrawUtoZE
	 wXTWiSYUstbkMD9q/0S3Af+ZkWNxBhHqNunCShnCvUhlfuecsShKCSX4HT5B6yHAAvZ+w
	 hxznWrFWA3gTlN7K0yAjmjrZhMpzhKP6HiwaRQNkTbKIDFIeq073eNbE/xtYf/tr0vSpF
	 DAIfqDdG/LCZ/GyBZfAsEi6/ic0ffYRY4DI/PhSFC+DFV1uYu55HRHwSVa5+4bhJlpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034776;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=vTIx+kke8BVAgYcdqVjuIrvBfI8ZWSOpotb4M0Iz8bQ=;
	b=voxaP1l7P7vaEJ5TclTkKyh2M3aHNymdku9uYR1+K0dt09Gzftz0XZplQ2MX3YAUlTG1
	 vwHnqafuwUW+0uKu5YL25JiS04inxKvj7INiDk8gYkaMTYgAfr3AZ0WPqpN5DUd+O8z0n
	 x5H00bA8Afqeetbv/zBBeAbeFgGaAJZgjbUu4J6M4XO6jLrGB3eoAinx2b3totf3hHQtS
	 fN2TPwOgbcUscxo3vZapZKgUf1N/XHqWcVWdd3edOzBY3xRJ2NsLEdnCeRQTJL0XrSk88
	 DRcSv4fHQazWCj8waHQzRtvCvclaAQutU1QktXaFtNPQfiXIXP5JBPUaQ+/tOkwp0kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S4javAw3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE8D606A336;
	Wed, 23 Dec 2026 14:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S4javAw3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C27FD1F000DB;
	Wed, 23 Dec 2026 14:06:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798034775;
	bh=vTIx+kke8BVAgYcdqVjuIrvBfI8ZWSOpotb4M0Iz8bQ=;
	h=Date:From:To:Cc:Subject:References;
	b=S4javAw3bOx2z3VLXU2MPf7SIz3U5l31daH6G3FJfJ2KG6U570Dhsg/ykrVHRxV/Q
	 h1q2YqdzyROk4PM+okQWTiOKeUh+tITTSG3TnMRMnTynp/rb/H9wYN3am2Bdzh9F1o
	 HqV+zcTvw0N8qbwdvjfB0Dqcd0JZcA1vGEd9sb8R15z5FA3Uc9iTkJxRiATykgsNWD
	 rokllZb46Qf+uovYwGFN7v9cmcIpSUxBEvy7wRFn3bsSyFiOjgk20VX5MAbjCV7uWG
	 8woR1ehKjxIMxjI0igiuVhPVAwbLiRjKDqEEx/z5at0vmjUKuTOT4lTnkMdKXbm8gy
	 JZVjyWKIhtGcg==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xgMyt-00000008hG1-0GtX;
	Wed, 23 Dec 2026 09:06:15 -0500
Message-ID: <20261223140614.871123856@kernel.org>
User-Agent: quilt/0.69
Date: Wed, 23 Dec 2026 09:02:00 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: "John Warthog9 Hawley" <warthog9@kernel.org>,
 stable@vger.kernel.org,
 Steven Rostedt <skippy-the-bot@goodmis.org>
Subject: [PATCH v2 1/8] [PATCH 1/8] ktest: Stop spinning when stdin reaches EOF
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
index 982bf06..c80fe65 100755
--- a/tools/testing/ktest/ktest.pl
+++ b/tools/testing/ktest/ktest.pl
@@ -2205,7 +2205,12 @@ sub wait_for_input {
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
