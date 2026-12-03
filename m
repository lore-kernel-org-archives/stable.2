Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307477;
	b=C8RFzuVQjIqqAJWDDlIuViYtRHXXd96ESZzroWoiAqfJ9xG3d4ZN5TmhosZhk89ihnLx
	 n1zqAxdKeQDRQdoJXwmYagYz4wO8VHFcyVGZKIQJCUhyOcth/h2tfseGPGwvdSQLygAbg
	 6E+2YPXCZIRpEea1T4sZPMrjagVJHlNEYYexNDoDEQrM0ljz/wMErLq8BNxIbDcR82AhQ
	 6P6KMhaMheYB8IZ+6vEkt0ORVERO9odMMfFMWVk3/ykRPGNjnnRNwaMv29LunBpZ6Si0a
	 Xx9pqJsQK+LtzGDMJUdLJu8RERE52yvo9O4Go+DxEEWXernhrnqlS1QS7tv7cRpsKsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307477;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=FG6kYXItxAT6l0JXFxtnZV3adAUc9qCGBWGHVXaVZvk=;
	b=XfdLoXAO3vspckUhiyzz5LDNAA+kP9cAbScDxMQ26lXtijemT5Oy0Cwv0dyAIl0DcV0f
	 /jdJiX8VaAV70FgqOXcprJCqLqmHLrxX/++4uPDzOGBJY1OM5QNWjrX6vhoGDe2bC13oV
	 QoEyLUuTcR8eVv3FeDv+Tut5ICFDxNs+y+ZhZkxhsDxLN6PB3w775PMNs8VOP/+lkQnjY
	 NeeqTTHnq8eiIS1ktUggNFrP4katwSntW3d8aqP/S1NdCRBJnmKz9Uw6qqc6T7mRMr4Ld
	 aqg+g1S1BaUd8peENMA1ofWtLUisest4sh5XXgg9RwPDMwPTDesJlAv0ECPGQbN4rJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hVKR470r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 724FC606A333;
	Thu,  3 Dec 2026 14:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hVKR470r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 330D81F000C1;
	Thu,  3 Dec 2026 14:17:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307477;
	bh=FG6kYXItxAT6l0JXFxtnZV3adAUc9qCGBWGHVXaVZvk=;
	h=Date:From:To:Cc:Subject:References;
	b=hVKR470rT+7rk+Wtg5ihENRrauEleacJ1Ul+RBeF9BBogwYXUtZ6BEvgUeL9RRUK8
	 N8RDOl+KxhvSfZqZwPR6AYkYGAUdWadcGhgJ3iZUXZeOLHuxJAV/RBscljpbGZuoAr
	 vmyi1wyeACmPRE5/nJSVi2xFxDKL83EbF6pw65N58Id316e1lwjW7p930eOj01bWXp
	 PqfTcDPu2jzAGftaMngS+OJdXjMfa5fODH31EB25RIuDB37ytPr7BYMISF5k6TpAFs
	 3ZjREUmt555V54O0Hi+lWbv3NdY6N6OadUuicTXezqEdIeuBkTGC+UHer9zs/JzGbV
	 o/tQkotHh/lSg==
Received: from rostedt by gandalf with local (Exim 4.100.1)
	(envelope-from <rostedt@kernel.org>)
	id 1xZ7dE-0000000C22T-2HKH;
	Thu, 03 Dec 2026 09:17:56 -0500
Message-ID: <20261203141756.342520819@kernel.org>
User-Agent: quilt/0.69
Date: Thu, 03 Dec 2026 09:17:27 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 stable@vger.kernel.org,
 David Carlier <devnexen@gmail.com>
Subject: [for-linus][PATCH 2/8] tracing/filters: Fix glob matching on zero size string fields
References: <20261203141725.845506016@kernel.org>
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

From: David Carlier <devnexen@gmail.com>

The "buf" field of the ftrace print event is a char[] of size zero,
and filter_pred_string() passes that size as the length. The regex
callbacks take a zero length as a NUL-terminated string of unknown
length, but since regex_match_glob() was switched to glob_match_len()
it treats it as an empty string, so a glob never matches:

  # echo 'snapshot if buf ~ "st*r*"' > events/ftrace/print/trigger
  # echo start > trace_marker

Use glob_match() when the length is zero.

Cc: stable@vger.kernel.org
Fixes: 0a6070839b1e ("tracing: Prevent out-of-bounds read in glob matching")
Link: https://patch.msgid.link/20261126215220.1205315-1-devnexen@gmail.com
Signed-off-by: David Carlier <devnexen@gmail.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/trace_events_filter.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index b3ac2519a62d..8023c83e0414 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -1118,6 +1118,10 @@ static int regex_match_end_dynstr(char *str, struct regex *r, int len)
 
 static int regex_match_glob(char *str, struct regex *r, int len)
 {
+	/* Zero is reserved for a NUL-terminated string of unknown length. */
+	if (!len)
+		return glob_match(r->pattern, str);
+
 	return glob_match_len(r->pattern, str, len) ? 1 : 0;
 }
 
-- 
2.53.0
