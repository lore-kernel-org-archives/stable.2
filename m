Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918039;
	b=WRwruoqdfEPbHsQtBLhwtM9rsX1fi8a4pudi7RHNIDyOAaVYuWokYdoV61yqrbOAl2QZ
	 78Fu9kWmYdAu0eh1ZRibADMBVtjrpIOlzrcqM1ZJz3SzRZHZ/vHriVzEaK53Fq+j/W4DS
	 9UosVcIUKAzSq1i3JK+bxPPKj7fQ7kVWHDih6NjzcOit5srkAA9v2+zU6jN0FD8oncn9J
	 H+B0Kg08V4VBY3UptYqHLpbdxZApi3vrInLRunRUCUeTU2MuwIqPoLKOBLfxthz0rzbkq
	 PEcj/L3hO4L697P82xDza4kIMYUWFNng9MmkkVisABZbuwhyuZXAcboKyRupUw84rhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918039;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9Czz4Ug9KGQsYxnBMNr3zP+q1hlGYDkwGpJa3v0oQVM=;
	b=aSFyCajVneVIZvbYbs8lZw2fHV2xbJzNMGi9OVE+bFvR+JE62kwIUr8mhzsBi+cD9yEv
	 NrwqME0ZnRIj8p9isuzd4LHFeEiR/yI80bONy0NGN1knK2FPHvNi+tnjOKEqNSmiWwT0Q
	 5TkxYaf0JAbkYoJs2aSUKIVdMbCLT9stH62y5QI14r6QSiWwpGaH7Zo2zbzRaGn69hayi
	 Hnr9K3PfV8sKf8Ud2yHjQuJrN6v8N9ElFMhnxymA5LVFH799IqI5eFIC3xxP2cCXOPrKh
	 1hwtVCNKxXuEUbJLZ+XGH+RvHweAArJR2Gll0RHR7Z44IyElbVKtsKfsa5nUiIufUcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nqvY5VuZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAC62606A32D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nqvY5VuZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B94EC1F00A04;
	Thu, 10 Dec 2026 15:53:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918039;
	bh=9Czz4Ug9KGQsYxnBMNr3zP+q1hlGYDkwGpJa3v0oQVM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nqvY5VuZWF4aps37BUgc40HnMLybVcdOeFWbrIv2eVWF9P/RRmQ7T/HZm7usn2NIL
	 Fpe6TNVP2ymJEDEaLXSYnvFHzw1//Rt55YB1npLtn+OxzPR0N63eRkuzaDNH6b2R3S
	 9Gvbt5IkxcwfO69dqNziHHdDQy1xXUgh5HQKGlTJ6PM5Lb8P40VNdsmDdls2xdoPdO
	 CewBTifHYuvrdXOK20MF/IfxMbwwNXNjBkf1E9dT04JODbyLwhq7bqcEYeheUkxsOH
	 HJpPiuDtKU0g/SxeYc0dLtQBoz6ubILnZl0ya0/1y4rAbcugutaPJtryt2Ub6zTivx
	 KSQzKoCsabVtQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Nicolas Brainez <nicolas@brainez.net>,
	Lukas Wunner <lukas@wunner.de>,
	Ard Biesheuvel <ardb@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] efistub/x86: Fix the size type of the Apple properties protocol
Date: Thu, 10 Dec 2026 10:53:57 -0500
Message-ID: <20261210155346.3520436-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121027-spree-confusing-f1a7@gregkh>
References: <2026121027-spree-confusing-f1a7@gregkh>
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

From: Nicolas Brainez <nicolas@brainez.net>

[ Upstream commit b2210d8ad09eaad479a91835493cfbc54e5384f3 ]

The size argument of the get(), set() and get_all() methods of the
Apple device properties protocol is a UINTN, not a u32. The reverse
engineered declaration added by commit 58c5475aba67 ("x86/efi: Retrieve
and assign Apple device properties") uses u32, and
retrieve_apple_device_properties() passes the address of a u32 on the
stack to get_all(). 64-bit Apple firmware writes 8 bytes through that
pointer, so the upper half of the store lands on whatever the compiler
placed next to the variable. OpenCore's
Include/Apple/Protocol/DevicePathPropertyDatabase.h declares the same
methods with UINTN, and a u32 canary placed right after the u32 size
is zeroed by both get_all() calls on a Mac mini 2018 (Macmini8,1).

With clang and CONFIG_EFI_MIXED=n, the neighbour is the protocol
pointer p: the first get_all() call zeroes its low half, the second
call jumps through the corrupted pointer, and the machine powers off
before printing anything. A GCC build leaves padding in that slot, and
a clang build with CONFIG_EFI_MIXED=y places the setup_data pointer
there; neither crashes, so the bug went unnoticed since 2016. Talos
Linux, which builds its kernel with clang, reported it on several Mac
generations.

Declare the size as unsigned long, as the stub does for every other
UINTN. No mixed mode argument mapping is needed: 32-bit firmware
writes the low 32 bits of the zero-initialised value, and the upper
half stays zero across both calls.

Tested on a Macmini8,1 with v6.18.51, clang 22.1.8 and LLD,
CONFIG_EFI_MIXED=n, booted as EFI/BOOT/BOOTX64.EFI: the machine powers
off without the patch and boots with it. Builds with clang and GCC,
with and without CONFIG_EFI_MIXED. Mixed mode was not boot tested (no
32-bit EFI Mac at hand).

Claude Code assisted with reading the disassembly, writing the debug
patches and drafting this changelog; the tests ran on the hardware
above.

Fixes: 58c5475aba67 ("x86/efi: Retrieve and assign Apple device properties")
Cc: stable@vger.kernel.org
Cc: Lukas Wunner <lukas@wunner.de>
Link: https://github.com/siderolabs/talos/issues/13231
Link: https://github.com/siderolabs/talos/issues/13579
Signed-off-by: Nicolas Brainez <nicolas@brainez.net>
Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
[ sashal: Adjusted the context in retrieve_apple_device_properties() to keep the protocol GUID as an automatic local variable. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/firmware/efi/libstub/efistub.h  | 8 +++++---
 drivers/firmware/efi/libstub/x86-stub.c | 4 ++--
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/firmware/efi/libstub/efistub.h b/drivers/firmware/efi/libstub/efistub.h
index ccce54356a457..d27d104ab0192 100644
--- a/drivers/firmware/efi/libstub/efistub.h
+++ b/drivers/firmware/efi/libstub/efistub.h
@@ -806,15 +806,17 @@ union apple_properties_protocol {
 		unsigned long version;
 		efi_status_t (__efiapi *get)(apple_properties_protocol_t *,
 					     struct efi_dev_path *,
-					     efi_char16_t *, void *, u32 *);
+					     efi_char16_t *, void *,
+					     unsigned long *);
 		efi_status_t (__efiapi *set)(apple_properties_protocol_t *,
 					     struct efi_dev_path *,
-					     efi_char16_t *, void *, u32);
+					     efi_char16_t *, void *,
+					     unsigned long);
 		efi_status_t (__efiapi *del)(apple_properties_protocol_t *,
 					     struct efi_dev_path *,
 					     efi_char16_t *);
 		efi_status_t (__efiapi *get_all)(apple_properties_protocol_t *,
-						 void *buffer, u32 *);
+						 void *buffer, unsigned long *);
 	};
 	struct {
 		u32 version;
diff --git a/drivers/firmware/efi/libstub/x86-stub.c b/drivers/firmware/efi/libstub/x86-stub.c
index 7bea03963b281..6e1ba3dd864d6 100644
--- a/drivers/firmware/efi/libstub/x86-stub.c
+++ b/drivers/firmware/efi/libstub/x86-stub.c
@@ -178,10 +178,10 @@ static void setup_efi_pci(struct boot_params *params)
 static void retrieve_apple_device_properties(struct boot_params *boot_params)
 {
 	efi_guid_t guid = APPLE_PROPERTIES_PROTOCOL_GUID;
+	apple_properties_protocol_t *p;
 	struct setup_data *data, *new;
+	unsigned long size = 0;
 	efi_status_t status;
-	u32 size = 0;
-	apple_properties_protocol_t *p;
 
 	status = efi_bs_call(locate_protocol, &guid, NULL, (void **)&p);
 	if (status != EFI_SUCCESS)
-- 
2.53.0

