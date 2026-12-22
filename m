Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797910786;
	b=N/Sy4SjJ8OL6J9Vc9czom0ol24RoDxV5IKyTlpWRKtfKALY2M8NMLvz9tMQXp//8pOSf
	 DZQnTemJssufvEzVpAwo09G09GpeVzvn0y6my8dGvctuNA/TcBqmoArB/bArXSeoHM7g0
	 yLAl+PClfMLksBfZIOtaR0GqV/S58bQ3TkcPt1UELhc93ITjvhIwAMi8cfl45JzoZ6zi/
	 lfaG3pgdRTBcHUCLXqH7m2sD/rxfRsm2AOD4BvChkoUl4EyWCN5eqMr+nqDP4sEe4GgH1
	 2jO+TmiP+LTncAlVj2HES+hRn973DpfQQ2JVpZ73pGT3lMERs4XNOQOtdqpuakDfmMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910786;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kQZWArLDwkV4cQqMBuFJS12Qrife1lxtI4q3XF6XZy0=;
	b=gXz9lSGSF/t1uQ8zbeuEyIqPCz3AKQtp6Ke548nI2nUYMDDWn3y7fS/l5vOmeUIQfof2
	 vxB2dWqD8Vk6KelpWSSnT3Fcetm8AHYi1Kj7Dn3AjVfSPdfyL3s0V8WIcqTVlDVyU0VV3
	 i7AIo6xuu35xQmFs1jp3bbLfEPLOxipHjcJxg7Aej2F0SYsQUJAMv992qQQ4omMU8kz2M
	 5w39/X7TG//MtRCK2C2mXLv/+SGJ8JoxJz5A2n8/rVz17xGbzK2xB+PLmOsN65W55ONTm
	 7EKfkPIwvwntymEIxrTvGwTWV20g72Zg3kejF4lNTIPrsCGHrK9oDqe5fhGoyJui3Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=W7amX4uV;
	arc=none smtp.remote-ip=162.62.58.216
Received: from out162-62-58-216.mail.qq.com (out162-62-58-216.mail.qq.com [162.62.58.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B93E606A31A;
	Tue, 22 Dec 2026 03:39:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B93E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=W7amX4uV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797910773; bh=kQZWArLDwkV4cQqMBuFJS12Qrife1lxtI4q3XF6XZy0=;
	h=From:To:Cc:Subject:Date;
	b=W7amX4uVtFSwLfiUOZ7WnL78JxJjokBx+INtvZl0NrrEgs79MbmPNn/rRYeMbPiYJ
	 HeBYDUsnNIeHNW+RAFlFaaGWcmC6LWcgq3a6ZPpR5QE+zVJEIGQraxiRuzG8mxHU6D
	 EK7nScCtjdT6oQRoI/moihGhbEwrueCdauozM2NM=
Received: from tom-RLEFG-XX.. ([219.143.23.94])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 9DEB9A7B; Tue, 22 Dec 2026 11:39:30 +0800
X-QQ-mid: xmsmtpt1797910770tw8iysvl4
Message-ID: <tencent_F43F8E041C383446AEB2666474655F3B7308@qq.com>
X-QQ-XMAILINFO: MRMtjO3A6C9X82nmmRWQt1CC/cMEuHHbi9Jw8oszsScrSZZkZZuIiOZloghFRf
	 +zMhTftq8oXPykmNomCRhAcDbrSjLiyxO85YsTooqunB957Y/kt87qAv+ypEGguFKSsu/TDTZOvU
	 7kSoNhryCXPLeSSkjOJ80ByKGEVDcg9oLCbj+qiUOHjh700cGAin1gYpGwoFV+BqoHUUPhE4rd6f
	 dFPB14Af41d9v3qs1loFd2JN8D8DMXE+CRj3XZRNKx9uJ98tBIgmnNlRwYELiOezvPO3/RDCrCpU
	 T4Rp1fo5cS49kXFEhNy6nQ1ljlEf5ERCADFALWE3CeRhgUz9njIQ5CjGZPURZdM/Ftx8HxqomXxA
	 Qa8sqj4t6EBdS9rmS2+wZ1gplp839JHz4UaDs55M28Oyw0WfvfOOWr1jX6HzhrJxg9HD5Hb/+zQD
	 g5cO9td9cgM3ccnfypofCR6Cj3imCNtT01pBoPXvc+SXaCAI5fIWuEHgQEPffcSzHaL4J4kh61Q7
	 y/j4fV0sAWzeaZUc+vlHSb9DwMgSOO+DXUIWHJuDsRqfxAr1LT7CGwUrEFVPGaTJ/8Cma1Fdc0B7
	 GajXVgnRV/IqSaKirt8I5NRexTXDQWpB9erMolHzUJKGqC8wtda18yCiCKvK4nOKZqbXWxE4hacz
	 RN7RCxQFKSvrWXGpTuNA8CONMu5uR3BVOJSm2zj/XUdDPYW25nvU8P0Im4u3VE7Qt3otq6sn7IPt
	 2IMKgYtGbA/9m5YhWYvELG7A+Qg21EgXgeC0v0dqXQcL9xVU5EQbR18KptLqNu3ENe4ftCaeG+6n
	 O5z42H44zKdd6OToHNIrgPr06dENXGy9qP5/gHg+sXm2VxInRIjzXepWaMQ6VZ8VnVziYUFlYdaz
	 CchqzqPWUGwFvOaY77yv98F5IEAxKXW/6yKtzbdkQrtFNrNtzWxq6mZOfdIphpRxNYs1O4/lkTBm
	 J+g/Xlag/pBKyrOfBYHZBMpXb0IQiZPxthInqWM8XYjFf6jsvqhRbx6cEQl8B5vb0E3SpdRy+ABa
	 qGRoI6vhlJ99EdbxwACe226vV2mII+k00HQAez60nNNEKmNnTZUSSxqlLrRwT8kBo8cO8ehWVqU4
	 yEwv5VOaQAQBhGUvhlKQ697/y/5G4VSZpeECi4bj178K8QjHyCYfgOjxNotw==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Dave Tian <3474749622@qq.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Mark Brown <broonie@kernel.org>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Tian <3474749622@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: ump: Validate group bounds in fill_legacy_mapping()
Date: Tue, 22 Dec 2026 11:36:28 +0800
X-OQ-MSGID: <20261222033628.185354-1-3474749622@qq.com>
X-Mailer: git-send-email 2.34.1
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

In fill_legacy_mapping(), when SNDRV_UMP_EP_INFO_STATIC_BLOCKS is set,
the driver iterates over ump->block_list and computes:

  group_maps |= 1U << (fb->info.first_group + i);

without validating fb->info.first_group and fb->info.num_groups against
SNDRV_UMP_MAX_GROUPS (16). Because these fields can come from untrusted
USB MIDI 2.0 descriptors or UMP Function Block info packets, out-of-range
values can set invalid bits above group 15 in group_maps, and when the
shift exponent reaches 32 or higher (e.g., 162), trigger a UBSAN
shift-out-of-bounds on the 32-bit unsigned int:

  UBSAN: shift-out-of-bounds in sound/core/ump.c:1342:22
  shift exponent 162 is too large for 32-bit type 'unsigned int'
  Call Trace:
   fill_legacy_mapping sound/core/ump.c:1342
   snd_ump_attach_legacy_rawmidi sound/core/ump.c:1410
   attach_legacy_rawmidi sound/usb/midi2.c:936
   snd_usb_midi_v2_create sound/usb/midi2.c:1173
   usb_audio_probe sound/usb/card.c:1073

Skip invalid blocks with a bounds check against SNDRV_UMP_MAX_GROUPS
before shifting, so remaining valid blocks in ump->block_list can still
be mapped.

Tested in a QEMU x86_64 guest on 7.4.0-rc7-next-20261217 using a
Syzkaller C reproducer across 10 independent VM boots (up to 5 rounds
per boot): the unpatched kernel hit the UBSAN shift-out-of-bounds in
10/10 boots, while the patched kernel completed 10/10 boots (50/50
rounds) without any UBSAN or kernel warnings. Not tested on real
hardware.

Fixes: b2bcbd031d34 ("ALSA: ump: Don't create unused substreams for static blocks")
Cc: stable@vger.kernel.org
Signed-off-by: Dave Tian <3474749622@qq.com>
---
 sound/core/ump.c | 3 +++
 1 file changed, 3 insertions(+)

This issue was found via Intel PT coverage-guided Syzkaller fuzzing.
The fix and this changelog were drafted with an AI coding assistant; I
reviewed the analysis and code change and verified the fix in QEMU
before sending.

The Syzkaller reproducer used for the verification above is not part of
this patch; I can send it if that is useful.

diff --git a/sound/core/ump.c b/sound/core/ump.c
index d5a532208..786572cd2 100644
--- a/sound/core/ump.c
+++ b/sound/core/ump.c
@@ -1338,6 +1338,9 @@ static int fill_legacy_mapping(struct snd_ump_endpoint *ump)
 
 	if (ump->info.flags & SNDRV_UMP_EP_INFO_STATIC_BLOCKS) {
 		list_for_each_entry(fb, &ump->block_list, list) {
+			if (fb->info.first_group + fb->info.num_groups >
+			    SNDRV_UMP_MAX_GROUPS)
+				continue;
 			for (i = 0; i < fb->info.num_groups; i++)
 				group_maps |= 1U << (fb->info.first_group + i);
 		}
-- 
2.34.1

