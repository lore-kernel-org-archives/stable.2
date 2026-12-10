Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907867;
	b=2DDSuanXoTWlOeaEWcqvbGcFE7Kk80U54H4gILdl6cSDPsJZefo4giYDj3qjr7idKA8M
	 fAk96JN5Jo7f3bmz5BD1ZRcDoxl7PChH2EG+MAWehFCTgB3UB21mAVlFp9h/9i6EBcrS1
	 yH9cy3OCHtwNFeYMuMUswfI07Lu+2OnaLG8fAOhDwtVBI5hMerP+krrWqJCMlOMcEexCM
	 8linHVfI5kaWB3xlHaRPbFSlrnKP4a32ac6xtNbJM5A31dgzYLqeSdw3mkGPbkX8Kap0/
	 9g5j0gGLDFUQVDmKXZnMw963nZtZTCePxcMwz7YBhNMqKMc+I7wahOHL7Xuj88MmUHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907867;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gjq40qasxVJvc7CBDquymfP2z70+c2aQ8shzUzTWX68=;
	b=Ela9zD2hQeQ584f3sgJCLo3TdtM+nvn1jdUvF3d71hgmpFrynEJD1wmT/JG9b55i1OsH
	 sfgu/FoDPAXw/AuRdbTkKLJz3VzvnVIATP+zDJVtmmOZW5xhiWN2/yDnwx9z+6d9d8ogd
	 1Vi9MSMho3IeC4Fjn4xah/bS9bI15gfuXmEbzzObkw4Nr8sIiXmYyvZkBYCQ5qcyNc9sH
	 grDC+NFcS9oc0u2pQjzYxVjRwMeFnly8/+nOUJBrmHC+Ko5AB44HvDTvzc+4nEaQIyMF/
	 funXA+YGmA9G6t7lTUwhMFSu9gLmTgYyXkbvnn2W7HHWVpdhmmzSG/10SUQkY3tgB6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vYm6UOYv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F74606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 13:04:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vYm6UOYv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AE9E1F00936;
	Thu, 10 Dec 2026 13:04:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796907866;
	bh=gjq40qasxVJvc7CBDquymfP2z70+c2aQ8shzUzTWX68=;
	h=Subject:To:Cc:From:Date;
	b=vYm6UOYvqSNOMr40Ep1QE0Cv+Srjkw668E261hTdhjKaigkoxM970+xYxnkMKaJQf
	 zxpxFVQpfDSjAaYqGKTGJawOkFVaIfy4Qx2l4Pvd21G373X6EGxfsdiAVi7LlcHVob
	 YcYMPAzPRNDvn6xlVKsZPc2/lL5Z0ShNwPzZ/p4o=
Subject: FAILED: patch "[PATCH] tracing: Ignore .function on the function trace event" failed to apply to 6.1-stable tree
To: devnexen@gmail.com,rostedt@goodmis.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 14:04:24 +0100
Message-ID: <2026121023-canopy-starry-589e@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 56ce4ed6316cae9536ea891d6686b92f1d930c00
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121023-canopy-starry-589e@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 56ce4ed6316cae9536ea891d6686b92f1d930c00 Mon Sep 17 00:00:00 2001
From: David Carlier <devnexen@gmail.com>
Date: Thu, 19 Nov 2026 08:01:39 +0000
Subject: [PATCH] tracing: Ignore .function on the function trace event

For the function event, parse_pred() handles the .function suffix
before the ftrace_event_is_function() case, so "ip.function == schedule"
builds a predicate with no regex. Setting it through perf then
dereferences the NULL pred->regex in ftrace_function_set_filter_pred().

The "ip" field of that event already takes a function name, so ignore
the suffix there and let the function event case handle it.

Cc: stable@vger.kernel.org
Fixes: cfb58e278c6a ("tracing/filters: Dynamically allocate filter_pred.regex")
Link: https://patch.msgid.link/20261119080139.131834-1-devnexen@gmail.com
Suggested-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: David Carlier <devnexen@gmail.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>

diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index 7018964c94fc..a9d77df3e19a 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -1737,7 +1737,9 @@ static int parse_pred(const char *str, void *data,
 
 	/* See if the field is a kernel function name */
 	if ((len = str_has_prefix(str + i, ".function"))) {
-		function = true;
+		/* Ignore if event is already a function */
+		if (!ftrace_event_is_function(call))
+			function = true;
 		i += len;
 	}
 

