Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974823;
	b=UPX5Wwct3L9EdwwIhoowsfwxICZFaxNLeFaFXDbhonxlyyGjQnaiXfSj7goVX9fD2j3d
	 cWdC61IiNxl9kvFgrgdw1PFUhm4v/cAu4h3KsUPBxJslelqNKr4h7NNTbO5t4tnU2GdfG
	 ZUVzmfafhM52V1dwKs5Bg97c4BASY3oauoyHeX/Kk4aGyeZbgQXNSV+st2C02DrPcxkWz
	 I7SWy6+U0vaZV32lozzoZMRQod5VnZOQgmDqlmK0asLz0lrUv+6PcJpz4s2TqZAfs4xON
	 dbwlv/5xx5riM3Zte/jNfULxO05nv1D2/jzQFvEY3/xhGW+S+7OZ9QCK8DiGVXewF6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974823;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=jFRV7BlfIqaPTL3S4drkij/5Al2jKqwSMAljtqm7nLk=;
	b=cH+AngMIeDd3qUTTjBhVx8LeGt8aLhDPYoFnO779otMU7ikOfmz5vGJO8R9BnNfA9D2/
	 L8TUWlbmnijbYUo4IYq7lwGpvw025tvrTOwLn//zHS8w3LIg9Ti+ajwpbOaXlRRy8yEpY
	 Sf99TpfZdjpWQKJdbsnZdWLsXp6YTjH0CrRSQpvXDxHvS5P7g2VHXnURlbUpyWclU8SDe
	 +ZB/dL71iyqhoISTu7wZvdrGEuG8d5toyLdKE+AHHuKnxx21wFZHPJdA4PhIqCOLqE8zQ
	 A0M/I0j3hLkRsHwQI7vRZ1pkXknrXYtUPZ9OCM8LGf1gJJwt7Nbs8oOCMvNJevrSkEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=druLlQ0N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B9EA606A681;
	Tue, 22 Dec 2026 21:27:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=druLlQ0N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 028441F000E4;
	Tue, 22 Dec 2026 21:27:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797974823;
	bh=jFRV7BlfIqaPTL3S4drkij/5Al2jKqwSMAljtqm7nLk=;
	h=Date:From:To:Cc:Subject:References;
	b=druLlQ0NoL3BRdQw0VUBTdsrWNZ/HX0jIb3h2AmxmLk2uAwWtOO5fXfB8nXrH32dY
	 udd3r++NBDgbnxe/5Qlx/zJnkALuAwiEdYJiWlDHg4ngWh5CGXAAlB7u1yF7ozdXiN
	 hH7UbXX6q2pQiit2PM8z9+67qz25ZUBozXYSj9hRxQ7LszsEgEqYLIC73HCH6fzBcn
	 abU4PM2BacneGb1xlJfD7NNWt7NBblZzgIpLj2CLC5QJXu6ZoKO8ECyHnn/eHCYXPx
	 +lBH20aYm1yEGM6X0apwwM55Q5ZvRHIScY3nr0wvkImUVyfESWzX6Zp8w0Xs7x0jZb
	 87gJDPSBQezKQ==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xg7Nu-00000008DGu-13w7;
	Tue, 22 Dec 2026 16:27:02 -0500
Message-ID: <20261222212702.060769328@kernel.org>
User-Agent: quilt/0.69
Date: Tue, 22 Dec 2026 16:20:39 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: "John Warthog9 Hawley" <warthog9@kernel.org>,
 stable@vger.kernel.org,
 Steven Rostedt <skippy-the-bot@goodmis.org>
Subject: [PATCH 2/5] [PATCH 2/5] ktest: Do not prompt forever for a missing option when
 stdin is closed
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

When a mandatory option is missing from the config, get_mandatory_config()
asks for it on stdin until it gets a non-blank answer. If stdin is at
end of file (ktest run with </dev/null, from a script or cron), <STDIN>
returns undef, which is taken as a blank answer, and an option with no
default is asked for again, for ever: each pass prints the prompt, "Your
answer can not be blank" and two "uninitialized value" warnings. A
config missing POWER_CYCLE wrote 389 MB of that in 10 seconds.

Exit with an error naming the option when there is no input left to
read it from.

Cc: stable@vger.kernel.org
Fixes: 8d1491bae72e ("ktest: Ask for the manditory config options instead of just failing")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Steven Rostedt <skippy-the-bot@goodmis.org>
---
 tools/testing/ktest/ktest.pl | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/tools/testing/ktest/ktest.pl b/tools/testing/ktest/ktest.pl
index fcca2dc..ae00dba 100755
--- a/tools/testing/ktest/ktest.pl
+++ b/tools/testing/ktest/ktest.pl
@@ -673,6 +673,10 @@ sub get_mandatory_config {
 	    print "\[$default{$config}\] ";
 	}
 	$ans = <STDIN>;
+	if (!defined($ans)) {
+	    # No more input: asking again would loop forever
+	    die "\n$config is not set and there is no input to read it from\n";
+	}
 	$ans =~ s/^\s*(.*\S)\s*$/$1/;
 	if ($ans =~ /^\s*$/) {
 	    if ($default{$config}) {
-- 
2.56.0
