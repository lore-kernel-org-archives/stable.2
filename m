Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798146144;
	b=L6dxtJzL75RWz+/3qxzlovYPYgZokUDC44gKCD2ITF92SybLXL/WKPE4POTvAFcdfxSN
	 upkTWZRpfL7fk7NDtirWnr5Od+iTuwiM3zbZjmp18Vc/8S+vZUz4zIKOZsUgeZhtiSi+8
	 rqSAIN/iHozQzxLdPvg8qDvaTlsiUhIF9dsk9835zZtoRBHM8Scfml0EDy1cLCKM7qHOr
	 UUc20fVg6iapNPgd/uGrVJHDnanjN4qolkmhI6KG0jc9R+VuoWwRut4WbM3dVt2UYuZ6y
	 iqN03yIP39IHCI4I/rC5jlTjJxQfBxsqdKYezeETgZK3UotqaiIEvGZYX9tKw5nWPpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798146144;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=enYTgqRMBubwOajayfwb/T4oYPS0bZZGJH61mepK82E=;
	b=O2duAeBduyUxTWfWIPXf/DpB32SWlqdg1hQImsTf4C5IS5tKxEn7ysx/MjY62CVbB2QU
	 1CUouCdkCGqT4+cZyQJcJmCyuIbyd36SJUTCFLzO7WEv9TZECnwhncfwI4VH1LX4zzOb9
	 YoFKbZPss72gZ8LNo+MKcOotlXf+V4pKHWSagMfRADEpbTqF52uHAc4QA/gDaesxGpS7K
	 vPvAaFjOos+rRY0ZfB5fCt6iQRPVhtyqOKDO+PPhXFwQxYvvUHrWKl6lVBmFuJFCV/p94
	 yV8QkiFuJzGkjPeInQae1jOUkrpcaRcEMTe5D6eGW+ruv5afIrGVo2nNo3oOtXpIlzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aItyf1/z";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6E49606A31A;
	Thu, 24 Dec 2026 21:02:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aItyf1/z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798146144;
	b=wp1Uegp9D45hX0i3roAj+06AWLe3z/gENlao7VQvn7ltqSETQVE5ipM9n7XB9UpVaRmJ
	 a0TUON8SYORdDJXK62YO56/1roNmtuodKq2CvsyQO87yXOSSv1gwaj7b/6IlKq4Hd1CAQ
	 xL1c5fKHA3fMWLB/kakqZqflIQBZJzPokft5ZaksfhjblQSipvwemX421dCQnS5ZhPpWQ
	 tTqvS/WdquuoGg+82SP1cUDzZL4mVUpTuxWTSX83/jQp32MSx1A8JXZRymuqIOwJ4qxrM
	 uf3bY2jOFq5+JOe6lTOF8E6Ax7dAXdo89vTK4MV6t66L9ZrJUmOgZiygFAMFTJZqOBA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798146144;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=enYTgqRMBubwOajayfwb/T4oYPS0bZZGJH61mepK82E=;
	b=D4JlczIMQOPanuaeMMYv+ZL3IFxvWgEYoWIyzLYqqy6mgJa6s7+CxVccKbjR+7SsvB+C
	 ievOmsKhI5vF7MAunE9HCAviqu4DR8ImuLUCWx/cuigaJmc0KDu6T0YiO17hgru1je4WX
	 O9vdvN2GuBvVL1AImvn9aX2pFQLbKIkt4LDS9aYZpunszl+hmchJNnuQtNgaNHaMP/Vzb
	 aBLGEaoNqNSQZ/6U4Cj2XsIG0YFjDU12GQSsv8y27W7N2BEy2e5lx+mwBBSfm9hR8obqk
	 UNeE50b+330zbABmeQdv6y8vJrsSLC9rp1vHIBAu7IHAKc4JXaEPLIbxpdVykGPxKvw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A2A201F000DC;
	Thu, 24 Dec 2026 21:02:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798146144;
	bh=enYTgqRMBubwOajayfwb/T4oYPS0bZZGJH61mepK82E=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=aItyf1/z5CcdZ+Bmo2626iEuOGvHxjhSNFF8L3mah9XKLvT4yricUs/AazUk14G+z
	 gVz0w+eVtS8irOXC2HfEuEjWAgMTJYCTVMMaaba86mYUr3Ja/gPrcaFUD/R4UlNHrm
	 +M07cSA0/XxMETzS/rvwGYvlj8Q1AaMYDYIOHyZGy5UQudlA0Tqee+TtlzbnoUU17V
	 Q85RtmcroeGyTmsHwjKJXE7dC3dNlQXZfygn/JTMrLy3ecYizarDoGepgA/PLrPqgG
	 /DLS6OEAxi+0jL71KZHoknvnH6WFmq08sRb/mmF/kJDQui5OmZd9svAKWCODNHkaNV
	 pOPqAS+EB4dIg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 32837576A7;
	Thu, 24 Dec 2026 21:02:23 +0000 (UTC)
From: Ruiqi Liu via B4 Relay <devnull+Pnut.vip.qq.com@kernel.org>
Date: Fri, 25 Dec 2026 05:02:22 +0800
Subject: [PATCH] regulator: core: Fix suspend_*_state sysfs output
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
Message-Id: <20261225-b4-regulator-suspend-state-show-v1-1-36791028a08f@vip.qq.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWNQQ7CMAwEv1L5jCUSoAS+gjjEjWmDIKnsBJCq/
 p0WjjNazU6gLJEVzs0Ewq+oMacFzKaBbvCpZ4xhYbBb2xprD0h7FO7rw5csqFVHTgG1+MKoQ36
 jc+bodqElohMslVH4Fj+/h8v1z1rpzl1Zs+uCvDKS+NQNq3p6LSwwz18RxqFGnAAAAA==
X-Change-ID: 20261225-b4-regulator-suspend-state-show-881783d6bbb9
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Ruiqi Liu <Pnut@vip.qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798146142; l=5251;
 i=Pnut@vip.qq.com; s=20261224; h=from:subject:message-id;
 bh=zKcBsYcybHsJv03ha8hrA6ucfScN87merqeBGHcHXVw=;
 b=UzbB3TIcIjlKjzkomBiuAvo3zstFvjWwoVPRE+8xl/dvZ3gk/SKPhgUSNCc5rGu/CSmyZWWQ0
 ffFyVXluWDnAQaCD1nTmVjCSS0OCfJbKHHdRxbNSvC+3mYWa7ZXLbRE
X-Developer-Key: i=Pnut@vip.qq.com; a=ed25519;
 pk=CdIoF9l3A1vHgPJXQ58zcWntxB44bGqWSczMOfSm8Xk=
X-Endpoint-Received: by B4 Relay for Pnut@vip.qq.com/20261224 with
 auth_id=1990
X-Original-From: Ruiqi Liu <Pnut@vip.qq.com>
Reply-To: Pnut@vip.qq.com
Content-Transfer-Encoding: 7bit

From: Ruiqi Liu <Pnut@vip.qq.com>

Commit 72069f9957a1 ("regulator: leave one item to record whether
regulator is enabled") encoded struct regulator_state.enabled as
DO_NOTHING_IN_SUSPEND (-1), DISABLE_IN_SUSPEND (0), and
ENABLE_IN_SUSPEND (1), matching regulator_print_state() (>0 for
"enabled", 0 for "disabled", <0 for "unknown").

Commit 3edd79cf5a44 ("regulator: Fix 'do-nothing' value for regulators
without suspend state") shifted these values to
DO_NOTHING_IN_SUSPEND (0), DISABLE_IN_SUSPEND (1), and
ENABLE_IN_SUSPEND (2) so zero-initialized constraints default to doing
nothing, but missed updating suspend_mem_state_show(),
suspend_disk_state_show(), and suspend_standby_state_show(). As a
result, all three sysfs attributes report "enabled" for
DISABLE_IN_SUSPEND and "disabled" for DO_NOTHING_IN_SUSPEND instead of
the "enabled", "disabled", and "unknown" strings documented in
Documentation/ABI/testing/sysfs-class-regulator.

Add a dedicated regulator_print_suspend_state() helper that decodes
ENABLE_IN_SUSPEND, DISABLE_IN_SUSPEND, and DO_NOTHING_IN_SUSPEND
explicitly, leaving regulator_print_state() unchanged for state_show().

Fixes: 3edd79cf5a44 ("regulator: Fix 'do-nothing' value for regulators without suspend state")
Cc: stable@vger.kernel.org
Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
Testing (Cool Pi CM5 GenBook RK3588, 7.3.10-edge-reg23 carrying this
patch and the orthogonal RK806 LDO is_enabled fix, 2 boots:
initial boot + warm reboot):
- Static / compile:
  * make ARCH=arm64 W=1 drivers/regulator/core.o: 0 warnings; verified
    arm64 disassembly of suspend_{mem,disk,standby}_state_show() and
    unchanged state_show().
  * scripts/checkpatch.pl --strict: 0 errors, 0 warnings, 0 checks.
- RED (unpatched 7.3.10-edge, stock DTB, 36 regulators):
  * 18/18 regulator-off-in-suspend rails report
    suspend_mem_state=enabled (inverted).
  * 6/6 regulator-on-in-suspend rails report suspend_mem_state=enabled.
  * 12/12 rails without regulator-state-mem report
    suspend_mem_state=disabled (wrong).
  * 36/36 rails without regulator-state-{disk,standby} report
    suspend_disk_state=disabled and suspend_standby_state=disabled.
- GREEN (patched 7.3.10-edge-reg23, Boot 1 + Warm Reboot 2, 36/36):
  * 18/18 regulator-off-in-suspend rails flip
    suspend_mem_state: enabled -> disabled.
  * 6/6 regulator-on-in-suspend rails remain suspend_mem_state=enabled.
  * 12/12 rails without regulator-state-mem flip
    suspend_mem_state: disabled -> unknown.
  * 36/36 rails without regulator-state-{disk,standby} flip both
    suspend_disk_state and suspend_standby_state: disabled -> unknown.
  * 100% 1-to-1 match against rk3588-coolpi-cm5.dtsi +
    rk3588-coolpi-cm5-genbook.dts; state_show() unaffected; 0 failed
    units, 0 Oops/BUG/SError across both boots.

Tool-assisted development disclosure (per
Documentation/process/generated-content.rst):
- Root-cause audit, patch authoring, static/compile validation, and
  live RK3588 hardware-in-the-loop verification: Antigravity CLI
  (Gemini Neon).
- Independent adversarial ABI, code, and raw HIL log audit:
  Antigravity CLI (Gemini Carbon, High).
---
 drivers/regulator/core.c | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/drivers/regulator/core.c b/drivers/regulator/core.c
index 14422cfe8..0d998cad2 100644
--- a/drivers/regulator/core.c
+++ b/drivers/regulator/core.c
@@ -885,13 +885,26 @@ static ssize_t suspend_standby_mode_show(struct device *dev,
 }
 static DEVICE_ATTR_RO(suspend_standby_mode);
 
+static ssize_t regulator_print_suspend_state(char *buf, int state)
+{
+	switch (state) {
+	case ENABLE_IN_SUSPEND:
+		return sysfs_emit(buf, "enabled\n");
+	case DISABLE_IN_SUSPEND:
+		return sysfs_emit(buf, "disabled\n");
+	case DO_NOTHING_IN_SUSPEND:
+	default:
+		return sysfs_emit(buf, "unknown\n");
+	}
+}
+
 static ssize_t suspend_mem_state_show(struct device *dev,
 				      struct device_attribute *attr, char *buf)
 {
 	struct regulator_dev *rdev = dev_get_drvdata(dev);
 
-	return regulator_print_state(buf,
-			rdev->constraints->state_mem.enabled);
+	return regulator_print_suspend_state(buf,
+					     rdev->constraints->state_mem.enabled);
 }
 static DEVICE_ATTR_RO(suspend_mem_state);
 
@@ -900,8 +913,8 @@ static ssize_t suspend_disk_state_show(struct device *dev,
 {
 	struct regulator_dev *rdev = dev_get_drvdata(dev);
 
-	return regulator_print_state(buf,
-			rdev->constraints->state_disk.enabled);
+	return regulator_print_suspend_state(buf,
+					     rdev->constraints->state_disk.enabled);
 }
 static DEVICE_ATTR_RO(suspend_disk_state);
 
@@ -910,8 +923,8 @@ static ssize_t suspend_standby_state_show(struct device *dev,
 {
 	struct regulator_dev *rdev = dev_get_drvdata(dev);
 
-	return regulator_print_state(buf,
-			rdev->constraints->state_standby.enabled);
+	return regulator_print_suspend_state(buf,
+					     rdev->constraints->state_standby.enabled);
 }
 static DEVICE_ATTR_RO(suspend_standby_state);
 

---
base-commit: f0457033b41dc8e59db6532666f1f9024c1b4418
change-id: 20261225-b4-regulator-suspend-state-show-881783d6bbb9

Best regards,
--  
Ruiqi Liu <Pnut@vip.qq.com>


