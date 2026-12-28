Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478119;
	b=hcpZzWnFYQcXiDjO/fEs2thiJfE5wC15qzzS9dzj5SItkSUR52z2LK1FdqumKjiq+Zk7
	 BUAMkdNthrxEEZBCusOpMSVHgxGfzqedcSiIGXoZwWGB158MfVpCq1C4peHvW8om2S1f/
	 bBMN+BzagGuX8cQ9QYB1PsSWWGH3r3VGwN+uR6NC16xXU6vzM6h539jAtwq8cJ8tsc9N6
	 BPwqREo3UFIiZ/Ogi79QPixqx46gGQm5krRW2F2KXLARxWLzR4XpJ2jel6GIsYOcXP98C
	 5q8d93rtpR02y0uzY7trfxwnC9H9hAXtv/uH61i6fia8gRO33uLbTKc/S9zN9Krsbvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7jHeBltXEfBYmQ8APfNMICToNqjaDuHJ+/93uu16lEg=;
	b=Xse8GrCQKowBu0XyawKES9xgwhxk3VKfNBjd3AG/wAnSNAAPscsff89nAxs2wMHBECM6
	 DO+KPvoy93h0nDeJrFJ4JxpQuYhzVppymCRcQmdvdnfR+qD0+U+Fz/5cmFmEFDVacbD1t
	 Jj6gVdif15x5kNXAcrVWEIY6bBhJAnpJAQrTC3UaMlgdrCDYjq8uf/rmyR00ozxTqHmZx
	 EUxdINOoee5qRN1q+BrsE4zzu0TLzHKA1ABUCIzcHVo79Nf1TTgqjbwbkaEbMObXE4RHr
	 emxg2aMZyqTlJFeNWt9HudIXh2f8htTeIKaTdthSFmDOuBPqwqHca8Q4bJUIg+F64AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VmFXcP/K";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9CB0606A335
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9CB0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VmFXcP/K
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so3113550f8f.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 09:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798478117; x=1799082917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7jHeBltXEfBYmQ8APfNMICToNqjaDuHJ+/93uu16lEg=;
        b=VmFXcP/K12CKkfksyiis2H+AEQ+e6gCHIxCBPBM7MWn7KwAvzTAg+wjhfcs7zrdHuw
         adxRRYsKGCjcHn9r197+ormV38yPhvE241esajyg9u2H6NPbtUYqN8GauDAjhj52NRhj
         vZRNcbkLECgjn6Wh5KT+y/bQUPUNWoc1axPtIx3OPV6nGcgU24g/VdAFUofYlqtCUJFS
         V06aTSk1B1Ng4U6KzLiPxFoINXhb6iG/Anb6koIZVvm76FJhBj+9jefa6cpzTNrKpB8D
         Uq5s6iFycbX4LxHM4iQ36eCGeYH2b0inogsHQAEm5JNIlklLRJaRix5n4fFUZO9u+RUr
         LtWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798478117; x=1799082917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7jHeBltXEfBYmQ8APfNMICToNqjaDuHJ+/93uu16lEg=;
        b=zqNsN4OUTIcZ9Dd4LmbCrkvK6XSF5oj+DcWs1+mXAq+rBaz5YeLEgn0K45Gw5gaXA/
         ZtACofT5Tx+2phhoBjNEISCr13rdu5MJW6YzecABn7SViUkIvlbeDqUzQ3Jr2G23p8VK
         5yu3JaNE7bvbMYLlurW+YPkX5V+3E780tzIx7RQbkUG/ctUw20Tl528M3s21UMwITtmx
         ksDjq9Qaw0ksFzqHD2cMj/lxK/cslqNJeaP00tairzfYJ4TDVxSrni/gtq+co6Kddopo
         8Aozdqcz5uMrftRg810LCLARk/z/Eq29RM6we7alHxSMIwGKn4AIm8fKJwgKwj89uePR
         4Btw==
X-Gm-Message-State: AB4q+uGoZb6c0X17zuNk4g2BkdU/5Nm3Jaok5EgW78SV1ZCiXqJ6S0Yw
	jcJp5d8wQxPdsq2OF2KsVgci0ejjvq94JB2U0ko0Qo01TsywOW71jPRl3DNUt2LtN00=
X-Gm-Gg: AZFdTZe4gr9dx9IHMkGS5HAM9lsBsVUl8yltmkfKc0IQ/EO4w0b19n6itboLPI3jfk5
	7RhPp8khhpcJ8xq5HGHSH4x1RUvtrN+bsbyRbH9Jol126QsYn8ex80CHai/1knZ+mALzcBuCygC
	+h6cXzE4POFFXvqe0RnfFu2EFDOyn0I1is9XvWQNIkKfW8yzmatlyT0TyLpwu3KhWWHFZPSQYSQ
	/eClihmnGil0sUQ93k33m0RMNlBU5TdGrDcxNlLPQChUY1aEHW38RTCygNVlk5WCvFf+AJ6t7hK
	z/EPEo75A+17OVxwHjs2pZPiARJ+2ALBjYrxetp7Bas4LUoFlsJbWfJiM1vEHIM0wuR4raEY6jj
	UXr84w7Bw+ln0LQb76bL4DqY/XiCk3GRJyMfCwe4wQQEQOUAooVt3tFfQqLJPhQrwm9c4tz+WDX
	cjhF4hWAOz+8MRab3XTupO85Bzf/FUNfsTiWl9Zhtjlqe3MmBD7yJH5aUjDWJE0pyYVyrZI8Kku
	FFiTHNyEhnyw9MHagycBHO67VxB1vxDqTD35PscxyHinK69+zbV5CJqnXXTy9b9RnbO2Yi4c8+0
	U2zzBny0U0EKLwPuQ49tu4m7zR5XfrV+DkhdHw0P3+klOFA9TK/VZCTg+rpkYoNt44/ypMucHzV
	gvT5dSoNwtrEH5w==
X-Received: by 2002:a05:600d:f:b0:4bd:d5cd:bebc with SMTP id 5b1f17b1804b1-4bdd5cdbed0mr220003715e9.14.1798478117254;
        Mon, 28 Dec 2026 09:15:17 -0800 (PST)
Received: from localhost.localdomain ([2a02:810d:80b:7000:4753:7daf:a65e:5355])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm56674462f8f.21.2026.12.28.09.15.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:15:16 -0800 (PST)
From: Arold Ngoumkoue <raskteg.dev@gmail.com>
To: stable@vger.kernel.org
Cc: Timo Keller <tkeller@linux.ibm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Arold Ngoumkoue <raskteg.dev@gmail.com>
Subject: [PATCH 6.6.y] s390/uvdevice: Fix UVIO_SUPP_UDEV_INFO definition
Date: Mon, 28 Dec 2026 18:15:14 +0100
Message-ID: <20261228171514.195197-1-raskteg.dev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026122048-eldest-upswing-e9e3@gregkh>
References: <2026122048-eldest-upswing-e9e3@gregkh>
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

From: Timo Keller <tkeller@linux.ibm.com>

[ Upstream commit f4688a0803ff99d90b1e391bc9678fcc2fa5aa26 ]

UVIO_SUPP_UDEV_INFO refers to UVIO_IOCTL_UDEV_INFO_NR, which does not
exist. The enum value is named UVIO_IOCTL_UVDEV_INFO_NR. The macro is
not used in the kernel, so the typo went unnoticed, but any userspace
using it fails to compile.

Use the correct enum value.

Fixes: ea9d97163523 ("s390/uvdevice: Add info IOCTL")
Cc: stable@vger.kernel.org # 6.5+
Signed-off-by: Timo Keller <tkeller@linux.ibm.com>
Reviewed-by: Steffen Eiden <seiden@linux.ibm.com>
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>

Backport note: 6.6.y lacks UVIO_IOCTL_RETR_SECRET, so only the context line differs. The
fix itself is unchanged.

Signed-off-by: Arold Ngoumkoue <raskteg.dev@gmail.com>
---
 arch/s390/include/uapi/asm/uvdevice.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/include/uapi/asm/uvdevice.h b/arch/s390/include/uapi/asm/uvdevice.h
index b9c2f14a6..eddd7ce90 100644
--- a/arch/s390/include/uapi/asm/uvdevice.h
+++ b/arch/s390/include/uapi/asm/uvdevice.h
@@ -93,7 +93,7 @@ enum UVIO_IOCTL_NR {
 #define UVIO_IOCTL_LOCK_SECRETS	UVIO_IOCTL(UVIO_IOCTL_LOCK_SECRETS_NR)
 
 #define UVIO_SUPP_CALL(nr)	(1ULL << (nr))
-#define UVIO_SUPP_UDEV_INFO	UVIO_SUPP_CALL(UVIO_IOCTL_UDEV_INFO_NR)
+#define UVIO_SUPP_UDEV_INFO	UVIO_SUPP_CALL(UVIO_IOCTL_UVDEV_INFO_NR)
 #define UVIO_SUPP_ATT		UVIO_SUPP_CALL(UVIO_IOCTL_ATT_NR)
 #define UVIO_SUPP_ADD_SECRET	UVIO_SUPP_CALL(UVIO_IOCTL_ADD_SECRET_NR)
 #define UVIO_SUPP_LIST_SECRETS	UVIO_SUPP_CALL(UVIO_IOCTL_LIST_SECRETS_NR)
-- 
2.43.0

