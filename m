Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.154.239.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654121;
	b=TtpfC4G4G8r6sngoWM7oeXRaN+IQYacJznV2s/hJirF0qm070DRUXQU0O6fdhkUA9Eo5
	 5Gbp3mtEcvdkpDY5V6C8IxIIWBgB5hex4OeygZZtR92ECy55F9car5tf3Wd/68tjgwWI2
	 wtr4XgQzxhJjwvmF5CBMkn4Wvdqh9TpUJCWAlbH90mWFKwb2D+cal3YSQe/S9BCrHzY12
	 4K1eFx7YZMsq1nFSQVcS3fq1+YZxGlCoc5ytk1njVhzCZDwiEqB9J7v24k+xKmqG2oRMj
	 ulVGgf5tpRrYr5wXIiXA3DFeRa3t1XI1xkHVFKvEaXt06kIuj4NjoAi87Ka+hgQ0qvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654121;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=D7zyblIRQGZ+aUeUWwY9bQwYm7rk3NOTcxKwydHWukI=;
	b=iFceY9lmha2RTukRc1ITYUr/AwEi/EqoNTq5TJeYl6Z4qYcMrySsm+FYpckwwbgrRKkY
	 ++Dl6PGA20kyWyfh6htAWGau6TZoBGQDuWl21/Al6EkcVsxkIe8m/EcLlBo4v7c1F6KIg
	 yK6YmhBr4fgQ4KudPW9YfFKtsG5oWUasLjZ0XoTNdAFdIbbYdPa/Qs6TiVtojEru1zlbe
	 4u5hmgOc54+/rPnz2rPxbPzz4F8cTen028B05c2lV1lX7UXPeFLu4lp+1ii+aWXrkdI9r
	 y6WGTciMUug5C6mju1J4ejR8kxsJl1H1ZOUd030LpZbEhY8ybRG5GEuGdyuGWV3gbmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex-team.ru;
	spf=pass smtp.mailfrom=yandex-team.ru;
	dkim=pass header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=H+FMDaRk;
	arc=none smtp.remote-ip=178.154.239.200
Received: from forwardcorp1d.mail.yandex.net (forwardcorp1d.mail.yandex.net [178.154.239.200])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60EBB606A31F;
	Wed, 30 Dec 2026 18:08:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60EBB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=H+FMDaRk
Received: from mail-nwsmtp-smtp-corp-main-68 (mail-nwsmtp-smtp-corp-main-68.yp-c.yandex.net)
	by forwardcorp1d.mail.yandex.net (postfix) with ESMTPS id C8C3E80E9C;
	Wed, 30 Dec 2026 21:08:31 +0300 (MSK)
Received: from [127.0.1.1]
	by mail-nwsmtp-smtp-corp-main-68 with ESMTPSA id T8sGxH5UnqM0-FlSDKqQm;
	Wed, 30 Dec 2026 21:08:31 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
	s=default; t=1798654111;
	bh=D7zyblIRQGZ+aUeUWwY9bQwYm7rk3NOTcxKwydHWukI=;
	h=Cc:In-Reply-To:Message-Id:To:Date:References:From:Subject;
	b=H+FMDaRkPNwpVVTRSGzlWKSDVK1uv0Tm87YrqrTlMqT81q5BmJlwE3yvLeDL1Olwl
	 5pP9Il9DBn7naxFnHt4YANOQeV8fxQH6H2/Sjp/3yfEBUmKnF+woPTDds+xi1CbyDf
	 c4HCHSq/z0bs6flaeFlCIvRMEb/J+b/aTRmBz39Q=
Authentication-Results: mail-nwsmtp-smtp-corp-main-68; dkim=pass header.i=@yandex-team.ru
From: Mikhail Rudenko <xyzzy@yandex-team.ru>
Date: Wed, 30 Dec 2026 21:08:19 +0300
Subject: [PATCH 6.12 1/2] selftests: net: lib: Move checks from
 forwarding/lib.sh here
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-b4-stable-6-12-selftests-traceroute-v1-1-356510d8a726@yandex-team.ru>
References: <20261230-b4-stable-6-12-selftests-traceroute-v1-0-356510d8a726@yandex-team.ru>
In-Reply-To: <20261230-b4-stable-6-12-selftests-traceroute-v1-0-356510d8a726@yandex-team.ru>
To: stable@vger.kernel.org
Cc: Petr Machata <petrm@nvidia.com>, Ido Schimmel <idosch@nvidia.com>, 
 netdev@vger.kernel.org, Amit Cohen <amcohen@nvidia.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, Jakub Kicinski <kuba@kernel.org>, 
 Mikhail Rudenko <xyzzy@yandex-team.ru>
X-Mailer: b4 0.15.2

From: Petr Machata <petrm@nvidia.com>

[ Upstream commit af76b4431818cf7a73cf0ec19465ad3b01cdb159 ]

For logging to be useful, something has to set RET and retmsg by calling
ret_set_ksft_status(). There is a suite of functions to that end in
forwarding/lib: check_err, check_fail et.al. Move them to net/lib.sh so
that every net test can use them.

Existing lib.sh users might be using these same names for their functions.
However lib.sh is always sourced near the top of the file (checked), and
whatever new definitions will simply override the ones provided by lib.sh.

Signed-off-by: Petr Machata <petrm@nvidia.com>
Reviewed-by: Amit Cohen <amcohen@nvidia.com>
Acked-by: Shuah Khan <skhan@linuxfoundation.org>
Link: https://patch.msgid.link/f488a00dc85b8e0c1f3c71476b32b21b5189a847.1731589511.git.petrm@nvidia.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>

[6.12: Insert after log_info().]

Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
---
 tools/testing/selftests/net/forwarding/lib.sh | 73 ---------------------------
 tools/testing/selftests/net/lib.sh            | 73 +++++++++++++++++++++++++++
 2 files changed, 73 insertions(+), 73 deletions(-)

diff --git a/tools/testing/selftests/net/forwarding/lib.sh b/tools/testing/selftests/net/forwarding/lib.sh
index c61da12d12e4b..6651fc7f1651d 100644
--- a/tools/testing/selftests/net/forwarding/lib.sh
+++ b/tools/testing/selftests/net/forwarding/lib.sh
@@ -445,79 +445,6 @@ done
 ##############################################################################
 # Helpers
 
-# Whether FAILs should be interpreted as XFAILs. Internal.
-FAIL_TO_XFAIL=
-
-check_err()
-{
-	local err=$1
-	local msg=$2
-
-	if ((err)); then
-		if [[ $FAIL_TO_XFAIL = yes ]]; then
-			ret_set_ksft_status $ksft_xfail "$msg"
-		else
-			ret_set_ksft_status $ksft_fail "$msg"
-		fi
-	fi
-}
-
-check_fail()
-{
-	local err=$1
-	local msg=$2
-
-	check_err $((!err)) "$msg"
-}
-
-check_err_fail()
-{
-	local should_fail=$1; shift
-	local err=$1; shift
-	local what=$1; shift
-
-	if ((should_fail)); then
-		check_fail $err "$what succeeded, but should have failed"
-	else
-		check_err $err "$what failed"
-	fi
-}
-
-xfail()
-{
-	FAIL_TO_XFAIL=yes "$@"
-}
-
-xfail_on_slow()
-{
-	if [[ $KSFT_MACHINE_SLOW = yes ]]; then
-		FAIL_TO_XFAIL=yes "$@"
-	else
-		"$@"
-	fi
-}
-
-omit_on_slow()
-{
-	if [[ $KSFT_MACHINE_SLOW != yes ]]; then
-		"$@"
-	fi
-}
-
-xfail_on_veth()
-{
-	local dev=$1; shift
-	local kind
-
-	kind=$(ip -j -d link show dev $dev |
-			jq -r '.[].linkinfo.info_kind')
-	if [[ $kind = veth ]]; then
-		FAIL_TO_XFAIL=yes "$@"
-	else
-		"$@"
-	fi
-}
-
 not()
 {
 	"$@"
diff --git a/tools/testing/selftests/net/lib.sh b/tools/testing/selftests/net/lib.sh
index 32230e3508b99..6cd6390ce88ae 100644
--- a/tools/testing/selftests/net/lib.sh
+++ b/tools/testing/selftests/net/lib.sh
@@ -369,3 +369,76 @@ log_info()
 
 	echo "INFO: $msg"
 }
+
+# Whether FAILs should be interpreted as XFAILs. Internal.
+FAIL_TO_XFAIL=
+
+check_err()
+{
+	local err=$1
+	local msg=$2
+
+	if ((err)); then
+		if [[ $FAIL_TO_XFAIL = yes ]]; then
+			ret_set_ksft_status $ksft_xfail "$msg"
+		else
+			ret_set_ksft_status $ksft_fail "$msg"
+		fi
+	fi
+}
+
+check_fail()
+{
+	local err=$1
+	local msg=$2
+
+	check_err $((!err)) "$msg"
+}
+
+check_err_fail()
+{
+	local should_fail=$1; shift
+	local err=$1; shift
+	local what=$1; shift
+
+	if ((should_fail)); then
+		check_fail $err "$what succeeded, but should have failed"
+	else
+		check_err $err "$what failed"
+	fi
+}
+
+xfail()
+{
+	FAIL_TO_XFAIL=yes "$@"
+}
+
+xfail_on_slow()
+{
+	if [[ $KSFT_MACHINE_SLOW = yes ]]; then
+		FAIL_TO_XFAIL=yes "$@"
+	else
+		"$@"
+	fi
+}
+
+omit_on_slow()
+{
+	if [[ $KSFT_MACHINE_SLOW != yes ]]; then
+		"$@"
+	fi
+}
+
+xfail_on_veth()
+{
+	local dev=$1; shift
+	local kind
+
+	kind=$(ip -j -d link show dev $dev |
+			jq -r '.[].linkinfo.info_kind')
+	if [[ $kind = veth ]]; then
+		FAIL_TO_XFAIL=yes "$@"
+	else
+		"$@"
+	fi
+}

-- 
2.56.1

