Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814684;
	b=WGw7AqNzqS2bv8ZGGSM56nHJF5/f2FiMHQsMuXeTyzPeVCmkYXjzX5V7CovEjyrXIb3B
	 74wBmEsdnY0vLPCgn2m/ddIikhWdmk8j4+AbD5HSGTYHTIYtvZZDcB/oBt2ddlMAiS0pW
	 b/e4/KhwNw7mc3K94Amhlhtv9DuiGFsfJ5FkMZ+859/ECnMDCNLJHjwfn7Q3S4orXC48K
	 caPGNpgWsxEyVNH3mpDOeBdsszbP5IrZUMd5/kfps7Mf12DQh9J2gqicT7sscGNABSS7H
	 VPR+kY4ANSBfD4JTeX1DXITZLDQgBSwSRaEuvaapX24/dm3DSktNrVSU/b6lIoTlvSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hh3Muc97m3VHansU+0OtUKUfIJu6kKA3tJMMoxZHe3o=;
	b=puYSr7IYO64Wxy+Ej62e3wxXKBfzVofpN9t8WOpnXrWRxq9RqNTwe+SN3kFu8kU8Do/R
	 VaGIiKjVt9kZQZtAvi3YTbas/5H40BM4KFXrHNcBR735kRsDSSJoyZN50HOhxf70hdlXZ
	 l+LOtJ3gQdITYJy1WKEZjI3Ol2/hoxhHcEB/n+kgQGv92cJOM0ewr1QVVcArHqh3bmE5K
	 pCQLHP002HiqsW98KV86pmfGPP/wQRm/Z8yCQhOZijzGx4hoyeXlD6S0Pbylk7cbrbZDC
	 65ipWAoD3TwHQCuqoJI/g0JLoX14Rc+W+gPFtZW9WsCoVJg1pL1U3g+NNnwBNcZITfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L0kiBN26;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1DD7606A335
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 11:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1DD7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L0kiBN26
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c3a2d1c96dso606083e87.2
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 03:11:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796814682; x=1797419482; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hh3Muc97m3VHansU+0OtUKUfIJu6kKA3tJMMoxZHe3o=;
        b=L0kiBN26/FEZk3Hn6J2euOx8HHTpvvusvNMLO9hsYRDB17GHD1SqpkgHvDU3Y6RY/4
         x2+9ihiAG/gLec4XKIVItCIC4UTMnf7gx/L5UjgG/EcEdanIYI4StMescaik8kTW4620
         oBmwOc51R7XZ+S/nxoqzFDWCQ7EnUgSLy4M03mU42Y4z6WwxDfeoRs2f+8uQhc/0yqfU
         QoHNanPjcFrmhd0WZiZdvjrt7bm38mqEhdKI3lpwNPJoHu597YJRvzpz3PF2yqIaXMsA
         V1eo1YEirl07vL3ZqBNcVi4oRsWqlnoxxT+4UHL7Y/VbS2brGfTDxlBU8BhsfzBmRu+/
         guZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814682; x=1797419482;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hh3Muc97m3VHansU+0OtUKUfIJu6kKA3tJMMoxZHe3o=;
        b=Soyy8xISEv0NX9vjtGE+4KbEn+sY4mUiC5Byhxfoub5Hkq/iAmNv3nVuBtbLzjqPCl
         9Fzxl/Qa2sSS5dDMjc3gBAtv8VYg9hazDmwmWsR4aasoXu7+lX2frjZJ2jWoYz6Cd1WZ
         80ZZXzYf6TT8hzv+X6NB8YzYTPaZXPrlAQkrNcUt6ejTN54LfaVxak2UIxy1jdMlP7Uv
         GSClV5kAUwoNlfdSwJ57ih4fGZPWLJ/pPCRrmiqxuek9zsWoGlDsZLazYCk1yTApfGDp
         OwYPrYYfXu/M0F4BDLjM+Naw1XfMOXtJMum5PlVKV9VLiXClSVnvH/GvEef2St1nW2rM
         wKvQ==
X-Forwarded-Encrypted: i=1; AL+hErE6qX9hjebKQfbA6dXARDwWHqwmcvVI3qgsJ2+2r1KBUCWAa8dJLOVa8WHq+DFr44mAuHMHhAA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDIGryuuWrulwb+VyDqM2nz7q5TQ35J1LcdQDyreHl8ZdERhp5
	amiZdf/2XsXLkxCPEFpUtlJkC4drrX2+ZtAZYXNEG7fC8eFsuj4s7hE3
X-Gm-Gg: AZFdTZcPfB/9LToNvmiIpMGbdB16RLg/ul93a7KMGCh40O1Ib+F8qbDc4YVNQpE/GQa
	EHYjSkU+/kut53xib50nkLWc/4jfAjM5NzpK+1LvQNjPIRpgdfoGh75Olo2z9jXHgd5r0vzstvc
	0LgSjKtakSdss4d39zXTqpYNRHy7lhTIwolnJKWYBvZbc19RtJtpTr2fNLRA2djpnKVUh7WLi+X
	7t7r3G1D/kNSIgTDujgEqy/175RYckXl/f++tgitIj9SW2ljS9O6oG9mqlxSubouZaO3hu3kAbj
	jSaqKQOAhe1i7epvIOZbISrP2FpFAyNFzvkTbkdIc5W+3xmKsqWOIF2alQjmxsmKtq2k7pRdC3p
	+47TfAoxIWIbjTJ+AxKGLouEQ3KdD5WhJiA1dqXBZhyCdDe70KNI79pTruumZE8gulneuq5Kw8n
	Nh5yIp9XVWdFUHWIUMUaUm3MYBgDwMf886ZIAL22RU3CJEqvtAjw3nnvvq5skP523W3e44hvSsf
	uQPMHYVWUFCPcTH4jlDjNVnJYsJuPrK8i1KC4cgYoLpjwV7KrFKbYugTLJ/mSPwRsCyujO75BTy
	ouXtQ3T5Ecow2QIKPhsWaWMBA7qr2fv9l3bX0bs42nyTauFmToSbYWjYsmXcVDnJtJguDQ==
X-Received: by 2002:a05:6512:308e:b0:5c3:a326:5e70 with SMTP id 2adb3069b0e04-5c3b4ba7d24mr685520e87.11.1796814681737;
        Wed, 09 Dec 2026 03:11:21 -0800 (PST)
Received: from fedora.domain.name ([217.218.153.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b4595e4dsm484037e87.26.2026.12.09.03.11.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:11:21 -0800 (PST)
From: Muhammad Mahdi Amirpour <ampr.mhd@gmail.com>
To: dhowells@redhat.com
Cc: linux-integrity@vger.kernel.org,
	keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	bolyki@bolyki.eu
Subject: Re: [PATCH v2] pkcs7: Return -EOPNOTSUPP for data-taking algorithms in pkcs7_get_digest()
Date: Wed,  9 Dec 2026 14:40:53 +0330
Message-ID: <20261209111108.136545-1-ampr.mhd@gmail.com>
X-Mailer: git-send-email 2.56.0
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I have now independently reproduced the stack-corruption issue on
mainline commit 0fbf78feb38a (7.4-rc5) using UML, GCC 16.2.1 and
OpenSSL 3.5.9.

I generated a harmless test module signed with ML-DSA-65. Its CMS
signature verifies successfully with OpenSSL. The CMS signed
attributes contain a custom 600-byte OCTET STRING attribute.

With temporary diagnostic instrumentation immediately before the
memcpy() in ima_eventdigest_init_common(), I observed:

    digestsize=735
    buffer_size=201
    offset=8

The following operation therefore writes 735 bytes into a 201-byte
stack buffer, starting at offset 8. The UML kernel subsequently
panics in ima_eventdigest_init_common(). Register and stack contents
contain repeated 0x4141414141414141 values from the test attribute.

The guest was booted with:

    ima_policy=tcb|secure_boot ima_template=ima-modsig

The test module was submitted using finit_module() inside UML.

The build had CONFIG_KASAN=y, CONFIG_KASAN_GENERIC=y and
CONFIG_KASAN_STACK=y enabled. However, this particular GCC 16 UML
run did not produce a KASAN diagnostic; I am reporting it as a
reproduced stack-corruption crash, not as an independent KASAN report.

The custom attribute produces a "PKCS7: Unknown OID" message, but
execution continues to the vulnerable IMA digest-copy path.

I can provide the complete reproducer source, signing helper,
module source, build and boot commands, and full kernel log privately
to maintainers. I have not attached binaries or private signing keys.

Regarding attribution: my November 6 v2 patch identified the
underlying incorrect digest handling for data-taking algorithms.
György Bolyki subsequently independently identified and demonstrated
the stack-overflow impact with a KASAN reproducer.

If the final fix uses a different implementation, I would appreciate
an appropriate Reported-by attribution for my original PKCS#7
finding, while also preserving György's attribution for the
stack-overflow report and KASAN reproduction.

I have read the proposed messageDigest-based approach and am happy
to help validate the final implementation.

Thanks,

Muhammad Mahdi Amirpour
