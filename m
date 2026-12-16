Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420695;
	b=sZEkYpm6pn05ErTLeYGFXPx1zwanJBw6lWSOzmPku9A+tyPV7zGBcEZvPqC6fwG3sYd0
	 KrSuzV29f2WNmcX80tHazgrAQSP5aYFZ7QnRt+NgCXikDRGwrzKp0MrcmcW1xgWhaARYx
	 3pFxyh57EGAfcWJltbRpguK2cxqViKBWZnFy2FiSfG+M9t/ArwjWR2tnBi70xU9U4lTGv
	 ys/azo0v94UCQ0cdXwarK8rXjbFDWQZkv+Qs0Mk0hh3TAyVFBVQs/oSZjeCSZ0u8pSnGb
	 n3untL4RA+p6XJixLj23SNy896XTbAJMimNoVkM/P79yEuopibp+u98OHtA8Ghp7Q+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420695;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PM5diNOOEuT9oV0RCVOHf/zYemLfhqTDREvDP/FPQOY=;
	b=OEic8YkkqE5rNm84JUmnuJ14BoCmfG94uIMOh8KkVelQzsaQGRFUBSPpoZTdwaYgssLJ
	 Id3GCLShjliiqAWLeOmVOYFyve88sb55Bq9nHouRxu8aV3peTYmvo2vTjQu/L3mBvVxSk
	 UDMY6AA8+ebwCekCtzJLyt/wflyljHe8LVAD3WNVG15gEW3S6q+kwgMuKffEUBR4GaaDY
	 hAY8Wvyfwxn28BG1aUZ7Ln7JmeKZaoIT1yC5L5X6sa9DJZDieSOV/11zjvgVLJ4nm6W2K
	 qbLkMoD2E9Ut8fWqAPNxNeq8K1jzD72wQo25cyeS6ICltRJsEfz6Asu9142BkXkf+xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DqJ7d7Lh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F5E4606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:31:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DqJ7d7Lh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2A901F01562;
	Wed, 16 Dec 2026 11:31:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420695;
	bh=PM5diNOOEuT9oV0RCVOHf/zYemLfhqTDREvDP/FPQOY=;
	h=Subject:To:Cc:From:Date;
	b=DqJ7d7Lhkz3TXi8UJX5I9FF8QZaTm32fJ/DEbStBKJ/dc1M66oBWkqfn0W7hWeaOD
	 OJi+WbqJXYTu3CXBrBuX756a43I2QO9vvSxR7iCiotrNwGMqWWLgTNzdsJ/+5aQ7IX
	 TmxTlGnPmh0Wrz1ORkYYpArc5rCbcPWrGbst2JU0=
Subject: FAILED: patch "[PATCH] perf: Avoid 32-bit truncation of pgoff_start in" failed to apply to 6.6-stable tree
To: 1045704958@qq.com,peterz@infradead.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:53:13 +0100
Message-ID: <2026121612-progress-amused-167b@gregkh>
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
git cherry-pick -x c9ff120c9d6f2f38b029552bb24bd9d8158766bf
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121612-progress-amused-167b@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From c9ff120c9d6f2f38b029552bb24bd9d8158766bf Mon Sep 17 00:00:00 2001
From: Jingyi Sun <1045704958@qq.com>
Date: Wed, 9 Dec 2026 20:56:28 +0800
Subject: [PATCH] perf: Avoid 32-bit truncation of pgoff_start in
 perf_mmap_aux()

In perf_mmap_aux(), `pgoff_start` is a pgoff_t (32-bit unsigned long on
32-bit architectures), while `aux_offset` is a 64-bit u64 read from
rb->user_page->aux_offset:

    if (aux_offset != pgoff_start << PAGE_SHIFT)
        return -EINVAL;

On 32-bit kernels, mmap2() accepts a 32-bit page offset (up to 16 TiB
with 4 KiB pages), so `pgoff_start << PAGE_SHIFT` truncates the upper
PAGE_SHIFT bits before promoting to u64. As a result:

1. A valid AUX mapping with aux_offset >= 4 GiB matching vma->vm_pgoff
   is falsely rejected with -EINVAL.
2. A mismatched mapping whose vma->vm_pgoff has non-zero upper bits
   (e.g., pgoff_start = 0x100002 with aux_offset = 0x2000) wraps to
   0x2000 and bypasses the offset check.

Observed on QEMU ARM32 (multi_v7) with vma->vm_pgoff = 0x100002:
perf_mmap_aux() returned -EINVAL for aux_offset = 0x100002000 and
returned 0 for mismatched aux_offset = 0x2000. With the u64 cast,
ARM32 returns 0 and -EINVAL respectively, matching ARM64.

Cast `pgoff_start` to u64 before shifting by PAGE_SHIFT.

Fixes: 45bfb2e50471 ("perf: Add AUX area to ring buffer for raw data streams")
Signed-off-by: Jingyi Sun <1045704958@qq.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/tencent_40A131780634A296AB532F77305DD80A5B07@qq.com

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 365fe0e38ae4..0adb02fb7edd 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -7418,7 +7418,7 @@ static int perf_mmap_aux(struct vm_area_struct *vma, struct perf_event *event,
 	if (aux_offset < perf_data_size(rb) + PAGE_SIZE)
 		return -EINVAL;
 
-	if (aux_offset != pgoff_start << PAGE_SHIFT)
+	if (aux_offset != (u64)pgoff_start << PAGE_SHIFT)
 		return -EINVAL;
 
 	/* already mapped with a different offset */

