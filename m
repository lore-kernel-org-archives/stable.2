Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326634;
	b=JX2Q+py/fKy7pVdIOPgTZz2MJav3dQx2OKrquI7WiYI/gQGiQ2GyJMTITRVLON9JlKBg
	 TVJWcV2wpBHD/5osVMU6wdx8cvLbKXK5EIOtQG84rh4sTXu6q8L9E+USSRwJjxC/v6j1c
	 KYtFoCaNAP0HrdDp+A4OH/KagmIWjbb33RUjqVzZzxciwahoKzGe2qEHAMfXW7CGNwEMe
	 nkElM0ISRkfTmy6D+vxbeLE3SCCJWbf2U6YPkSe82FQdOUiT1dWxNscBsIyyxBDPAL8cp
	 zXfBpDkXFSmkpDHXk89KMAt/SiMpR0Ah4ZwgcgQCVnIYuwHS0bztXNjorsbW59z76Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326634;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VI592aggMbhkz9G+t+1Q00pwD0sU+a5P8JGtbonhBdY=;
	b=vmjqDzZupIT7ZmqEZfwOg5ctmpsmJulYUmJ1EF6RiyM1+5PD3LCHmqiMT6ZBDnNTt0yC
	 miOjCWqlSqfvOqlfEYlA6SX0J058O7Ut/OOkXPh2EEVcU1QSLrG2wsaCyjImKbQ1J7iiO
	 ew8eBWPD2UiFuKDJq97IK5ql89jsJ6jtWeedyf1BCi1opkdBYtkWrLh6r1GzkJ0u6DV2f
	 tqmhTCznPoqJpL8Ehnpq+4UABZ3DC35PLCoN5jYxly/UokymgcX6eLxlPR6FrBfZxpF5V
	 B2YzgNGBUqZK+7es2MT4WkqF9UTmiXndMOp0vjXG9WT3rlsZX0Nc522qWkJAVJlykDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fWdJ0Dgj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B17E560A3808
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 19:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fWdJ0Dgj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F26DA1F000C2;
	Thu,  3 Dec 2026 19:37:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796326634;
	bh=VI592aggMbhkz9G+t+1Q00pwD0sU+a5P8JGtbonhBdY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fWdJ0DgjSsA5jYxjyFBnwX8Il1CCU78/vjrJgtrm89twD845isVwXAmZDABXbwcZr
	 ut27rYh8fWhk2010kLuCvePdI4LlpnUsnVoMDN0lZOlTtPefcO+dpEZcc1A1PdERjw
	 7+yYbPhh8uEIgUrU26kp/3hTrw+gUNprPqXWsCCeMSoAfCR7O2M19NFpNsbdJ2ekip
	 DIt+2Rrne08jwpjegeFCBHfYCo0P7PuYj9GBRw0/YIQMrqsIzFwGbK/KEN/rO+zbmY
	 PYLiAos8c9jAZxSHSh/kr+dcx4s5AlsdxCcFGDT2+WC41Rz0grsb/OMFraJRx9tbMs
	 aJtRVdiqM4jww==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Yao Yiqi <yaoyiqi3@huawei.com>,
	Helge Deller <deller@gmx.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] fbcon: Avoid cancel_delayed_work_sync() in atomic context
Date: Thu,  3 Dec 2026 14:37:12 -0500
Message-ID: <20261203193637.662584-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120257-hurling-subject-d5e0@gregkh>
References: <2026120257-hurling-subject-d5e0@gregkh>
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

From: Yao Yiqi <yaoyiqi3@huawei.com>

[ Upstream commit b3a3f241dace3d4a775e1401b53a3f6d304534f0 ]

fbcon_cursor() can be reached from the console printing path, which runs
in atomic context. When the VT software cursor is enabled
(vc_cursor_type & CUR_SW), it calls fbcon_del_cursor_work(), which uses
cancel_delayed_work_sync() and therefore may sleep.

With CONFIG_DEBUG_ATOMIC_SLEEP enabled, the following is reported:

  BUG: sleeping function called from invalid context at kernel/workqueue.c:4722
  in_atomic(): 1, irqs_disabled(): 1, non_block: 0
  ...
  __cancel_work_sync
  fbcon_del_cursor_work
  fbcon_cursor
  hide_cursor
  vt_console_print
  console_unlock
  ...

Make the default helper safe: fbcon_del_cursor_work() only stops
blinking, using cancel_delayed_work(), which is allowed in any context.
Every "stop blinking" call site keeps using it, including fbcon_cursor().
Only fbcon_release(), which is about to free @par and must ensure that no
callback is still using it, calls the separate
fbcon_del_cursor_work_sync(). New call sites therefore get the safe
variant by default.

cancel_delayed_work() does not wait for a callback that is already
running. Since fb_flashcursor() re-arms itself, a callback that has
already been dequeued by process_one_work() can queue the work again
after fbcon_del_cursor_work() returns. Add a cursor_blink_on flag to
struct fbcon_par: fbcon_add_cursor_work() sets it, fbcon_del_cursor_work()
clears it, and fb_flashcursor() checks it after taking console_lock and
returns without drawing or re-arming once blinking has been stopped.
Keep the requeue inside the console_lock section so that the flag check
and the requeue are not split by a concurrent stop.

Fixes: 3b0fb6ab25dd ("fbcon: Use delayed work for cursor")
Cc: stable@vger.kernel.org
Assisted-by: Opencode:deepseek-v4.1-flash
Signed-off-by: Yao Yiqi <yaoyiqi3@huawei.com>
Signed-off-by: Helge Deller <deller@gmx.de>
[ sashal: Replaced par->bitops->cursor(...) in the patch context with this tree's par->cursor(...) call, since the bitops indirection doesn't exist here; the fix itself is unchanged. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/video/fbdev/core/fbcon.c | 41 +++++++++++++++++++++++++++-----
 drivers/video/fbdev/core/fbcon.h |  1 +
 2 files changed, 36 insertions(+), 6 deletions(-)

diff --git a/drivers/video/fbdev/core/fbcon.c b/drivers/video/fbdev/core/fbcon.c
index 51860796f4364..2f45253f96a39 100644
--- a/drivers/video/fbdev/core/fbcon.c
+++ b/drivers/video/fbdev/core/fbcon.c
@@ -391,7 +391,8 @@ static void fb_flashcursor(struct work_struct *work)
 	if (par->currcon != -1)
 		vc = vc_cons[par->currcon].d;
 
-	if (!vc || !con_is_visible(vc) ||
+	if (!par->cursor_blink_on ||
+	    !vc || !con_is_visible(vc) ||
 	    fbcon_info_from_console(vc->vc_num) != info ||
 	    vc->vc_deccm != 1) {
 		console_unlock();
@@ -403,25 +404,53 @@ static void fb_flashcursor(struct work_struct *work)
 	par->cursor(vc, info, enable,
 		    get_fg_color(vc, info, c),
 		    get_bg_color(vc, info, c));
-	console_unlock();
 
+	/*
+	 * Re-arm under console_lock so that a concurrent
+	 * fbcon_del_cursor_work() cannot race with this requeue.
+	 */
 	queue_delayed_work(system_power_efficient_wq, &par->cursor_work,
 			   par->cur_blink_jiffies);
+	console_unlock();
 }
 
 static void fbcon_add_cursor_work(struct fb_info *info)
 {
 	struct fbcon_par *par = info->fbcon_par;
 
-	if (fbcon_cursor_blink)
-		queue_delayed_work(system_power_efficient_wq, &par->cursor_work,
-				   par->cur_blink_jiffies);
+	if (!fbcon_cursor_blink)
+		return;
+
+	par->cursor_blink_on = true;
+	queue_delayed_work(system_power_efficient_wq, &par->cursor_work,
+			   par->cur_blink_jiffies);
 }
 
+/*
+ * Stop the cursor blink.
+ *
+ * Does not wait for a callback that is already running, so it is safe to
+ * call from any context.
+ *
+ * console_lock serializes this with the requeue in fb_flashcursor();
+ * otherwise a running callback could re-arm the work.
+ */
 static void fbcon_del_cursor_work(struct fb_info *info)
 {
 	struct fbcon_par *par = info->fbcon_par;
 
+	par->cursor_blink_on = false;
+	cancel_delayed_work(&par->cursor_work);
+}
+
+/*
+ * Stop the cursor blink and wait for a running callback to finish before
+ * @par is freed.  May sleep, only for teardown paths.
+ */
+static void fbcon_del_cursor_work_sync(struct fb_info *info)
+{
+	struct fbcon_par *par = info->fbcon_par;
+
 	cancel_delayed_work_sync(&par->cursor_work);
 }
 
@@ -729,7 +758,7 @@ static void fbcon_release(struct fb_info *info)
 	if (info->fbcon_par) {
 		struct fbcon_par *par = info->fbcon_par;
 
-		fbcon_del_cursor_work(info);
+		fbcon_del_cursor_work_sync(info);
 		kfree(par->cursor_state.mask);
 		kfree(par->cursor_data);
 		kfree(par->cursor_src);
diff --git a/drivers/video/fbdev/core/fbcon.h b/drivers/video/fbdev/core/fbcon.h
index b22c33e278c19..b583a5338d8f4 100644
--- a/drivers/video/fbdev/core/fbcon.h
+++ b/drivers/video/fbdev/core/fbcon.h
@@ -77,6 +77,7 @@ struct fbcon_par {
 	int    graphics;
 	int    save_graphics; /* for debug enter/leave */
 	bool   initialized;
+	bool   cursor_blink_on;
 	int    rotate;
 	int    cur_rotate;
 	char  *cursor_data;
-- 
2.53.0

