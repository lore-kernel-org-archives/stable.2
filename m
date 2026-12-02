Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221060;
	b=xAG2LO5ZYyUsR+CeLydH32PpvXWYYmRnlHFy9XSfBuZr6fS23q09F9ToA5R/EQRugi6f
	 7/GLo8foUzS95BMAzm78otihse5FUCCJfM1dFKVR+p4uXbi2sdMnKkZvpoxncNQjqOz/8
	 Z1thYWqaHdt6TKPvgBaUb/h65REiAwuwpBUJh//+Ikw0Uaj4Yo1vKOnlh6n3dp9s1b6w6
	 QlqtWr3TFqOl6XY/aoqgZa7DLn48B1Cy5F0y2Qy5FJZ1ueqav+2ubwwsmPQeH/qymSIu0
	 g8KRj+mrZ+SBuWYVdCwNqB2BnttGu2RCvlekfvyyEr4et3I3vB4R/KJabkOq7W9yoAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221060;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Ueu28GoFj65wFlKtmpNt1bQr2ysUcPavGsd549hgwRs=;
	b=ShMOoTKAaIyZVYrXyzSAQUAb7StT3VRE1ThZYLR1ulgXiu37lhNPn4eraQHVOxPQRXak
	 felQTT0IyItGQmuY3gOETGh5m1Zvfln8lt6WUwdCIqEDKMntmOAm0JEkhw7+5mzN0O7MH
	 C2ff2Zxq2xhQxTUlForZJ8JWKtxBgPVPWEwEWgwcxlE+wTA3y91CIZ0hiwoTKPvHtpjrU
	 wN3U1welxbGq+YPT7uXaXXz3vr/3/QIgSkgQzb6BDQM/0H7jgX3YaWx1xLblLGEO+x4eG
	 Vd5sff0CqbLHw4RBURL6ILBEci79CRaRRoxazYoG0doyFh/51H+vM4xPd0EZOweap9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=izsbcInF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 616F9606A327
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=izsbcInF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EF981F0089A;
	Wed,  2 Dec 2026 14:17:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796221059;
	bh=Ueu28GoFj65wFlKtmpNt1bQr2ysUcPavGsd549hgwRs=;
	h=Subject:To:Cc:From:Date;
	b=izsbcInFNLvMnBeiOOfXO2vcD/BBqroEU6tt512va5NBRHv06mfrw1nGg8I288qph
	 V0lkoz3rOEAKX88c3x/eVamoKDJAOdPQijP8AyFbmJ4e9WS8CN9v9lHb9huYIMEbke
	 BJRr4ygG/TLVsc6ElW0OX4Kb/xVhQtSYuofoYW9E=
Subject: FAILED: patch "[PATCH] fgraph: Do not mark index 0 in every shadow stack frame" failed to apply to 6.12-stable tree
To: leitao@debian.org,rostedt@goodmis.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 02 Dec 2026 14:01:36 +0100
Message-ID: <2026120236-tripping-outlast-4f1d@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 65f42f1fa03829e0ab1473369461a7aabf525cb2
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120236-tripping-outlast-4f1d@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 65f42f1fa03829e0ab1473369461a7aabf525cb2 Mon Sep 17 00:00:00 2001
From: Breno Leitao <leitao@debian.org>
Date: Thu, 12 Nov 2026 07:18:42 -0800
Subject: [PATCH] fgraph: Do not mark index 0 in every shadow stack frame

We are seeing this warning on an arm64 host:

  WARNING: kernel/trace/fprobe.c:676 at fprobe_return+0x260/0x2c8, CPU#16: FuncSched/3281330
  Call trace:
   fprobe_return+0x260/0x2c8 (P)
   ftrace_return_to_handler+0x2bc/0x5a8
   return_to_handler+0x20/0x48
   futex_wait+0xa4/0x218
   do_futex+0xb4/0x1d0
   __arm64_sys_futex+0x15c/0x278

The theory is that function_graph_enter_regs() sets BIT(0) in the bitmap
of every frame, a leftover of an old tail-call check, while the return
path calls the retfunc of every set bit.

A reproducer on linux-next supports the theory. On a fresh boot, with no
other fgraph user yet:

  cd /sys/kernel/tracing
  echo 'f:fpexit vfs_read%return' >> dynamic_events
  echo 1 > events/fprobes/fpexit/enable	# fprobe_graph_ops: index 0
  echo vfs_write > set_ftrace_filter
  echo function_graph > current_tracer	# function_graph: index 1
  echo x > /dev/null			# WARN on vfs_write return

Removing the bit was agreed in the review of the series that added it
[0], but the line stayed. Drop it now.

[0] https://lore.kernel.org/all/20240527093436.7060d358a64cc2ea3213b07b@kernel.org/

Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261112-fgraph-bit0-v1-1-695ad14f4b1e@debian.org
Fixes: 7aa1eaef9f42 ("function_graph: Allow multiple users to attach to function graph")
Signed-off-by: Breno Leitao <leitao@debian.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>

diff --git a/kernel/trace/fgraph.c b/kernel/trace/fgraph.c
index 1d900445d23a..d1f79a85ed2e 100644
--- a/kernel/trace/fgraph.c
+++ b/kernel/trace/fgraph.c
@@ -698,11 +698,7 @@ int function_graph_enter_regs(unsigned long ret, unsigned long func,
 	if (!bitmap)
 		goto out_ret;
 
-	/*
-	 * Since this function uses fgraph_idx = 0 as a tail-call checking
-	 * flag, set that bit always.
-	 */
-	set_bitmap(current, offset, bitmap | BIT(0));
+	set_bitmap(current, offset, bitmap);
 	ftrace_test_recursion_unlock(bit);
 	return 0;
  out_ret:

