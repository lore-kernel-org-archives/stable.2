Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345720;
	b=Z5TeyK/YdfgPzQG4n5JdpyJABpxpO5AgMpvfY974DLT5kVjqBm/FNZIZYlBTslW+avlx
	 rWr41k6jpNEkAE9JAR5mXAGQIYdB8o7EUy2Ru2B4pXFLUfCu0q9jLmAHfZszrN7adtm1I
	 42s1LMoUjH03jrbHHHjHBSXjBqVHbIxZbsJDEn8+7v6WinheVv4JrsdAJs47s+FdNsiGd
	 7YP+py9Z+9SLBQZMDaYfRuOao0BMj8vokgW1370bha6H8xlv4T+I8MSs+xFjHW7QigPa+
	 EtsoX0PVEBSgXeOyO7973UbBmwomoSelI4RyhJwPU0vA+giXD12uyec2CWdvvb60yTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345720;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6tLe7bdn9vki4EqsEEUUPNAHbVcmfZBhX4F72bejsWo=;
	b=navpZo9mDF0s9QYYzvWHSjqte2LE6bYHYPz+uNpZZ+dbfl6pUOQYB5oA0xMtwsk59q8L
	 JXiHuqq3t8FH3L50F48JNjcp0NHgTZDdjs5WNzxqX66nlX7mcM6zbhI8UoUxO7zmoZOBG
	 +3fqWM3s7UzuePRcZzx3nrlu/VUdoO66mDX1U1SQfPCRrJzI3F+pwmq92hr4leQfB5KeC
	 OrtD6c/M9YEGTb34tzWtQeKTxVQLXKCriEoLWkP3G+y4inyfI2qkH3SsCSb2DebWZ84t0
	 v1PijS0uBqFqA0z+MFHKobVSBN4RMRIXYUK5e677y52ohlJ3UVvNkk+GUSz8Smdl0Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RUG5m6Nj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A58606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RUG5m6Nj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF9DE1F00936;
	Tue, 15 Dec 2026 14:41:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797345720;
	bh=6tLe7bdn9vki4EqsEEUUPNAHbVcmfZBhX4F72bejsWo=;
	h=Subject:To:Cc:From:Date;
	b=RUG5m6NjseQDQ5hr4gcwSCVYi8Wxuk+7tKH3eCuo23gK+HIQ7+TM80OzD97GKZawZ
	 ODPhNc5PMKoIyEnjPsTFBFwkMjlnWoY0IOK+/oJbLlDwiwA1Mer6av3HDYK5+6eYNE
	 zIB0vGfKfFz4737gjpwMrSWePSkmD+rwqtQbc4sE=
Subject: FAILED: patch "[PATCH] drm/amd/display: Honor the Replay stream regeneration wait" failed to apply to 7.3-stable tree
To: hvanzyll@amd.com,Wayne.Lin@amd.com,alexander.deucher@amd.com,daniel.wheeler@amd.com,leon.huang1@amd.com,mario.limonciello@amd.com,pinglei.lin@amd.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:39:08 +0100
Message-ID: <2026121508-crewmate-triangle-29b1@gregkh>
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
git cherry-pick -x bdad2ec8a2cec24dd4c5ece8257c0bfcbb67f8b2
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121508-crewmate-triangle-29b1@gregkh' --subject-prefix 'PATCH 7.3.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From bdad2ec8a2cec24dd4c5ece8257c0bfcbb67f8b2 Mon Sep 17 00:00:00 2001
From: Harry VanZyllDeJong <hvanzyll@amd.com>
Date: Fri, 6 Nov 2026 13:23:21 -0500
Subject: [PATCH] drm/amd/display: Honor the Replay stream regeneration wait
 event

[Why]
The shared FreeSync Replay inactive mask omits the stream regeneration
wait event. Replay can become eligible before the regeneration wait
period expires after stream enable.

[How]
Include the regeneration wait in the inactive mask. Exercise the
public event API to verify nominal coasting while waiting and
restoration of static-screen coasting after the event clears.

Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Reviewed-by: Wayne Lin <Wayne.Lin@amd.com>
Cc: Leon Huang <leon.huang1@amd.com>
Cc: Mario Limonciello <mario.limonciello@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Harry VanZyllDeJong <hvanzyll@amd.com>
Signed-off-by: James Lin <pinglei.lin@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit db4fc9cdb52e678dea1c07676f16e3b6fa8a865a)
Cc: stable@vger.kernel.org

diff --git a/drivers/gpu/drm/amd/display/modules/power/power_replay.c b/drivers/gpu/drm/amd/display/modules/power/power_replay.c
index 666585b7e00c..8e2fab1db13c 100644
--- a/drivers/gpu/drm/amd/display/modules/power/power_replay.c
+++ b/drivers/gpu/drm/amd/display/modules/power/power_replay.c
@@ -232,6 +232,7 @@ static bool mod_power_update_replay_active_status(unsigned int active_replay_eve
 			replay_event_sleep_resume |
 			replay_event_disable_in_AC |
 			replay_event_disable_replay_while_detect_display |
+			replay_event_waiting_stream_regen |
 			replay_event_infopacket |
 			replay_event_crc_window_active))
 		return false;

