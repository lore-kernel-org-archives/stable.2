Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407719;
	b=E/UgLX2SBNSIlHRXlF+s3olplZ4rQy+Bffpvbgca1wrH3KsqhKwm6eUNvb5bFSoqxgsR
	 ipToh/KRH3qGuKlGtVLkYtnthtZmbBqXAz7AYn3OZdc0/ThzKlJac8na5PsNh3b4CRHYg
	 659DlCH1iY+Bp8ixUbMU1sL67ADcAynZ5lCBU+4Wx4GZ4GzDcO4cIcHVz2c6A5CWD1DZe
	 ixZu5oG7NdgWcfRgAa3tOO3xVXekdMmMmXHGHjDJEvnxQF4sKwQEBg1uNzYWLjKJ1HuVm
	 BL5COQCn7LgvngW+wGDfqcV7gfvbfQ71wNrT5NH6VM9Gk4SL5ypVMUd0qB/UUZpfxuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407719;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fsj5oXqcNUS8c1mdqEFppO7MzW15qF6W2Oz2HKzRVMk=;
	b=f/65qKAYBCkdHirIu21S6g5YqK3cR78fTkS/azmEG6yJMnwV1e5FuyESs9Y8C6xWn2yU
	 +01Q6FcSxI5sYwjgFpsquatovOVkoRh0BLl0ZB28Bo2lCu4YJiilhkxRRwZzpXv4rU7yB
	 e2Gwrn/N3rnbO9xMif29Cd/hAIF9wMxsUMaJeysWbydalAk0iELQzlEN/wziS/XzKAvsb
	 hbXN6jqaCNHKhjNa8DumBMz7SjFnIuBBIn1QbUaALif1BWs0jv3y0HeklbxmtVut0g0Yk
	 nQSit6c86NJv/jkYppfQBQE//5S8m5Uefh7Y4/COJ7QxXYo4tN1cwthdQv44BFDTRKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v30V5oTs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 298F2606A31F
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 07:55:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v30V5oTs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D2561F00936;
	Wed, 16 Dec 2026 07:55:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797407719;
	bh=fsj5oXqcNUS8c1mdqEFppO7MzW15qF6W2Oz2HKzRVMk=;
	h=Subject:To:Cc:From:Date;
	b=v30V5oTsPYF3xUySYthscRbgRMXMnCAI3oK0uBD4h32U4b9eWxnQYmTaXRNYsQ4q+
	 ETcIAsI36ppOe6ZIUdHmm9HIDSKe3ceDRzzBAn8JEeVbcpU43YZHALDANq04u92tlX
	 gFBxL0pu5RggOOXlEXAt+NEJ5XcALd3P0TQnJJno=
Subject: FAILED: patch "[PATCH] Input: applespi - disable touchpad registration work on" failed to apply to 6.1-stable tree
To: lee@kernel.org,dmitry.torokhov@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 08:51:30 +0100
Message-ID: <2026121630-oyster-pouch-9dc8@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 22b19cf2f74af7e7135d2421b85c63b69bca3d3b
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121630-oyster-pouch-9dc8@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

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

