Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407722;
	b=UQH46gr3gHSD893pRtZ60wAajgZx4D56Z35pYsNyoJa0phOvBI05EBemp6wsx7Mdg3MQ
	 TL1zg1m1kD71uT6sbhRNWzSnwDoF6twlQ6slIMMLYCnOcer9eChRHGvkiaL1qpCPPl/TZ
	 sApHNcp7h/9ajCB51iFgCd4D2rrPxoQCPLYA930GG/zNjedb05VnyFMSPROVb0fXK9jR3
	 +qKHULyOpS3x3bb4RrHS82A32aw39V3N989B9WDcq6ufMXA20bcuN50tySb0t+ENDqJLJ
	 VZPOF5ctBw1yMVD5CUZubS/y5GnRnq3PqX9CheQuvopGz5yRjI2fpO0bjdlilOswpMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407722;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qS7D8+qrx42DNlXyELr0LO+aSE54ve/MhYOuDAiv4B8=;
	b=g/L7fgu+fJo5PWdW7z3xnmstsGz4Ws0Ullu6BhD05D9Q8z0q5IRJpUuRRIkVi/9RVdN7
	 2esOqzpvzTfugnQPnFr1EwY+xEmimWNH0eEyf2UbukzZlGJPrlUt/0JX0S63Y5+VBTgO9
	 AaKMmZKOgpnHPMx/Z0RV4/vQJWXv/6+Hj0YX4fWv1WX/8voQa9MCNaW1FRF8uqV8dsoff
	 vW6qDLtymVekj+AxWSEdSUDlok9BN5eXBeeq441OlV0ROlXdaFV2PlQBT0ztaAbm0U5fZ
	 GmA2y4OgOKi3LXP836DRM/4jUBL5Ghvu3FmtceO3i/LCDPqU4qoyWKCxOndAIAl3CiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UATtTXhL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28425606A32D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 07:55:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UATtTXhL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 433EC1F00936;
	Wed, 16 Dec 2026 07:55:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797407721;
	bh=qS7D8+qrx42DNlXyELr0LO+aSE54ve/MhYOuDAiv4B8=;
	h=Subject:To:Cc:From:Date;
	b=UATtTXhLxaU6jjft0st8U+xPqxZ3eU2DZulZ29e6aZTns8d2rz+yvUUsZJlj8KIiL
	 eWsqcOuDQSU6kRoLsVCwt+fQZN/H5yrD/M4MpShyeB4aokIGGishkbfDiwfpdkUTkE
	 KRTAt50NFhezQnUg8jiZmdxYPK+6QaDjgoo3ggjA=
Subject: FAILED: patch "[PATCH] Input: applespi - disable touchpad registration work on" failed to apply to 6.6-stable tree
To: lee@kernel.org,dmitry.torokhov@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 08:51:30 +0100
Message-ID: <2026121630-survivor-polygraph-3a2c@gregkh>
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
git cherry-pick -x 22b19cf2f74af7e7135d2421b85c63b69bca3d3b
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121630-survivor-polygraph-3a2c@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 22b19cf2f74af7e7135d2421b85c63b69bca3d3b Mon Sep 17 00:00:00 2001
From: Lee Jones <lee@kernel.org>
Date: Fri, 27 Nov 2026 14:51:55 +0000
Subject: [PATCH] Input: applespi - disable touchpad registration work on
 removal

applespi_probe() allocates its driver state with devm_kzalloc_obj() and
initiates an asynchronous touchpad information query whose completion
schedules applespi->work to allocate and register the managed touchpad
input device in applespi_worker().

applespi_remove() disables the ACPI GPE and drains in-flight SPI writes
and reads, but never disables applespi->work.  If a touchpad info
response scheduled applespi->work just before applespi_drain_reads()
completed, applespi_worker() can run during or after devres teardown,
corrupting the device resource list via devm_input_allocate_device() and
dereferencing freed driver data.

Disable applespi->work synchronously after applespi_drain_reads(), once
no further SPI responses can schedule it.

Fixes: 038b1a05eae6 ("Input: add Apple SPI keyboard and trackpad driver")
Closes: https://sashiko.dev/#/bug/linux-bb2fd773-6c20-468c-a092-6814f008077f
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261127145209.2884170-3-lee@kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>

diff --git a/drivers/input/keyboard/applespi.c b/drivers/input/keyboard/applespi.c
index 7d5ed45845bc..5eb897c89878 100644
--- a/drivers/input/keyboard/applespi.c
+++ b/drivers/input/keyboard/applespi.c
@@ -1819,6 +1819,7 @@ static void applespi_remove(struct spi_device *spi)
 	device_wakeup_disable(&spi->dev);
 
 	applespi_drain_reads(applespi);
+	disable_work_sync(&applespi->work);
 
 	debugfs_remove_recursive(applespi->debugfs_root);
 }

