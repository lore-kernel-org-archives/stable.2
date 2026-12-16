Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420536;
	b=LBCkXTr/5QHHxyFBSrtGJtgHrqUW02umf9HXW8nlbuZLFejHuREVSozZDrdHRZDfD6wa
	 mOzoER8DnLweK3KmyDLE63FLkTOwwyu7D96575+rmY51c8cTo3c8YyQ8X9CLHG/vwwtPh
	 Mbxo7YfBW9rfPprOcznM7HUyZ1IOWu5wcHiwR2T63xCR5KlUARZ8fppqXR6+Ykbvi9aDQ
	 Oq6CsDiH7PVeKwVzDzFLn2/Kd/fk7t7D1RSdiBL9MeJ8evAMttZuND9tEPkSFoHVhBIIu
	 qzcCOz39wRNFHQ7GGErmwe8uhsD/99AvKADD5A83MOof+AJVKL93xnq8sSxuIqj3pPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420536;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pcl/tpmJPLEXez5Z+MR749xnAq6OVOjp+Ig4j94Zs04=;
	b=GgP2Buak3YG2gtwRArYF3+ixuiUi8TzrQG4Wmf5GO9TJ77BKdvoJSNwnSb95APcU0z4m
	 X8C9jo6BDZgRezKDYoG7wpbuW51OVSGMpMPJxUE3R2/q0P7rdCCeu4xqvLP/J7AGBzqVS
	 CzJpm58iswnebsEuyZoRK2D44tGJtxYPjvbSvuwBocA6+bIkFhQXYKvp2QPnhdWNKHBA/
	 3Ky/5zwtF4Qsq3M03x3lsib4teNycnXbCOJWf/ewZ3oFeDtvzE0blnjJinIXbyDjjob3V
	 tlndASb54CRw0HAsUjA429Hg+dBaeIOv4KOSPYbobgx6mJ4m5f7/h/I9/fBq8oRD9Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dGbeXmNc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34077606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dGbeXmNc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86D5C1F0156B;
	Wed, 16 Dec 2026 11:28:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420536;
	bh=pcl/tpmJPLEXez5Z+MR749xnAq6OVOjp+Ig4j94Zs04=;
	h=Subject:To:Cc:From:Date;
	b=dGbeXmNc3ZLpalNjfg3Z/EWLLvAXavGiHldWC/c/x/5Vdz9tMooQ6VaFlfRzym81i
	 JYy3xPgYBfuC3SJUgCJadMk/QLMiF5D7Tettyx+NmsGSI5r4Iaaij35T20e8OgTbXN
	 nijPz8TUxG866WqDqvpLctA3Rl4kTXOiU+fOgdbA=
Subject: FAILED: patch "[PATCH] nvmem: core: reject reads and writes beyond the device size" failed to apply to 6.1-stable tree
To: psanman@juniper.net,gregkh@linuxfoundation.org,srini@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:45:05 +0100
Message-ID: <2026121605-vindicate-approve-2c08@gregkh>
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
git cherry-pick -x ae35ac13e1a527e9daae791598cbb1c11e0026f9
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121605-vindicate-approve-2c08@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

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
 

