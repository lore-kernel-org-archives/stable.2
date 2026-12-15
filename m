Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342248;
	b=jQMxbWqFqk3DLEUFjT9EwhMoLqA45NKEgPyQ22gFDHwjmmIVlpWSqPbP+E+iIqlZvDuW
	 Dljays333WpZkUxS3FrFKW3jP4IsVI1ndFZu3O+3U089F+YUVowBggw6hlMPl+XyoKIK2
	 pwUM93JbtFdpTbutkhdgdk4jK7nyQ8b5LxP9DARZ4DShQ7c/NiWPoBzim4oTf6r3EZdCR
	 v7YYtumunG0eP57JWCNj8DT8NHU8eQMZkRI4pvOdU1VoLd2NlmSjLLzzjetgSn1gxh3nV
	 47euk+H/C2UQYlg8tyzg1DawHDHkE8EVCNFtyl5FiOFCgM4sKSXvMb9UtJaI+cOnzbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342248;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TNdV+INjsfSPXaw5EsqPd6RUL2uB3qhKLOmyNIv+XlA=;
	b=ixUhkmkXAQ8WG6r1pH+/NI/c1jGTUPe8ENmi7dAdWraJAZA0zYCWpoLu0Dm5Iop+AgY5
	 IOtgTokbdBNU8ueaYrjV6aOs9iBToLA35b+yi8dO8mGAWKJdwoP+QQHIVydUbVess/gnJ
	 acLG5Ya9YOJHAuT4FJPJlB485pfTB3PrveJ0Jvv1RzppNgG6aEtWH9uFsVA+9IPlRZivx
	 y0EwoQPQiQF6wyr75n5IXOwt7ShEsUQjfgZk/bdqReKL1Apr6WC8D97B/rD2TLIWw33f5
	 oY+LxyTG6daSGjpGHVtpdcfpDhn8NqLFU5ZA1DTWttQFRPjKiHDSoCysS5vHcnnrvwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uAdxLpVz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 124A0606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:44:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uAdxLpVz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EAAF1F00936;
	Tue, 15 Dec 2026 13:44:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797342247;
	bh=TNdV+INjsfSPXaw5EsqPd6RUL2uB3qhKLOmyNIv+XlA=;
	h=Subject:To:Cc:From:Date;
	b=uAdxLpVzZxh5bFFCBbq/o1KoTFPxlJDBsLzy9/yEb8mI35J7H2Xrinrafly808X+0
	 aWhH4ta4qm95KscrtLZJbInJisvg0QBBQ6dVImDUtm2MAnf0QEN343Vq9fh9XKUpSf
	 4CJwzEaAYeaiUUXPRbppBVioMkX2gzu3+pIDZB7Y=
Subject: FAILED: patch "[PATCH] efi: Don't destroy runtime workqueue on efisubsys_init()" failed to apply to 6.1-stable tree
To: ardb@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:38:57 +0100
Message-ID: <2026121557-subsonic-askew-f1d7@gregkh>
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
git cherry-pick -x 7fdccfe74edc8fed4d11bd9d8e23d6442df393a4
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121557-subsonic-askew-f1d7@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 7fdccfe74edc8fed4d11bd9d8e23d6442df393a4 Mon Sep 17 00:00:00 2001
From: Ard Biesheuvel <ardb@kernel.org>
Date: Fri, 20 Nov 2026 15:21:24 +0100
Subject: [PATCH] efi: Don't destroy runtime workqueue on efisubsys_init()
 failure

Commit 98086df8b70c ("efi: add missed destroy_workqueue when
efisubsys_init fails") added a destroy_workqueue(efi_rts_wq) call to the
error cleanup path of efisubsys_init() without clearing
EFI_RUNTIME_SERVICES in efi.flags, leaving __efi_queue_work() passing a
freed workqueue pointer to queue_work() on any subsequent runtime
service call (for instance via the rtc-efi device registered right
before efi_kobj is created).

Furthermore, since commit 13c6da02e767 ("efi: Allocate runtime workqueue
before ACPI init"), efi_rts_wq is no longer allocated by
efisubsys_init() at all, as efipostcore_init() allocates it earlier for
consumers such as ACPI PRM that do not depend on /sys/firmware/efi.

Drop the bogus destroy_workqueue() cleanup from efisubsys_init().

Fixes: 98086df8b70c ("efi: add missed destroy_workqueue when efisubsys_init fails")
Fixes: 13c6da02e767 ("efi: Allocate runtime workqueue before ACPI init")
Cc: stable@vger.kernel.org
Signed-off-by: Ard Biesheuvel <ardb@kernel.org>

diff --git a/drivers/firmware/efi/efi.c b/drivers/firmware/efi/efi.c
index 9d73aa5ebf92..c5cebd4a75c0 100644
--- a/drivers/firmware/efi/efi.c
+++ b/drivers/firmware/efi/efi.c
@@ -468,8 +468,7 @@ static int __init efisubsys_init(void)
 	efi_kobj = kobject_create_and_add("efi", firmware_kobj);
 	if (!efi_kobj) {
 		pr_err("efi: Firmware registration failed.\n");
-		error = -ENOMEM;
-		goto err_destroy_wq;
+		return -ENOMEM;
 	}
 
 	if (IS_ENABLED(CONFIG_PREEMPT_RT) && efi.runtime_supported_mask) {
@@ -527,9 +526,6 @@ static int __init efisubsys_init(void)
 err_put:
 	kobject_put(efi_kobj);
 	efi_kobj = NULL;
-err_destroy_wq:
-	if (efi_rts_wq)
-		destroy_workqueue(efi_rts_wq);
 
 	return error;
 }

