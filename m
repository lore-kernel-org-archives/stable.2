Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034776;
	b=NJ/Nbc8MdYSIfxwcLLzdHQ1M1cWaeXst4LyzRVqmx6oAxUCJkKJhNb5qLLJoC6ku6hnH
	 UybU++DBhGlcmsE995fdPNYDDnLfwMX3mumLmwvZlkEInV4JqGDDIHvS/NhPFu83y+VsQ
	 NZCeYaC+9szcIyETomfu7DLb7CqpNgiGooVPw8eMkFJ/eYmog1QDUV2EblypP/GcggtyF
	 vVI1i7DQUrtpz2XWTVtGDBXMCmYbGcE6Qi5DAeChGpJMeO3qaIwfuvZXNn+j7VHdgmF4V
	 ZgxMvaBihWKvrw1vT8qML6FUaycaIxXgk6Va209wphOocZ//oNKRyKGpQ7Zy75hqCJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034776;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=tmMikE20FdjMAHLXMRvHdpYNPK2+WzdHXcMJrH0Xcfc=;
	b=xbLCBt9spdLz83Dp01JqxcOPvoeRAIxCL9NZ3a/kSEw3RBlaMPen2viRMCJcG/VjxHDC
	 ECx+0/sS7ZcRhIeUc6/I/jK/MVGwW8ezMj5SaLY6jI11LoEn+2edMKvE9UKkIwYXgg3U5
	 wBAJb6Aw2m1XzcVEjAaJCGaX+4G2FkgrUgcgSSoS9q/5DClXwEB3zN1oLC8/DxWuM9oOi
	 HkggdDj1YT+geWbp1kin/BXFqVRkx52GlkYtcfJImDWIz9m6wh70iw2ExqCIvzBt1CZ3s
	 6sKIbWYxiJcgNnxBmjzBY5uuW0qIlxugzohZrS2xqZ+MbHqJqirYIPc0/0mIYlc8bTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z1SacDNg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3666F606A338;
	Wed, 23 Dec 2026 14:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z1SacDNg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B5861F000D9;
	Wed, 23 Dec 2026 14:06:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798034776;
	bh=tmMikE20FdjMAHLXMRvHdpYNPK2+WzdHXcMJrH0Xcfc=;
	h=Date:From:To:Cc:Subject:References;
	b=Z1SacDNgra1wpI4drQbHioyORlNos97BW4M3jNqTjBlnBgBtfn9ILhO7YMfck5r8Y
	 yzjwPkLUAjpwFeJpIZOCFi92nyLcP4XEC/9c5WQZUvxMmOhYbxoPJzwPCc/IwLSAwn
	 KamSzjWu8DfXGUdFlQst+lIlBZXzhPzvVBhVuoQ6rBcEKTzv5uGX2UOWc7DtkuTZE9
	 LS6sycliACynSy01rLnpFyld4KVT8jwhCH2CiCVaO3guLir1pboL3MW2otBpJJIQbu
	 sNsWr9rqMZ+ZAQ7JMJ2zpthltinvQ9SV2f/Z+OWFHKwcceR/WNHQt87z/rttBB8QYp
	 qcj+ZOHUCqfNQ==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xgMyt-00000008hGZ-1AqT;
	Wed, 23 Dec 2026 09:06:15 -0500
Message-ID: <20261223140615.084988272@kernel.org>
User-Agent: quilt/0.69
Date: Wed, 23 Dec 2026 09:02:01 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: "John Warthog9 Hawley" <warthog9@kernel.org>,
 stable@vger.kernel.org,
 Steven Rostedt <skippy-the-bot@goodmis.org>
Subject: [PATCH v2 2/8] [PATCH 2/8] ktest: Do not prompt forever for a missing option when
 stdin is closed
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
index c80fe65..285ff07 100755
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
