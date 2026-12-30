Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.154.239.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654114;
	b=GVhWX5QHnBRI3T+eys8A/iO6TJlWxcH63eyByaIGXm26vw8RVjRkPOZHo+Cq04DIHK6Y
	 7c54+4H9qRZQskcSqYognHsxpsB5JcZO/1Iuxoedy6PR4+NNpX6TzW8jBOq1JQ5nHsI04
	 Q3T/psHLH3MFAL6kX7ygA5YkI2gnG8b893JCiSRjvSRWo5Occ+eZxOXOUC1TkaffrXO2w
	 mcFdMkYNPiml2A2BksiIJ6V05uWWYKQxgTssemc63DzVUuSTvoql/Nvc9uo0Fxj5F72fU
	 6rP4IUqJiTNxZYZoN+u//WlGhUAUFv1rH7IXQDwaAAbDnCiaLJOKZ9r04/viRcMw1CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654114;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=W38KSm0TnwmBEL15vT0enXDiO0xjKB9nG/R8NcZ5/VA=;
	b=vlBQy4nwtPBvO4v4jDeDrTDBsKGtv71FlxXMY+0kLryEpa2kH3z5jBN5f1lyhZ9fXO3r
	 Jb/PV81Gh3XRK9QK58WL4LVyShfAiUZNFKRCtWhKecyLMtpZW48nX3cyFAp0IQ9gC37TI
	 crzBZgSpqLcEUoyLy0APadBQrSHpiVg/Wl1xWJ3lLBRoGQgPG3UbsduPVdt3lWI5X5hAt
	 GBaPK1G6SpprCCe8uB7TujqxdEXbZFAQXbMKfJT71UIDCAIx0pG3f/NPiKDelFVSdrdt4
	 l/3Drg3mgMa1TpC+TFC70unmHLT+zHNJ1m2iFmSUywl8E1a+I4lWlCxPCEJ28OLk/Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex-team.ru;
	spf=pass smtp.mailfrom=yandex-team.ru;
	dkim=pass header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=MMy+YEeY;
	arc=none smtp.remote-ip=178.154.239.207
Received: from forwardcorp2d.mail.yandex.net (forwardcorp2d.mail.yandex.net [178.154.239.207])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 133A1606A31F;
	Wed, 30 Dec 2026 18:08:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 133A1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=MMy+YEeY
Received: from mail-nwsmtp-smtp-corp-main-68 (mail-nwsmtp-smtp-corp-main-68.yp-c.yandex.net)
	by forwardcorp2d.mail.yandex.net (postfix) with ESMTPS id 59A268038F;
	Wed, 30 Dec 2026 21:08:32 +0300 (MSK)
Received: from [127.0.1.1]
	by mail-nwsmtp-smtp-corp-main-68 with ESMTPSA id T8sGxH5UnqM0-bAqnZ36S;
	Wed, 30 Dec 2026 21:08:31 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
	s=default; t=1798654111;
	bh=W38KSm0TnwmBEL15vT0enXDiO0xjKB9nG/R8NcZ5/VA=;
	h=Cc:In-Reply-To:Message-Id:To:Date:References:From:Subject;
	b=MMy+YEeYvvhdsvoEBJRDMqhbl/X3nfO4dxWfPgGr64usKGraCIs5VGDDYPraA/rMU
	 kZvy7UJzg+yevbNFUQUCO1Zfl6VeihnR7OM3WW/GuQ8DdgojulNoFlgy5mzWXTgfgj
	 MrWodSO8xn/3sRO4/RVexBmxALbMVE+DthtAFjU0=
Authentication-Results: mail-nwsmtp-smtp-corp-main-68; dkim=pass header.i=@yandex-team.ru
From: Mikhail Rudenko <xyzzy@yandex-team.ru>
Date: Wed, 30 Dec 2026 21:08:20 +0300
Subject: [PATCH 6.12 2/2] selftests: forwarding: lib: Move require_command
 to net, generalize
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
Message-Id: <20261230-b4-stable-6-12-selftests-traceroute-v1-2-356510d8a726@yandex-team.ru>
References: <20261230-b4-stable-6-12-selftests-traceroute-v1-0-356510d8a726@yandex-team.ru>
In-Reply-To: <20261230-b4-stable-6-12-selftests-traceroute-v1-0-356510d8a726@yandex-team.ru>
To: stable@vger.kernel.org
Cc: Petr Machata <petrm@nvidia.com>, Ido Schimmel <idosch@nvidia.com>, 
 netdev@vger.kernel.org, Nikolay Aleksandrov <razor@blackwall.org>, 
 Paolo Abeni <pabeni@redhat.com>, Mikhail Rudenko <xyzzy@yandex-team.ru>
X-Mailer: b4 0.15.2

From: Petr Machata <petrm@nvidia.com>

[ Upstream commit f802f172d78b8b96dcd1832dc7c8da8ee9dcbc29 ]

This helper could be useful to more than just forwarding tests.
Move it upstairs and port over to log_test_skip().

Split the function into two parts: the bit that actually checks and
reports skip, which is in a new function check_command(). And a bit
that exits the test script if the check fails. This allows users
consistent checking behavior while giving an option to bail out from
a single test without bailing out of the whole script.

Signed-off-by: Petr Machata <petrm@nvidia.com>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Reviewed-by: Nikolay Aleksandrov <razor@blackwall.org>
Signed-off-by: Paolo Abeni <pabeni@redhat.com>

[6.12: Insert after xfail_on_veth().]

Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
---
 tools/testing/selftests/net/forwarding/lib.sh | 10 ----------
 tools/testing/selftests/net/lib.sh            | 19 +++++++++++++++++++
 2 files changed, 19 insertions(+), 10 deletions(-)

diff --git a/tools/testing/selftests/net/forwarding/lib.sh b/tools/testing/selftests/net/forwarding/lib.sh
index 6651fc7f1651d..30341d0940cae 100644
--- a/tools/testing/selftests/net/forwarding/lib.sh
+++ b/tools/testing/selftests/net/forwarding/lib.sh
@@ -290,16 +290,6 @@ if [[ "$CHECK_TC" = "yes" ]]; then
 	check_tc_version
 fi
 
-require_command()
-{
-	local cmd=$1; shift
-
-	if [[ ! -x "$(command -v "$cmd")" ]]; then
-		echo "SKIP: $cmd not installed"
-		exit $ksft_skip
-	fi
-}
-
 # IPv6 support was added in v3.0
 check_mtools_version()
 {
diff --git a/tools/testing/selftests/net/lib.sh b/tools/testing/selftests/net/lib.sh
index 6cd6390ce88ae..c3f795a32a88a 100644
--- a/tools/testing/selftests/net/lib.sh
+++ b/tools/testing/selftests/net/lib.sh
@@ -442,3 +442,22 @@ xfail_on_veth()
 		"$@"
 	fi
 }
+
+check_command()
+{
+	local cmd=$1; shift
+
+	if [[ ! -x "$(command -v "$cmd")" ]]; then
+		log_test_skip "$cmd not installed"
+		return $EXIT_STATUS
+	fi
+}
+
+require_command()
+{
+	local cmd=$1; shift
+
+	if ! check_command "$cmd"; then
+		exit $EXIT_STATUS
+	fi
+}

-- 
2.56.1

