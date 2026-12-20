Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797796414;
	b=26LSmB1Q/PG6L9lwqx58yLvreJ2eXxghHq8l4B7D6khTxmcHZwL7m/hLeSWgX6skz0ak
	 T8UtI+1G9HQA11ewOWfao8Y0ZXCuVBg2FKHVaYbrp71hAPW9noTLeAoDjeA3XyLGGuPYB
	 BlfG7ck+0q1EmVAd44/NGyMeIBaQybPvQT/YOHN+usRmv2CfVcfF5oCxsTMB74G8pkD2q
	 da0W4F5huHvFgbKsOZIuXsces1SL5FtqD4ycD3aK2EyYP0Vga0+ewvcJDJrGFE4Cj+N+Y
	 d9euMOiFnqr1HF/gE49M/Y+D6OqY8quVoODI/+QsY5U/k7/xRz+lqTp37DUVBu5ONaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796414;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=S6UtrId7Eb9/t/PgBjlIfpLMNnjgKvGVzwHl249q+2A=;
	b=2njX1DbuYEAtf0d3+xJOmShPwCu+TK8DjygrAWwGdlQoUdp+jcD/E8beyzad08mFSrIr
	 zSVNm4Jxbnq/d76xs3KFj51qDzsXfqAg8R3zAAbvu4mBsOHJ73g+ll7/kou/IpUYdeKDK
	 ou5uRmJx7rdGdRC9Ow3a2Qlq3UJfYxkVfbsD9hLoLoflh6AqKWR/tZhlJhJX7uo2h+XuR
	 rbFUMFHkInfqLXZkowLbcjhisRKjVDibfml4PPtbbYMbteGr72VQOXBTUAGCAgLLFUY5V
	 hC4pz0rKsj31rg3H+xxIvkFttsjyBPb3R/qMLAat0797D3k1+TkH4i92CRz3oLMraiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vlghwL6X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE7B606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 19:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vlghwL6X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 165E91F000D9;
	Sun, 20 Dec 2026 19:53:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797796413;
	bh=S6UtrId7Eb9/t/PgBjlIfpLMNnjgKvGVzwHl249q+2A=;
	h=Subject:To:Cc:From:Date;
	b=vlghwL6XDJG5fAHTQZwEjkDFYqRueJ8IF1XPRwdc5Izx0/XAjKKci7N4G5j8v0JSm
	 F9X1iBtge45Fy2KdSmuGxRVW/u7hSflPSzt8jmKvFGCH0ZSZDDGJYIEwMV4rUZHuM3
	 PS2GU4BQ/7VPDLoTnLDRJdez6/7bC2bdBadnv6ek=
Subject: FAILED: patch "[PATCH] s390/uvdevice: Fix UVIO_SUPP_UDEV_INFO definition" failed to apply to 6.12-stable tree
To: tkeller@linux.ibm.com,borntraeger@linux.ibm.com,seiden@linux.ibm.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 20:48:48 +0100
Message-ID: <2026122048-marshland-moaner-fcf9@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x f4688a0803ff99d90b1e391bc9678fcc2fa5aa26
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122048-marshland-moaner-fcf9@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From f4688a0803ff99d90b1e391bc9678fcc2fa5aa26 Mon Sep 17 00:00:00 2001
From: Timo Keller <tkeller@linux.ibm.com>
Date: Thu, 3 Dec 2026 10:02:43 +0100
Subject: [PATCH] s390/uvdevice: Fix UVIO_SUPP_UDEV_INFO definition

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

diff --git a/arch/s390/include/uapi/asm/uvdevice.h b/arch/s390/include/uapi/asm/uvdevice.h
index 4947f26ad9fb..d3cf0aa9fef9 100644
--- a/arch/s390/include/uapi/asm/uvdevice.h
+++ b/arch/s390/include/uapi/asm/uvdevice.h
@@ -96,7 +96,7 @@ enum UVIO_IOCTL_NR {
 #define UVIO_IOCTL_RETR_SECRET		UVIO_IOCTL(UVIO_IOCTL_RETR_SECRET_NR)
 
 #define UVIO_SUPP_CALL(nr)		(1ULL << (nr))
-#define UVIO_SUPP_UDEV_INFO		UVIO_SUPP_CALL(UVIO_IOCTL_UDEV_INFO_NR)
+#define UVIO_SUPP_UDEV_INFO		UVIO_SUPP_CALL(UVIO_IOCTL_UVDEV_INFO_NR)
 #define UVIO_SUPP_ATT			UVIO_SUPP_CALL(UVIO_IOCTL_ATT_NR)
 #define UVIO_SUPP_ADD_SECRET		UVIO_SUPP_CALL(UVIO_IOCTL_ADD_SECRET_NR)
 #define UVIO_SUPP_LIST_SECRETS		UVIO_SUPP_CALL(UVIO_IOCTL_LIST_SECRETS_NR)

