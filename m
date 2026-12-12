Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797071051;
	b=V2jIoRb3e3ui0mVEstz3lFKWxt/fT+lPH2qHKyFdnSeXkmk7lAYkw2pv7d4oaLguDyXe
	 8+yUKMyvFv80Ji4XfjL66o2ZoX4+WGOTClOLkP1+YxlCtBjLINWQQHsMQUwv3qU3EC2ho
	 MrkzYmbiMbKt0zh3SBA8sR44Zl7qIVNl3K/yVzlLAwQ3gEysHheNS+RQM7/V/5yLA68sY
	 4w0usmaHrBg1YhV7VGU1uV2W4hmBVNydpy+5uBP3P8uGimdg/7nwPVPHfO8Y35/GdTByr
	 G6GKBXzQ6UFI0mNu3QMgtvWA4MoCsBY7/ElEyfn8FozdubkpYle5595HL9Lgh+8emrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zvmYaL/6v6uoIUoFUPgcYuZAV6a/iy2+gdjsbrerPXY=;
	b=ir/P+h8mSIH9gpbA63SJvNl6ZgbDeSRyIwBRtHDpi5dNSbjJB0rFADVe7KZw3e4nTsEt
	 mM8a1iElRXIA1asjLxczZqkU51URoGr2XsjWK3TIMQT0WEe/k7NSYGYyUMOJO93ys+w3u
	 F/r52ULjC2wcCdcuqEC5vq7foNVpt0UXq0ASZPaLho1xnqUw1eUMHX8AjfiEHGx6FA/wN
	 9dNMuGLPPj14VxkSUOqAKNDlznty0oAH1ErWostTjwZ46JZqxLZKPj9UhoefAcBn0fOCu
	 kdhlcCCv0M1RekYNP5t6F4nWl0YH6cdtVXqX7jGEQMg0pr1XrSYNr7P0nrVQhljmemg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bolyki.eu;
	spf=pass smtp.mailfrom=bolyki.eu;
	dkim=pass header.d=bolyki.eu header.i=@bolyki.eu header.a=rsa-sha256 header.s=google header.b=w4M574lo;
	arc=fail smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E4F9606A33E
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 10:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E4F9606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bolyki.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bolyki.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bolyki.eu header.i=@bolyki.eu header.a=rsa-sha256 header.s=google header.b=w4M574lo
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67da564d9f2so2330278d50.1
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 02:24:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797071050; cv=none;
        d=google.com; s=arc-20260327;
        b=f5WODWCTu1Q2I7najDDF21Hvge3hDF16R7DSov5L330vBFeP69Q+YnrrX1fGHHI0mF
         0+L8ymie5cwKJ5d9aJPe3shpjyMNA7pR4wDtVovP4PKJ89Vvi1tgQkXggxw/OGHGSTz6
         Rk9WP7qcKP3qLV/0sam5C4vhh4Z2BjFuAHIvnE/fp8yB0Q7agpENNmX+R0m4G3TQFyL+
         JJ41tpwJ60PavQw4Cin+5PiLhgdFD09qgNTraKc6+ae8ZEihVTVIwxbRbtzZPlmNsm1j
         ZJbHXGOm8IMkg3PLgpenoM655OjqPXdzK1eDqdC3KUnzVx55hh7VsKCD0CXiOs8DKC3x
         h9Pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=zvmYaL/6v6uoIUoFUPgcYuZAV6a/iy2+gdjsbrerPXY=;
        fh=+nueifa5Mukf/YF02gpJo788GB3jHDTOiUX+qBXD3dY=;
        b=d8VN531GVPnfQ6gVsk1XjYJwoDWmAeBL8491f5RYR79RjHAZmP1x/WpMMTe2TF3/6m
         OFpCfXeYj3wA3IUq59QzyRRsy41+ZEdTL1yfZJkw/ndYbJm8oKYAq3MqNzRs2i9XQga3
         2MJHRrlmpsZYLbunkKc4A2qzXmZV6GuyWEevxOios9Bw33LTKHX+WJ84bhK1b3p5pFdt
         bSIfpaFJnZKjDF6W7Q2mkAIHoL5RWtwNlH+y0c0J1AMrwraC0H26JMXIO2F3boPvC4CE
         h8UmD+rnwG3MnCNcir5nuvlCKGkF2e8c+9JT+X6GtdPh2l45Kfv+I8eqrmEBe6Zmi5kZ
         gQHA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bolyki.eu; s=google; t=1797071050; x=1797675850; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zvmYaL/6v6uoIUoFUPgcYuZAV6a/iy2+gdjsbrerPXY=;
        b=w4M574loplsjYI0WlCl2GaxgNjWeA9CS7Wl7GJUz1Mig38ZP0MsdqRLvKXxMfKpgwa
         D5wZcugSgqvLAV0y2MehU+3cGahGGUjvx7/D+hcUJRqZ5sXd0GdXLaCXEs0AN/3STFt3
         kUuxrIQXZcd05Wfuk+puvj7/zQzEMYRROffbaRBalyA3y5t495Tn/WNw08HLk4HvarNn
         Mxc9ozQZZDSi8Se4aWo1qklR39Z+FVD6IZmOv7AmL8HkJoweWtEffrKiMGb6dd0fC3tt
         IWG4F/SUR3OytK2vqMpvBNgcvNdqvxXbNnIpwluMQNgZgt7tvoGKTjNrNxGDaWLOrxyt
         Fahw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071050; x=1797675850;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zvmYaL/6v6uoIUoFUPgcYuZAV6a/iy2+gdjsbrerPXY=;
        b=FzvUu/+m+tfW2kIASZeqtuWpe+IGo1zXxDw552Lek/KpJsNkhiO+Kok8gKRNXS//Ek
         Tg/yRPeYZK/+ZEXwfmANJOVzA8P0t7WlctcDacaOg3dPSFkdRoZn3QJTfXXrW/d7ICU5
         hZbfbkcBqi35CizmGHI7uM5egHHqpRLRaD/6hkCFRWzocWWfX7JPpAHgrrLHXff9KE0X
         i7fTqt3mmVpWB4y37IbTPUO50bx1ZlshI1ZiPQUQw8stNiNaMCvqyNusIUqbQyPp2YiW
         0jAqLwXzV2FjOIsq4N8wWVP0g+Gq0PtlaoIijZmm9mo0P5sPtBMeZsZ7CgeLxDs2kK7k
         ibZg==
X-Forwarded-Encrypted: i=1; AL+hErHGleS0+P/gt9dkUoeGBnivLag55ZpKWLRxSMlxlYRbRarHSYMf+ThfB8PjY3tRqKzhUSEx5/g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMO45eFBlcxsJcQ0bns0mq+cPhkVofB4Q1A3jbq506mNKOYSeA
	4KjuYu9xsduh/zcoqU4eUTqetBb/GlasLkd6J5NTyIj/b5wmEujqp7aa2QBGU3ialpK913Mhi32
	C5JQiPWY1FHgSKHtrqdAplc3x/A20uc7D6c45FWMvFMk=
X-Gm-Gg: AZFdTZfTI5VUz/fCJuFXzAdKwzmWEpIP8/b3A89P32iM1g2OsTePxjENpXlh5sCM/u3
	Mj8m+lISSyjaH5taY8gHru+km4Heq86QLXvl/93ZXrXcNUYVgceyw/kfJh/0uIUx+e0vr5g++T8
	MB/xco741KnQbMZjnLH7tv/XmhX3FuXa4zHRuI5dxFWGyjlRFCtUBCDne5pqX+jrawtHMa1I/cp
	WyhVHf7jZv+S44koTRGtXVOvK6qj1sKtCPoeSh61kwrrgc3B2SyY6wfyqABEEkguA6e8fVlJ0SL
	PgTfImFoRPXk3xE2j468hcVzDtwDWs3bVZPNLBChK5nOZcS6ECBKnEgoZJOlTIoM3t8/TnY7qua
	mmV6i/xmzko7YWwZRO+g/xwP8m2vtZoYuBzqt0KTAAd8LJtZ/9EsmHXy4nIJQTV65JVBceS/3vg
	KWEhSMD15B27ol1lSizhFRphazLLA9/qHfwNPee/pgphruM6lgO6qL1UznKsc=
X-Received: by 2002:a05:690e:11cc:b0:679:985a:3fc3 with SMTP id
 956f58d0204a3-68067e6698fmr135378d50.85.1797071050321; Sat, 12 Dec 2026
 02:24:10 -0800 (PST)
Received: from 726680399651 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 12 Dec 2026 05:24:08 -0500
From: =?UTF-8?Q?Gy=C3=B6rgy_Bolyki?= <bolyki@bolyki.eu>
In-Reply-To: <20261209111108.136545-1-ampr.mhd@gmail.com>
References: <20261106200423.37769-1-ampr.mhd@gmail.com> <20261209111108.136545-1-ampr.mhd@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 05:24:08 -0500
X-Gm-Features: Aa3M54riBkB-htOYoRMEkKuAPb_5Sb-L60D-GWEDofZkNOcH5vqAoIqQfARPgz0
Message-ID: <CADaX-_ZkQv=dyiaAbGpJa5q_bt1tTRCJNqxqAyHcvPPapEz3fA@mail.gmail.com>
Subject: Re: [PATCH v2] pkcs7: Return -EOPNOTSUPP for data-taking algorithms
 in pkcs7_get_digest()
To: ampr.mhd@gmail.com
Cc: dhowells@redhat.com, linux-integrity@vger.kernel.org, 
	keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Muhammad,

(Resending as plain text; my first copy was HTML and the lists dropped it.)

Thanks for reproducing it independently and for the detailed write-up;
your UML numbers match what I saw under KASAN.

On credit: your v2 found the wrong digest handling for data-taking
algorithms, my report covered the stack overflow it causes in
ima_eventdigest_init_common(). Reported-by for both of us on the final
fix is right, as I said on the list. The final call is David's.

Yes please on validation. Once David posts the messageDigest-based fix,
let's both run our reproducers against it and reply on the thread with
the results. If David wants your reproducer, sending it to him
privately makes sense; mine is available the same way.

Gy=C3=B6rgy
