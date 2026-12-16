Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415324;
	b=hRmfSYLxjsN45LFwbwz08GhTStIvbZofPsCTsgt3Xb0Ou4D5/IlDfADyHscqXxJYHdSe
	 LfBHbpAt7k83diUPPKn+okGc5sxu8k2o4tcvkvV9FGGl2LnC383DoArvUMPVwLNFz9a+b
	 m1gLonq0Fz5BtQEmqf3OMebCKiXCkX01sq8X3oX7zJuwn/x4yBAHgqREa3LWUSSTjpXe4
	 /cDTqwEiXFOq/2c86CPK8dxskAvcVBr0LoWBtpRriVDh0fIUolQXHU9/fo9t94cwepMyH
	 m7IT7GHydCugSdTPD/hPjtOENDAMM/6eOrE3tWWZBm2l7xwf2EF5MEKKCyrhy7yDa3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=629TDcVckIeDDzZbSWnG190huwP/WfvnchOjgJRRLNk=;
	b=ycWw8kfsSpEljGam5kIqOcbE5LFjmeeWB747yLWbbrQfTMW4rx7HG4kZ8pQA1Vgu2MPD
	 10y3pZo8iKOpiPYFNxPDPjkO4WY8fS5ZOU0DtUJ2kEJTTtqdqz3v/WKJXHpxl3tv9yGDn
	 2GfPyW6c7kL04Z8Xah7THfL8YDy3ufW01Y7CDMI8mwdGjvwkSJgKvhis92WuEtmjA0WHY
	 oYhS6FbaWN62pvMWrmtKfTyI5nl5CnpHjgDhn6mRN1dkKnsVKIRjBPLxL98wKIOnPjOvs
	 1x2KMm5rDCoE193HJOL52SZjSL4mi51QXBFLYMcdWkM5xZAIhlFTF7B32PebboJguJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=UO8lGySL;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9418F606A321
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:02:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9418F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=UO8lGySL
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so5265885e9.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:02:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797415322; x=1798020122; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=629TDcVckIeDDzZbSWnG190huwP/WfvnchOjgJRRLNk=;
        b=UO8lGySLguJCCIchYqfJt+ywSz3N0iahdq5iYmh8xAjOINiw7d1D/XEqjMzcng2TqZ
         GiSu8uWgQ4gg/znbwyXGPP7yab0gHOxZTUVMBYaYH38W3W0h8m3XfwBHP5bqALdaVH96
         BwRODukvN4XTR0TukspPYOswfPvR06pTyqNbPelDOhH2v4x59wJh+xSKeI1i+2nERnyf
         PqvPtjxk2vn5NF5Laku/g20B9yMybXQ6rcKacHDj1yECvYiGx+Wl1Dzr/4gD4/x494Vk
         PjtCn7Gq+GQZHyB5ndxSLPORTUoGFcJl1E5z6hGFmwjYP1xpON06TIYR6PEMseTR9pDV
         I/7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415322; x=1798020122;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=629TDcVckIeDDzZbSWnG190huwP/WfvnchOjgJRRLNk=;
        b=FMuscc99H+Jv8J0PUagY6qD5Uz33Kn6ygtapYmj/vTFUCv1oQ+YymVEt17GSIwqU7k
         XPKCz0gXLrsHm3miSbc5oBr4GB7D7w449s07AqerkcRkIqz7AqhiuVeZfxAQKf28CBpB
         DYnsTHh6uIzK4u+rOdGsGyEzG9N9Cil/LutA+HnaTGo7xt4Ltli9tIXRVnQvGT7MxsnV
         MgHKaSoDBGQgkZL0GExlVUswypz5ghqbR+79RijY5+CsvH+3Z3i00JrL+mmnrOfjHefe
         eRkqyaye9HTRQquvxtbtDp9FGqqo7I4mn5HbNDRprfsyhdjYYSnkTZCzL95v4cr95eTv
         My8w==
X-Forwarded-Encrypted: i=1; AL+hErFWssCDCu9s5eKgYF+TL5Dzd/8XZlv6PXfHWlvOJXxlFgS65mxcQSU+V/Pz8sigUkux/YgtO9M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuurZXBu004GqjEqTMupPbhL2im5c6BPSztBxcohXGithckf4N
	UQHcJyWNPZ6TYI7CqXeTcoTZiLa7fcNuJGiJeQRxInmCUKyzedh3Bsz6yq72AGhiRwo=
X-Gm-Gg: AZFdTZdkLRstvcT3UcI4uBgLTIvW65Oj4Y0vYir8vC6D8riDwZOF3s/UG8YW4R0phL0
	KutJ598dty+Gll6L9u4GCL8iOqWTYJw8LsQ5JhIi1Fd2cjIm5ExUKP9w5ZS2RbyUuStAxdfqNJe
	UURutVdjtOoQCNGd9glgRSKQPpmQqD89CvcImk6Jov7li+/ASdB0zGW6cj8fYebENlVXWC/bA6J
	1kDPxzdvXNUeyybyO4Oj5eggEf3gpS4cYtXFkpMV9Dakrc3X1N0OdsV2WHjHCWZebB68HNAr9mV
	njH7x5RH78g37e4lVnpvVeFX0Ot8hR9CBfvba+HUFlfPK36xaEvawCf24EjahK+8zjSFp8M9pwm
	AN+f+SzZYKahK/sSTzTEDH3VvLgFHd5fQxko9+LISOJ8RScWnCpT6NXjh0dt5KuOwGACsMi9W1O
	NcRXuPju5/4WXooCHTvj4rpk8HVt4kHLvKr+jjkeyTXMsrL2ODZdloF4WmgW/QDGyNvnDFiKFsj
	O67YcYfcKNdOZyilz4E74qkbIdhovf4XrmCM/VfiXRXB7JMUDyBf1NSwS5Izor+RyDvSMUk7GVl
	UvRwoEslzcggJTdV2cYCItPt8KVwZPVMKtKpdQWeUcVOBd5cUV1levIHZ/t29lU=
X-Received: by 2002:a05:600d:6504:20b0:4bd:84dc:6b3c with SMTP id 5b1f17b1804b1-4bd92d42d53mr27060465e9.27.1797415320527;
        Wed, 16 Dec 2026 02:02:00 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5bf52882sm4597694f8f.32.2026.12.16.02.01.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:02:00 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH v2 0/4] KVM: arm64: vgic-v2: Don't emulate GICV accesses
 for a VM without a vgic
Date: Wed, 16 Dec 2026 13:01:26 +0300
Message-Id: <20261216-vgic-v2-proxy-v2-0-2f9b7b54a699@pereq.eu>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOwQ6CMAyGX4X0bA3rVNST72E4wChQD4AbLBDCu
 7vhyYOn5mv/fvlXcGyFHdyTFSx7cdJ3AeiQgGmLrmGUKjBQShdF6oS+EYOecLD9vGCVkSZtsjA
 VhJ/Bci3z7nvmX3ZT+WIzRklMlIVjLG3RmTaufnXxGEOtuLG3y97Kqyj7V8ArVHitsptRda11e
 n4MbPl95Anybds+47qdNeAAAAA=
X-Change-ID: 20261214-vgic-v2-proxy-d72323c7d721
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 Dan Carpenter <dan@pereq.eu>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

The vgic-v2-cpuif-proxy code was emulating a VGIC that didn't exist.

In my first version, I fixed this by checking that the gicv_model was v2.
However, the more complete fix is to set the gicv base addresses to
VGIC_UNDEF_ADDR earlier (instead of leaving them as zero).  That way
they aren't a valid address when we don't have a GICV.

I'm still sending the original patch as patch 2, because it's the right
thing to do, but the real fix is in patch 1.

I also added two bonus fixes (patches 2 and 3) for the vgic-v2 proxy.  I
was planning to send them later, but I realized that if I didn't send
them now then Sashiko was going to find the bugs and complain at me.

---
Changes in v2:
- Add new patches 1, 3 and 4.
- Link to v1: https://patch.msgid.link/20261214-vgic-v2-proxy-v1-1-8d79c1ff3305@pereq.eu

To: Marc Zyngier <maz@kernel.org>
To: Oliver Upton <oupton@kernel.org>
To: Fuad Tabba <fuad.tabba@linux.dev>
To: Joey Gouly <joey.gouly@arm.com>
To: Steffen Eiden <seiden@linux.ibm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>
To: Zenghui Yu <yuzenghui@huawei.com>
To: Catalin Marinas <catalin.marinas@arm.com>
To: Will Deacon <will@kernel.org>
To: Mark Rutland <mark.rutland@arm.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>
Cc: Clément Blaudeau <clement@cryspen.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: kvmarm@lists.linux.dev
Signed-off-by: Dan Carpenter <dan@pereq.eu>

---
Dan Carpenter (4):
      KVM: arm64: vgic: Set the GIC addresses to VGIC_ADDR_UNDEF at VM creation
      KVM: arm64: vgic-v2: Check VGIC model in __vgic_v2_perform_cpuif_access()
      KVM: arm64: vgic-v2: Fix __is_be() for EL0 accesses
      KVM: arm64: vgic-v2: Sign extend GICV reads done with LDRSW

 arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c | 13 +++++++++++--
 arch/arm64/kvm/vgic/vgic-init.c          |  2 ++
 2 files changed, 13 insertions(+), 2 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261214-vgic-v2-proxy-d72323c7d721

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

