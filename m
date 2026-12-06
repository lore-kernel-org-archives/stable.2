Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796518021;
	b=vjEQWIXYAChN8HvQuppCIAsbI9pbfy1KKsUmalSgT1/oDPgS5hZSpB7uKmTRbIgWK3aP
	 9ydWXM6PrJIHOi1Js4wlepkVs47lFu8yPY4UM0OoRr5j/4rGHs2fqz91aBHiPZZosZARC
	 T9tJ+RPFMK87WwbmM1ilBGr8uQxOrrmfGB7eskzDiVFX54DE9IVRD4R67Sz0u4qhnuv6r
	 xnX1KG12GblGxp7BqKJu3Q8P58HY1CVqSSrp3BzQWr2mK/mlgT2MlnQ3Hq+Nk1T5N/N1E
	 2RpAM4/4LXR4TvcOpDrKYSDtLoNUsBG3gXTM0o7mFQNv61yGC25Ab2kHKlr9HI7NIpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796518021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5Sc/E0TrbdqIjNGPWsedWcDPZStbgrjZT5szI9Rmkho=;
	b=ANbIJfz8ICLIIONkcNrxfl7w5vhhwVWdioVpUyKzhd0UkmZFsHsKJP9Sl7yHuW8Eq2Hy
	 uMARqaeiqOORlVdyh45g6AZZQQ2e+UtjRzz+UtEtoan8JVYRxT7PWRCYB2HR3gt54CM23
	 P3cLywLTCvDSGZUBCL3cOWbM5D+jk1VA1AbO5nNUeCq9Qh+lsRAJ+Yk6R5VgZeJOCp+8w
	 b/9gUfKWTEJ0OzNNcgQmIZlggSmNHFcIoO1+SSR1DVes+WpuOumbaQzbSFPXgN3MvF6Pw
	 NzgryncOUqBrXm3YCg6bLlWWWg+b/VTy2m0GhP1/5GJGLbq26EtZWDbysUC50ljME1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bolyki.eu;
	spf=pass smtp.mailfrom=bolyki.eu;
	dkim=pass header.d=bolyki.eu header.i=@bolyki.eu header.a=rsa-sha256 header.s=google header.b=Q06W71Ta;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7CDC606A330
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 00:47:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7CDC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bolyki.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bolyki.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bolyki.eu header.i=@bolyki.eu header.a=rsa-sha256 header.s=google header.b=Q06W71Ta
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-679aeeddc6bso1967064d50.2
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 16:47:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796518020; cv=none;
        d=google.com; s=arc-20260327;
        b=fQEEo3HMcidfB8so/Ts7eRpuq1WasCS6cpmhFTr7J1mp6LFU2HXfXgzHayAN/ULFsO
         6Oghiq7h4933bsrCw3eLKPUwMibayR/OG2pEmSGvJoEK8ALj+p6gkRl48AqKEA1c5yEF
         1ci4ancHoPz1h1BQMiv4Ij5JU1JeGwAaj+WCw4ltZzebX/AJSSCxpnZ8YMtcYz0bfnj9
         TCzgtsdmgCdHfsS082JUpx842Q+k/n8tOd95lOMQi5LtDKYvDfmpFYvBdavkSIAxD+RS
         6btdRKffMZdye95/LrsopIN6dgNUDFSmOR3/TeAND26UENaN8SIJJ0fu/zEPRy43Ye2A
         /1Xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=5Sc/E0TrbdqIjNGPWsedWcDPZStbgrjZT5szI9Rmkho=;
        fh=wCaPe9tienHiN+pLhwEaAm0dOhLnCXwVsRR+4wfnP/g=;
        b=FUzlihxWBt0KlME/vsYW02oaFTT5kRvzRRhNDOQ+m0fJf5T3GGnz4BmSRfd3E3xkOz
         2BIEjVT5cXYovfNtIo7e6Di0tknGUggwynCImpF09MhjmA7lQr6ZRaNY0gxE/dV365fB
         TDoL5h40cbB5mbxAK+mXIxVSehHd25HlatthsjmR1Vl0yZ1AlWNBPpnzXLBEwqYPVooW
         WLVlJhovjtnOcc1wll/2uxq52ypiN3k9wBQshsOc84ILv55zjEkxZVBQ6IE6tFXziA1V
         sskqKyejdaLfsratsdxuRlr4U/08JSOjKyAnJ5rq7kCnBw5aScFM0HiaVFcWCswDGb7P
         oygg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bolyki.eu; s=google; t=1796518020; x=1797122820; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5Sc/E0TrbdqIjNGPWsedWcDPZStbgrjZT5szI9Rmkho=;
        b=Q06W71Tak2cPxuj0mZcTfmtvqm4HxIs+ufnhxHj6u35OaX0ldieFALQ1234RoL06Ev
         7Ti/oLQ6lms7af5KQ735w+tFrBx1GZ32DydnuRcVmNTfS4vUmO6PaSg6bysTly9Fz1Fc
         mUCXxx7F27aozmvaemtc3wiAP13hs1scuU0PfHHlaKLAOkPLrXqAN3DkP0EGiw5sKXWm
         KAsHlC/Lpej3cSrhzsnzw5DGWjGx/Zc4SlLiLP16Igq/vHtbPvZOXoziw7Bb4Jn9z6BQ
         PaPbV+/Q+68vmSRCN91+Ue5dKcbj8fB+BpxNhhzNbce8WclS1j3qgALTgR9JOe8g1mJ8
         sQgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796518020; x=1797122820;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Sc/E0TrbdqIjNGPWsedWcDPZStbgrjZT5szI9Rmkho=;
        b=pUHfEun1RdUEfQ5ouuqnseqdhY8+qFe3vq89ZXXVJEVZvqy5hrcaqo76KKZ8rVzfwA
         46jQgvVTt9hSnvlDI6Fu2oXlDKmR5RQdbSLMSbkgonwCU50ljeJyR6MwDQhIMcSQGefc
         d8vP/CCcWfaFnWCh86r4YDqLHFgIl56yEAzJOm/A8tA3eQ6ZieZD6D1KoIvGEhnNc3FU
         8xUHE/mV1e0DYA9itsM3Lp0WyfrtmCs2pqKHHgK45G6hj005JU5kAWbNlcKz+VNnOJho
         UVVRtQ8NilT3z30LjEJVW2639bMk4obJcVZhEiawXeAHSKeOsu9RgpGgO1qlGHf1xxC9
         2QJw==
X-Forwarded-Encrypted: i=1; AL+hErFBkkB5k44tuSPdRDFtbPaUUjljVolUbW0+aFi9tyt/l/vw1J874Z5vewRo5nVpGeJGYbYl5jY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxuE24NZDAv2Ts9te1O7zXtt0Fr0AX9fS2gpfKjBTXetuZiVsr
	y2614kdKxbmuM5Fnjc238v3poOCWtqpVVJ8CC9cD+EVM0h737mPVtvQeMB9IG9RaAwGyBjkyDCn
	VhUYMMgOI+QKb06sIPEDVNd6wSplwx3I8kdWRfNE4zq4=
X-Gm-Gg: AZFdTZdzGQWfc2uYRROb/+3CabIObYHuXI2NTrwr8O66+qnfJF1hsIsx79iHUvbk+7O
	Vc7Bd9RVe66Xut88+VwffyaA31dDbXiKlVgzFYDQaRoK6x8tdE254Vxi3Bg8pI+AP3KjzVjLPUH
	nqEA05ewRjrXgJg5ClEm/st88vxvQ0riQFbP6PKvEsWhObY0m2LFO3u8+2c5zawa1eVFBA0DY1w
	iLqb0uLymz0euhbmQzXtPcP3T0gYBAbG/9KY9wTl67jwe2yWUeB+5gcwEWmvLdwOg7dtkbR55GG
	rDRglmu6Nn31CvXIM2bQvRHoPDTAzVtevXuTyK4AbqmC9YJQps/i11jwrOs9vdwC1xojqvW6O26
	BEJa8R+r9tx/7w9hYktu1dyJC9ZIWsCQkKA8D7prZvqufkF8nod6JcsIqSNCazeAfulWpd3u6bq
	7Ye/wTRJEpk40WtWfe
X-Received: by 2002:a05:690e:a47:b0:67d:ab75:a921 with SMTP id
 956f58d0204a3-67f6ec7b2e7mr2623593d50.34.1796518019821; Sat, 05 Dec 2026
 16:46:59 -0800 (PST)
Received: from 726680399651 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 5 Dec 2026 16:46:59 -0800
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
Date: Sat, 5 Dec 2026 16:46:59 -0800
X-Gm-Features: Aa3M54qeGJmRGC_N2ElAygu9XNKl-q26pS9r5tdZI0p_oi2BgDblRjspBeUT6BA
Message-ID: <CADaX-_YCryTykEXffhL7oN7OGN2KfzpapuqvPBRQrscyFzUHww@mail.gmail.com>
Subject: Re: [PATCH v2] pkcs7: Return -EOPNOTSUPP for data-taking algorithms
 in pkcs7_get_digest()
To: David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>, 
	Ignat Korchagin <ignat@linux.win>, Mimi Zohar <zohar@linux.ibm.com>, 
	Roberto Sassu <roberto.sassu@huawei.com>, Dmitry Kasatkin <dmitry.kasatkin@gmail.com>
Cc: Muhammad Mahdi Amirpour <ampr.mhd@gmail.com>, Bruno Meneguele <bmeneg@redhat.com>, 
	Eric Snowberg <eric.snowberg@oracle.com>, keyrings@vger.kernel.org, 
	linux-integrity@vger.kernel.org, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

The bug this patch fixes is a kernel stack overflow, not only a wrong
digest, so I would like to see it merged and sent to stable soon.

With signed attributes and an ML-DSA signer, pkcs7_get_digest() returns
the whole attribute set and its length. IMA copies that into a 201-byte
stack buffer in ima_eventdigest_init_common(). The length comes from
the file, and no key is needed because the measurement is taken before
the signature is checked. I reproduced it on v7.3.7 and on mainline
0fbf78feb38a (7.4-rc5). With v2 applied the overflow is gone on both.

I also have an IMA-side bound, below. A reproducer is available to
maintainers on request.

Details
-------

Affected: v7.0 and later (f3eccecd782d "pkcs7: Allow the signing algo to
do whatever digestion it wants itself"). Tested: v7.3.7 and
0fbf78feb38a (7.4-rc5), ARCH=3Dum, GCC 13.3, KASAN. Not affected: 6.18 and =
older.

Path: finit_module() or kexec_file_load() of a file with an appended
PKCS#7 signature -> ima_read_modsig() -> ima_collect_modsig() ->
pkcs7_get_digest() -> pkcs7_digest(), which for algo_takes_data with
authattrs sets sig->m_size =3D sinfo->authattrs_len
(crypto/asymmetric_keys/pkcs7_verify.c:118). m_free is true, so
pkcs7_get_digest() returns it. ima_collect_modsig() stores the size
unchecked (security/integrity/ima/ima_modsig.c:115) and
ima_eventdigest_init_common() does

	memcpy(buffer + offset, digest, digestsize);

into u8 buffer[201] (security/integrity/ima/ima_template_lib.c:322).
Unknown attribute types are accepted, so the set can be any length.

Needs: CONFIG_IMA_APPRAISE_MODSIG=3Dy, an appraise rule with
appraise_type=3Dimasig|modsig and a measure rule with a d-modsig template
for the same hook, for example "ima_policy=3Dtcb|secure_boot
ima_template=3Dima-modsig" on the command line (the module path is what I
ran). The powerpc secure and trusted boot arch policy has the same pair
for KEXEC_KERNEL_CHECK, and for MODULE_CHECK when CONFIG_MODULE_SIG is
off; I have not run powerpc. The caller needs CAP_SYS_MODULE or
CAP_SYS_BOOT, so this only crosses a boundary where IMA appraisal or
lockdown is what stops root from running its own kernel code.

KASAN (0fbf78feb38a (7.4-rc5), 702 bytes of signed attributes):

  BUG: KASAN: stack-out-of-bounds in ima_eventdigest_init_common+0x1c2/0x25=
b
  Write of size 702 at addr 00000000610af408 by task init/1
   ima_eventdigest_init_common+0x1c2/0x25b
   ima_eventdigest_modsig_init+0x126/0x151
   ima_alloc_init_template+0x1fb/0x298
   ima_store_measurement+0x169/0x22c
   ima_post_read_file+0x179/0x19b
  [48, 249) 'buffer'

Not tested: a non-UML x86_64 or a powerpc kernel, kexec_file_load(),
and builds with FORTIFY_SOURCE or a stack protector.

Proposed follow-up (can be sent as a proper patch)
--------------------------------------------------

ima: do not trust the digest size returned by pkcs7_get_digest()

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

This closes the overflow on its own and keeps IMA safe whatever
pkcs7_get_digest() returns in future, including after Bruno's RFC.

Found with the help of Mythos 5.2 (AI-assisted code analysis); every
claim, the PoC and the patch were verified by hand on real builds.

Gy=C3=B6rgy Bolyki, Magrathean UK Ltd
