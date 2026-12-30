Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798662749;
	b=HnCtBWtkN3z+xQoru4w7hm00WqH1vYLJeGvncTX6wK1IUlkVZNQDkUdvdZqdJDs8ztxQ
	 29ApMtgQynnT27hqDs8/95slg2GC8oeDH7V2XHPLWXYeqr94vZ0Iqmy+cNb7XnfaytQF3
	 uIJRh7qYpAfiFgy2/ZQiIpm2+KNx9mJkaAzkySoQx7Ry4qUi8gdWgtdw+7AFw8mcNorY1
	 O3z7A2jtJzUfuE9DrC1SGHJMpq5XBzZG86LW5xVjnvvp/hcfYwQjnogAoWZzXnZ/yKa6F
	 TrLRgpevaYhaptZ8EZQgQU9NLQZD4lOL66BoBtUNCoT7iAhwa2ELxPSDUCBX2K2QkWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798662749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AUbW5UoaKtvVmgsfCHBN8QHrZvz7cyOZUqDun7e+z74=;
	b=yN429SPkVVOSFPESKNbBQlYMlsD2PnyIwuF2ZYyLQUg12M/qH5+AQeE6xujwdsxo9Dl3
	 0NpvB63wrjZttAxWijz+64AT+5HMeCN1nwA8CxgvVVMmhR1ZYSImKJr5K6B+pTP5cAkMc
	 sEh5+SUGNww0hg7ix4y2GiRrAeak9PCVS5GaQxDKk3yemhUC5i/MFmLxfKMtsJpBEhZor
	 HZU8juDOkLLNkuzBQLhAMcvAftc1cT5rJRiG2la1JAkalvxbOEh+4DC3b2i5w89Xir3kF
	 XKsUnb9utuL5dkmxOlAAPLYlyMD18YL1tRpBxv6MvsEb+xWO+DlnHeuQ9IcoaqUbz2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sh+LEGbD;
	arc=none smtp.remote-ip=74.125.82.193
Received: from mail-dy1-f193.google.com (mail-dy1-f193.google.com [74.125.82.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA2DD606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 20:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA2DD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sh+LEGbD
Received: by mail-dy1-f193.google.com with SMTP id 5a478bee46e88-38acbc73b74so7237305eec.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 12:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798662748; x=1799267548; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AUbW5UoaKtvVmgsfCHBN8QHrZvz7cyOZUqDun7e+z74=;
        b=Sh+LEGbDE2XKyP94m5Elm7kpj1gTIAKuMe5OEoWG4CGuLTdjECzjH3z6XcWsCO/sO/
         7CxZ6sB74ZrjeYKsODfKt5GSx8iZgxF45100Cg5MAjmww3kBCGBo5Qfpi7/nHKFCIsRR
         oskfLwl2XJTL8qTj64ibfWX2i65mQCnBcOEUFigS8XLPpvabVonE0h4WWRAmRTsEiQ1R
         gO2vPICRLGwd/UI15E4IfJbRv5dp8CG1NKri+NlsemCnQmt5OPPCTqhHpvPy8FdfQ6+M
         VBnZS1riLfZpxPqRVfoXIZxVLeNRM0oKtyxJB6Vtjk95jg/KMDRt4gE3prb3jCZaSsTi
         Cz2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798662748; x=1799267548;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AUbW5UoaKtvVmgsfCHBN8QHrZvz7cyOZUqDun7e+z74=;
        b=DQvMl7kzbXR8FrzYfajrOfg5W3Knk0AKvMebTX4ddevUtBeMjLM/Xt1rDdkj0L07Uf
         cGzoj5qhiWayDf4JP2sWKbrTxEZ6bCVVOmnhqnRihXGAeUS2spv+SGWjhCO2c7FDMrNS
         V62vEH4hrd9fy8zWo250t/QcpB87G1p+SI30HiNBpFbLyDu6OVl6217f6X2ha1Vm2fZA
         7cK1EETmQG5RyEflAj+6iF2WbnDdv4QWbuESvvoaqFyuxCsCy7sCC5rU+T492lomD9B4
         9uu6N5gFNHydunYLyZVOLr55uTDSRdqV1c9UhyhrrcMZdC2V6KcUe9ZuOr/JGp6jjsJr
         PPyw==
X-Forwarded-Encrypted: i=1; AL+hErF/wMITtpcip8UOociXbv4Z6WcJovM/wyT1qhcxtRvkSE7f6wXzY9XR81jedHv6Fdo4kmcTDSA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYARoCACOYXn2mIoePpP9zAI2mZo8A80Z0Waw5/xSP8dldP4vx
	dfteoT7e88It4T/phwRmlbddAd7vzD/zm+tnyWDKsfUnnHjS07P+sWd+
X-Gm-Gg: AZFdTZeSh8SQ+aBrFxihsKGheS/H9lNCdcW1UXq6QT0QNOG5nKay7KwJ5/5hMu43acZ
	8WtSkiEmoMu/HARe4J2v0g1oQIm2S2MLCgQllaJIQ/iVMB/idvT430GvRFzLXCy8krGUcrOwT1+
	ErAfrEXeBe0fYSoZ6nm9ia1L5KxFqfwCZJcfO48OzMnyTN2x95YoKUh45HF+v8vsJ8ezFISfeG2
	eEhILHwGPDLnYRU9rYOEBeaMQ1tXinxgKW8yyHQjPRORh/GSjCMMJucDgt1H1ZkUsK9f04XRTEI
	+iRUL5KUQTn7KnAqOTjS9xhQNY3D49FnF92c6TN1loQrKnrkPGzZ2BuaBqaUdx5mzNbrrL9jwiu
	7xaFADuZ9b/X4hope6WUWi8KNXtu2R3cBbweRDPyZfhV6M/WtYsZDAkMzNRnWMMgTZihIB0G8Rn
	kRnIer5+2kaddy3nBCdo/LCaaMT3lWv0/nT/VxZZQ0v41u1z3GNk7ihF0N762HtWNc/PxdvmMeJ
	AjbqM13KhFsn694Amwdq/5G3aPhg+Tfm4OLrs5Aaj6rutsfZyUgkMHqVSpj8ki9Z2ndMPXc9yPh
	HEeAJkx5lwaSSWZFXVGd5tmW7qaJyQi6Km77sKzXY5dYPRjRAt+1uCe+jmsvQ0UIABw2CgCd3Ms
	qs3m6E/GwAHqSj6oDPmogSpLN7JrCqQ==
X-Received: by 2002:a05:7300:a202:b0:38a:c2d4:6025 with SMTP id 5a478bee46e88-38ad4a71408mr29735809eec.7.1798662748003;
        Wed, 30 Dec 2026 12:32:28 -0800 (PST)
Received: from localhost.localdomain (c-24-5-74-208.hsd1.ca.comcast.net. [24.5.74.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm46239847eec.10.2026.12.30.12.32.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 12:32:27 -0800 (PST)
From: "R. A. Yin" <ryingp@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Lukas Wunner <lukas@wunner.de>,
	Ignat Korchagin <ignat@linux.win>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	"R. A. Yin" <ryingp@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] pkcs7: Fix out-of-bounds read of indefinite length certificates
Date: Wed, 30 Dec 2026 12:29:21 -0800
Message-ID: <20261230202921.2932-1-ryingp@gmail.com>
X-Mailer: git-send-email 2.46.0.windows.1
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

pkcs7_extract_cert() adds two bytes to the length of a certificate that
uses the indefinite length form, to make room for the end-of-contents
octets.  But asn1_ber_decoder() has already counted them: the length it
passes to the action function comes from asn1_find_indefinite_length()
and runs up to and including the matching end-of-contents octets.

x509_cert_parse() is therefore told that the certificate is two bytes
longer than it is.  If a malformed certificate is the last thing in the
message, the X.509 parser can read past the end of the buffer:

  BUG: KASAN: slab-out-of-bounds in asn1_ber_decoder+0x1ac/0x8ed
  Read of size 1 at addr ff110000025793ae by task repro/32
  Call Trace:
   asn1_ber_decoder
   x509_cert_parse
   pkcs7_extract_cert
   asn1_ber_decoder
   pkcs7_parse_message
   verify_pkcs7_signature

The overread is at most two bytes and the message is then rejected with
-EBADMSG.

Drop the adjustment.  Well-formed indefinite length certificates are
still accepted, as the length already covers them.

The bug was found with the CBMC model checker, driven by an AI assistant
(Claude), which also wrote this patch and changelog.  Tested in QEMU with
KASAN on v7.4, with and without the current mainline pkcs7_parser.c: the
report goes away, and signed messages with definite and indefinite length
certificates still verify.

Fixes: 2e3fadbf730f ("PKCS#7: Implement a parser [RFC 2315]")
Cc: stable@vger.kernel.org
Signed-off-by: R. A. Yin <ryingp@gmail.com>
---
 crypto/asymmetric_keys/pkcs7_parser.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/crypto/asymmetric_keys/pkcs7_parser.c b/crypto/asymmetric_keys/pkcs7_parser.c
index d15c522d1e83..54983d83f3f3 100644
--- a/crypto/asymmetric_keys/pkcs7_parser.c
+++ b/crypto/asymmetric_keys/pkcs7_parser.c
@@ -459,14 +459,11 @@ int pkcs7_extract_cert(void *context, size_t hdrlen,
 	/* We have to correct for the header so that the X.509 parser can start
 	 * from the beginning.  Note that since X.509 stipulates DER, there
 	 * probably shouldn't be an EOC trailer - but it is in PKCS#7 (which
-	 * stipulates BER).
+	 * stipulates BER).  If there is one, vlen already includes it.
 	 */
 	value -= hdrlen;
 	vlen += hdrlen;
 
-	if (((u8*)value)[1] == 0x80)
-		vlen += 2; /* Indefinite length - there should be an EOC */
-
 	x509 = x509_cert_parse(value, vlen);
 	if (IS_ERR(x509))
 		return PTR_ERR(x509);
