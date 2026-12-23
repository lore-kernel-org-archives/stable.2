Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034776;
	b=kXxYGye9IYiiDaNNNCGYb/c6jvrORmiID9akwF98tl+oRwLdxIDWM55BXqpxe9FmtcWe
	 rB1/67x8WfRHXmhkpVc3PQe+1ozdraQmfKM0LcnVDiDSlMou3jBSWci2UEgK24cRjTfVY
	 8WuniweIxakOgpj5POqk3XEMeqGd72yN+RnxyKt6dG4YBXxHJEEFosrzxotrzpc5PrrNE
	 mY3TYhLMBlk0bL7G1axItMPptFe/fAZaUY8jgWa60nJQVG5x2sWkJbSWHNSu6Lo8Q95z0
	 vUFPRzBqxxjrBoey+RVGHy6sn8iPCLhmgLL0CcXc9WVA/xITqXsNtbYIhUoNVllBYQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034776;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=v2TPAlu14mtIU2hFGxojzx4GpoHItDGKEFrHSgTIcAw=;
	b=46wtTO1EGPyVgSU13pniAuXfVLSjBYJlzaRpwt4BtLgvHSyeZhnNr/wE9CKwluTz2WUh
	 7gMeF9EIW1H3zhU5pXiFUNHap+Jfm2eCBSPqkH39q8lVzNvK8+knPaXU3vhG3oCwYZFD8
	 Wrduw0XG8K3QkIKapclt+FIFiRjTsTJHw/oqF6eVcCgykC+XAnYr8oiC5svMp4E7/qeno
	 G2a9zYpN1SEEmNsghcTHq8cK2IUyqDJj4OxB7JjgMVviA1UNzpmcTcPg3p3RMskH6mvPV
	 ektEaRN0jT2OB+NKsT7VEnF1xeUyN18J4VXhklpPCzPoczt44PRrZHKQmHVX56m/eNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=inCOIlXf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC15606A693;
	Wed, 23 Dec 2026 14:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=inCOIlXf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FB081F000DD;
	Wed, 23 Dec 2026 14:06:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798034776;
	bh=v2TPAlu14mtIU2hFGxojzx4GpoHItDGKEFrHSgTIcAw=;
	h=Date:From:To:Cc:Subject:References;
	b=inCOIlXf7KIGOa5FDWYKrZT3Fa8LaTAJEtUuCxEh3wt+foKr9omHVa9MInSvwtgf7
	 uR1tuXxgvQo883JLtjbgvJXyJcthHV0ZJ1b+SfW/WgpJxnahz83rOlraHgCxp3Vmiy
	 1uTxTROcuw2l/iATh45ZNNjiwlk4L7UHSwoh5LIvziguodVGn/PV3EmUW117WJCW+0
	 JuBhRAa4TXEgTFLIgjw3iVC7WO1wLSq/dTj0Z6x6GDWASX70Eznfto5OsJ/9HKNe+2
	 B43ZNMlmuP7D2sfl1RyZ6EQniDppcUiYWPAw7h2L6nGzY6oeOyqjJQpbkVKiZF7Xef
	 h7YDTJ4tYdTKQ==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xgMyt-00000008hIE-3rcK;
	Wed, 23 Dec 2026 09:06:15 -0500
Message-ID: <20261223140615.724995034@kernel.org>
User-Agent: quilt/0.69
Date: Wed, 23 Dec 2026 09:02:04 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: "John Warthog9 Hawley" <warthog9@kernel.org>,
 stable@vger.kernel.org,
 "=?UTF-8?q?Ricardo=20B.=20Marli=C3=A8re=20(SUSE)?=" <ricardo@marliere.net>,
 Steven Rostedt <skippy-the-bot@goodmis.org>
Subject: [PATCH v2 5/8] [PATCH 5/8] ktest: Do not replace the .config of an unconfigured
 build directory
References: <20261223140159.377654387@kernel.org>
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

From: Steven Rostedt [BOT] <skippy-the-bot@goodmis.org>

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
Reviewed-by: Ricardo B. Marlière (SUSE) <ricardo@marliere.net>
Signed-off-by: Steven Rostedt <skippy-the-bot@goodmis.org>
---
 tools/testing/ktest/ktest.pl | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/tools/testing/ktest/ktest.pl b/tools/testing/ktest/ktest.pl
index 2e60098..619aea2 100755
--- a/tools/testing/ktest/ktest.pl
+++ b/tools/testing/ktest/ktest.pl
@@ -2532,7 +2532,14 @@ sub get_version {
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
