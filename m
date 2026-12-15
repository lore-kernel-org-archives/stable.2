Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370559;
	b=mHGoaeDl1f7b99raXfG/t3Kktjtp7utI8npOHazOO40lBHkVCfjoRZ30rybJ3oqFyP+R
	 7+1eczxbMzhuQrUbvbIGn3RyvZH/AcCH3IJhcCB23UUjt+y5ISJ1EZmeHZZXABzUbH115
	 75AoWJLj8jPZR8x1BXsuq9YbpvTt4utCuodGg4o3/0Gl/2XWEQeQUP59VGjYYJ7ZcnhR5
	 r2uJDBGLbN7ViXAGt0xiU+VyZytlfDtJnKXuMc6bOfUVe0Xrx9jzHB2+SrZ2RZXt6qbXk
	 DH4hQD3EOk/EBVRVNjkP6zr5zHuLSzsi9QJkkNPDpcPvzuOS9L/MwuXDzXeXiDGbJeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370559;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=t0wG+NxDuy3URMMsXHprApD/4nhSszy/edYm4pEwyAs=;
	b=ySBlO/5z9PKYnSiD5faDhSJROBWdqNO1JbYPN5nKh9+XZEUGa9p4SZyijlwxPdW+OXJj
	 gjqki+x+W1rsYIXXa13LOkQ8cV7fg3DglEKmrOEb/mtU9n2SliGROPZHIxuilXQoRdWem
	 3hhxR70k0d+mvZGlkU8Fh7yR/zdk+sAx1mGEcUgth7m5gbWKaFhRKK8fooJOygV3kCxS/
	 g+IpH3bbFF7wlqkizuiqLincF8dkAxBnjDZDvwDuSShTH/vWPtVrGoMzDAaINiIeSNl/N
	 6XX8XENUSavks0pIv/YMNkysqBmOG3xWdxidfT6Cbxmq36ecsnjAI07OG/GiX5ggYzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FaLQ4ECx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2907606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 21:35:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FaLQ4ECx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6C301F00936;
	Tue, 15 Dec 2026 21:35:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797370559;
	bh=t0wG+NxDuy3URMMsXHprApD/4nhSszy/edYm4pEwyAs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FaLQ4ECxLj18Zg3dpvt0Q0n3LyrSJXkXr/o2WZW0oGLT1PMqfTZMBa5AHweu4+dRr
	 rSho3DjFGq4ujxl28GL6D5FHggrrXRwoqxDyKwNJLNA9UI82Ai6Z9CLtqSD6qrawgD
	 utzEcQTCZr8oYq3d1Xo8Uo9xJTMp9e3gV+eTK0xOOb7Ek5itGTm5E0OwDAcsnOgmiq
	 UczMM72PGYN1Hfzn48h99dpladB9sRptsqK/uXxxz6ukQjsC1x+drG0J8WJOTNJzBI
	 e8fNPK6rraha4RLhCqQ2zj6w1XKMVlOJ6mHGPZ2fTRYWM8wlV1GJ3PDbtk1pR0fxia
	 oUuZ7rZfyxm1A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] efi: Don't destroy runtime workqueue on efisubsys_init() failure
Date: Tue, 15 Dec 2026 16:35:57 -0500
Message-ID: <20261215213541.2597780-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121557-subsonic-askew-f1d7@gregkh>
References: <2026121557-subsonic-askew-f1d7@gregkh>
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

From: Ard Biesheuvel <ardb@kernel.org>

[ Upstream commit 7fdccfe74edc8fed4d11bd9d8e23d6442df393a4 ]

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
[ sashal: Adjusted context in efisubsys_init() due to the missing efi_kobj = NULL assignment. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/firmware/efi/efi.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/firmware/efi/efi.c b/drivers/firmware/efi/efi.c
index a7b7216a17fe9..dfe4cd1b88022 100644
--- a/drivers/firmware/efi/efi.c
+++ b/drivers/firmware/efi/efi.c
@@ -403,8 +403,7 @@ static int __init efisubsys_init(void)
 	efi_kobj = kobject_create_and_add("efi", firmware_kobj);
 	if (!efi_kobj) {
 		pr_err("efi: Firmware registration failed.\n");
-		error = -ENOMEM;
-		goto err_destroy_wq;
+		return -ENOMEM;
 	}
 
 	if (efi_rt_services_supported(EFI_RT_SUPPORTED_GET_VARIABLE |
@@ -452,9 +451,6 @@ static int __init efisubsys_init(void)
 		generic_ops_unregister();
 err_put:
 	kobject_put(efi_kobj);
-err_destroy_wq:
-	if (efi_rts_wq)
-		destroy_workqueue(efi_rts_wq);
 
 	return error;
 }
-- 
2.53.0

