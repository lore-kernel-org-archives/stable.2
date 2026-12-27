Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798384939;
	b=aE0D7IcHTCJRR7V1z/smpcO0oA+01rJfcqO7wD/iaO5i4eXNv8bBgqTtUdYbIFzp1aTn
	 tBB9WF/brx53yg4f0vM7jzdVf8FF29VfJbSWVhgxeRnAHzLKfHd1b/9Yv89HGP/47hKg7
	 8uxzSWbDvZC+iN4Wu9ooUCdNNw3e/sHOwID10IWibCXvWIINP02/koS+ES+lK2kt3UVxF
	 94YrSKrGNRQsx0qnzN8WpqEYKh4CqY4peT4bWqjIafp/TgCQWHV3uFkI7HTjyk+siYxqT
	 qHFoXxKpWWqssBuIJC9nL+OwGbQh1XlueJMlN3tlqezHsMyRoSzXYGYt0GTz8P8pSIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cXXw0gfWF+1nrmCXWwJNE4Kx3WHXYzNsH24ve5iZFzs=;
	b=QJzUAactyFhVvxV81iyg21nKF9XsK/Di/Q8pQ43EZf7kMsSsuKKB+5O1JZOnTineoBLi
	 wg+bkVOpMDSA8hJrODWceGaDzxwLPiFsBEr8f4pisNNeTnSlE7wHzgiuonzKUqfX5b52B
	 6Z6fu5p/9AuwSRfwek9Ywpsp3XgiWUqO7DhjgV3Eizu/2KWF55f8/qlWAQFEcFA/AJc6c
	 eLGwZFIrGraDS8qgkRC7Y80MUTNM57xSNswOjCjJsWL7RACbN2fwAX2DkZd2gatd8erJ3
	 0OrtYeuFfjYaEGRacy6rtmnF2GqMjtQfSgE3zulBQpo04mBwLlCCmJM0PMzCUg+mCcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EInAQCgW;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A38C5606A33B
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 15:22:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A38C5606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EInAQCgW
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f1507310a7so1388240f8f.0
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 07:22:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798384937; x=1798989737; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cXXw0gfWF+1nrmCXWwJNE4Kx3WHXYzNsH24ve5iZFzs=;
        b=EInAQCgWoas059/+iFuIl1ssVluoJJW4heWwbYui2f9gExU/5cQ08n6Hvs/cOT+F7L
         3cqNn41J+LZ7UePPlW8UWx9oRProU5LAnJQwka3bXrTBH4suPAA+W4+4HXXpgqGr1cCa
         VYL7nDx92+q9s3mI23whoaN0PEke1KQJmFqxHqLgNpETtj4Z722VNrXJsWPbIDF+Ss+c
         Se4M2Lpg60vjsqPYx6f0xQLkcewa3G5mL9h+hpF10bJopCO5wyjxeoMugHoUaf6HGKmU
         d1MzeKLCer0nd1N7Dz/29jtugRcfhZ8YheARFzevhxXQLcjt546YNdaZPhsjujwix3MR
         bJAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798384937; x=1798989737;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cXXw0gfWF+1nrmCXWwJNE4Kx3WHXYzNsH24ve5iZFzs=;
        b=IlFEg1fdXRU08ogPMIbv3tulL3ND+g51ZWqBtn8LX083u6R2Cmc8DpEfGOSbMaTpao
         HC+SMRVo2QttCJY8BjbYZXxUFZtUO5AUVUAxdO88yHju/IkeZcjp2MzxJf1+CQJO573n
         9JVNVHF/t2anLKYQmXZtM7uQQwfFAsaKEPBV3vH/mym2kHs6HZIMStj3Lt7Nf10g7HCg
         w7QtLymuK60N3Jz3y2J4VTqD+m+lZyP5bNl+jg9XJxFvy33dLRPnpp2Q+g+W7Y0MbxtC
         wxvH34ItBn5LAg4JDeiOYjx1TqsHEi8HKdNVcVd+Ci1zo/f3qhyXIr/3IIXdzP1w/uC6
         Jxyw==
X-Forwarded-Encrypted: i=1; AL+hErEob+BXtNZCOUuRcCsMa92FyvxWOGKevFwDVXlcFQ6MfBbq8L1Au1Jdr7FxogBcqF2JoIJj3xs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFi1FrCl8go3oWPNpI7z+t/pDVJAGGnivvsEABvn9gt5x0YmHMp
	QjUMicJeQZSheWYLEejNfiFd2Sig2CQwkfLHpyzBBBt6GWq+fQqHo5FQ
X-Gm-Gg: AZFdTZcIIAgqZjGfpbeahU63OhszlbEMY3+L/qY1phCedT/IBpaqBrxXvhw822e8ORR
	HJ/IGbiw095Mso/SZ5Bai1zA6AmW1+D2Q/ZmGhi9mk4hRZNP2Gaap2/ccZomKHEguEbdOrAYs03
	JRSBWKHXBPiD1NQmk3eVOVw2Gis0A219JRSY/szWZb7LovlDjzyf02EWTjit0JkQwfoKxFaIbVg
	AWMfJmv5bshu7jPyQUYVRb5spgWBJwGW0NdjRcwv8scEkHakG8lO6rg7Q7tbgorXfjEK+rjw9HK
	oTSa9VWxNzbrB+KphVrIgK4McFxke7oe9yZVTpolmj8OUWj8fyrXpceGyPHDrGIXBE1Ka6r30Sr
	xbfPOrUXcsdqtsiJlmg9V3ZmAIPj/0n6ukUMtEo9/N0eP2fWvkxIJoV0ORtnMKr5LnEYUCpMneU
	HGcvJwvSA6hSUpASX9BxqMqywKLxPZyyKbBu/CbpKQL7UBzsJ1bcGXTO1fqfzMQpzLfSPGrc0a6
	aDCYJ37ZkemjnXgsKHGJJU79irqCcMvkgHYe0Colw8WK6mMiIbqBylcJaQ+mfIvDMQ3+7OeUMh2
	aPil1K/Wu816u94zYX3Rb4aWQ8qwaPMFP1NQfpAfzvkIcvCMMzrxm+j1/bx9l5Pnk/DxySN8vGh
	so/k3QMP2mS9g8v7paZ/COGXZCS9rVOhFEsw+TDBwDPdr57H/Ewzw/vIZLNRb8+2S26nW0k8KRv
	6BnMvOM6dnBTpHW+IjItmbTS1hpIWwOVB3bPwpUrSJAKfH+geoG/+koMRoR3XCTI9J29PEHIzsL
	Q==
X-Received: by 2002:a05:6000:1789:b0:4f1:377f:70a0 with SMTP id ffacd0b85a97d-4f1377f71f4mr28385682f8f.30.1798384936836;
        Sun, 27 Dec 2026 07:22:16 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-a031-d5f9-01fd-ca52.ipv6.o2.cz. [2a00:1028:8388:a84e:a031:d5f9:1fd:ca52])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f15dfa20e7sm13126879f8f.4.2026.12.27.07.22.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 07:22:16 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] powerpc/e6500: Do not release the TLB lock without holding it
Date: Sun, 27 Dec 2026 16:22:14 +0100
Message-ID: <20261227152214.24173-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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

The two threads of a core share a lock for changes in TLB1. When the
kernel touches an address that is not in the vmalloc area and has no
mapping, the TLB miss handler gives up before it takes that lock, but
the code at tlb_miss_fault_e6500 releases it anyway. If the other thread
holds it at that moment, both can write to TLB1 at the same time.

Set cr1.eq so that tlb_unlock_e6500 leaves the lock alone.

Fixes: 28efc35fe68d ("powerpc/e6500: TLB miss handler with hardware tablewalk support")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
Found by reading the code. In QEMU, I set the lock by hand as if the
other thread had taken it, and the handler cleared it. With the patch,
it stays set. I did not test two threads at the same time, because I do
not have the hardware. The patch does not depend on my KUAP series.

 arch/powerpc/mm/nohash/tlb_low_64e.S | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/mm/nohash/tlb_low_64e.S b/arch/powerpc/mm/nohash/tlb_low_64e.S
index de568297d..58e3bfc33 100644
--- a/arch/powerpc/mm/nohash/tlb_low_64e.S
+++ b/arch/powerpc/mm/nohash/tlb_low_64e.S
@@ -436,7 +436,7 @@ tlb_miss_huge_done_e6500:
 tlb_miss_done_e6500:
 	.macro	tlb_unlock_e6500
 BEGIN_FTR_SECTION
-	beq	cr1,1f		/* no unlock if lock was recursively grabbed */
+	beq	cr1,1f		/* no unlock if lock was not taken here */
 	li	r15,0
 	isync
 	stb	r15,0(r11)
@@ -493,6 +493,7 @@ tlb_miss_kernel_e6500:
 	xoris	r15,r15,0xc		/* Check for vmalloc region */
 	cmplwi	cr1,r15,1
 	beq+	cr1,tlb_miss_common_e6500
+	crset	cr1*4+eq		/* lock not taken, no unlock */
 
 tlb_miss_fault_e6500:
 	tlb_unlock_e6500

base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.54.0 (Apple Git-157)

