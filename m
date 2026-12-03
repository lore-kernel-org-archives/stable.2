Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290411;
	b=YSSRvTV7mpOYReF+qpjBFeKUddFN45zuPfNPmUJyD5lbCsMXbVe81SnY8jhn+8QhyMN6
	 TySOFdljFqVVbwaua5tFRqPZkjMQnlD3gziOBMxJmchAjSx0uNqYFb6zNgXNQ8YbBqh/v
	 CXGlHWiLqEgzzU1eh8abZFidtjA+M936Fm8PNRFWXQdJhqSlRppr4EVdA4vouQ/mwTGv3
	 Kq0V2QX1dFo+UUCUKL8Inh8OFdfR5/JKy03StVnEtYWwe5dQhsPA7w1uZRfz5NBPCUZtD
	 wIFNf7UfFrdAyrJG978mnvQInT6dVl2ArmKhOUToiHdFWwDwKuyJ1ej1HjinBLgVMcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290411;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=M+GprWI8MpnOgUVKMspIgkhA7z1edp4wU/MpZ9GCenk=;
	b=cuD2uAza/RuSIOHjYpWQu7pFpWsw7d+dDeFZY4f/XwdcJtq284flrrU03BPxUt3L1TYB
	 Q1CQIgCDUc6WZmxnOLynVL0GNigiT1p7y6NXPCOSd7jpkYARbI7/D9LyK7HmJOBy93UTO
	 VfH422s8WxxTGYQb/7Ggqn7aHvrgu76GNTHw3lfpmk8Cf4suF4woX+JUAN0/ZAf1getq2
	 QbmMm6im+uRlAc2c4vAYUx0Equ3JhJ2awV41LeMCv3GGyr+30luGf5frV/29WsC7ZlQg2
	 S7GgLyzgyr5shzE5xZSxfjxyj/ZHU6fFeZcV/+VUYvjNKX3WxoJvWOzP7Y18vm9zFbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hwVrBYB2;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 316EC606A33A
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 09:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 316EC606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hwVrBYB2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796290411;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=M+GprWI8MpnOgUVKMspIgkhA7z1edp4wU/MpZ9GCenk=;
	b=hwVrBYB2F9DLjMR0kDDOiNJ1VsAaZ5OpszGdyDfVqBJvtmX+a6++nw7evr+tHc/QbA+M4O
	M1AYepg0e6Zxc/PlyBHVHq8FpLE+fQKKeAoEPITVQOn8VxuOXIvMOLLHZxOms1usmkfr1r
	pRC6J76kgsyCapqTpEFm9jnMk/uy0pE=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-515-ghjegNwbOeSBgZdB9OmBUQ-1; Thu,
 3 Dec 2026 09:33:26 +0000
X-MC-Unique: ghjegNwbOeSBgZdB9OmBUQ-1
X-Mimecast-MFC-AGG-ID: ghjegNwbOeSBgZdB9OmBUQ_1796290405
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 174E61955D4F;
	Thu,  3 Dec 2026 09:33:25 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id DB041B89;
	Thu,  3 Dec 2026 09:33:22 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	linux-crypto@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Biggers <ebiggers@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/4] crypto: fips - Add back the lost key length check to the hmac(sha1) algorithm
Date: Thu,  3 Dec 2026 10:33:14 +0100
Message-ID: <20261203093316.97847-3-thuth@redhat.com>
In-Reply-To: <20261203093316.97847-1-thuth@redhat.com>
References: <20261203093316.97847-1-thuth@redhat.com>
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
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

The generic code in hmac_setkey() in crypto/hmac.c rejects keys with
less than 112 bits in FIPS-compliance mode. However, this check got
lost when the hmac(sha1) algorithm was implemented via the crypto
library. Let's restore the same behavior from kernel v6.16 and earlier
by adding the key length check to the crypto/sha1.c file, too.

Cc: stable@vger.kernel.org # 6.19+, see https://lore.kernel.org/all/20261201202148.GA501764@google.com/
Fixes: 8bc79ab67d78e ("crypto: sha1 - Wrap library and add HMAC support")
Signed-off-by: Thomas Huth <thuth@redhat.com>
---
 Note: Please don't backport this patch to any kernel before 6.19, see:
 https://lore.kernel.org/linux-crypto/20261201202148.GA501764@google.com/

 crypto/sha1.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/crypto/sha1.c b/crypto/sha1.c
index 4fbf61cf03709..83eb405f011f0 100644
--- a/crypto/sha1.c
+++ b/crypto/sha1.c
@@ -9,6 +9,7 @@
  */
 #include <crypto/internal/hash.h>
 #include <crypto/sha1.h>
+#include <linux/fips.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 
@@ -122,6 +123,9 @@ static int crypto_sha1_import_core(struct shash_desc *desc, const void *in)
 static int crypto_hmac_sha1_setkey(struct crypto_shash *tfm,
 				   const u8 *raw_key, unsigned int keylen)
 {
+	if (fips_hmac_keylen_disallowed(keylen))
+		return -EINVAL;
+
 	hmac_sha1_preparekey(HMAC_SHA1_KEY(tfm), raw_key, keylen);
 	return 0;
 }
-- 
2.56.1

