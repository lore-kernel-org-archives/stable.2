Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666839;
	b=RNK7NlcXFJK+lS/iMBhEkpt9rE0Wgnz7ynql43KHKfbjo9epc9kT2UAwBr3H/WHLCcgQ
	 dcpgwW0C+kN/NxxNmRdsI8YArGs9c5Uqcnq0+HUgFP9WdDYKXjPtuHuXeL+kKc4rbDR8z
	 mbQv/hSd2ji5P4JkzUSV5NJqux5Yvb1VBGaOT3WegwM08hWmb9e7ipWZnvF2LXHIGIMTT
	 f8cEHfE2GE7Jk1XOV6FwgQkmpwM+zTpnSCDEP/tzLSbK8+5jVYL31AzCJoIuOnhKfHcMP
	 9HTStQLlsUZt7K/tAt6vLXw5KVbtsvg8k0eU5QUA+6WQwm+hHCUzvy3aDSdazlxlIdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666839;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=H4MmRuGXJx/gw6g2RYnY4/yXEb5ipP9OGLdKO+zqZsE=;
	b=HjRIAroBVpqUIkwpeVfBzTTl2x6YHsdR1K0ec9x6wHkNEDGSj9SjnaZtKberaA0lFsrE
	 ZeeecovW23CNRMIbOFLohNk3FoqDqtPY7e9ckBPlVTcsMJ/kVtdA8/kbc4C8Emf+QdPgz
	 4SpYG9uS4CR00bFst0RRYmA4NLwpgfRm3sIvTp/knt2XFhi/dsCA1QByparvifeMr4Ic0
	 cJL/13H+HOyxmIAJLTHdndFTj63mAqfm+CDpGgTbmGIZpBj0oI4sQpmmrVkgyDdFZER9t
	 7LXLDUgH8dHTJBJmlUt4WeNr+MZ5JIpLeER5YpYOVbQ82dHVdJpPprhcxXfPg95SANQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdrtoxtN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D838606A32D;
	Mon,  7 Dec 2026 18:07:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdrtoxtN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26CDC1F00936;
	Mon,  7 Dec 2026 18:07:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666839;
	bh=H4MmRuGXJx/gw6g2RYnY4/yXEb5ipP9OGLdKO+zqZsE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hdrtoxtNaoNVtNERfNp3ooQSIbjfyoTXPVmVSS7IWCmsq6BUMBL2snC1V9e5wiUMF
	 oCDJ9JKU0iicFocpOhkxWD3k2720i+vZfy3pVVJJYay/cE7Od6PF3RbAqbgwvvz1qr
	 8MoTLDMdYQTdZ8iZKS5ZPQ4O65WOI64SzYMZ7tlMkGZx+R1ph8sdCLHh+WW0S0KVRj
	 ElH35LlaBgLzjdFw6PdtRkSNSKcYA85C2wQ3QVFm79QAmSzUbrKufVHXj6YOwbmzWH
	 V/l6azevnseH6rkVMZNi+ZP3+Zm1KUNMhqFFcDvPwHwhDorbjx5h4oJ5/XIw01kBjK
	 oZkYVOumJlKUA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 09/10] platform/x86: x86-android-tablets: Avoid use-after-free of adap->dev on error
Date: Mon,  7 Dec 2026 18:07:06 +0000
Message-ID: <20261207180715.1252401-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261207175250.1097664-1-lee@kernel.org>
References: <20261207175250.1097664-1-lee@kernel.org>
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

x86_instantiate_i2c_client() calls put_device(&adap->dev) before
passing &adap->dev to dev_err_probe() when i2c_new_client_device()
fails.  Dropping the reference first allows the adapter device to be
freed before dev_err_probe() dereferences it.

Release the reference on &adap->dev only after dev_err_probe() returns.

Fixes: 55fa3c9665bf ("platform/x86: x86-android-tablets: New driver for x86 Android tablets")
Closes: https://sashiko.dev/#/bug/linux-8607e323-594a-4510-b7a4-286d861948ea
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/platform/x86/x86-android-tablets/core.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/platform/x86/x86-android-tablets/core.c b/drivers/platform/x86/x86-android-tablets/core.c
index 2c262f117235..5cd200489ee2 100644
--- a/drivers/platform/x86/x86-android-tablets/core.c
+++ b/drivers/platform/x86/x86-android-tablets/core.c
@@ -224,11 +224,15 @@ static __init int x86_instantiate_i2c_client(const struct x86_dev_info *dev_info
 	}
 
 	i2c_clients[idx] = i2c_new_client_device(adap, &board_info);
+	if (IS_ERR(i2c_clients[idx])) {
+		int ret = dev_err_probe(&adap->dev, PTR_ERR(i2c_clients[idx]),
+					"creating I2C-client %d\n", idx);
+
+		put_device(&adap->dev);
+		return ret;
+	}
+
 	put_device(&adap->dev);
-	if (IS_ERR(i2c_clients[idx]))
-		return dev_err_probe(&adap->dev, PTR_ERR(i2c_clients[idx]),
-				      "creating I2C-client %d\n", idx);
-
 	return 0;
 }
 
-- 
2.56.1.915.g69d5ec7298-goog

