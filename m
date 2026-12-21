Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860127;
	b=ruZCNGoVuqCaB/GkcVKU3CZp274nBnBWAqW4D8iYfoc4Yb80z9gOoD0iiJIsgpmiJeuV
	 5yp8+pdhR8QceebFZAJwA+XLUmgBr//jXDMgPXwXH8mZnRgOR2qZ6mLkq83us9184cYbk
	 zJ5g5NTbg+yMcP54OQso2xYimsyUE2wEuRqWRqcjIccV4hIZvxHfDyoJU3AJc/pos2hDg
	 0zFaSWMiW+uBi6SZUKvbolqsAxYLC4e9Lgm4PfY8ZSROlgblmOitowDkbtLoaVzkFBn42
	 V8+kSh8AYL1uvrzWEr7hgjk+REHiaXJJAgXC4qjEcxDPL6Ry6mTX6wlFydximvcbrYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860127;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CUPrrpcSWtcpGbnIrFmD52exCumBtMnk1EibVYAF64c=;
	b=W2Kgl+37lW8L6WO9PKMZFGg8e9zzZKtDrKO2G+5fpau84tpB/QvMzPY6Hw/KzKO0t6kh
	 NzydjlWN1T+UPfGE1+ILaFI3C5okEeazpqiS3tGlOCTEqx7P0hinwgW6+QoDGNjcTTkQW
	 M8oAwPlCSemDWjLBNZXW/Q2/r6YRnpjsGsek349RER5JRfEBtw/JMFBIjrNf8hWey8Trn
	 V8ZAEmfxwJDFhU3i1sTwkOUsX7y+oWGo5rN+9TUHf+jna68ppkSoLWqn2jXKjEfAX+aOG
	 gcZwsWOnqgxlY5chc76uP1KTc9IreqZMWSvfvDhX9VVL1pxbVxGuF9biFRZMK3bp/Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lotYFMIf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A50606A689
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 13:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lotYFMIf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 125CE1F000DA;
	Mon, 21 Dec 2026 13:35:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797860127;
	bh=CUPrrpcSWtcpGbnIrFmD52exCumBtMnk1EibVYAF64c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lotYFMIfs5dMBoTSYscY1gHEib4HhX/zLN12Yklk2DqXlAdd5gtUfOxP59Cahea8n
	 dMdiXqvk+QsGl5hjvVoA3RU9n2kTjByrMICkhn9tllGOfFLq9mCKQ1h1+AYnQUvXu5
	 QPB4xe/z1qkRCPeT6+/oM6RL3sqSreGHefLM3Ky9M6LcGO3MxqkfGVD16Q3kIH/pzJ
	 mG5ibb8hyQp6z6/bveyIADviMlH4MHZaAwGomLAtBec+WJ4xqktRuE1Nlh6TYN7xOc
	 +f3mI0tfUHNY0+DKBVOR9ugsPYGAZb4++6YgkAoTgnlRxvXT5+1h/Z8nB14cT2fcRh
	 s3QKhI51MOQng==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Timo Keller <tkeller@linux.ibm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 2/2] s390/uvdevice: Fix UVIO_SUPP_UDEV_INFO definition
Date: Mon, 21 Dec 2026 08:35:24 -0500
Message-ID: <20261221133506.1989145-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221133506.1989145-1-sashal@kernel.org>
References: <2026122048-eldest-upswing-e9e3@gregkh>
 <20261221133506.1989145-1-sashal@kernel.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/include/uapi/asm/uvdevice.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/include/uapi/asm/uvdevice.h b/arch/s390/include/uapi/asm/uvdevice.h
index 2f05768f76cc4..c1c22316b061b 100644
--- a/arch/s390/include/uapi/asm/uvdevice.h
+++ b/arch/s390/include/uapi/asm/uvdevice.h
@@ -93,7 +93,7 @@ enum UVIO_IOCTL_NR {
 #define UVIO_IOCTL_LOCK_SECRETS		UVIO_IOCTL(UVIO_IOCTL_LOCK_SECRETS_NR)
 
 #define UVIO_SUPP_CALL(nr)		(1ULL << (nr))
-#define UVIO_SUPP_UDEV_INFO		UVIO_SUPP_CALL(UVIO_IOCTL_UDEV_INFO_NR)
+#define UVIO_SUPP_UDEV_INFO		UVIO_SUPP_CALL(UVIO_IOCTL_UVDEV_INFO_NR)
 #define UVIO_SUPP_ATT			UVIO_SUPP_CALL(UVIO_IOCTL_ATT_NR)
 #define UVIO_SUPP_ADD_SECRET		UVIO_SUPP_CALL(UVIO_IOCTL_ADD_SECRET_NR)
 #define UVIO_SUPP_LIST_SECRETS		UVIO_SUPP_CALL(UVIO_IOCTL_LIST_SECRETS_NR)
-- 
2.53.0

