Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522117;
	b=jV/SYc+XbU+xYtdgccXcVKIyJdlAPsUeRvHLoyC74BkDRxqTlS+XeCQYDCJrfnxFZo+c
	 7I+OWYNpKSAhnrfJA9MONUfjXlrOPX9+9zzfBTuLlVz+O3oTUj4N7sOjXPAfsdy7QK/7I
	 Dr7+saQLitV2RppBV9sIGfjWai8AlO0tth0C9T+r4LdNez2mPYRl7Ki4JmmwhAJNbvjj7
	 H92K41pPrB9kIjMAnuzK0kJVV2p7BlQEPWxqtsthhfyQewiTAB5y8ieyya0miydlYH6sH
	 2UOgHmsE1wzLTWvIl/dpgqMVYlsuqwbs8wf+7uuGpRyO/PqhBrlvUlU2B7gKkEcVY6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522117;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SRTHHeLv4jVdUF2ONseilSXhYst5NXC3mU/56nDVHLM=;
	b=xfGRBaD8gOZ7TV5KoE8PPFovCXP7O5SAXhur2rO6Rmp3/LduBqxjoAjv9jlJvm8paKaX
	 i3XIx4tDcQfdt0zQ1XX5LOk5KmVhh5It9FN8bEP6nbnlRM2cKsHRXQ6Gx+8uC2zkLRD54
	 HZUgg0JBPoKfRMF+jThVhKkw4F+bDcH7zwYK9JrA2d2I8f1xCLrwdoMsxJBroN1jkUh/v
	 jY4lLGmLTFBtus22SbZPS9jXKOkguWgHnFC+phO/cVLqdHNmtu5OenKuHqNvVj6bvonyl
	 UpFh6j+qjoE57hB/VZhotm235+LOItrAf0lL+5GUbj9petgh3pKPNCpyQyeo+un5lOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DfH+YQv/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A72606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DfH+YQv/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D5B91F000D9;
	Thu, 17 Dec 2026 15:41:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797522116;
	bh=SRTHHeLv4jVdUF2ONseilSXhYst5NXC3mU/56nDVHLM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DfH+YQv/HoxWfxiHtFEzuxaYRsauWmsmK6/76wNdS4M1YRCh0KrEd2ukvo6M4rU3u
	 EIZ7wI2EVkuS4yriHTyix39HpwfK34jtQyUICUtpUca2tS4mGd7qzGvZh1L+41gCZq
	 wWpehafJMWUhUSE0jRMbFzlM7BSiC2k6Oh9D6LlK/E9wbmD5T0MjfBdtXupIqdA4L9
	 w7EtI64LEPb/xFiavdBmRPsPV57NnP66Qj7IQ9SasNTKnNKkn+KHnlDNi4yB+zVzQD
	 ThciDLenVqvkg5s8z4o0mUdwjKsJRREd7UvspDeYiauW+iCKZIfN/knjYUIUEDD4gv
	 i4jimlhxbwePQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sanman Pradhan <psanman@juniper.net>,
	Srinivas Kandagatla <srini@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] nvmem: core: reject reads and writes beyond the device size
Date: Thu, 17 Dec 2026 10:41:55 -0500
Message-ID: <20261217154107.3194027-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121605-vindicate-approve-2c08@gregkh>
References: <2026121605-vindicate-approve-2c08@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Sanman Pradhan <psanman@juniper.net>

[ Upstream commit ae35ac13e1a527e9daae791598cbb1c11e0026f9 ]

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
[ sashal: Moved the bounds check from nvmem_access_locked() into both nvmem_reg_read() and nvmem_reg_write(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvmem/core.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index a3ab4829d1867..e957939d23e2e 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -164,6 +164,9 @@ static int nvmem_access_with_keepouts(struct nvmem_device *nvmem,
 static int nvmem_reg_read(struct nvmem_device *nvmem, unsigned int offset,
 			  void *val, size_t bytes)
 {
+	if (offset > nvmem->size || bytes > nvmem->size - offset)
+		return -ERANGE;
+
 	if (!nvmem->nkeepout)
 		return __nvmem_reg_read(nvmem, offset, val, bytes);
 
@@ -173,6 +176,9 @@ static int nvmem_reg_read(struct nvmem_device *nvmem, unsigned int offset,
 static int nvmem_reg_write(struct nvmem_device *nvmem, unsigned int offset,
 			   void *val, size_t bytes)
 {
+	if (offset > nvmem->size || bytes > nvmem->size - offset)
+		return -ERANGE;
+
 	if (!nvmem->nkeepout)
 		return __nvmem_reg_write(nvmem, offset, val, bytes);
 
-- 
2.53.0

