Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859629;
	b=JGWoNRfvYQBFUlKUJp5/6e1g2COXENaQ9IqdY2O9M5kpOOkpr98lWM1xzHyFpBI4EV7t
	 TBw0gwt/t1La4qqQaSiLEwv5WHkxEq1gd689j3iv2BqNy3hgLuC8h3FSSmgEUTMBMm1XH
	 IKreS3wTciRILFaHulIzCLDJiF0lrAxnf++l3Ogz1Ewu4Gtei/IPTrT30kLOEpz6WThW7
	 hkfhMnjd6QgddDS3txgFXWRTCOMfC18wFZJxuMbJDAYZt2+1IQkLduP3433slD1eF3kAh
	 nyjd8KWPkRRVU+PbFnOY8A7D4ZNXGt4bqJXRuyar1dsuWLdWva+wTuDponPaZ5l4XMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859629;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hTAVih1GKmvtnv90OC+72Gnptn/V9MNs20z8EWmqVcU=;
	b=S1SmhYV2aZ+cnF7gWyk+GVx30ZhwBYuH5Kq4cZfNHmXA/3cbg8/zVPFSCqYZ9qwsiSRH
	 KJ2slkcgUbXxtQqk6G/UqyGMGxQu8gqr46qN9NNTdRGPRzNTvDb5fnluyoT+VRV2rmB2E
	 Ri+EFev0Pq27rGuCXBL5K84DqABIuMPafgAwY5zB34vwpO78Eb/9EZprPgQ8Z1KXnCSTp
	 98jpgpXOdyEvkccZxhgOeTaNDY/nfCIfBdCkNDII01j9FzMspNdy6afdhyeZ0IZYNbv6p
	 eTA/i3enwtXEHi2OsMIMKo5YM0qghiy/BYJzg8YZ2LzCD7L+dK3rUpdKbfdrYd76pcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dDQMpAc7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AB86606A333
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 13:27:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dDQMpAc7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB8591F000D9;
	Mon, 21 Dec 2026 13:27:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859629;
	bh=hTAVih1GKmvtnv90OC+72Gnptn/V9MNs20z8EWmqVcU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dDQMpAc7OLb2bHlwh2FxBbnyJnGPmXkjH1I9B5KeH64qyjcAsNs/Fgc4/LBz0Vshm
	 BxEq6DVjzEa9YdDJpDq01FKHtTZy3Obs+zolgeRI30zhHuTSPvoF/ztA5P2Bhy/9o1
	 nNHixZRSCSA4OvGzEt/seMXVwDFUUr/A3XFTdClK1QagqrWp55WLIzkvAu1JU28R1H
	 PHghfJlF7PyTFG7c4XMQ63xbTvH76/xCsbQtXMWPp+0ytwiSuTN01UvY6Zxxj4FaVh
	 4hJZ56I9cj9JP17l7I6Iyu011X1rTyBkjUj8hE7aD67IqPXDjG0EEbmQMd2oHxcUls
	 i2hyuFtwxDaJA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Steffen Eiden <seiden@linux.ibm.com>,
	Janosch Frank <frankja@linux.ibm.com>,
	Christoph Schlameuss <schlameuss@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/2] s390/uvdevice: Increase indent in IOCTL definitions
Date: Mon, 21 Dec 2026 08:27:06 -0500
Message-ID: <20261221132649.1861594-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122048-marshland-moaner-fcf9@gregkh>
References: <2026122048-marshland-moaner-fcf9@gregkh>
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

From: Steffen Eiden <seiden@linux.ibm.com>

[ Upstream commit d35613718784937a7222266cb512ead1333cd430 ]

Increase the indentations in the IOCTL defines so that we will not have
problems with upcoming, longer constant names.
While at it, fix a minor typo.

Reviewed-by: Janosch Frank <frankja@linux.ibm.com>
Reviewed-by: Christoph Schlameuss <schlameuss@linux.ibm.com>
Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
Link: https://lore.kernel.org/r/20241024062638.1465970-5-seiden@linux.ibm.com
Signed-off-by: Janosch Frank <frankja@linux.ibm.com>
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Stable-dep-of: f4688a0803ff ("s390/uvdevice: Fix UVIO_SUPP_UDEV_INFO definition")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/include/uapi/asm/uvdevice.h | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/arch/s390/include/uapi/asm/uvdevice.h b/arch/s390/include/uapi/asm/uvdevice.h
index b9c2f14a6af31..2f05768f76cc4 100644
--- a/arch/s390/include/uapi/asm/uvdevice.h
+++ b/arch/s390/include/uapi/asm/uvdevice.h
@@ -52,7 +52,7 @@ struct uvio_uvdev_info {
 	__u64 supp_uvio_cmds;
 	/*
 	 * If bit `n` is set, the Ultravisor(UV) supports the UV-call
-	 * corresponding to the IOCTL with nr `n` in the calling contextx (host
+	 * corresponding to the IOCTL with nr `n` in the calling context (host
 	 * or guest).  The value is only valid if the corresponding bit in
 	 * @supp_uvio_cmds is set as well.
 	 */
@@ -85,18 +85,18 @@ enum UVIO_IOCTL_NR {
 	UVIO_IOCTL_NUM_IOCTLS
 };
 
-#define UVIO_IOCTL(nr)		_IOWR(UVIO_TYPE_UVC, nr, struct uvio_ioctl_cb)
-#define UVIO_IOCTL_UVDEV_INFO	UVIO_IOCTL(UVIO_IOCTL_UVDEV_INFO_NR)
-#define UVIO_IOCTL_ATT		UVIO_IOCTL(UVIO_IOCTL_ATT_NR)
-#define UVIO_IOCTL_ADD_SECRET	UVIO_IOCTL(UVIO_IOCTL_ADD_SECRET_NR)
-#define UVIO_IOCTL_LIST_SECRETS	UVIO_IOCTL(UVIO_IOCTL_LIST_SECRETS_NR)
-#define UVIO_IOCTL_LOCK_SECRETS	UVIO_IOCTL(UVIO_IOCTL_LOCK_SECRETS_NR)
+#define UVIO_IOCTL(nr)			_IOWR(UVIO_TYPE_UVC, nr, struct uvio_ioctl_cb)
+#define UVIO_IOCTL_UVDEV_INFO		UVIO_IOCTL(UVIO_IOCTL_UVDEV_INFO_NR)
+#define UVIO_IOCTL_ATT			UVIO_IOCTL(UVIO_IOCTL_ATT_NR)
+#define UVIO_IOCTL_ADD_SECRET		UVIO_IOCTL(UVIO_IOCTL_ADD_SECRET_NR)
+#define UVIO_IOCTL_LIST_SECRETS		UVIO_IOCTL(UVIO_IOCTL_LIST_SECRETS_NR)
+#define UVIO_IOCTL_LOCK_SECRETS		UVIO_IOCTL(UVIO_IOCTL_LOCK_SECRETS_NR)
 
-#define UVIO_SUPP_CALL(nr)	(1ULL << (nr))
-#define UVIO_SUPP_UDEV_INFO	UVIO_SUPP_CALL(UVIO_IOCTL_UDEV_INFO_NR)
-#define UVIO_SUPP_ATT		UVIO_SUPP_CALL(UVIO_IOCTL_ATT_NR)
-#define UVIO_SUPP_ADD_SECRET	UVIO_SUPP_CALL(UVIO_IOCTL_ADD_SECRET_NR)
-#define UVIO_SUPP_LIST_SECRETS	UVIO_SUPP_CALL(UVIO_IOCTL_LIST_SECRETS_NR)
-#define UVIO_SUPP_LOCK_SECRETS	UVIO_SUPP_CALL(UVIO_IOCTL_LOCK_SECRETS_NR)
+#define UVIO_SUPP_CALL(nr)		(1ULL << (nr))
+#define UVIO_SUPP_UDEV_INFO		UVIO_SUPP_CALL(UVIO_IOCTL_UDEV_INFO_NR)
+#define UVIO_SUPP_ATT			UVIO_SUPP_CALL(UVIO_IOCTL_ATT_NR)
+#define UVIO_SUPP_ADD_SECRET		UVIO_SUPP_CALL(UVIO_IOCTL_ADD_SECRET_NR)
+#define UVIO_SUPP_LIST_SECRETS		UVIO_SUPP_CALL(UVIO_IOCTL_LIST_SECRETS_NR)
+#define UVIO_SUPP_LOCK_SECRETS		UVIO_SUPP_CALL(UVIO_IOCTL_LOCK_SECRETS_NR)
 
 #endif /* __S390_ASM_UVDEVICE_H */
-- 
2.53.0

