Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420709;
	b=Pc2lpuKuTUDrriv62TYQTa7L2WUjSRVyLG4gKe2U7QsC6udsMb8wxoIqqt/wPzdZIvZ7
	 QOUJ4vW5mmwvY81G/k0S3weZBV/wBUpmJVMHFAYgwTovm0U/CYKL/cB8sY+qdWh6s0Ik0
	 SgeJGMfO0/qfPnLuBp83I94X3lCULSV6hCd+RKmKecNutfRX5S+u14sVs5ycnmZ4M7QW4
	 DidLr9wPjAIOLByxxHC8rtiCYcwjfcvA16Z2cFYYRN2/DDc0xFld1pUVoSekuxGhCIykc
	 F5sY6pO/jgoRNM3ml0aZzHZ/uHJ59Qt5X/Xe1NDLlTtyrJx7O7oB3lyrIAls38SA0dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420709;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2h4x2JOGGL4DlyI/zhDTTGi2HjogICfSqnRMAkncdOk=;
	b=h6vV72GOyYON647Ca3i2Ju42L7A7Vf7XQ1ganonmbAxTP82fq64YeAAUIunfnVdErRrP
	 Ygplqiz4GIVeaSdqaWcOdsHUcbYO5Lm7+rmoITlkwRAKFZg6VjJh2LmoIu/SsTOTMfT0i
	 UrGFXvIG7N12YxEZMU4Mf0pe1CfWr+3GKqkG0CHt1lmoYrv4uGbFzPy3rqKsGo3cwEv9c
	 lCCBY3wDWay9X8P70tkPxb+F8He61Nj7qPHCQJ4xn9c+0uymzOxwn1P5VrX3wjEForXEd
	 XMerm2cdH6eBIyU216bjgd8HgUPJe+5HNOaiPxoBN4HHqpGrISQ3q8gTlhY5+biZjug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=leysavwm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E93606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:31:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=leysavwm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C23E11F01562;
	Wed, 16 Dec 2026 11:31:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420709;
	bh=2h4x2JOGGL4DlyI/zhDTTGi2HjogICfSqnRMAkncdOk=;
	h=Subject:To:Cc:From:Date;
	b=leysavwmOtgO5kKwX4uY31sg9OueHcKywe/AL19OYyg+hDBs4r8J13BNkRMav5EbD
	 4FUU8H+Fjby9G7b8ZIvosTWOy4Rh6tyZ4NkEiuIHajOWK3kJD9cuFJG4N1wXYKRb9+
	 gnFoT3IqIrAiN0PB3N4ZwvplV17v1TYS40V1Qf+Q=
Subject: FAILED: patch "[PATCH] perf/core: Drop css refcount on perf_cgroup_ensure_storage()" failed to apply to 6.6-stable tree
To: wangqing7171@gmail.com,mingo@kernel.org,peterz@infradead.org,stable@vger.kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:54:01 +0100
Message-ID: <2026121601-splicing-keenly-7cc4@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 5637dd68129a35e0935eda7e7989a86e6d17ff52
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121601-splicing-keenly-7cc4@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 5637dd68129a35e0935eda7e7989a86e6d17ff52 Mon Sep 17 00:00:00 2001
From: wangqing <wangqing7171@gmail.com>
Date: Wed, 2 Dec 2026 16:53:12 +0800
Subject: [PATCH] perf/core: Drop css refcount on perf_cgroup_ensure_storage()
 failure

perf_cgroup_connect() takes a css refcount with
css_tryget_online_from_dir().  If perf_cgroup_ensure_storage() fails,
the function returns without dropping the refcount, so the css is
never freed and the cgroup cannot be released after rmdir.

Fixes: c2283c9368d4 ("perf/cgroup: Grow per perf_cpu_context heap storage")
Signed-off-by: wangqing <wangqing7171@gmail.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: <stable@vger.kernel.org>
Link: https://patch.msgid.link/20261202085312.3185133-1-wangqing7171@gmail.com

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 4ab3919ac78e..f8bf01479f8f 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -1148,8 +1148,10 @@ static inline int perf_cgroup_connect(int fd, struct perf_event *event,
 		return PTR_ERR(css);
 
 	ret = perf_cgroup_ensure_storage(event, css);
-	if (ret)
+	if (ret) {
+		css_put(css);
 		return ret;
+	}
 
 	cgrp = container_of(css, struct perf_cgroup, css);
 	event->cgrp = cgrp;

