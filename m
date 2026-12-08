Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732204;
	b=KWEjogb41M/w5UgHfv76XxW4HWw9oef/+QhCpCtcezIHvLjkvuD9kEFpHtCE7pBw732I
	 SzJ1ncG2j+28OUHu/4NrMcHgiMVXwvhB1p/VzBOyINDGmJ+zl78DQl1ko/+yh0iM6F2So
	 6JQ3y9D7+7oUsqer00VN7L+HLH0TTvlBJXfBr3CcZKW+O077D9ZTfpUwDvFjvQ8meuC2s
	 fT5uhGZ1DPE0dY5ge4MwrGc5bjYzW63SsNCNKNfee8oGELAmH/Lid1d3bi6es1H9ITYLB
	 LTM75fl9T1LJw8idqsx5WYDqrmLFnn0IcCRLmURZTiyGO66b04uZF5LWG23M5F3/LZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732204;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=1hkxSXum5GjEQcIV9UnoFVlN6/2qfFIv+1pOXvasad8=;
	b=THQJNrjjCdpngyUibH/NvCtGsurKNazHp5YHlGiUaBqWhiK8hF+1nCdR0LeiaSXMz/3G
	 Yw4H4TLyPVVV0CoPl/oT516veCWA7bhCXc+7pLHMMROi1BbTLZAFdwsEaT35Q4DHqRQH+
	 oaeXwRzsb5iyo2aYDF1BRoE+1nviEs9PKgr3tGoJ59DNIDUgpteGrH7IZWSWN13/UfJdb
	 rlY2P1tCeQFBgopqugK5cxCvq1JKWE8E6LHYJyR0Zqpw6tzAdBxUuMKjYbSQ6USUQfRUR
	 A5iJ4KQ/XEP4glasNHQIrllu+oy2zFjLUZHc2RdPrjcQhkmI22TwbYWqycdcLN1W8Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=COPw3n7C;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 770F2606A31D;
	Tue,  8 Dec 2026 12:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 770F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=COPw3n7C
Received: from smtpclient.apple (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7029c5e4c;
	Tue, 8 Dec 2026 20:16:37 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [PATCH wireless] rfkill: register global LED trigger before misc
 device
Message-Id: <2A66FE98-8AED-4B78-AF49-C3E1DC4ACFBB@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 20:16:26 +0800
Cc: linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: Johannes Berg <johannes@sipsolutions.net>,
 linux-wireless@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa255959a3503a1kunm8e7c8ba61641ba
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGU5CVhlMHhpCQkwaTkwYS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=COPw3n7CrKo/uscumw15xhUwb10oKE4NVcbvgHoM2ccejzPjH/uvHqPxLcNfKFkey/4sf+Esmdsbv33v4fGUHipUkpUwje3/xO14RfYzS1+by8nb2ZhClH1px2dRwCGuc5lYluLeuj8enmZ4CGhoVb7PaIb48i/Dz8yP8q+3+0k=; c=relaxed/relaxed; s=default; d=stu.pku.edu.cn; v=1;
	bh=1hkxSXum5GjEQcIV9UnoFVlN6/2qfFIv+1pOXvasad8=;
	h=date:mime-version:subject:message-id:from;

rfkill_init() publishes /dev/rfkill before it initialises the global LED
trigger work: misc_register(&rfkill_miscdev) is at
net/rfkill/core.c:1432, and the call to
rfkill_global_led_trigger_register() at :1436, whose first action is
INIT_WORK(&rfkill_global_led_trigger_work, ...) (:208), only runs after
that (master 292ac9b693fa).  With CONFIG_RFKILL_LEDS=3Dy this code is
compiled in (guard at :122), and rfkill_global_led_trigger_work is a
static zero-initialised work_struct (:178) that nothing else
initialises.

rfkill_register() does not depend on rfkill_init() being complete: it
takes only rfkill_global_mutex (:1087), which rfkill_init() never holds,
and it calls rfkill_global_led_trigger_event() (:1131), i.e.
schedule_work(&rfkill_global_led_trigger_work) (:201), on its way out.
Inside the window this queues the uninitialised work item: its list head
is still zeroed, so __queue_work() hits
WARN_ON(!list_empty(&work->entry)).

Trace from a v7.3 test kernel with KASAN, lockdep and DEBUG_OBJECTS,
running the rfkill code as an out-of-tree module built from the
unmodified net/rfkill source and renamed to rfkillb35 (module, device
and trigger names only; the stock kernel has CONFIG_RFKILL=3Dy built =
in).
A test module registered an rfkill device from a kernel thread on a
second CPU while the init thread was held for 6 s right after
misc_register() by a kretprobe test module:

 WARNING: kernel/workqueue.c:2432 at __queue_work+0x83f/0x970, CPU#1: =
b35trigger/78
 CPU: 1 UID: 0 PID: 78 Comm: b35trigger Tainted: G           O        =
7.3.0 #1 PREEMPT(lazy)
 Call Trace:
  <TASK>
  queue_work_on+0x7c/0x80
  rfkillb35_register+0x3db/0x4c0 [rfkillb35]
  thrfn+0xcb/0x110 [b35trigger]
  kthread+0x1dc/0x220
  ret_from_fork+0x3ca/0x530
  </TASK>

The WARN_ON behind this warning sits in the common queue path, not
behind a debug option (kernel/workqueue.c:2527 on master, :2432 in the
v7.3 source above), so the same warning fires on any kernel.  The event
is then dropped with the work item left marked pending, so later
rfkill_global_led_trigger_event() calls do not queue it again either.

Register the global LED trigger before the misc device, so that an
rfkill_register() racing the init finds an initialised work_struct. The
error paths unwind in the new order: a rfkill_handler_init() failure now
also deregisters the misc device, and a misc_register() failure
unregisters the LED triggers and the class.

Fixes: 9b8e34e211b1 ("rfkill: Add rfkill-any LED trigger")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 net/rfkill/core.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN, lockdep and
DEBUG_OBJECTS, with the rfkill code built as an out-of-tree module from
the unmodified net/rfkill source, renamed to rfkillb35 (module, device
and trigger names only; the stock kernel has CONFIG_RFKILL=3Dy built =
in):
registering an rfkill device from a kernel thread on a second CPU while
the init thread was held for 6 s right after misc_register() by a
kretprobe test module produced the warning above in 3/3 runs, and with
this patch applied the same test gave no warning in 1/1 run.  checkpatch
--strict is clean.  The rfkill_init() order is the same on master
292ac9b693fa, where the patch applies.

A reproducer is available privately on request.

diff --git a/net/rfkill/core.c b/net/rfkill/core.c
index 9e143c4bfe6a..fda144b57b50 100644
--- a/net/rfkill/core.c
+++ b/net/rfkill/core.c
@@ -1429,14 +1429,14 @@ static int __init rfkill_init(void)
 	if (error)
 		goto error_class;
=20
-	error =3D misc_register(&rfkill_miscdev);
-	if (error)
-		goto error_misc;
-
 	error =3D rfkill_global_led_trigger_register();
 	if (error)
 		goto error_led_trigger;
=20
+	error =3D misc_register(&rfkill_miscdev);
+	if (error)
+		goto error_misc;
+
 #ifdef CONFIG_RFKILL_INPUT
 	error =3D rfkill_handler_init();
 	if (error)
@@ -1447,11 +1447,11 @@ static int __init rfkill_init(void)
=20
 #ifdef CONFIG_RFKILL_INPUT
 error_input:
-	rfkill_global_led_trigger_unregister();
-#endif
-error_led_trigger:
 	misc_deregister(&rfkill_miscdev);
+#endif
 error_misc:
+	rfkill_global_led_trigger_unregister();
+error_led_trigger:
 	class_unregister(&rfkill_class);
 error_class:
 	return error;

