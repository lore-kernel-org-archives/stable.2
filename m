Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343768;
	b=ij6MjDYr/G4Mmp0lamoCzt40IiXqSGHYyz05TLxhx0tfEKsBwks2sE9nK7pNxBEBW1Xk
	 udgWhas3cNmHylQwYeRSR4o1Ljf9losiLr33hnlFt7RZIYcRZbcsS42yj2mHUPyJQ3tTS
	 0NUYEtKDdd1G+Wd3vlR30iMNCtIs9iB/NMcqD12kZE1vk5l9cYw+lloHJUU1UmvQtGwuW
	 2F+2HYCjiWGpXkJ5CaEiCwCg4ApkGr28QG6UVlUZwGqnGFQlfxanRfEEbSJJXZyU2Mcaa
	 jK9+ooMqGFvZfIm2dAx0/xk4IPMidG67UAlmMpjRtSEPKLv+H+Mv2O77MZT6bEHHx+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343768;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6aBautlN1mZru44QtVIukN+Fc1f/s4yv7Xmy7zD0xFI=;
	b=rfzHTSlMWfTd/TeD/+nRu7RizvZOv5HEhTWwpKJY4sNGJe1hXaF9tqA9vVdelYEuGgV9
	 2sPv9SB1dKd1d+sY+5iyUDD8iUHdyu1u2GF5TOiajFAF66GH9LQP8w5tiFETTuj3ylq5k
	 xUWU0138fyPjFfVlc+fZuv+QFjkaPRpcUTgNrV7msv5NhXHscj82YcBPVO2rvGcF+iqN0
	 EpTrU4yHz2x2CXl9YcWs2KwWEDu/hTZFZ2hQ4ukQ26luqnWRcthdFXkkEL2tSLzuwtDHe
	 ibluTmHFJPqPT6MWWK28mXmtHVHHmiWQV45gwoUGAbNJPvPvrJcSqhHOxLhbaH9UIGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r02GqdZG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 318FA606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:09:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r02GqdZG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80B161F01564;
	Tue, 15 Dec 2026 14:09:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797343768;
	bh=6aBautlN1mZru44QtVIukN+Fc1f/s4yv7Xmy7zD0xFI=;
	h=Subject:To:Cc:From:Date;
	b=r02GqdZGqGIBqTQFVGkPE0U789KBBefG5aZoMh6s5bfrPDERmrHVUPWlN8Lg8d9WY
	 PbFuTx54aQMc+7fux257XQREWCMvlB4rCUdUd2UdO1jbG0/gj3S3YEsbjAsOE4vyz6
	 9akFjfMvn+9ZzA9kpHi8wri/eNyafzJAXrUWJBM4=
Subject: FAILED: patch "[PATCH] gpiolib: fix kfree() of an error pointer in" failed to apply to 6.12-stable tree
To: maxin.john@gmail.com,bartosz.golaszewski@oss.qualcomm.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:03:20 +0100
Message-ID: <2026121519-whimsical-buffalo-e63a@gregkh>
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
git cherry-pick -x 78fe71a32ccefb0196fcb640fed41707fdaeb9ad
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121519-whimsical-buffalo-e63a@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 78fe71a32ccefb0196fcb640fed41707fdaeb9ad Mon Sep 17 00:00:00 2001
From: "Maxin B. John" <maxin.john@gmail.com>
Date: Sun, 6 Dec 2026 21:22:01 +0200
Subject: [PATCH] gpiolib: fix kfree() of an error pointer in
 for_each_hwgpio_in_range()

gpiochip_dup_line_label() returns ERR_PTR(-ENOMEM) when kstrdup() fails
to allocate memory for a line label.

In for_each_hwgpio_in_range(), the loop increment unconditionally passes
_label to kfree(). When an allocation fails, _label holds an error
pointer, resulting in a crash as the iterator advances. Because
for_each_hwgpio() and for_each_requested_gpio*() are both implemented on
top of this helper, callers of both macro families are affected.

This was reproduced by forcing the kstrdup() to fail with CONFIG_FAILSLAB
while a pinctrl driver using for_each_hwgpio() dumped its GPIO lines.

Commit dae739137441 ("gpiolib: don't report -ENOMEM for a requested line
without a label") fixed the case where unlabelled lines returned an error
pointer, but a genuine kstrdup() failure under memory pressure can still
return -ENOMEM.

Don't pass an error pointer to kfree() in the loop increment.

Fixes: 6fd9c9933475 ("gpiolib: use gpiochip_dup_line_label() in for_each helpers")
Cc: stable@vger.kernel.org # v6.8+
Signed-off-by: Maxin B. John <maxin.john@gmail.com>
Link: https://patch.msgid.link/20261206192201.389134-1-maxin.john@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

diff --git a/include/linux/gpio/driver.h b/include/linux/gpio/driver.h
index 4077dc678cae..dd5a8b9bd3dd 100644
--- a/include/linux/gpio/driver.h
+++ b/include/linux/gpio/driver.h
@@ -556,7 +556,7 @@ DEFINE_CLASS(_gpiochip_for_each_data,
 #define for_each_hwgpio_in_range(_chip, _i, _base, _size, _label)			\
 	for (CLASS(_gpiochip_for_each_data, _data)(&_label, &_i);			\
 	     _i < _size;								\
-	     _i++, kfree(_label), _label = NULL)					\
+	     _i++, kfree(IS_ERR(_label) ? NULL : _label), _label = NULL)		\
 		for_each_if(!IS_ERR(_label = gpiochip_dup_line_label(_chip, _base + _i)))
 
 /**

