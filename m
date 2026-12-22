Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974823;
	b=XjGvOToGi6+qSDxMCjzk3uNNGk6Bbhc7zgFUX4x7G53AngtT0f/yiX7DUiEQwD7DGMQZ
	 KuGok9yR2YEwXbQOdKGAXCVbmuK7rwDAMPZVlCWztaE9KUUnwLRIDVJbuZQ9P3mHH9KeF
	 /Rx7dyqeu5C+0iunQt3ArwG4iQiapyxXpZ3jQwzgRi9WuZM1OtTYa3wFdnz0T0ey3poye
	 cDccq/bCMyfYNwny0J8Ls6Gmtdg6MUzVRqJw2DrSe+FuXW+nRcJPj8Gw4w6dEcvX6RBEZ
	 28+2WaIgVaiXT2fOyh7p+ZyTFYWGzAkmetduxBhoorX5MzMk/PWY56PrFLdECcrhaGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974823;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=ophRR5SU8osPTEGvAuqIzZ/wXzgZtwXzzoAJ9SrJ5p8=;
	b=Lyd3LUCjDI9v+ltTKr+Zkyln1wIvJYmqStb5DUKTJtfNAlttDWSTUHhpYhFKltNOFyYq
	 q0+6AcObJCAmeIFiKazZA2qKYZTRJbcfQ8EbQ2J8i/TEeirWA4B6BKB1AJBaWYlLfougK
	 gYaONW0SKQeg/01nkIrFPa2Wt430TFisoAjtRsQg+PPzfAaSMX96eaour9VLWuPSlvZUe
	 hzcp45bVxbBnepehxsgKNAPIySJjqdhqyRDQSjjpbUTODepiUAdDVfwK9ZsLnTIxNjJaP
	 jstSr+wUcEKAy0NSUFbRqA/kqKvYANA4bRwSRDrKL68d+AzQXOc7C1V2TXNoKz5TOZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MN2120in;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8389D606A31A;
	Tue, 22 Dec 2026 21:27:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MN2120in
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57CF01F000E7;
	Tue, 22 Dec 2026 21:27:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797974823;
	bh=ophRR5SU8osPTEGvAuqIzZ/wXzgZtwXzzoAJ9SrJ5p8=;
	h=Date:From:To:Cc:Subject:References;
	b=MN2120inn8VWMUUqUap/K9/3sw83E+wxNqYBfTCrJsMZvhQxbPnF6tgG0HOn9ViXj
	 u7mEwql8Sjyeg2b2LANy7ts5dzPm0kTNgxLoSKsOv5wtbeuAIKXJUIBZT+q4ND9kpT
	 0WF8+EOhLOsdmFK9QONhzxoUlbjodHjwMl3SiOtTaPM2xJzD6W2R+wT3cuHAA9OW2P
	 QR4pZGcMmF422ahVBjiE0Vpshr+esb6DpMo9oJGIPZ1Kp3SXi5vFeJfpMflCP3FiKF
	 Pa9kaUzyFzDSYaXc4+GdjK32w034FxHC2LQm+b0KcFyA+mn/O02y0u4swoanA4HA/4
	 NrgQOIXKDqmCQ==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xg7Nu-00000008DI0-2hqw;
	Tue, 22 Dec 2026 16:27:02 -0500
Message-ID: <20261222212702.469570127@kernel.org>
User-Agent: quilt/0.69
Date: Tue, 22 Dec 2026 16:20:41 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: "John Warthog9 Hawley" <warthog9@kernel.org>,
 stable@vger.kernel.org,
 Steven Rostedt <skippy-the-bot@goodmis.org>
Subject: [PATCH 4/5] [PATCH 4/5] ktest: Close the console when reboot() is given a time of
 zero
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
index fe0a163..6f4933d 100755
--- a/tools/testing/ktest/ktest.pl
+++ b/tools/testing/ktest/ktest.pl
@@ -1561,7 +1561,7 @@ sub reboot {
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
