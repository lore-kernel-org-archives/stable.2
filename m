Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420692;
	b=k0ntll0y3q+6VAYAJPVL+qfcn7130KPEe+STVjgZK0zaxj7cs34vv7n7U+I8AfiUFtFy
	 FEr9b+SRNH3bYqQajVzhx5ajheXuaZcSUAbpHialPg+jfksrM0eKaiC9vqCI5UGQO7uS0
	 ETnTUT2h/2aqjQtRtIzRYU027LNyAjFI2VGVf1fw0ZPKOS8MtAq9xnPw5+eqD8d4IN87A
	 4INUafdEpQQilJBH6Dx/5/+y0mTrNKbEb/k+Emc4Hn1zlN0Pz8/tsH0Xy/kTE2fwf7vgz
	 Sl4xGT9lsKsYvoCxm8A4MpUgFFu2C9ohsCvSW+inTcbRz/l6nQAqZg/0ubMiPvmumaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420692;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lUsTh4pye4KysRgi9pjSYMS5V8+mcdotjTCO0G5nZjs=;
	b=3DtkB8jdJ0iKmSlioVv4XaMT2Z29o2W9Di+IMCrent23xjHnDkz0fPjJyxU3Jq/m+3jD
	 03vDLMX8sFNO+J5266kOTzRMxnEACLEydER8UJAaO93SoJTt1vbxmKpP3ylvmrurqYJ/U
	 zNQFm5cLPX/74evZNJWu3QyvWlzmjfQq7NkWTv0b8wTlHGa6o3ChmK3I3UPTXQQ8nhkWT
	 iG2xrMBKoduiQh4VrJOBMFuvdjeeusSyZ58TUj9LhV6IIozIS/5FY84R3peqOyb0b2v7t
	 gsnNFJ8fPZtyo//0UDiWxdJMIAwoDtFu4FylB3z3s0l74lMww2/kd4pmd9VjGxx/H5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CetgHus8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A91C7606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CetgHus8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1E831F01562;
	Wed, 16 Dec 2026 11:31:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420692;
	bh=lUsTh4pye4KysRgi9pjSYMS5V8+mcdotjTCO0G5nZjs=;
	h=Subject:To:Cc:From:Date;
	b=CetgHus8hU5+vHA8skbmHvq9odld1+063OZg1VYyrunI7ijGS6YanmFikdpYRP4sE
	 8lSnrCGSMbCkST02SlDwhyfkLYKe3yPh3b8F+s76i/FvCG2BmjWOnzLDUWSPX+b2td
	 +mqHaott7Jn+CvWFYharvkfWT0OYPo+mxsquYc3M=
Subject: FAILED: patch "[PATCH] perf: Avoid 32-bit truncation of pgoff_start in" failed to apply to 6.1-stable tree
To: 1045704958@qq.com,peterz@infradead.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:53:13 +0100
Message-ID: <2026121613-timing-jujitsu-5c60@gregkh>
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
git cherry-pick -x c9ff120c9d6f2f38b029552bb24bd9d8158766bf
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121613-timing-jujitsu-5c60@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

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

