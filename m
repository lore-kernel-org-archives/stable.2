Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798687168;
	b=On55JtJFX4N6kjA29g9IQVfs6waYIakSZKNETYW5X5kx0OIPmoxm2tVC3dkNwoL9et/x
	 X2ToGyAA2u/39LboodS8C/iSXBBakS1C8EYMvG8Fi6UaGHupboNygEEyi5l1giIjxCV57
	 6kI8I3QtB15yd9xQk2M7oappiHXmoLNSLV/CTR0jrMSa2Tm83OFxYxsn0djM7i+KOWy4o
	 yQAiyGHsSJu0kYkV8jLJjEoNzXAgm1pyzCbqDvGh2JIcdKrwydHCtBuU8i9XEl/yVw1W6
	 sYRJd6Sakv1OHltjDs5lsDgjhfdsZxcm2oCAL9ju/kxVzzVd8n0ZoPSaloX9yQX11mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687168;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=n3m/ZdFi/ib+swjZD1e49FRkI/sOJjszKdtQDvJOqeQ=;
	b=cs6c1K0UTHYT1xVoDRR36zAE351OqlYqDCv0WfMOl7fKZaTusiET6dq7oW88c2McGt5F
	 AWctyhvmMFT3KW0LbZLDG661kPJSR3jcu4mCO4NbBnMtfENiOVM8ieoWv/Y81u5vILX9C
	 1gwCbpUOCKCq3Je8ZUFovyRtTxLVCuJb3w8jz41Whq4lwdEbuEfQxb4/dPbyHtPDT2tVZ
	 AQ7aURkcycZTPZbgfX090z8gKQhPWPGhsAq4aj5PLhlWeYGdAhj5IZthba6U1E3wcpSKy
	 VTAPE6w3vBK2Z3YhTD/m4AEeS60T1eIW7pDvhockDHufp4eOrXMGjJ1NX0oeaRRz0Vw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ae8hWi9M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56468606A31F;
	Thu, 31 Dec 2026 03:19:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ae8hWi9M
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798687168;
	b=ZrYkamLDgVWLf8PQ308D1SfaK5V1aRbrDrLTB2FLViS+yyUZVr0nOEsSs3nh8IoskIta
	 wsToem1sC8SYpp46t24hYkro4dtlempzpcSpHgdIbGXdT6bSvryNyUw00rP2jgXHWkylx
	 /vtCRh93Hx+h5Ca4h/l5N+yAV+VuUwpNWXGpR9aoJY/9h7Au6Vz5+vzzoNB8FJaq5vfkz
	 vYpb7+2xiF8CN6XLlj05zIg3ru0vRniILL4ersQY2CZ5Q5ABvzBEdQRi+/FwdjJHYe89Y
	 s/i0cej/xiNHZWuF2tbZW+Wv4pLoOmUbJOwGnfTJ4ZdOjBJ9cyhZ1i56DVuKc+yqihg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798687168;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=n3m/ZdFi/ib+swjZD1e49FRkI/sOJjszKdtQDvJOqeQ=;
	b=j6I7XJ5DkrYWDBmZH6KH2/9uRWexfpGYYHQncenjXHKTpOVolQKr6rT/6uIyechrELnk
	 GJDNW0aDrrPc3m+eEwIp3UhGIk4QqCrAw7pA32JvDu5CzJ11qFA2bn5aec1n8hXiEfu9L
	 Zl4CgPhxLFYlegUx0hT5CHhells7XO47aXbOpZqhTtnpbYoakMTm0f4ySxCFO9mhuM/b/
	 jBdez52LhyB+r/dY+q9lOebmPlF4bHdt+5Amfm3ENQMEcNkLmMjip5IOZA7Ne12YQiNgk
	 zLvSmBnXMD0ygT2oZdbHL4ly83Okss+kTDgy+P+V97Zqn5fRP7b6zcv6fS+ysgmi7mA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 77D8A1F000DB;
	Thu, 31 Dec 2026 03:19:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798687167;
	bh=n3m/ZdFi/ib+swjZD1e49FRkI/sOJjszKdtQDvJOqeQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ae8hWi9Mze7fvsQN6PlDA+C8ghfIZzuRYbDit/zFXeiYO7MsVkM7oeXVUergeBVNV
	 BM758EVRyi4JzzsPZ1roEb8ajraPgA9Q/jkwjzy56CtWq7aH4KqWreo98MNlt+q35G
	 gjJydMariPE49M0J6hdbRefB17qIoE7FBlJDU+QYi/7Q2ShxW21OJkxdkAVceKDgbI
	 Dz9KpsdhIXBua+0qijXJuLF1Ps+GKL3XP4z3KyKa6DI46lPCbT6NPYhZFIe9t6JXfR
	 VdFyp3OA6jEFLHyf/Dk2KC8gqN1Zd6Mgm2fsxJUQYEhfg928eckKW+kWVEG4pirQgu
	 Q8i3hRUgb3vQQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C8E2D58D2B;
	Thu, 31 Dec 2026 03:19:26 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Wed, 30 Dec 2026 21:19:27 -0600
Subject: [PATCH] ALSA: usx2y: Check p4out_sent from the shared memory for
 negative values
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-kbug-v161-v1-1-ebaac5f27801@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAL7JNWsC/yXM0QpAMBSA4VfRubZyRsKryMVmxxwKbUhp7264/
 Orvv8GTY/LQJDc4OtnzukRgmkA/qsWSYBMNMpMlyjwTsz6sOLFEUaDRqlZkcqwg9pujga/v1Xa
 //aEn6vd3ACE8Mf/N9G0AAAA=
X-Change-ID: 20261230-kbug-v161-41dba9aed318
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, stable@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798687166; l=2093;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=zwmU8czOGR/K73JSW1Jrn1MAVxioZHQFXFKKkTvD8W0=;
 b=CHuYAjLNqmWlRxuhrH5wWNwMfGCc3hWvA01A+Micu1LgGIZUAk5EzBp0KZ45WSlYwcCflUezj
 l3ooaVaXvLDAXvEuEX5mGz1F+lfXFzQgM8r9TpQqelhA8KOqDZ7LuC7
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

i_usx2y_in04_int() reads the p4out ring index from p4out_sent, which
user space maps writable, but bounds it only from above. A negative
value indexes before the p4out array, leaking kernel memory to the
device or oopsing.

Read p4out_sent once and clamp a negative index to 0, as already done
for ctl_snapshot_last.

Found by a formal verification tool (CN) and AI-assisted code review.

Fixes: 1da177e4c3f41 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code),
then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  sound/usb/usx2y/usbusx2y.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
- Tested under KASAN in QEMU with an emulated US-428. Without the patch,
  a negative p4out_sent written through the mmapped control page makes
  i_usx2y_in04_int() read before the p4out array: KASAN reports an
  out-of-bounds read, unrelated kernel memory is sent to the device, and
  a large negative value page-faults. With the patch the index is clamped
  to 0 and no report occurs.
---
 sound/usb/usx2y/usbusx2y.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/usb/usx2y/usbusx2y.c b/sound/usb/usx2y/usbusx2y.c
index c33ee037557d..7f15c4954cbc 100644
--- a/sound/usb/usx2y/usbusx2y.c
+++ b/sound/usb/usx2y/usbusx2y.c
@@ -231,8 +231,8 @@ static void i_usx2y_in04_int(struct urb *urb)
 		       us428ctls->p4out_last != us428ctls->p4out_sent) {
 			for (j = 0; j < URBS_ASYNC_SEQ && !err; ++j) {
 				if (!usx2y->as04.urb[j]->status) {
-					send = us428ctls->p4out_sent + 1;
-					if (send >= N_US428_P4OUT_BUFS)
+					send = READ_ONCE(us428ctls->p4out_sent) + 1;
+					if (send >= N_US428_P4OUT_BUFS || send < 0)
 						send = 0;
 
 					p4out = us428ctls->p4out + send;

---
base-commit: e98de5351ed1f153c653cd434b09554201607764
change-id: 20261230-kbug-v161-41dba9aed318

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


