Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918258;
	b=oc9Lu67CuTNMyzk7ZpwEzsUcK+o2k+kXFqIBObAMgYichKk6NL5TzlTBvfReECHmm07X
	 c8prJzr3gsYGvOJv4X9vJ0AG+rycCh8pA2Alpq8nbV+7Fj3LhNm4tK1Eyr/T+cHZT6eeZ
	 d2nQgZ4xVU1lyGOfiC84waRwT2FsGjDzxz/ewol2p7GwachHptydbxRB0UJDX4V6KHPvm
	 jynRHzPiq2eMV4OegFUlYFmAJ/S1KfyzqZcFWatc/MVf1+CooTmdczCuEb5ItXqHGmq/g
	 FMTYdK9A2xRnqVTTlJ19//jc5Amb2X0hArCP/dYBxzCvD7/Awu5HXSfEd47rqMvsWqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918258;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XlFomQFOKdpqG/Dpsdpu3yFLDVLVFUow5dfiCfMr7ck=;
	b=YXBZGOeRIqgAT5aPGVi3x4BqyynjwzbPR1VkzWzFT2UUM3gxb9qcybnGVzBrAch+J5m0
	 tLykjgZoNFGuEV8ajVRJd/A7yZck0OIQhTPliAf+pX+QBH2GiYTzLjXnOEkdg9gFIn95H
	 +f+clqqX4h0lRAjosLQrKWnwdbe9+ittXQzwmaLs1hSxJvg6Ppj1DFAIKDn3IEAT6pIj4
	 jgsGoJW3rxQPjdZLTxTyyadZbaVYNqNmceff+L9PaNk+ErQOpzSgRUyVkXmhRaO83GvG+
	 0E7jaSY0kObUYl9qN8wC2lAUGJi1YQsEUlf+riw7GMa9k3ZF+YiG4eB8Zc3CSKbIx9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="C/svb0nE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 488B0606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:57:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C/svb0nE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CFB11F0092B;
	Thu, 10 Dec 2026 15:57:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918258;
	bh=XlFomQFOKdpqG/Dpsdpu3yFLDVLVFUow5dfiCfMr7ck=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C/svb0nESxPmgKT7XpeOT6I31Tvv3yCGuwowx/TtjckjzeEw6cRzoRSdF4xxAIu/g
	 FMnO/H1VvfgeroZTnwhO+RhCiDqh4Gl0IRVmtwx1CQ2foWj4D4eeH6si9PXQyfiG0J
	 7U9L/no854Kditi2BgKYHWGMxOdM9MMTl3n1t7oeSZYh0FWATvhY++xa8ph4dI86sS
	 TeiZZdo8MatQXXLoU+5bkvO1iLXnZ+UVVpeOE1jxY36fetAkxovJvZg+gmVW7vGQT4
	 NV5zAOonFkPPn/E8qPl4VQmtqqjKT1LQUjHYr0gLEXq+eOzLF8mp2/xQ3wOVN7joMj
	 HkjIhwDnB6S/A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Nicolas Brainez <nicolas@brainez.net>,
	Lukas Wunner <lukas@wunner.de>,
	Ard Biesheuvel <ardb@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] efistub/x86: Fix the size type of the Apple properties protocol
Date: Thu, 10 Dec 2026 10:57:36 -0500
Message-ID: <20261210155724.3553301-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121028-basin-scarecrow-c7d2@gregkh>
References: <2026121028-basin-scarecrow-c7d2@gregkh>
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
[ sashal: Adjusted context to match the non-static guid declaration in retrieve_apple_device_properties(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/firmware/efi/libstub/efistub.h  | 8 +++++---
 drivers/firmware/efi/libstub/x86-stub.c | 4 ++--
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/firmware/efi/libstub/efistub.h b/drivers/firmware/efi/libstub/efistub.h
index f9c76c71ba7d1..08779f9ec929e 100644
--- a/drivers/firmware/efi/libstub/efistub.h
+++ b/drivers/firmware/efi/libstub/efistub.h
@@ -756,15 +756,17 @@ union apple_properties_protocol {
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
index b8246fc7f4122..7028d7b055ff9 100644
--- a/drivers/firmware/efi/libstub/x86-stub.c
+++ b/drivers/firmware/efi/libstub/x86-stub.c
@@ -167,10 +167,10 @@ static void setup_efi_pci(struct boot_params *params)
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

