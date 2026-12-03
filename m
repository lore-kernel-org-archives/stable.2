Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290427;
	b=pyfRFuSDfWUFyzmyXXYZRsPI7P4foESjowbT2KmlusLeNAie/Wz2zUKOHs4eLOwdA0Me
	 05vhzQS085RrKv+8ghqo/xtbtNuIPfulDqF3PR4VmbMxJfqQuzwLAfjRXOxT/9iUQB8Le
	 IloT+7NeakyBUgaSORpWLvIY48eiZ7K/a4ibLhk5ivkzQMoFltdDB/2FUZssG9+NXMfMA
	 Nov3jQI270vcjpVsbTszRVZT7sv4pxhaA5VseMWj6138jTNan6gZM4O74t5sIvvNr0Fsf
	 iDaAHB7UKNpa0ByLQzgCvMn6F7Z4NjFG8x75DiR5Njl36eoIotmMTyqQN3IBij9HJGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290427;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=+gxIyDiQaFXMk25Mjp8tmsGfm7SIozVw4RduxBviVRc=;
	b=g1LfLMbJ3HjH+lzcFwHyPGrEGz8tXQ7OiMBPW95CV2hfuNjbMpw/zL66B6A7Oo582Q96
	 WmVOdlACFHRRH1EjF3TRZFPAikSIpBRXl3rfqpDQE27IKOI1KoKTgInrQ2PD7tXMynZzU
	 JN+KZ5XQeAOJ3zbSadQ/ftu1ieKOfOj5wVhdszX4v/0nQj2FrX0llqXlBSJk/6exeD4Nu
	 fCR+tIkpWewOPtq0DOz3qjeMMgmiGYwXZFa/PPm4ClckXMlab2lJSIVCYb2Dz+z7E9mRf
	 A/UFuW1CQGGWKlmHJAYL0ogxc/GUFN2csZhDpdYRn242u4CrBYXG012Au0IJIwFSlCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ludnogzh;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D1B606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 09:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7D1B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ludnogzh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796290426;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+gxIyDiQaFXMk25Mjp8tmsGfm7SIozVw4RduxBviVRc=;
	b=LudnogzhBP7CdwPmpfl2GAXwDR6MgGrDTD4xd6Knbm+S0SCmC1eSGIqypVZiNZvq6WtUwp
	borqhsgfP0O+d2wm7il/LnghxIk6/p45MXQLoZNbfftiYjVt9CyCVCc1WPd/91LDK2Q/iT
	Yy5pJ4k8IqcImh7Q8DitXCEfTo4Lq/E=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-630-bY66gBTNPbGB_tCnxSCgiA-1; Thu,
 3 Dec 2026 09:33:29 +0000
X-MC-Unique: bY66gBTNPbGB_tCnxSCgiA-1
X-Mimecast-MFC-AGG-ID: bY66gBTNPbGB_tCnxSCgiA_1796290408
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id ED5B41964CD8;
	Thu,  3 Dec 2026 09:33:27 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id E5F9AB82;
	Thu,  3 Dec 2026 09:33:25 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	linux-crypto@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Biggers <ebiggers@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 3/4] crypto: fips - Add back the lost key length check to the hmac(sha256) algorithm
Date: Thu,  3 Dec 2026 10:33:15 +0100
Message-ID: <20261203093316.97847-4-thuth@redhat.com>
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
lost when the hmac(sha224) and hmac(sha256) algorithms were implemented
via the crypto library. Let's restore the same behavior from kernel v6.16
and earlier by adding the key length check to the crypto/sha256.c file,
too.

Cc: stable@vger.kernel.org # 6.19+, see https://lore.kernel.org/all/20261201202148.GA501764@google.com/
Fixes: e0cd371691038 ("crypto: sha256 - Wrap library and add HMAC support")
Signed-off-by: Thomas Huth <thuth@redhat.com>
---
 crypto/sha256.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/crypto/sha256.c b/crypto/sha256.c
index fb81defe084c6..a27fc5ca1f92d 100644
--- a/crypto/sha256.c
+++ b/crypto/sha256.c
@@ -10,6 +10,7 @@
  */
 #include <crypto/internal/hash.h>
 #include <crypto/sha2.h>
+#include <linux/fips.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 
@@ -187,6 +188,9 @@ static int crypto_sha256_import_core(struct shash_desc *desc, const void *in)
 static int crypto_hmac_sha224_setkey(struct crypto_shash *tfm,
 				     const u8 *raw_key, unsigned int keylen)
 {
+	if (fips_hmac_keylen_disallowed(keylen))
+		return -EINVAL;
+
 	hmac_sha224_preparekey(HMAC_SHA224_KEY(tfm), raw_key, keylen);
 	return 0;
 }
@@ -254,6 +258,9 @@ static int crypto_hmac_sha224_import_core(struct shash_desc *desc,
 static int crypto_hmac_sha256_setkey(struct crypto_shash *tfm,
 				     const u8 *raw_key, unsigned int keylen)
 {
+	if (fips_hmac_keylen_disallowed(keylen))
+		return -EINVAL;
+
 	hmac_sha256_preparekey(HMAC_SHA256_KEY(tfm), raw_key, keylen);
 	return 0;
 }
-- 
2.56.1

