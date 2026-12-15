Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346096;
	b=Q+YabzqpEND6G4DDjEZgcBa/V4QNjjwK5Fq1WfprR3mjcMygAULKOoRHH4B1rorWDxLu
	 4nIzwSAIHXWZKdWyLzeobtibAbFH6dgSmR/elfaLS1pTVu1JlpcM2T3M/jflgYtsCLR6L
	 fAKUn3bkXN0sGku8Nqhtp7NoLa2UCT4zjwKrwZ7c6ETk1BCGl6yImY3bAt84Y7J+1sk80
	 X2n4VKPMaYt/KSdMKVYkziTA3TiHtgWXAfajueQN22LVNrmi+Mq9axifE9uQk5JZUGW+a
	 h1FN+T3Ew0UaBnH+lUSHIne1iSs1XCAgjrTQac/bTaWQRHiExNIGrmuvt4aiw2ak+eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346096;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Qcz9WW0pL2F7OTVdvgGaxsCk9u/2Y6Nd8sYHZeGm6FI=;
	b=OFu+GdRkCacL0IVWkwpc52C7Lzk9U+HQ4Yh13bptrhq/ay5B8OullMqwUAlqYVuEgh12
	 4C5zG6Ez7wjIpzn0pJUgo7WzMJMp5M1YZo1UR32iILDNoD6nhAL8T/1kUtRb653VHUSZW
	 o/r2wsIg5wb/l8WxozJBvU2q9bvwPCfGcX5CyfjAL/yK2LoaCHpaAOZIt0tb4dH+JIAMX
	 HHUHLYa//FMoNbwFBIPfaVrJK5eiDAfvMxcQAcpFQxgdcnNk9T9Gb5Lg0sJFqgYQAOywn
	 FhwJjxUUES4UaZFHHHV++hNb1BulhYXi/VE+LgDRpiN/T6tvGJbY8D48o7uHAyH0bDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rqH5pXGL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF879606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:48:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rqH5pXGL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A9AF1F01564;
	Tue, 15 Dec 2026 14:48:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797346096;
	bh=Qcz9WW0pL2F7OTVdvgGaxsCk9u/2Y6Nd8sYHZeGm6FI=;
	h=Subject:To:Cc:From:Date;
	b=rqH5pXGLvuTgWYGWdMLklH5rLyVdkXqjreUTE2nzyM7bP0gyJHnaKftnJNqDT0RAR
	 pyLuOHxEIjTCtfyJsxsIbxZT5yupahc143q+vpYi+VQ33gray9Z5rd2hnP2M7tz+YU
	 QDtrFR5YFkc8dy6sRI8PbFVx6sODMK1v2sfeocBE=
Subject: FAILED: patch "[PATCH] drm/amd/display: Disallow idle on cursor update during ISM" failed to apply to 7.3-stable tree
To: claudioforain@gmail.com,alexander.deucher@amd.com,sunpeng.li@amd.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:46:34 +0100
Message-ID: <2026121534-graded-postnasal-46db@gregkh>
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


The patch below does not apply to the 7.3-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-7.3.y
git checkout FETCH_HEAD
git cherry-pick -x 7b7139e470ec9e4d9901ba252c2e2bee22f5dbcb
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121534-graded-postnasal-46db@gregkh' --subject-prefix 'PATCH 7.3.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 7b7139e470ec9e4d9901ba252c2e2bee22f5dbcb Mon Sep 17 00:00:00 2001
From: Claudio Forain <claudioforain@gmail.com>
Date: Sun, 15 Nov 2026 18:11:51 -0600
Subject: [PATCH] drm/amd/display: Disallow idle on cursor update during ISM
 hysteresis

[Why]
Idle optimizations are HW-wide, but the Idle State Manager (ISM) runs per
CRTC. With two displays, a static CRTC's ISM reaches OPTIMIZED_IDLE and
allows idle optimizations while another CRTC is receiving legacy cursor
updates, which hold no vblank reference. The cursor CRTC's ISM then sits in
HYSTERESIS_WAITING, and BEGIN_CURSOR_UPDATE only moves it to
HYSTERESIS_BUSY without touching idle.

Every cursor update then calls dc_stream_program_cursor_attributes(),
which exits and re-enters idle through synchronous DMUB commands. On DCNs
that set debug.exit_idle_opt_for_cursor_updates,
dc_stream_program_cursor_position() does the same, for up to four DMUB
commands per cursor update under dc_lock. On Xorg with an RX 9070 XT
(DCN401) the cursor visibly speeds up and slows down.

ISM tracing on v7.3.3 while moving the cursor: of 12675 cursor updates that
started in HYSTERESIS_WAITING, 9172 ran with idle allowed; none of the 866
that started in FULL_POWER_RUNNING did, as vblank was enabled there.

[How]
When BEGIN_CURSOR_UPDATE moves a CRTC from HYSTERESIS_WAITING to
HYSTERESIS_BUSY, disallow idle. The CRTC's hysteresis timer, re-armed on
END_CURSOR_UPDATE, allows idle again once the cursor stops. Only idle is
touched; static screen optimizations are left alone. FULL_POWER states
are not changed: no timer is pending there that would allow idle again.
The change is not DCN specific, as the cursor attributes path exits idle
on every DCN.

With this change, the same trace shows none of 22732 cursor updates
running with idle allowed, and idle is allowed again once the cursor
stops. Static desktop GPU power is unchanged (25.9 W average over 40 s,
with and without the change).

Add KUnit tests for the veto and for FULL_POWER_RUNNING leaving idle
untouched.

Fixes: 754003486c3c ("drm/amd/display: Add Idle state manager(ISM)")
Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6115
Link: https://gitlab.freedesktop.org/drm/amd/-/issues/4906
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Claudio Forain <claudioforain@gmail.com>
Reviewed-by: Leo Li <sunpeng.li@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 712a9f853a44510de019e784e8ef272fabe9a46a)
Cc: stable@vger.kernel.org

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c
index 127eaba4de60..21eeae66cbb1 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c
@@ -401,6 +401,23 @@ static enum amdgpu_dm_ism_event dm_ism_dispatch_power_state(
 			mod_delayed_work(system_dfl_wq, &ism->delayed_work,
 					 nsecs_to_jiffies(delay_ns));
 		break;
+	case DM_ISM_STATE_HYSTERESIS_BUSY:
+		/*
+		 * Idle optimizations are HW-wide, so another CRTC's ISM may have
+		 * allowed them while this CRTC was still in hysteresis. Every
+		 * cursor update would then exit and re-enter idle through DMUB.
+		 * Disallow idle when a cursor update starts here; this CRTC's
+		 * hysteresis timer, re-armed on END_CURSOR_UPDATE, allows it
+		 * again once the cursor stops. Only idle is touched, not static
+		 * screen optimizations.
+		 */
+		if (ism->previous_state == DM_ISM_STATE_HYSTERESIS_WAITING) {
+			struct amdgpu_crtc *acrtc = ism_to_amdgpu_crtc(ism);
+			struct dc *dc = drm_to_adev(acrtc->base.dev)->dm.dc;
+
+			dc_allow_idle_optimizations(dc, false);
+		}
+		break;
 	case DM_ISM_STATE_OPTIMIZED_IDLE:
 		sso_delay_ns = dm_ism_get_sso_delay(ism, acrtc_state->stream);
 		if (sso_delay_ns > 0) {
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_ism_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_ism_test.c
index a9c6485e2a9e..6c511298265a 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_ism_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_ism_test.c
@@ -1375,6 +1375,114 @@ static void dm_test_ism_commit_disallows_idle_on_timer_aborted(struct kunit *tes
 	amdgpu_dm_ism_flush(&acrtc->ism);
 }
 
+/*
+ * Config and history shared by the cursor tests below: a non-zero idle-allow
+ * delay parks the FSM in HYSTERESIS_WAITING, and sso_num_frames = 0 lets the
+ * timer cascade straight to OPTIMIZED_IDLE_SSO.
+ */
+static const struct amdgpu_dm_ism_config dm_ism_test_cursor_config = {
+	.filter_num_frames = 5,
+	.filter_entry_count = 3,
+	.activation_num_delay_frames = 10,
+	.filter_history_size = 8,
+	.filter_old_history_threshold = 0,
+	.sso_num_frames = 0,
+};
+
+/**
+ * dm_test_ism_cursor_in_hysteresis_disallows_idle - cursor vetoes foreign idle
+ * @test: KUnit test context
+ *
+ * Idle optimizations are HW-wide; here another CRTC is modelled as having
+ * allowed them while this CRTC waits in HYSTERESIS_WAITING. A cursor update
+ * (BEGIN_CURSOR_UPDATE -> HYSTERESIS_BUSY) must disallow idle so that cursor
+ * programming does not exit and re-enter idle per update. END_CURSOR_UPDATE
+ * must re-arm the hysteresis timer without re-allowing, and the timer must
+ * allow idle again.
+ */
+static void dm_test_ism_cursor_in_hysteresis_disallows_idle(struct kunit *test)
+{
+	struct amdgpu_device *adev;
+	struct amdgpu_crtc *acrtc = alloc_test_acrtc(test, &adev);
+	struct amdgpu_dm_ism_config config = dm_ism_test_cursor_config;
+	struct dc_stream_state *stream;
+
+	stream = setup_commit_test(test, acrtc, &config);
+	setup_idle_delay_history(&acrtc->ism, stream);
+
+	scoped_guard(mutex, &adev->dm.dc_lock) {
+		amdgpu_dm_ism_commit_event(&acrtc->ism,
+					   DM_ISM_EVENT_ENTER_IDLE_REQUESTED);
+		KUNIT_EXPECT_EQ(test, (int)acrtc->ism.current_state,
+				(int)DM_ISM_STATE_HYSTERESIS_WAITING);
+
+		/* Another CRTC's ISM allowed HW-wide idle. */
+		adev->dm.dc->idle_optimizations_allowed = true;
+
+		amdgpu_dm_ism_commit_event(&acrtc->ism,
+					   DM_ISM_EVENT_BEGIN_CURSOR_UPDATE);
+		KUNIT_EXPECT_EQ(test, (int)acrtc->ism.current_state,
+				(int)DM_ISM_STATE_HYSTERESIS_BUSY);
+		KUNIT_EXPECT_EQ(test, dm_ism_test_idle.calls, 1);
+		KUNIT_EXPECT_FALSE(test, dm_ism_test_idle.last_allow);
+		KUNIT_EXPECT_FALSE(test, adev->dm.dc->idle_optimizations_allowed);
+
+		amdgpu_dm_ism_commit_event(&acrtc->ism,
+					   DM_ISM_EVENT_END_CURSOR_UPDATE);
+		KUNIT_EXPECT_EQ(test, (int)acrtc->ism.current_state,
+				(int)DM_ISM_STATE_HYSTERESIS_WAITING);
+		KUNIT_EXPECT_TRUE(test, delayed_work_pending(&acrtc->ism.delayed_work));
+		KUNIT_EXPECT_EQ(test, dm_ism_test_idle.calls, 1);
+		KUNIT_EXPECT_FALSE(test, adev->dm.dc->idle_optimizations_allowed);
+
+		/* Run the hysteresis timer's event by hand. */
+		cancel_delayed_work(&acrtc->ism.delayed_work);
+		amdgpu_dm_ism_commit_event(&acrtc->ism,
+					   DM_ISM_EVENT_TIMER_ELAPSED);
+		KUNIT_EXPECT_EQ(test, (int)acrtc->ism.current_state,
+				(int)DM_ISM_STATE_OPTIMIZED_IDLE_SSO);
+		KUNIT_EXPECT_EQ(test, dm_ism_test_idle.calls, 2);
+		KUNIT_EXPECT_TRUE(test, dm_ism_test_idle.last_allow);
+		KUNIT_EXPECT_TRUE(test, adev->dm.dc->idle_optimizations_allowed);
+	}
+
+	amdgpu_dm_ism_flush(&acrtc->ism);
+}
+
+/**
+ * dm_test_ism_cursor_in_full_power_leaves_idle - FULL_POWER cursor is a no-op
+ * @test: KUnit test context
+ *
+ * A CRTC in FULL_POWER_RUNNING has no pending hysteresis timer that would
+ * allow idle again, so a cursor update there must not disallow idle;
+ * otherwise idle could stay off after the cursor stops.
+ */
+static void dm_test_ism_cursor_in_full_power_leaves_idle(struct kunit *test)
+{
+	struct amdgpu_device *adev;
+	struct amdgpu_crtc *acrtc = alloc_test_acrtc(test, &adev);
+	struct amdgpu_dm_ism_config config = dm_ism_test_cursor_config;
+
+	setup_commit_test(test, acrtc, &config);
+	adev->dm.dc->idle_optimizations_allowed = true;
+
+	scoped_guard(mutex, &adev->dm.dc_lock) {
+		amdgpu_dm_ism_commit_event(&acrtc->ism,
+					   DM_ISM_EVENT_BEGIN_CURSOR_UPDATE);
+		KUNIT_EXPECT_EQ(test, (int)acrtc->ism.current_state,
+				(int)DM_ISM_STATE_FULL_POWER_BUSY);
+		amdgpu_dm_ism_commit_event(&acrtc->ism,
+					   DM_ISM_EVENT_END_CURSOR_UPDATE);
+		KUNIT_EXPECT_EQ(test, (int)acrtc->ism.current_state,
+				(int)DM_ISM_STATE_FULL_POWER_RUNNING);
+
+		KUNIT_EXPECT_EQ(test, dm_ism_test_idle.calls, 0);
+		KUNIT_EXPECT_TRUE(test, adev->dm.dc->idle_optimizations_allowed);
+	}
+
+	amdgpu_dm_ism_flush(&acrtc->ism);
+}
+
 /**
  * dm_test_ism_exit_from_optimized_idle_disallows_idle - leaving OPTIMIZED_IDLE
  * @test: KUnit test context
@@ -1615,6 +1723,8 @@ static struct kunit_case dm_ism_test_cases[] = {
 	KUNIT_CASE(dm_test_ism_commit_allows_idle_on_optimized_idle),
 	KUNIT_CASE(dm_test_ism_commit_enables_sso_on_optimized_idle_sso),
 	KUNIT_CASE(dm_test_ism_commit_disallows_idle_on_timer_aborted),
+	KUNIT_CASE(dm_test_ism_cursor_in_hysteresis_disallows_idle),
+	KUNIT_CASE(dm_test_ism_cursor_in_full_power_leaves_idle),
 	/* dm_ism_dispatch_power_state previous-state arms */
 	KUNIT_CASE(dm_test_ism_exit_from_optimized_idle_disallows_idle),
 	KUNIT_CASE(dm_test_ism_exit_from_sso_disallows_idle),

