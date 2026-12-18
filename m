Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797584401;
	b=4XIJjI0ZfeKxvPvCnnmUkOSP+Aygat8mW2ywxvuFToc32Idse09CYYrRHCANJ8dGSNZZ
	 dbkdLm4PBC58KjKg4wBXWSSFInCDzBh0AsFy7wq97gVwlrwX8eEuKvxuMoAa0EG+A/VA+
	 WdjJZhPhUqpKiLy1ChSTT6jhxtGkDhv7K9NKbBjPkhFu+r/XgXohbPaCU8VPoysKAiPls
	 fo0nYsmYXrSj083bXKpPn0enmkT7TNWlJ0gUeeG3NuFxtKoZ60tTevVLZJqoLqw6Ay8Vc
	 iO84yOPmZ5188LSc9TLPG3ITyFaLXuPbx4OW5FSwXcjbsK6IOwx+4p4nCHu0sV3QH9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584401;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rlB/z3vV6EwprE71vHFzO7rcQkqvzsTYTrmCzZReeYQ=;
	b=2zCrDfzhzUNr1fKdhfmWJH3QgHMr5LPJu3fj0VjTVqSk6GDPJ7h57v6FbPWhpFy/PdEJ
	 DOWIeHqUqmnNaEzbjZSwTpuQhrLQq5J4eGd1R+eC1F/kSamWTmU2FSZr6BPyBW10h6t4w
	 OAbjwSdTKPBN67sY3uiVqOe9XfB/jwsHUEi3LNOwj6XGAb74V+ZW8iH7kwQ5J5j6vUApK
	 VashKQ/ECJE+mjkDe6RePxRaeS49lJV4xBv7vOXgGzk8UpF1c1Xrrv1WTizEFNXURKAH3
	 eYXLUvYzDFFv+GhAMbztOZez3qNJmkBMZbWDL7TI3MsW1ncLYfuAcCPIUBYBEb32cCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dBdk6Mp1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 049A0606A32F;
	Fri, 18 Dec 2026 09:00:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dBdk6Mp1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797584400;
	b=hocH88KgCCX5iWwqTmrkQJNepou4u7lKv+XMtveQW1I0ENof3ETPBE5B8nXFpZuSkLBo
	 2ym5qk6NwjxtbJ/25IMefwsjRJRvnyU92jrJxuzkOi/it6KUm6IttTIMi8uHjrLMZBkiB
	 3LrE4T/o9zPG38wJRtPLGGfwKLffY60Upjn1h4Zg1jLwafPrwTVOtPUTmriT4E6vslxEo
	 SHVX8Xxq3dsEczNVn/M9IEwg8c30WgqtXmASkU2LuecuVhLUXV4wX2giYMpxZE7zpMEwP
	 rdeR0+aB/PtqglNfzrBPsGiV0oYDPUVKsP4fvJsYVSHpMw5KwW2T1k9lvIrZC3Hd7VA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797584400;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rlB/z3vV6EwprE71vHFzO7rcQkqvzsTYTrmCzZReeYQ=;
	b=CXW8UbARxahuwhSJqHiIdGLxB9XewCw8u64OUivH0QAyQsV4GtT4XrsyQWTgMK4GBoRa
	 oN6W5TM+0jyog4zPA7ly4c+45wa/PxziIHfk9dBCnQEfq6JLdQzObCdBEtKlHBfP6eDSh
	 G7nReBMNOmaSYzhWwRPFu657bQ/3SR/S80H6ye71TPrNxK8/Z5tOVQk3Ra2FSZ7pQIjT9
	 jcMG/6TQiK128hJ/QYIQg1n5/GMtKTdAydcywGVd63efaPq227aQ3Tob0JIx5tpJireay
	 TifjjtmbWvZYpNWhLnOP/Vlw7088VtKKvqHJiH6v9AN34oA64jE2R8MU9CONwIuBwWA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D86601F000D9;
	Fri, 18 Dec 2026 08:59:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584400;
	bh=rlB/z3vV6EwprE71vHFzO7rcQkqvzsTYTrmCzZReeYQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=dBdk6Mp1ug+xi+sACjNVm8/3i5lRgqBWDOaRlWt9gNPWBNErkg5jnNapT8zgGLOoO
	 r2hyxvii/n+6WndKjRjhT7IWF0mw5ePSRYluCBvsVjVObg9ZCHrfzwacxSZvNFirBa
	 Tbror9jtEEiWTWEyR0dgeYWdPPFQqv7sRMZhOR71iYx8fJzsDUCOMWNtU1JoDZPvi+
	 yd8uAnG+HUuWzFumVQgBtMQECUGCjjOF1vnieyDXRR2hscTsYbdgDbvwbZQsAWFtHK
	 BA/73l5j0Hf3BSlIWKz8oApOSbkCfPD0M0g3ckrVYbbldaxdUYpgcKRXIIFxRqYNbD
	 Oqs7+tI1LTwMA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 372B0496C7;
	Fri, 18 Dec 2026 08:59:59 +0000 (UTC)
From: Tom Song via B4 Relay <devnull+cucumber.salad.best@kernel.org>
Date: Fri, 18 Dec 2026 16:58:24 +0800
Subject: [PATCH] platform/x86/amd/pmc: Enable need_suspend_delay for
 MECHREVO GM5HG7A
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
Message-Id: <20261218-amd-pmc-gm5hg7a-v1-1-2a367118e419@salad.best>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrDuQBI3iVUoXYzLGKcRKoqUg3
 t1ol2/x/w6Zk3CGvtoh8VeyfOYC/ajATTQHRvHFYJSx2ugOKXpcosMQmym0hGPtrSPlrWoJSrU
 kHuV3H5+vv/M2vNmt1waO4wQrwnMocwAAAA==
X-Change-ID: 20261218-amd-pmc-gm5hg7a-f4d6ca0d607a
To: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, 
 Mario Limonciello <mario.limonciello@amd.com>, 
 Qingfei Meng <mqf080@gmail.com>, stable@vger.kernel.org, 
 Tom Song <cucumber@salad.best>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797584353; l=2056;
 i=cucumber@salad.best; s=20261214; h=from:subject:message-id;
 bh=ljeYIg6TU0l2yvxwSE57dPQPSs3ixSoCeTLHY6S9ai4=;
 b=xcmTuEhqMQ0T5Z/Mj7jHH/wDi3GXTFPOvoiuKGYxwD4AnEhV5LetdOl2XludftUoWYHLTrVit
 sIpSKiii6PbDrHBBO4GDDpeweqgLfrTFF9mgl9rOgF4GMrg5lc3URkV
X-Developer-Key: i=cucumber@salad.best; a=ed25519;
 pk=wmL+1yTeHzEssrS8V/vcw2BjIcXQd2bphy2nHlK8c6I=
X-Endpoint-Received: by B4 Relay for cucumber@salad.best/20261214 with
 auth_id=1872
X-Original-From: Tom Song <cucumber@salad.best>
Reply-To: cucumber@salad.best
Content-Transfer-Encoding: 7bit

From: Tom Song <cucumber@salad.best>

The MECHREVO Yilong15Pro Series GM5HG7A laptop suffers from an
unresponsive internal PS/2 keyboard after resuming from s2idle,
reporting `atkbd serio0: Failed to enable keyboard on isa0060/serio0`
and `Spurious ACK`.

This model already has an entry in `fwbug_list` using
`quirk_spurious_8042` to avoid spurious IRQ1 wakeups. Combine
`spurious_8042` and `need_suspend_delay` into a new quirk entry
`quirk_spurious_8042_need_suspend_delay` and switch this laptop to it.

Tested with `amd_pmc.delay_suspend=1` on both BIOS N.1.09MRO19
(Arch Linux 7.3.8) and BIOS N.1.10MRO28 (Fedora 7.3.8) after cold
EC power resets.

Reported-by: Qingfei Meng <mqf080@gmail.com>
Closes: https://lore.kernel.org/all/f8889b684bd17ba939427d1b83861850@gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Tom Song <cucumber@salad.best>
---
 drivers/platform/x86/amd/pmc/pmc-quirks.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/amd/pmc/pmc-quirks.c b/drivers/platform/x86/amd/pmc/pmc-quirks.c
index 26a9388319af..24aa3e085ee7 100644
--- a/drivers/platform/x86/amd/pmc/pmc-quirks.c
+++ b/drivers/platform/x86/amd/pmc/pmc-quirks.c
@@ -38,6 +38,11 @@ static struct quirk_entry quirk_s2idle_need_suspend_delay = {
 	.need_suspend_delay = true,
 };
 
+static struct quirk_entry quirk_spurious_8042_need_suspend_delay = {
+	.spurious_8042 = true,
+	.need_suspend_delay = true,
+};
+
 static const struct dmi_system_id fwbug_list[] = {
 	{
 		.ident = "L14 Gen2 AMD",
@@ -368,7 +373,7 @@ static const struct dmi_system_id fwbug_list[] = {
 	},
 	{
 		.ident = "MECHREVO Yilong15Pro Series GM5HG7A",
-		.driver_data = &quirk_spurious_8042,
+		.driver_data = &quirk_spurious_8042_need_suspend_delay,
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "MECHREVO"),
 			DMI_MATCH(DMI_PRODUCT_NAME, "Yilong15Pro Series GM5HG7A"),

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-amd-pmc-gm5hg7a-f4d6ca0d607a

Best regards,
--  
Tom Song <cucumber@salad.best>


