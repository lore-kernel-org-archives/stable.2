Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860127;
	b=sNyo9JyhzPaaeqs4/8CaPwq36Gqt6296OxmdwQx8Da+LlyD9D8GOArVtL8GSEfnqCrUe
	 aIoHAGfLQxfLV7L0lMludCM6IRsYJIFfYbfFLFgSmY9aQArvD1vlc+I3RLeqsJcJ8hd0T
	 U5XL2vjV1BR2CJxKwgzTjeQCLuRbJlECyLJyZTFL30OCtEqGhO5QglPuXwrcHG20BfWs0
	 CEMpZkU6/wEdPXGJZ5N0emQMLotJKqXT69wxYVG7sdaqNZunSR4Vk7UISmQkpMHEXxRzj
	 1Mj4/VLcrOtXsxJ+OvNsof5FAnYpzANbOYywhuyUUwIfPe5LQ+/lO8IewpV90ZTdQxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860127;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hTAVih1GKmvtnv90OC+72Gnptn/V9MNs20z8EWmqVcU=;
	b=gAznWIcs4vvcPCjaW0Un3PPLs0I4DtnA6yytUeQOVLEcjRVRBbrnAT3HuDWSCjN3l1ef
	 xCs/dbLyTUKu+Me8uZOvyfB12qv17Rd1NB16VJwSDRrwhH/VEZQNoWfVo3IeeNKE5paZh
	 2VVvQYWaESSf9VDHzni63ELvY/pP9io2InHlb1ZPD38+7zes8CCMZ72wGw6aMR6yl14qn
	 8kx919QQ6mz1IVbDh0i+6PwuoQHEbP/aXIlxIUt373CC22mwx7o44UTzq8VBIUZNYAMsk
	 31XvDyGJgeA6ClZ6d/zjMcp50RMtF0GM0X9p9Oc789nmsYJ+WSWX76lr91F+MIV6jXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CIznbMnq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35BC7606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 13:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CIznbMnq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21F2C1F000D9;
	Mon, 21 Dec 2026 13:35:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797860126;
	bh=hTAVih1GKmvtnv90OC+72Gnptn/V9MNs20z8EWmqVcU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CIznbMnq4S+47/KOq7P8rcOf5p27AqQvYD/NhVN0u1AYEXNzlpH+bHZbHc3Ag/Ul4
	 xujUKD6ZhegR/BVASbvmkBZRottDFs5zcT9cKEOkBzmBThFpIrnXkEQppy8stkslWs
	 TgKmr0T8TH0yh+YvH4LdOiLLAw88TQ1V+H71WWzCkt1WwbLxAP93RGY+9xlGqc2Hm3
	 CcBADx64Wb1bk/n3QfUyEZCSHx8ILa4KIad+NW3c6fWtfYa9TvdWp1Gkrh0KQXQjom
	 k7EHQZBUFB1vMJrRa1p9Q6F2y95wd6ZParnzNQ+stGKUh+CJuAJ6eq8tALLuBSe87t
	 4bv5RYv5h2yRA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Steffen Eiden <seiden@linux.ibm.com>,
	Janosch Frank <frankja@linux.ibm.com>,
	Christoph Schlameuss <schlameuss@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/2] s390/uvdevice: Increase indent in IOCTL definitions
Date: Mon, 21 Dec 2026 08:35:23 -0500
Message-ID: <20261221133506.1989145-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

