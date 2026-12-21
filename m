Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859630;
	b=ObN0OOGPv7XT+QmS4vg9ugsbE3DDl4FZtIbTuXuvtp5/7Erh5Juljm7LyJJpoi5clAHv
	 wDT76aXcPFx1Ew2suCFdx886FsXTqOwc6ZuU46ZWkt9zCZuXSudzfUqqdwMGjo4BpaPQN
	 pvtuMjaWWvYb0uVgWHQJ3nzss8hn6JUAexSUUDtY5AS1CWfHU6/IHsu9N6p3XAHcV2ifc
	 hJyPTbEbI2r+fCg9HSAdujnUhhBOgvel+2nr9o35rfyE79thOrNBoLhXB/EhD3d/wJTEB
	 5nx2tsruC7QNJdsoNMAOpUE9A/8tLKW5hnYxQvV/z8ZBGA4h9pNXi3KgNiX8hd2K8yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859630;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CUPrrpcSWtcpGbnIrFmD52exCumBtMnk1EibVYAF64c=;
	b=iF1PhpVA0thhfHQI0rYPC2zd7LBC4XAY8zNx+9E4mIjhWg1QnQ8HmPABCNE0utKUY0GK
	 na7OwQlZCkIsGNDIl7R7jWPT5NtnQqkRhhvykDR8fmCtGtjtz9f6z7umrE/gqcDTJYWqf
	 D3cLp2z/vusDSWnE4cMMjb3HPxDZhYponrPrvCWeDHL1BdKL/x1nL5GQ3MPPj6+cHHxc4
	 taivGYKOwDStIgqqJGUykifjrvrlFJ5DBGpkH7HCJfLzZZNztirNJKMP5Hv8o2r0FU7w1
	 QloyJFkDvc0S8OLSak/fXIbrlz9PLBtwY1u3fI4w5OWV9Zf6VWaZeJc8h6fjtrw3aoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2RaUrCD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69BC3606A333
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 13:27:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2RaUrCD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FFE81F000DB;
	Mon, 21 Dec 2026 13:27:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859630;
	bh=CUPrrpcSWtcpGbnIrFmD52exCumBtMnk1EibVYAF64c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O2RaUrCD9jw/ZF7WzUQAsjgL3YJmz/JLDH8pZKwRIBqvycX7XJXKiL+XZP/EIyEYo
	 kCpnBmcD0b5hjWYQy/JF3dTnTFesDe6Z8Vkw/zOoekmE01miqhYlpKMJ19lSvHv6WO
	 GSZRx1cNWJJxh+qqRRIrbh4iZdLzFsf1SZOVaRaknT8RHjggRu4JdVfpfy8C6EDPBJ
	 A3iLxp9QjDQUXjtONdvxlM/IFWnhyXJzoB2nntbCENGkP8LbbGx6kgI7ZVs7KKXsHz
	 Nn9s0GuWmjnio1Njus65QiqDJ5BodtYq/mAIKjTtXMj4doLuT2q+zWlZvFLFpgk7F+
	 BL0oswtoQ9npg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Timo Keller <tkeller@linux.ibm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/2] s390/uvdevice: Fix UVIO_SUPP_UDEV_INFO definition
Date: Mon, 21 Dec 2026 08:27:07 -0500
Message-ID: <20261221132649.1861594-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221132649.1861594-1-sashal@kernel.org>
References: <2026122048-marshland-moaner-fcf9@gregkh>
 <20261221132649.1861594-1-sashal@kernel.org>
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

