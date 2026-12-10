Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933518;
	b=fkqIcRZF4ZbFyAMl+qB3tU5lzKdXQCahPKxrtQWxpyxwUcAWvgucY0ORwH6hlWHWipSZ
	 AOUVK5UpGePacscVqxqy8hBfKFg/XFXKB6m30fGZsgbI0eGTAdbOqVCkDLI1CrjEgEbS6
	 SjrUzbVcddwJvDzT/wcttmkO16TbMxX79jWyk3x1d7b1hOB4cgdJZtrXuKSf/dgX/5V78
	 sIbMdLLcYu8qKXS+Lgc/GycHflRoHfCu9LPfCm74imX3Bgft7Pb/Fs3kbCPx1uQUV4KPr
	 WAyQzvF0utn8sgIgbqXLiQ89XRqaA16+zsum8TY6+yvAJAKq33+tqnNY82CjCIOZEEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933518;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vMRdwLyv8T3A7ctz6s1cmhjGInGPoFijoArO5pb9VYk=;
	b=Mg3EohsUR+Qvey49mskDXeLqbATofigPrtv6hnLZYoF7vDElpEp0faGyKzDpcj1O5D3k
	 IgdssO7AUA5+G7a4PdeXoB9oqRfFLb/PQlcIs6oydlvOrSnVHftcXM5n1WiCn9pTEmWD5
	 /HwUsAT3ikg1ggsFVx8GeR4Mz1ZwjHlcnM5JRyOP3ImNDa6PYbSL+GlzXT5AMIW+43gXK
	 BD4fV65vc9wt+IuuYIpt4RNo1HhGh+TzXnzg6e6WQLLI4JZSfad7rHNMdw8v1wpW0ENFC
	 xaKiQWWvuPXGg5RoCwo86hENnRjYSxAFBQsLd6YHHjdNE4Nh3N3vLXNzawyUfXPLrvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Avvxwii4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1158C606A327;
	Thu, 10 Dec 2026 20:11:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Avvxwii4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46BB21F00A06;
	Thu, 10 Dec 2026 20:11:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933517;
	bh=vMRdwLyv8T3A7ctz6s1cmhjGInGPoFijoArO5pb9VYk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Avvxwii4GoN6chA9HRdtwzhFIl/8gAGLcu0phzO7xoV/amw1q1vlRU2QUZfSKxEud
	 ZK7Z7bbYZS521bGpUdmeJ2TYh7NwOU6zQM2JBOdWYAwJ0QBwX63brKMrmiV50O4wkc
	 53XI/Bmjn5/frZiI86sJAyn6o8vyirVXHveV04f//pUe0Ms4zZjreEVT/OQGIviiHu
	 muj0oKxz8efFyFkONWTS31O1CykceJi0YUpkN95jOmwtZJvs/AwAGlms5ZlUq7o6z3
	 IvprXh2kifedYmKjM2x9MEW+tv/fRCvMCROuF4JWodKyE83JRD9jFetV11IU0A7woJ
	 aGufShDuJZ9/g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Sai Masarapu <Sai.Masarapu@imgtec.com>,
	Naidu Tellapati <naidu.tellapati@gmail.com>,
	Thierry Reding <thierry.reding@gmail.com>,
	Andrew Bresticker <abrestic@chromium.org>,
	Vladimir Zapolskiy <vladimir_zapolskiy@mentor.com>,
	linux-pwm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [RESEND v2 5/5] pwm: img: Unregister PWM chip before disabling runtime PM and clocks
Date: Thu, 10 Dec 2026 20:10:47 +0000
Message-ID: <20261210201114.3564859-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210201114.3564859-1-lee@kernel.org>
References: <20261210201114.3564859-1-lee@kernel.org>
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

img_pwm_remove() disables runtime PM and gates the peripheral clocks via
img_pwm_runtime_suspend() before calling pwmchip_remove().  While the
PWM chip is still registered, a consumer can call img_pwm_apply(), where
pm_runtime_resume_and_get() fails with -EACCES or img_pwm_disable()
writes to unclocked registers after img_pwm_runtime_suspend() has gated
the clocks.

Call pwmchip_remove() before disabling runtime PM, clearing autosuspend,
and suspending the device.  Because chip and its private data are
allocated with devm_pwmchip_alloc(), driver data remains valid for any
pending runtime PM callbacks invoked during pm_runtime_disable() and
img_pwm_runtime_suspend() until devres teardown runs after
img_pwm_remove() returns.

Fixes: 277bb6a29e00 ("pwm: Imagination Technologies PWM DAC driver")
Closes: https://sashiko.dev/#/bug/linux-b06bab8d-dbf2-4ba2-9f5d-c5e141076abd
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/pwm/pwm-img.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/pwm/pwm-img.c b/drivers/pwm/pwm-img.c
index 34e6d68b1d0d..e27155de6cfa 100644
--- a/drivers/pwm/pwm-img.c
+++ b/drivers/pwm/pwm-img.c
@@ -337,11 +337,12 @@ static void img_pwm_remove(struct platform_device *pdev)
 {
 	struct pwm_chip *chip = platform_get_drvdata(pdev);
 
-	pm_runtime_disable(&pdev->dev);
-	if (!pm_runtime_status_suspended(&pdev->dev))
-		img_pwm_runtime_suspend(&pdev->dev);
-
 	pwmchip_remove(chip);
+
+	pm_runtime_disable(&pdev->dev);
+	pm_runtime_dont_use_autosuspend(&pdev->dev);
+	if (!pm_runtime_status_suspended(&pdev->dev))
+		img_pwm_runtime_suspend(&pdev->dev);
 }
 
 #ifdef CONFIG_PM_SLEEP
-- 
2.56.1.987.g2ec0ab4260-goog

