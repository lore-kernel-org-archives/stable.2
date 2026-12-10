Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896651;
	b=wXhleKeKZHfhquBA1v2tTfxxR9ZmOdEum1wDdWmhB3pNroFCJHqcdE6TyRmLUgQpYaK/
	 FcB9CI0d3hKk90GLjIn21wjRCtLGylmpxRGN3oT4H5Dr/xs86Qo52MuoQlzXbQ+MbfVIl
	 vzw53Qf6upafxrRwhJcYEbohpi/Zo83XPg7NWwR5lNM9p9UmScNAEqXNDZCZMZBAvGqLh
	 /3i5XPOjVRrkK2utXyT5OBbcKyk3lhrpRJwtNv4r/V5AWSUkm4lxXJvSf6FWqW0sKxKOR
	 mBSpEQdJPp2SBJbrgkrPdtX4Txjb2HGJwoOhoyMXIds1gHtJ7mVlgHnzyvyQ3bSc9mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896651;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WtAXZM6UVLuBdGYf4yA1N9ktJQY6lWdQJmV1nPUfe2M=;
	b=r/mRczJKoM6zh5iWdNd5aTflB/8h9ITnPy3yTFsdo9xZTs/Ub+/k2ojWjnglAyZgs/gH
	 L5ncAMHJBHn5q5eY47oASWLkv/8mM28mG7gGmcnxK0ozwRnQs64fJ3D+3Ot1kkHlh6/fm
	 kJn4D/jgItenjhDXzmAYlLxd5x5p2GhfOB5bsxaipRPaFnMcRB8y+s7WO0e3j9YceIr10
	 AcR5GuNJ4yMupzJ5zlUY/Bd+UApohe35srv2FXJcVWFRkAGxH0JX8V2o2ymBMvRaMdS9M
	 niGzwjOuHoFlIgB85Q8X1kRVjOCGhsfuAX41OTyiPlpy2VFiw4W2vHj2dYnju0ieSIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Fuj/X7Ps";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1929A606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:57:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Fuj/X7Ps
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18CE41F0092B;
	Thu, 10 Dec 2026 09:57:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796896650;
	bh=WtAXZM6UVLuBdGYf4yA1N9ktJQY6lWdQJmV1nPUfe2M=;
	h=Subject:To:Cc:From:Date;
	b=Fuj/X7PsVgWK4K6+wTfpZFTblnpIdoAT5dyIWRE5DjOUTh4kJi1AqUccDoGdayL2d
	 uAyx29Xjqk34neAtGx7aR92vTUQKDdamokggF3YCb5USZmCMWyonUsfHXGQydkQ+FP
	 VQKqiDrAooUaCMHaHwBNytf0hLn51JiQmGKxN0vc=
Subject: FAILED: patch "[PATCH] efistub/x86: Fix the size type of the Apple properties" failed to apply to 6.6-stable tree
To: nicolas@brainez.net,ardb@kernel.org,lukas@wunner.de
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 10:57:27 +0100
Message-ID: <2026121027-spree-confusing-f1a7@gregkh>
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
git cherry-pick -x b2210d8ad09eaad479a91835493cfbc54e5384f3
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121027-spree-confusing-f1a7@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From b2210d8ad09eaad479a91835493cfbc54e5384f3 Mon Sep 17 00:00:00 2001
From: Nicolas Brainez <nicolas@brainez.net>
Date: Mon, 28 Sep 2026 09:28:32 +0200
Subject: [PATCH] efistub/x86: Fix the size type of the Apple properties
 protocol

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

diff --git a/drivers/firmware/efi/libstub/efistub.h b/drivers/firmware/efi/libstub/efistub.h
index f5eec8c12894..a3b589c7d81c 100644
--- a/drivers/firmware/efi/libstub/efistub.h
+++ b/drivers/firmware/efi/libstub/efistub.h
@@ -838,15 +838,17 @@ union apple_properties_protocol {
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
index 253dd3ba8fab..42a0ce40260a 100644
--- a/drivers/firmware/efi/libstub/x86-stub.c
+++ b/drivers/firmware/efi/libstub/x86-stub.c
@@ -158,10 +158,10 @@ static void setup_efi_pci(struct boot_params *params)
 static void retrieve_apple_device_properties(struct boot_params *boot_params)
 {
 	static efi_guid_t guid = APPLE_PROPERTIES_PROTOCOL_GUID;
-	struct setup_data *data, *new;
-	efi_status_t status;
-	u32 size = 0;
 	apple_properties_protocol_t *p;
+	struct setup_data *data, *new;
+	unsigned long size = 0;
+	efi_status_t status;
 
 	status = efi_bs_call(locate_protocol, &guid, NULL, (void **)&p);
 	if (status != EFI_SUCCESS)

