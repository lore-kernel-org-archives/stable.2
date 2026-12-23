Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034776;
	b=ZAmy0ZPE4oXiaviWb9wz7ESOvwk3zzs56lcrZgsEgOzl+zzdTayqutbdSQsdCgBP/48C
	 H5mBBzhR8MjrMpmkejiuEPMoXLYUv9cwZZ3nlTYapUygFCAENpjVz0I8zZHqi3HiqSOFd
	 n9FSL5wcXRGjynaXwucEknz/dVUR7pCNz9rsSAKnGdL6jvzdB1Q5xo6MrEeS1pfp6oXbD
	 3/9QzgzUFojVCWYWxTMSLm/Qp7+RSKO/C6b99yr0uk/rsp/0/fBU55F87nCoUhDcl83kn
	 lo3FMVabRn2f5PHOl8pD+9opzR2vR4mjb6x+u77IwzdpN30f/Y7RrmVz578tdjEHASQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034776;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=XcA4umSlqgny9l8usp7XUN1wmn4h2869CuyCjKT9Jp0=;
	b=Np9n+UliwFxnjh0kMKR9ZddpZIfRl94DvBjA7zalhmodzp+623fgNCdMpOCKdSHv+7nd
	 Gj3CjIP7pIVljdZHqZIMBGm12oGkan1kPinnTXrHpu5Rm4sN1m3wxpS/EHjODegytsMi8
	 qUwJvEjSZAasAZBPIi8cBxU60Du/tWawou72nI19RfDXbpnw+GJzMyaGw6p3hPZNEmGk9
	 YCJ05r2z5chGPgmTebx8+jeWoxZMPrFEFgzlaWOvbILKDHSLbGhTsQ7OG6GP5cCK/i30F
	 kzRvh2y9l3YEQWO7H2O5bTobVtNlulQ0pKfdWSZ6IWCL/OG1VBEOChUts4zA8rovJKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7aWDrQi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84C44606A683;
	Wed, 23 Dec 2026 14:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7aWDrQi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C31F1F000D9;
	Wed, 23 Dec 2026 14:06:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798034776;
	bh=XcA4umSlqgny9l8usp7XUN1wmn4h2869CuyCjKT9Jp0=;
	h=Date:From:To:Cc:Subject:References;
	b=E7aWDrQihvI6mePso1KPUmnC+28G4m4pWaVGj+AhMrfjY2JDP1mQO36VZ4O7sYYr+
	 QG8yUvqNh0U21JTCH4mc4UR+N7TPjuuotYb9sFfZTpXkGrav0jE86hqv2DvO9Y2tMf
	 P4aKoHk2raoAH/YntY0P+OsOY+is7vZyVsHkRxEOMeJy0u52dHV+dP7Nq9gOlPOzyy
	 rbym1hOAIdMvwl4bCmkg658SHHF28j/LzM9acUloDnKLRN6LsSbSgoCmhvhEMXVdhL
	 Ct7UErmU6UOr2GFGZVPnbcv1NWyVDdI0uR7AguFEB1s8pWmop4eOLs42w7Izu2L/0P
	 ajpJtTa1ZeSCw==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xgMyt-00000008hHf-2xAP;
	Wed, 23 Dec 2026 09:06:15 -0500
Message-ID: <20261223140615.511374080@kernel.org>
User-Agent: quilt/0.69
Date: Wed, 23 Dec 2026 09:02:03 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: "John Warthog9 Hawley" <warthog9@kernel.org>,
 stable@vger.kernel.org,
 Steven Rostedt <skippy-the-bot@goodmis.org>
Subject: [PATCH v2 4/8] [PATCH 4/8] ktest: Close the console when reboot() is given a time of
 zero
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

On the ssh path, reboot() starts the monitor when it is given a time
(defined($time)), but since commit e8bf9b98d40d ("ktest.pl: Fix missing
"end_monitor" when machine check fails") it ends it only when $time is
true. A time of zero, as reboot_to_good() passes when SLEEP_TIME = 0,
starts the monitor and never ends it: the console is left running, and
its terminal settings are not restored, after ktest exits.

End the monitor whenever a time was given, as the start does.

Cc: stable@vger.kernel.org
Fixes: e8bf9b98d40d ("ktest.pl: Fix missing "end_monitor" when machine check fails")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Steven Rostedt <skippy-the-bot@goodmis.org>
---
 tools/testing/ktest/ktest.pl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/ktest/ktest.pl b/tools/testing/ktest/ktest.pl
index 57c1f92..2e60098 100755
--- a/tools/testing/ktest/ktest.pl
+++ b/tools/testing/ktest/ktest.pl
@@ -1573,7 +1573,7 @@ sub reboot {
 	# Still need to wait for the reboot to finish
 	wait_for_monitor($time, $reboot_success_line);
     }
-    if ($powercycle || $time) {
+    if ($powercycle || defined($time)) {
 	end_monitor;
     }
 }
-- 
2.56.0
