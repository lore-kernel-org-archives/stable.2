Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340388;
	b=NuxJsLvShjFYldTElCzTvjEYceyKWHG+szXklq4SCi1It1DlU26UZ5VkkT8xVwYZo97Q
	 0V6Kw0btbKDispO/X8DZtwXzraFQaqbSxwaYXDWlMJVVC/Ic5qT439/+exOeENAoyXO4Z
	 1Ubxrzldm9l6ueKG2JLCJIdYbpfQd8MxDhEwvovsEXh2gy8I1+bfwbTE+g5Yj/S6tBZJx
	 P5eoUT3F1b6IjGLQ62d8zCwpaQVwGVWROp4UJC/mHkfzPmVC4BZyfFq0H6x1dS9nM2H+l
	 86LEDLmAcsDdebD3vR2j5cph/gZed6sDYc6rBqAXh5/PZw/WqxxSkSXoHUg9DKOFNtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340388;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1VST6JVdkXh13r2WxjJwzPp7AzbWduFnk3dAhEFQ5pM=;
	b=C8Dfa+f0x7n9GmXnhLpyYNV+k1KK/djwlrX5lsOMSv+j6aH8QbgZ8xL0XHJWKMYm73Dm
	 seZbQKZWnmNTaTIkI75YM42ZKUa4v7Xj6E5T7gIGMwgommP4l8eOy8I1T9KikdERDiAja
	 eFNP4d29m2VO1RLGqROKaMVSSQVVd6uQzhgaVP9C0tHpWQjNnmwyVDw35h4zP6IZ487ir
	 W4QZnzvdQBwCImah9J0xSdZXIDwDsaVzW+gaVQmJRkSjJ3QeMxAAHXOWgOd0WbZ1xSovK
	 1yDMS9o0W20Y2MKHeXmVAIR0uBHUjhxJmla4CQkgQ2G/VrS3Aakl5zj7CBNH9a4cD6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K6QnoKPM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55A77606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:13:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K6QnoKPM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FD531F00936;
	Tue, 15 Dec 2026 13:13:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340387;
	bh=1VST6JVdkXh13r2WxjJwzPp7AzbWduFnk3dAhEFQ5pM=;
	h=Subject:To:Cc:From:Date;
	b=K6QnoKPMRp1T65WDeS67KGlNqWBghgpCIpx7SLavGTjSlEUH4iaZ/lgyiSzF5iw/J
	 VBwLh9xwd+3lTC2q06ju6gLtO3sPSo0qpimJb3bTF8jEMPDNDVXcXLlTbhmMUoSlY0
	 hbIPYTsHaRNfsx8Kgib0iNvSWNk2ofly6u5wPVeE=
Subject: FAILED: patch "[PATCH] rust: bindgen: Preserve sched_statistics alignment" failed to apply to 6.12-stable tree
To: peder.bergan@gmail.com,jules@les-mercier.fr,ojeda@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:05:01 +0100
Message-ID: <2026121501-aluminum-dividend-e410@gregkh>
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
git cherry-pick -x db75368a8696a63ba83b56ad8420f1e2fe3b32a3
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121501-aluminum-dividend-e410@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From db75368a8696a63ba83b56ad8420f1e2fe3b32a3 Mon Sep 17 00:00:00 2001
From: Peder Bergan <peder.bergan@gmail.com>
Date: Mon, 23 Nov 2026 17:43:32 +0100
Subject: [PATCH] rust: bindgen: Preserve sched_statistics alignment

With CONFIG_SCHEDSTATS disabled, struct sched_statistics is empty but
still cache-line aligned. Bindgen omits the alignment of the empty
type. Bindgen 0.73.2 also stopped forcing padding before over-aligned
fields, so fields following stats can be misplaced in the generated
task_struct. On the reported arm64 build, Rust Binder reads the wrong
pointer via CurrentTask::mm() and rejects mmap() with -EINVAL.

Make sched_statistics opaque so bindgen uses the C size and alignment.
Rust has no callers that access the fields of this type.

Reported-by: Jules Mercier <jules@les-mercier.fr>
Closes: https://github.com/Rust-for-Linux/linux/issues/1269
Link: https://github.com/rust-lang/rust-bindgen/issues/3549
Tested-by: Jules Mercier <jules@les-mercier.fr>
Cc: stable@vger.kernel.org # 6.12.x (Rust is pinned in older LTSs)
Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
Link: https://patch.msgid.link/20261123-fix-schedstats-bindgen-layout-v3-1-ef7e83c32b42@gmail.com
Signed-off-by: Miguel Ojeda <ojeda@kernel.org>

diff --git a/rust/bindgen_parameters b/rust/bindgen_parameters
index 5bab3cf06336..ef9379312fce 100644
--- a/rust/bindgen_parameters
+++ b/rust/bindgen_parameters
@@ -26,6 +26,12 @@
 # warning. We don't need to peek into it anyway.
 --opaque-type spinlock
 
+# Bindgen omits the alignment of empty structs. Bindgen 0.73.2 also stopped
+# forcing padding before over-aligned fields, so following fields can be
+# misplaced. Making the types below opaque preserves their C alignment.
+# https://github.com/rust-lang/rust-bindgen/issues/3549
+--opaque-type sched_statistics
+
 # enums that appear in indirect function calls should specify a cfi type
 --newtype-enum fwctl_rpc_scope
 --with-attribute-custom-enum=fwctl_rpc_scope='#[cfi_encoding="15fwctl_rpc_scope"]'

