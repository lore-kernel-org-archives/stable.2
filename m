Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974823;
	b=nCvalqmfrWSQnAQ6LZAe7ciiZjpz9TaoeekZgYNpIylPcVMF3l83CJ2uO0kZN1o5YhTV
	 lRHXNRdUquD3kbMxFAE4QfeCoaIzQZBO4RoX3QC4YT0x9QG5Qi+PLX9fxtXcDJXWHLfRf
	 9yC8vUK1/ssvfwNTCnuRzUyafMtAy4zA6OlAlXvPZsIOXW06VTqsplaz9Uz9n22eJ15BZ
	 LtemtIiL8RlcoEMZG5qaqHulJ9VMvHKP15H0rkpFmjbALnGriQFlcbQC8WWJ0+1eaauAI
	 +SrS1uGZ9zqe6YhaKKwFFuxVXJffnTvztw2/mz53MEln3/nLwY0WmHVtTtYJRHFME4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974823;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=xmUp9pTmVOI6zM6sZle8bBcCL/hBWm44z30fmCrQEaM=;
	b=vLd+tZ63ywzgnUgIW6ncRYHrAdTXojEFGM7Qi+a8aLCKMrA+A7utCuAdXMx3wPKC9YFT
	 VpAdvc6JZJMQmJdDYMemBzBkM3ILSk/xWmeCj+9gfgxdABSBxv2WnZh67DobWdWkTTABL
	 9XF4UGo7gl6T8CXWC9Ms3R/Xvk3dXUV3w9PRHYDPJClMUH8VCTolwyTMG8xLrEDNFKpp4
	 Ev1g8aF/VMjzuaq5Dbi1wjG/oLArE1OFYaESvKRBfQDh71mEmPKyIK89o4hq5EC/bxCBp
	 EQ+OHHSiSVdrXgRwJygG4wszvRcdweTJ1IJMbMLDIV6Rl4Q5HYL/nFcKoCG3gPdLqVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="g4/msgib";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC063606A337;
	Tue, 22 Dec 2026 21:27:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g4/msgib
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97AD01F000E8;
	Tue, 22 Dec 2026 21:27:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797974823;
	bh=xmUp9pTmVOI6zM6sZle8bBcCL/hBWm44z30fmCrQEaM=;
	h=Date:From:To:Cc:Subject:References;
	b=g4/msgibL2Izvbq/dQqve8uueEgFeL4Wfngmz6Vo12JDXMKJWJwV00morQnYFj/Rd
	 vtpZzaNIDG6dCDhpIwsGPOx0FvudJq/bgXKVBZ+BTvxPrKZ/ygU333Z8mrvao6C4w/
	 5pnqtRLHBX87zNIxzqTLTV2H0h51p9KlvyHk2IXhRklAoc4usjH5RnIx2Y/5LBrgD0
	 v3nY+VHSXAOD+VbGZuCRWY9CUwuVMEEq7OqB9sxJ7VJa/ZHW2ja2VLL/9WlH+b91xE
	 QFrh8hc2MR1gTy/iKQGJuJN0lZMPbOBTz/LiRRXkpYUUjsFu27v9y2t3S9P9sI9ozM
	 hgl/lrBjrYPhg==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xg7Nu-00000008DIZ-3aQ5;
	Tue, 22 Dec 2026 16:27:02 -0500
Message-ID: <20261222212702.664414778@kernel.org>
User-Agent: quilt/0.69
Date: Tue, 22 Dec 2026 16:20:42 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: "John Warthog9 Hawley" <warthog9@kernel.org>,
 stable@vger.kernel.org,
 Steven Rostedt <skippy-the-bot@goodmis.org>
Subject: [PATCH 5/5] [PATCH 5/5] ktest: Do not replace the .config of an unconfigured
 build directory
References: <20261222212037.838167876@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8

get_version() runs "make allnoconfig" when "make kernelrelease" prints
nothing, which it does whenever the build directory has not been
configured yet (no include/config/auto.conf), not only when it is empty.
Options are evaluated at the start of each test, before the build, so a
${KERNEL_VERSION} in any option gets there with a .config that has not
been through olddefconfig yet, and allnoconfig replaces it. With
BUILD_TYPE = oldconfig, that .config was the one to build: the test
builds an allnoconfig kernel instead, and reports success.

A defconfig .config left in OUTPUT_DIR for BUILD_TYPE = oldconfig, with
TEST_NAME = gv-${KERNEL_VERSION}, came out of the build without
CONFIG_NET.

Run olddefconfig on the .config that is there, as the build does first
anyway, and only make an allnoconfig one when there is none. Check for
it with $outputdir: $output_config is set only after the options are
evaluated.

Cc: stable@vger.kernel.org
Fixes: a4e17a8f239a ("ktest.pl: Check kernelrelease return in get_version")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Steven Rostedt <skippy-the-bot@goodmis.org>
---
 tools/testing/ktest/ktest.pl | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/tools/testing/ktest/ktest.pl b/tools/testing/ktest/ktest.pl
index 6f4933d..c1213fd 100755
--- a/tools/testing/ktest/ktest.pl
+++ b/tools/testing/ktest/ktest.pl
@@ -2517,7 +2517,14 @@ sub get_version {
     doprint "$make kernelrelease ... ";
     $version = `$make -s kernelrelease | tail -1`;
     if (!length($version)) {
-	run_command "$make allnoconfig" or return 0;
+	# The build directory is not configured yet. Configure the .config
+	# that is there (replacing it would build a different kernel than
+	# the one asked for), and only make one if there is none.
+	if (-f "$outputdir/.config") {
+	    run_command "$make olddefconfig" or return 0;
+	} else {
+	    run_command "$make allnoconfig" or return 0;
+	}
 	doprint "$make kernelrelease ... ";
 	$version = `$make -s kernelrelease | tail -1`;
     }
-- 
2.56.0
