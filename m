Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798814000;
	b=dBfVfYm0lQn7QHrpKlbn2EuaLpIuV7GdXFnEi2IhnAjfZlDUD6SjumOx6XKO0rLp6PoW
	 uvjdi9P5idppoHt/9xgUNfL+tjoR0Y05SljzEl0pE3agFyKPRtCSO3QOCUh8FJW3k/l+c
	 AsR5J2MQXmvEYy3oKy7exEuy8fEzITDMSkYP3nn5l9pVr/e8pkFKY80UIt1o7VMILp6pP
	 0z2UshNs2jq9u9slz5EN7Wo3T5R66lbAseptaJDENoz5v8qCyZPws3d5dtEQulC5dj4I8
	 zBHYlwabb2+NfGEl7sEiwSvBZ8rXPuNeq6BHhPChCR1zFAIB7KulazB4RlGoqtUzW7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798814000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bFkAp5nK9SqGsy4r8fsAE3dbH1MFRfQKP9CO1IwCnWU=;
	b=L/+8JIstvOT+4wwDcWgG1nbZ2Y82DTHcOKsaMGAvw8aYQQNy6g61O/M1V1fdP7TZ3wTL
	 sebSPNGXsizaXXcGOZtMF4jyN/4PZnfa9+cHQkn0IRzWx2v21Fv7ek9glCqePvSQqhBTZ
	 3wAsMBvxIabhPA2nkRqf2Y2d8kqUjaeDuT7w+Pwxl2wWkIID/+rJzM3atbcanGD5z4z+a
	 /wmpDfEX4URM/y2fWIcAiNGXVOmrFJzkyfO0TXY0jN23/37xZqqRnPAKgAAn7pUg6O8Ax
	 Xd3Po7JXBT7cfs0YxgAbeaB82MWFlL/FDH6mIGl49XBDVVK5VyZx3oJoG+sLx5YZgEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uAZptYp+;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B83F606A684
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 14:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B83F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uAZptYp+
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso3737792f8f.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 06:33:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798813999; x=1799418799; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bFkAp5nK9SqGsy4r8fsAE3dbH1MFRfQKP9CO1IwCnWU=;
        b=uAZptYp+4VOOIZGk/RUbxwTOUXQKJ5VberGe0bJWcwA/EFg7KS8IhWSNTuLUsvizkl
         eqNAoD3ufocijLY9fkgknkSfF4BQu0zCoMjk/ycSOpIyy0QCnLeiWBSophmR07q54gpZ
         R+6p5YdXJb2zV80ns0/y2iCWHAvs1iJcBo7J8g8cFJzKqM4N2SMN74QHJVNlkzgFOj5k
         spAH2lUH0PSdXCbh425zBAn99V9l5Bh7Abuc+qPzMHKcuphK0lgPQVF1gTpxkkW6W7V8
         udqD50Q8waY4URNv8fFMgv+3Ro0CMYX6RBh48DOa3rvVx9r7PKxBw7uu3AK0L+AKkhlY
         WMJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798813999; x=1799418799;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bFkAp5nK9SqGsy4r8fsAE3dbH1MFRfQKP9CO1IwCnWU=;
        b=HP+AAdSn1q1gw7axzc6LvRsQIZWLYrvyg6QM4i4979uRcp9Q4AbU/xzRRGOXqwoZOD
         DAt+oHevcdv77QdDd8VY1oUQO1nsD/fvC/ywmF/ZGPDa5VBRmwvoaX3r6oeUL374yfz+
         vRzY68NyIi5SPZjUGGz+3cW+j2+rHClJ5P5OkRgPRdS+ExYTnRxC8Ec6uMhmmlrYa2e+
         RSJpwbUG9Th2i4jo8VVhG39murRPYRcNwRF6MXoQMFp4N0W72u85xNDK3orgek/KCEul
         Cu2jpOqhmfUceOIxTnIFUr+Kr9UH1tsckJLj7/a/sJPf0IIjJieuWCOkfRGVYADnyg72
         +0Jg==
X-Forwarded-Encrypted: i=1; AL+hErEGdpbdHt5hk4dGrs5+SfxNm6LtIMQuSS1gZiD5/1A9w6wQKhC7lmzqHgTLF2P6/DH5+jBcWeA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGX0JfLFIxggboHhN4YP2QndeXPvCJABom9Vvvov2qvtmwqsCbP
	nVfRugALHe+wZMusUZeSYqyBsuPeam4fBH9xjwh4rlaBGPwn9DARhFXl
X-Gm-Gg: AZFdTZdpjDYc8RMiouHCOb/3nJSqawGhpWNsn+CaAL64Xb8PSjDOd/4Qs0kwpjcwG6m
	opq93/NWzifoI2pCqw3QuBUsO4xCfDqWSEoM7s2pfQB43F7itf8Lyc4ts6vdhFfpERpHH28Fo6S
	S4UdH7eKqSyTkDe/SbPfN5r0Gqgc3htBhMQNnQnsN4VZrM4WPr39R8bG0XsLYGN2mO88iimgcXL
	hIeWXQFMFnKIgkNsTq7MwBjpCmfN1EsWdaWen0WY6ccyv95AQupkokMvX8VKOBsl/DeYnm5PYf0
	oRfBaqgnY1l7OrkUgXDqs5lVhcf1bH8SWVnlJImftRMaFHneSWfwqXCoIPS6nqL37gpBaCxhVpG
	9r0UWeOR/aZiPzgSnYzjsisq/qROw0vSQij5kUci1QWuDUsNOTbKpQDNfrR+xLCoEIxOwXv1wIV
	2WD9f45Xz7lrqaL6AI8qeiWJx7+f8g9TBbDd8HbZjB2xe8SrSPCISbhYFSFFOx+xurZr4X2ItyV
	vukC80duAerKXPUlynbWJ52YvgUQ9U+gQ71wbFe1hFXjctf9k+arc8ZaNrSWENRf2qw76DVLGUF
	0uCcwxXATCzNPTBOgpd/UC1o40QBa3pl2J4mzMVL1Ymz6ekZGABiAyC3b7qCuQ5NgkC5/Q==
X-Received: by 2002:a05:6000:41d1:b0:4ef:df7b:223e with SMTP id ffacd0b85a97d-4f00e1d6275mr51193433f8f.48.1798813998743;
        Fri, 01 Jan 2027 06:33:18 -0800 (PST)
Received: from user-MacBookAir.. ([79.117.177.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13f133095sm45822049f8f.14.2027.01.01.06.33.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:33:18 -0800 (PST)
From: Constantino <brainlessvibecoding@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Orson Zhai <orsonzhai@gmail.com>,
	Baolin Wang <baolin.wang7@gmail.com>,
	Chunyan Zhang <zhang.lyra@gmail.com>
Cc: Wenhua Lin <Wenhua.Lin@unisoc.com>,
	linux-gpio@vger.kernel.org,
	Constantino <brainlessvibecoding@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] gpio: pmic-eic-sprd: fix interrupts of EICs 8 to 15
Date: Fri,  1 Jan 2027 15:33:16 +0100
Message-ID: <20270101143316.970881-1-brainlessvibecoding@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The cached IEV, IE and TRIG values hold one bit per EIC, but the cache
is a u8 and the controller has 16 EICs. The bits of EICs 8 to 15 are
lost, and their interrupts are never enabled. On the SP9860G board these
are the volume-up key and the battery detection.

Make the cache a u16.

Fixes: 0f57b21300c8 ("gpio: pmic-eic-sprd: Configure the bit corresponding to the EIC through offset")
Cc: stable@vger.kernel.org
Signed-off-by: Constantino <brainlessvibecoding@gmail.com>
---
Tested in QEMU with the keys of the SP9860G and emulated PMIC registers,
and on a Nokia C01 Plus (SC2721, 7.2.9, out-of-tree 32-bit port): the
volume-up key on EIC 10 works only with the patch. Not tested on an
SC2731.

Found, fixed and described with an AI coding assistant.

 drivers/gpio/gpio-pmic-eic-sprd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-pmic-eic-sprd.c b/drivers/gpio/gpio-pmic-eic-sprd.c
index e8b9ce5cd231..d577921c3091 100644
--- a/drivers/gpio/gpio-pmic-eic-sprd.c
+++ b/drivers/gpio/gpio-pmic-eic-sprd.c
@@ -57,7 +57,7 @@ struct sprd_pmic_eic {
 	struct gpio_chip chip;
 	struct regmap *map;
 	u32 offset;
-	u8 reg[CACHE_NR_REGS];
+	u16 reg[CACHE_NR_REGS];
 	struct mutex buslock;
 	int irq;
 };

base-commit: 7744d7b5ca3e2db8d51101af766cf5dcffb75028
