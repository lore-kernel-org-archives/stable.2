Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420530;
	b=gaxxm1WlfdfQgIARzOfOf0TdEITykNBojqX7bwnPOeDItxCboZIxDfB6tOgLuL5T2X2s
	 V8VTWtXcH8R1+RJ3Z6DZpJxrrdgQSyen/IiS5A4dGIFfbKhEli5UweuqOSInCU1Dh80Ct
	 kg5vifWee838WdbryghwSjSOlxdpeITIX2nSSuCEc65rmcPHAFtm+Z4ymQGHwB7mJpgyn
	 C0ucqit23kBHnn4/By1aE0TxlNS5b3pXHJd58Y1QOnOYWfQOXCUKkS1FqwSriNvBP2NOO
	 f/Yf2AodBjxCFA3Ez7tuHPyMtgyLhucqGyAz50YH44Ynrw3fetOzY2cK31ois7o/AQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420530;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0aZpJDqDH7VCqwiUsUAz90muwP3M0Ayqt5QL0evkTxY=;
	b=G7Z8VVBCryd1whu6ijyVQs+G420Ns+qGvJGIN2kEvUiJjoshH+gtlukairBaeOigMg5u
	 +Gs2vDrPEaVWLYM/HrzuKLzHMog4VeZ5Zt1+u6arr9TYl6MhlMY8OW3lR1g2eCAtDOltJ
	 ZSJObE0n27/jJhnuXJrVy5MXpdK2ReogoROjJ4sJgDaGLBXEhF0KRrnRz373nWfCmRUTq
	 pu0PL9WpUjZr3Pmqu4PZltK5mh/boG5XIDFdrzIN6eshDl4flsq6kzaboC9LcE+YM701Q
	 03Kalt5eIFuswdZnyH2aRzx5CktKR27l9hPXi6HnuEWDCAu9uReZuevz8XKMtq0aAoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nJvzZZ+q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C24606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nJvzZZ+q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC1A11F01562;
	Wed, 16 Dec 2026 11:28:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420530;
	bh=0aZpJDqDH7VCqwiUsUAz90muwP3M0Ayqt5QL0evkTxY=;
	h=Subject:To:Cc:From:Date;
	b=nJvzZZ+qpztCr/mbfHp+1IJZT5okj5XiIaeb0pdKG8ZpRXiVMwB6STrU586Gpu9hc
	 p90RWeLRqASRiXJBLwSs9hbqE9IEjSTTT/iX3f0muUdLK635nwmLKXAZs74oQqsLH8
	 ulIiURAe9GSGyyhHlxOrt2/JQP/h0F+L2wru2cwY=
Subject: FAILED: patch "[PATCH] nvmem: core: reject reads and writes beyond the device size" failed to apply to 6.12-stable tree
To: psanman@juniper.net,gregkh@linuxfoundation.org,srini@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:45:04 +0100
Message-ID: <2026121604-turbulent-upstage-c286@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x ae35ac13e1a527e9daae791598cbb1c11e0026f9
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121604-turbulent-upstage-c286@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From ae35ac13e1a527e9daae791598cbb1c11e0026f9 Mon Sep 17 00:00:00 2001
From: Sanman Pradhan <psanman@juniper.net>
Date: Tue, 1 Dec 2026 23:26:56 +0000
Subject: [PATCH] nvmem: core: reject reads and writes beyond the device size

The nvmem core passes the requested offset and length to the provider
callbacks without checking them against the device size. The sysfs
binary attribute is bounded by its size, but the in-kernel device and
cell APIs are not, so a caller can request a range that extends past
the end of the device.

Add a bounds check to nvmem_access_locked(), the common entry point for
device and cell reads and writes, so out-of-range requests are rejected
before keepout processing or provider access, rather than relying on
each provider to validate. The subtraction-based test avoids an
offset + bytes overflow.

Fixes: 69aba7948cbe ("nvmem: Add a simple NVMEM framework for consumers")
Suggested-by: Srinivas Kandagatla <srini@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Sanman Pradhan <psanman@juniper.net>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
Link: https://patch.msgid.link/20261201232657.537736-10-srini@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index b334a64b85fc..fe9b8a3a5ea0 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -93,6 +93,9 @@ static int nvmem_access_locked(struct nvmem_device *nvmem,
 	const struct nvmem_keepout *keepoutend;
 	int rc;
 
+	if (offset > nvmem->size || bytes > nvmem->size - offset)
+		return -ERANGE;
+
 	if (!nvmem->nkeepout)
 		return nvmem_access_chunk(nvmem, ops, offset, val, bytes, write);
 

