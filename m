Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797796411;
	b=RN+rqHm6n/XAIIfqpEOAjNv4YX7NFvQnYb5CUFEyYogpbeqcYnfJa2fX5+8LuixPXyjE
	 ednBKaU5h7OvpaBr+rl/+DaXqmSd2wkQPmwzI7WsjOc7XESaAna7CJoSgAmjVAK7vR+Yc
	 wC0vCQDlEaSzqveSwtlcUg1UEfufRmSpPESXoSg8EqeONt004FvB6jCzGnB7PXafNqoSU
	 E7jSonnffduoT+GO1yzMNooddQ46FGioykkmcDyBAkON9JDBLg/ohwCuNuPoGy0sIwSOy
	 T1PPcJSlwZHHcB4WI1wdVzPdrxGNUjLSTcb/o9YGCM1zoM97gOe8E9AcY0HS45m3vOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796411;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vLxtJfaflqWdwYFYvVcROjZbRo1s6avabC+lJzKL03w=;
	b=MiWT9LUVPOX5AbbDTtG4gxe28xv+sShfNhQPMbJRB29pUTztRtQIG1BOGb+SShnaeA0r
	 Z6PFErCs1LJ/SmogvI8P3vQNvmTLgBvo6mQReL5vzh7pE7f07vYJK8wDhE81Cx2BonVaN
	 ElXUAQA+rUfhbSiYM+abJ3Ki1eSsgHb+q3ZulHbiPtXiUq42o91zwMcZC97NvTqQ/z1xS
	 SM9EDgd1+bbRgiGb+HxA+ipBKpLyVL8r8k3rn0ndEmPG5ZymMhOfqpbdPVpWe6lgUf06L
	 iVx6G6OAeSBxAIpCWD0/82CZAVHkqi1M3FThE7cdj2sWXv1EdQw4uwVvJ2vXbqIjlDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ucKvAZvU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 223AF606A32F
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 19:53:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ucKvAZvU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5846E1F000DA;
	Sun, 20 Dec 2026 19:53:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797796410;
	bh=vLxtJfaflqWdwYFYvVcROjZbRo1s6avabC+lJzKL03w=;
	h=Subject:To:Cc:From:Date;
	b=ucKvAZvUExREnAcmd+L/fzxtSyOkOQD6WwB5v8UMOMYC8r83RxPzL+d9wdYmLATSd
	 cV+l/Mk+EZkhN7ELlr5iWJHWuExbpLivemUEQgPxqvSXERzyswJt9FLmbjW/+d38xK
	 w2OS8d3FnpHGNyS6HmHE9RiTVvickjzLk9GwHYLE=
Subject: FAILED: patch "[PATCH] s390/uvdevice: Fix UVIO_SUPP_UDEV_INFO definition" failed to apply to 6.6-stable tree
To: tkeller@linux.ibm.com,borntraeger@linux.ibm.com,seiden@linux.ibm.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 20:48:48 +0100
Message-ID: <2026122048-eldest-upswing-e9e3@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x f4688a0803ff99d90b1e391bc9678fcc2fa5aa26
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122048-eldest-upswing-e9e3@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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

