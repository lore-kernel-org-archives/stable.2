Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796000021;
	b=1qb56nshVJwuR0V7t/IeArqh+orz5fJzykAbHmX5u++nTngktVdHNkpJdTi1Uwv1H1sj
	 D6YqqAiGZvjXaHjvMEifK95rR63Nqa/MTl/qgzza9FQetS3xbad7+r2DotwynYU/idpJF
	 33xC1tY2BP94fOficVn8JUql8KRe5Cw92PWEebBWkA89H4j9C6oU7oPAzNoQ2DyWhdrjc
	 efv2do5Ruosbl/jMf4rSq8Z5kN/k6qR1gDkzfEVZX7fEToMxR5xv+b+iP9MwPdZMads9G
	 JCajf6XlPGKtiTTs4BhF8f9LQ+tbsEa88rGdgoDtbfLd4vVQHw/4MbVstnHDD+fQodw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796000021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3AlRFsL0hw7bnRjRySOVdz+r8VSTsrjMjJ5VhhJw9Qo=;
	b=Meb5AIOp9R+8s650LTAvjS0podQJstOlsvjY+YDiUVyT8pw7Roz1YLUTCOZy+OUPwzIi
	 Rnku4MOMXqz7+f3r3RZFf/3Hxt6NOpRLjuKSmXTFG0+8C8dU12ujnYXMx9uixFavp3DNW
	 9r4NDEjuGu8pphUsMDAoSb9CAuGtiv6p9XgFCIQtp08hIys/ame3Gyky55qklRRZ8SWnr
	 wd7cNxw9GOv7uLH6e99c9JLVGcXpvly2aSpyAdS+b8FPKArwijiHTnxmuKnWLiDMfblMs
	 ZP6vP+WS0/JRM+YJrK7tFAAiLqfBf7I8+fklS41lRU23C/kA0u1A5aOuq5IbEGfsmsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4dhxcw5;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C91E7606A31C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 00:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C91E7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4dhxcw5
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso93824515e9.0
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 16:53:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796000019; x=1796604819; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3AlRFsL0hw7bnRjRySOVdz+r8VSTsrjMjJ5VhhJw9Qo=;
        b=v4dhxcw56EsUi0SfcfdtDfFp2yL5l3QWtCSvOnFJrLsh5OM8hzLqMfYv/CgaTgnM6e
         gB+zPFZjDDySCxVahPrIxTjC2JoKL0CArU7PgXUnNvF39eIIZ0/mlJlgTuoXDf4GnSX3
         EPFDom0e8lyZcJ0anu9hzUdU5LaZEZKox/SJ7Be2Jn4+2ByVn3OJ/dYXGm5j9LE8mr+q
         //oz3EnyxqNCu+FirmBkcKRPPN4DSc/wBUPgPhwDMDohi1LBrncsaoPq3HBdLxvyhqRD
         1jqXUJZAsYXk/0RRf3ZXQafGq2V0Gk6flw4+bf45KRlgchf4q8ws3EV+uWWS9bkL3G4s
         SCNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796000019; x=1796604819;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3AlRFsL0hw7bnRjRySOVdz+r8VSTsrjMjJ5VhhJw9Qo=;
        b=SlKtXz7/SoCHQQn5w8vb1Pn4FhqP5MEmUpLfoDe9Y2BFTJLwE/4uxAFR0FnnGqhoiD
         nsSfF5pc8oqoFvbqOMVfouEyWsBDS1LA5ni6OW01OeXzW3vOmHOdhUglKp43Zoy1MtYi
         9D9v69UVXj05OAFEZpROYgkdYmS4+YXCx40oBbijVRtmP1FvBHuRbUFf0B4YaWqd8nxs
         0Xu1Q+p1K+No2EV85Wce+5wFSYIe9qgI12ia1Pt86etaYxWYG1jmForzPj2LXH1c91hm
         0IYflZFibO7uXBkNgdFZT4BBB7Y7HEW56lxK40Mqpvyp9dPRxQ2zTuvegmgLYE0AmGac
         TUFw==
X-Forwarded-Encrypted: i=1; AL+hErGTntuvIScdQhP6L7JzZkpzI7Xig11RU6PcJgiXk27GjIZRDjPNIoyjF1hMMJHSc0TSUeyjy74=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7JlAxIEHYCZj2pXdLe4QcB/9RSUDyt8Mz1MCAa55R+ovCvskM
	buHvIN+FZBr4/DUttXqEvkijjKlFV387TadX9vYB2xCR7wJfJXw5C9/Q
X-Gm-Gg: AZFdTZcpE8jbFkLwC+4YEuYujArhBIvUtVZoPt4DfcJ6wYRSU/pqV7DaA2CmDi1it5N
	NkkRc1gyrHexGwOcrr+cNaoywIy98FSIJ4uc4p6JzRZV97QXkzytDzIVdT7TFI4R5m6mUiOQ8by
	jnwnbnEPE1+WBmnY9eJ2Ldx/D4shugOtblos0bt1x0UH8Dh4mofTTk2kAaTbKDZpTkLZRjtdA61
	7IzV5ntYQJ+vMEejgmVDLOXqEUjbnzNmkWeneDUc1uvHkluzrOfWpKvfZc97sSPri4+1N134K3Y
	vvcSBxTWZLB1PPppj8Ir0ffO642B91DLGFM1nH+v+n5c5p64IU7o4/PpELS/V/OFix//xiXqxSP
	zxjqWfkBNtV6j7ftEeTJiKWuZ0aPxiTVQr2qLab5MO81CLRQfTvwZ88DWmjjNwfvm0smRMULUNx
	wqYGBnT6REnvELU9gk3M9c6UVJtVwxfpqDCt7DjbAlU9nISavdHUnSGceWz+mqwwJRheQIpSQUF
	GKY1v6SLVxo/v3lir2xVGmd1eYZtWRaMBNstW4Gj1DE0SlN/W3tOEbGLyl6gYCxmUbSvzEbjdqf
	KDDmQS5Owpt9e95v9Dc6iPeAUG/jwEheJ07llWTKrNQ0/cLL5syxH1oNa+0S6eNPMEcX0/+ran3
	OFPUt7VJbNFjQnY/YEh2k6ofAmP5YkxPn2OMYxJfLEbae+s/CWV19nPSpMCZfZgpduMAyRRqOv9
	cXI9obYgsk9T0EMvm2Vt9O55LjlhiiMY2Q5hz9
X-Received: by 2002:a05:600c:4585:b0:4a1:c6f5:2450 with SMTP id 5b1f17b1804b1-4bb8881b8e4mr659869205e9.17.1796000018994;
        Sun, 29 Nov 2026 16:53:38 -0800 (PST)
Received: from MBP-von-Karl.localdomain (dynamic-2a02-3100-a047-bb01-dd84-dbfa-d4d0-2a8d.310.pool.telefonica.de. [2a02:3100:a047:bb01:dd84:dbfa:d4d0:2a8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb39dd4e7sm222668595e9.0.2026.11.29.16.53.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 16:53:38 -0800 (PST)
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Gabriele Monaco <gmonaco@redhat.com>
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Nam Cao <namcao@linutronix.de>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] rv: Select RV_LTL_MONITOR for all LTL monitors
Date: Mon, 30 Nov 2026 01:53:28 +0100
Message-Id: <20261130005328.11709-1-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Enabling the wakeup monitor without the sleep and pagefault monitors
breaks the build:

  kernel/trace/rv/monitors/wakeup/wakeup.h:23:31: error: 'RV_MAX_LTL_ATOM' undeclared here (not in a function)

RV_MAX_LTL_ATOM and the members of struct ltl_monitor are only defined
with RV_LTL_MONITOR. The sleep and pagefault monitors select it, but the
wakeup monitor only selects LTL_MON_EVENTS_ID. So do the Kconfig files
rvgen generates for LTL monitors.

Select RV_LTL_MONITOR from LTL_MON_EVENTS_ID, like HA_MON_EVENTS_ID
selects RV_HA_MONITOR.

Fixes: 6fdaab4e1636 ("rv/rtapp: Add wakeup monitor")
Cc: stable@vger.kernel.org
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
---
Assisted by an LLM.

Build-tested on x86_64 with GCC 14.2, CONFIG_RV_MON_WAKEUP=y,
CONFIG_RV_MON_SLEEP=n and CONFIG_RV_MON_PAGEFAULT=n. Without this patch,
kernel/trace/rv/ fails to build. With it, the whole kernel builds
without warnings.

 kernel/trace/rv/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/trace/rv/Kconfig b/kernel/trace/rv/Kconfig
index 9bfd429ff..24a400b83 100644
--- a/kernel/trace/rv/Kconfig
+++ b/kernel/trace/rv/Kconfig
@@ -18,6 +18,7 @@ config DA_MON_EVENTS_ID
 
 config LTL_MON_EVENTS_ID
 	select RV_MON_EVENTS
+	select RV_LTL_MONITOR
 	bool
 
 config RV_LTL_MONITOR

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.47.3

