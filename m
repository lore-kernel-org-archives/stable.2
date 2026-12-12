Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797069088;
	b=WMYBCpYDv2WWPHM9DjGN6K+4WLQ7MCXNX5XHYsY50KYW2iLJI7AxO/kcbaIzQWENBQtv
	 x60hKlvHKetJdtFBrKXcpTmge+TD5TYIwQIMLBqnoPbGkVTj83j7oFMIqfbFBwiAh1tGi
	 AJkbbHdgIYs9EYLbsxAWk09eCSKAnRbbsoCprJ+mJfiC4wFvasDVlJr7CygLSSyeS9ywB
	 +RTauLeq/Fd5XsiDiH5hNM7Mmxx7u7lNfCzsMr4LsxaUFARetf0Qo8Ys7HVMqzdIYfxqe
	 cbfCNaFPc1h9FRkxAG0puEqctn9OIYIPhRGaE72rxOkx0L/A8S36uU9neNPH3h6/02w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lMHyfautdQPOr68zhAczx9l/UfO+KoTmLK3Y5Z3Qh+I=;
	b=eqkrVnOUz5cSU9eep+l+E+JW4AmLs8ByKzAnb3P/qOkoCm9Yy2ngGwAGUfkqCO35WbFK
	 v8DtflCK52JM1JeOC0F9PXT93EMpgtIZyjU3YmnEumVsF6ls8QdSa6OR8UkX8tgtE7qkP
	 TVpsXkWa8VuJ6ObyU1IpuJ34VEYHEZZHUnAXtcS+XYxWSEm6aOEIXcEx7ctNYRP4EttNS
	 ceTOcupkhhx8bGSQBpBtoYvcaiqT+ZM2RsVVJTYdm+PK8YdEBVQRwRhYkxDt8moUyJ3f9
	 W7GHHp/xTMckZF3lvsCNrU+Z6skMB1iUjMKR3tGPCKDXRp8T0qHvoO9trJjmAzLsONQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bolyki.eu;
	spf=pass smtp.mailfrom=bolyki.eu;
	dkim=pass header.d=bolyki.eu header.i=@bolyki.eu header.a=rsa-sha256 header.s=google header.b=p3RTVPXv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9177606A32C
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 09:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9177606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bolyki.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bolyki.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bolyki.eu header.i=@bolyki.eu header.a=rsa-sha256 header.s=google header.b=p3RTVPXv
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67da7d18f2fso1869158d50.0
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 01:51:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797069087; cv=none;
        d=google.com; s=arc-20260327;
        b=ntlUtxkKKzbWUKduT9K8KbT2DQDuax4j/QjW5FTXMuandEWqPakC+BZ+9VbveyZRiJ
         reRvub+UMxRynYyhcKfmv6Z5z8wQrh4qh0CsmS624X8Uiq2OqAVYvsJ5IljvyvETjQq4
         6E3u0PMzJEfjoz1bkkbIKOl+Mh/mrnzFP1QoubXVMwSBQ0CrQ1RyfvMMs5eKSLuIyvK/
         stSiC4t8+ib1VxxTQeRTSDfVNNgPONjPh6WalqemmEmUUIpOKNbTqUVSHATRthZNBffz
         +hsb9sodl8qEhVZ/bPJ4iC65/yqHIX/JT5ik0vgNpmViZk5uCOiMbV7shDcplK84BiGd
         DgQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=lMHyfautdQPOr68zhAczx9l/UfO+KoTmLK3Y5Z3Qh+I=;
        fh=X1r/v/6dVCSVF9Xiwv0+enBMANUAdRheubgI7UbnXZE=;
        b=Y2VrcTZTQKrZIIkAMfG1M43GsVM5skLpp4nT1uXlDMoE9Z7rEo3gIEsXMQWBxYgw3U
         3JenY+lShdFLl3eWzLpZ5+xfy7CBcxUdrsyD/fvRX/TQRFhgu9OhsogZg+0HA7FL150I
         7UAxNSd/3ggkYKy5HCMdVy7UfIDgameSfbvdblVnzUhLSvURKYNqaxWFIq6GPIVgibpd
         9Y8+uBRcwarr0josvKQ9uHhkWYFDUIokE/yKfpUyYufdWd74jPTfc26JqoVl8+n1FlY9
         Fmyr1CgqUj1u7PbhNu3zKcqmZS1ShKVgNoK25ESTSFooE7/AhsdeYi/tsCGgVmdWMVJn
         nEnw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bolyki.eu; s=google; t=1797069087; x=1797673887; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lMHyfautdQPOr68zhAczx9l/UfO+KoTmLK3Y5Z3Qh+I=;
        b=p3RTVPXvyXn/4j7alxh4PsNUAFOQTXhPlw3LWpUrN0ZrlGK5wyqWMNJcF3hYwFITQC
         5z81V3vrSnQrx/209k0L57LldaHjfVyke5dIRjgAQnaxW7dTyXyA8dk1Y2J2DrytBB77
         BSDv4X4wyDus9rzvE1ED+4PNsba+BmODWpGvqm+orohcWfQEYHXO/nDiBIxsk4+novwg
         SL0IMmE4r/QskwDaeyOonkfFef5SbvJuU+7Otd2zHoH6kn+OhZxz2Kv/iyux10EjRih4
         W7rhCD7QBGvK+hApYAMkHTwARWfDhnz1U/dgo40yuw/uF4PHKyCAlvtcXoSrIWkK6AXi
         EGHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069087; x=1797673887;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lMHyfautdQPOr68zhAczx9l/UfO+KoTmLK3Y5Z3Qh+I=;
        b=ePK9RlKvplIwpSbiofOmcQAZYH/OXSHumatm233RJ3vI1+iIN33Z8EeKfh2LyMZ1XL
         On7crdUk+aXN69tvbHaZMf6QOZ/tVSo4uoi/8syd3Jm9AHRBwsFgMTW4K0KusahlebAi
         WmsNtyAn6vlsTIvTz42KtLF0+q0J1ObbQkhJJqPXL5T0gSyl07IzqFgQjw++cEw0vUPH
         sLFtYMTTNeRYCdc4UEIiSfZiUu660vxKXbodnlh8XT2dwHOI01DPaR1gtXZ2s0zwdrG3
         QYJRdKpW7myYvdD8dLemGR4MxSgtGbV+yBr+YU319K/WnIvuMG1kMfmfxTRqhQhaxyPG
         veeA==
X-Forwarded-Encrypted: i=1; AL+hErGAuK970DgSmUtUCX4CaLrNt+AlcyA9wmxjMxJ2UatTtCkpQNAGMATqGdvfU0gTsPKg6+a/rsc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2soZUzzuGes8v/q52TDAa3cKfdKsR9hIt+Q8F5dgqNBC+u1tT
	gNjshRrvbE4ndY8gyaFpNNR4+cc6PkMEEFmJJ6MVtDxdcvrHDOF7bVrKEv9k0CYwEBuZFicbO9T
	C1lPrCtMVmFSHAfBi0pkEBBdrl7NNthXspOf2nCHwy30=
X-Gm-Gg: AZFdTZf/xEzU2sNgFrqpdyfh03+FWEq/KRremqDoHH1bWekdJPYKsI4gWXt+SN++kK8
	iUlOQ9wBGuxNUENQyEiNxrxeeJzhNMXVeNadox7WOgndU+Yx4iW+RudIkajlIGXyNLLzVAHhhJg
	8HRoOvWqG7dxlZW439WzCyrvV5a/KOYbhB2hThLeE6DxGQ4yHnQHMk0B6ww0mJwGFd55RGp1wVI
	mIMro2iIvnZZb6jb7+YRjyp4g+zY/1W4J2a67fm8AXjDUlpRTfR14qUqoivIfPamnByO7ym9pTb
	SJVawkh3QOCOQISOMQZ76ZTt8qmYZ9zz8lgLf6IW6CdLSmev2Ll5p944YSa9sJoqURqDf1Z3wtF
	Lt9uh8IvlpFOIdbSmrjpc0ILS6RH/ofMJ2dNuDL8w1wpXoNs5v0voUGap0XfmgHHx+vRY4XST20
	zo8Cr3DLCCHRF/tvv28VIcFnqO+gPqAfT6YQcQyg==
X-Received: by 2002:a05:690e:1c1f:b0:680:2dbf:4f0 with SMTP id
 956f58d0204a3-6805eaab753mr698957d50.1.1797069086680; Sat, 12 Dec 2026
 01:51:26 -0800 (PST)
Received: from 726680399651 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 12 Dec 2026 04:51:26 -0500
From: =?UTF-8?Q?Gy=C3=B6rgy_Bolyki?= <bolyki@bolyki.eu>
In-Reply-To: <20261106200423.37769-1-ampr.mhd@gmail.com>
References: <20261106200423.37769-1-ampr.mhd@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 04:51:26 -0500
X-Gm-Features: Aa3M54pKtOGZTXCQEYVH8oUrQPM1sGJ1rzkeZr3pByhRTTLIIu0LoeGHFwXyRiM
Message-ID: <CADaX-_Z6G+kN27BXVMye82vaXn3RmrXe4KPt5jjnATa4ZtvPvA@mail.gmail.com>
Subject: [PATCH] ima: do not trust the digest size returned by pkcs7_get_digest()
To: zohar@linux.ibm.com, roberto.sassu@huawei.com, dmitry.kasatkin@gmail.com
Cc: dhowells@redhat.com, lukas@wunner.de, ignat@linux.win, ampr.mhd@gmail.com, 
	eric.snowberg@oracle.com, bmeneg@redhat.com, linux-integrity@vger.kernel.org, 
	keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

ima_collect_modsig() ignores the return value of pkcs7_get_digest() and
stores whatever size it reports.  For an ML-DSA signer with signed
attributes pkcs7_get_digest() returns the whole attribute set, whose
length comes from the file, and ima_eventdigest_init_common() then
copies it into a fixed 201-byte stack buffer when the template has the
'd-modsig' field.  The measurement is taken before the signature is
appraised, so no valid signature is needed.

Accept the digest only when the call succeeded and its size matches the
reported hash algorithm; otherwise leave the modsig without a digest,
as already happens when pkcs7_get_digest() fails.

Fixes: f3eccecd782d ("pkcs7: Allow the signing algo to do whatever
digestion it wants itself")
Cc: stable@vger.kernel.org # v7.0+
Assisted-by: LLM
Signed-off-by: Gy=C3=B6rgy Bolyki <bolyki@bolyki.eu>
---
This bounds the digest IMA accepts from pkcs7_get_digest(), so the stack
overflow in ima_eventdigest_init_common() is closed on the IMA side
whatever pkcs7_get_digest() returns. It is meant to sit alongside the
messageDigest fix David is preparing for pkcs7, not replace it. Tested
under UML with KASAN on mainline 0fbf78feb38a: the reproducer from my
earlier report gives a stack-out-of-bounds in
ima_eventdigest_init_common() without it and nothing with this patch
alone applied.

Also, my reply of 10 Dec on this thread went out as HTML and was
rejected by the lists; it only reached Muhammad and David.

diff --git a/security/integrity/ima/ima_modsig.c
b/security/integrity/ima/ima_modsig.c
index 632c746fd..d8d8c1254 100644
--- a/security/integrity/ima/ima_modsig.c
+++ b/security/integrity/ima/ima_modsig.c
@@ -114,6 +114,19 @@ void ima_collect_modsig(struct modsig *modsig,
const void *buf, loff_t size)
 	/* Ask the PKCS7 code to calculate the file hash. */
 	rc =3D pkcs7_get_digest(modsig->pkcs7_msg, &modsig->digest,
 			      &modsig->digest_size, &modsig->hash_algo);
+
+	/*
+	 * The 'd-modsig' template field and the blacklist check expect a real
+	 * digest.  Do not trust the size reported by the PKCS#7 code: drop
+	 * anything that is not exactly one digest of the reported algorithm.
+	 */
+	if (rc || modsig->hash_algo >=3D HASH_ALGO__LAST ||
+	    modsig->digest_size !=3D hash_digest_size[modsig->hash_algo]) {
+		pr_notice_once("modsig digest unavailable or malformed\n");
+		modsig->digest =3D NULL;
+		modsig->digest_size =3D 0;
+		modsig->hash_algo =3D HASH_ALGO__LAST;
+	}
 }

 int ima_modsig_verify(struct key *keyring, const struct modsig *modsig)
