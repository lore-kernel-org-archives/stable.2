Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420539;
	b=YZkohD3kYooi1kK2c1l3N7ttQYHIirLNasrAKnt94pFPLA9UZFY9dSsEXMh9Wih+A2aY
	 uRaH0a+ALvEsinlNJnzox4JdAFQbbh467AWX9oOuVONhv75xcD4JP5Zn1XTxxmRR07gfY
	 2R7LYunpnwtJO8lOnd6zQqGSWMV58uzDtDc9525XOIWrNp2r21Eg/LQHRKOR6TdOzW8OK
	 J/VaX6MuWXH2RiDzZ2ch1LpXL4dnRIeXSw4prUDT4rGP5Pnt2y7/uLdjnRIm1vZL/cPI0
	 5f1Qt6KMJstUflDrd/NuZO6WSkxg9P9MHcJQKZibZWOY34eucNlc+oR5bYgGMf5riWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420539;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2juRwTukpIJSmVmSKRDKVYCWBYcZ3NeKoVAMEWsgEHg=;
	b=g7a4EYvunTqfUsAI4tp48YRnqS7x7HJyMcJ8FZ5j/YfNmWTzqM6hy1/35Qca6JLGhCoL
	 4G7jWm0GWIakONavETsNvtbYCAP9swzEK0CmL7L9lDKhOw7kshmxO6jrdj9FaqOtue+ij
	 ncRjYWI1iP+bvkQn86cW6+uPgJaz/D83tZZuBByjlzEc0Y7el/JO1oacg9C/8W1fTvMey
	 6n/AK9fkAESQgyNZXHcF20wpxtLVwCNHV+pI5E0j2hbXPs5GOqPNbNGC5NOQCnLmYtkqc
	 6hFw3G4xa+YkmMS1DFhZu/NeUxEtwuUVrhQLsw45uSp2EBdRHTtinmqRKO2fjSl2Igg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J4gZOyPj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A3B0606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:28:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J4gZOyPj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A9FB1F0156B;
	Wed, 16 Dec 2026 11:28:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420538;
	bh=2juRwTukpIJSmVmSKRDKVYCWBYcZ3NeKoVAMEWsgEHg=;
	h=Subject:To:Cc:From:Date;
	b=J4gZOyPjz/vOzR0Ap344jH8J5TLG5pjyo0OUtswDua3/PoCh6j8asDbSumq7yOHXg
	 W1cV1nG1DWKQ/Nr3zL3LYD6P2Xxyta05GJxlw3F3334i+CFBfrsv6ll/svrO8EQaXr
	 HcqehE8pZRbSPw+cRNt+/sbg56jFHTFgT/O3vgzQ=
Subject: FAILED: patch "[PATCH] nvmem: core: reject reads and writes beyond the device size" failed to apply to 6.6-stable tree
To: psanman@juniper.net,gregkh@linuxfoundation.org,srini@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:45:05 +0100
Message-ID: <2026121605-dugout-radiance-8085@gregkh>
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
git cherry-pick -x ae35ac13e1a527e9daae791598cbb1c11e0026f9
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121605-dugout-radiance-8085@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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
 

