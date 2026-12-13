Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178566;
	b=J7V2FYmT/bUpH1cKGbSRlCZztCE1oE/TpgneyEttELPDRnGgyCLCDDQPAlBTjSGQhCTS
	 RqipkLTI0ix3TABcyFTlOuXxpw4gaZBRmCqMTcIYqW5oXk/yqa8cVdslkXCdIyGtdBA2K
	 BDsRmCND1Ze0m4eKxxE+6x4BCub8MqcWQD7uAg+XB69I7txo7XUEQT9K4tQd//25Qf3qt
	 r1OK2PRH5MqDZPTYxfbSAtJwIXODaxJc1D0/28TeDjVZD5ogQlslyKRW6LlKvvkkZmkj6
	 dBCaEkQBNx0T7sneZfA4XgmlR6rHiiHIg2pfdbGdEsLGKhqVq1kD1wDifsTCnr6bE7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178566;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xwB7K1nAxlkmz/+X8qf3z+nflU11EsDFLB3+RziUNCA=;
	b=2Lx1IgUuYa1As47LtuEI0U/HjD9Kz5nOM9yqkR6TPB9Nb1l5EdTAHEms55cXydXr2otx
	 YYIWbQMYMAuoMtF3/ckNERrS2JBrWLFz4PUTMhwrVzhijWT5BuPH39EVJcdsY3+SoIHHW
	 z0zZI8qGxzRopTYp6jCfL0qNeo1EdHD3wYrCwyum3PpMS+OQRhQwIjD/EsqJgq2vk3Hul
	 GeOJNL8HGXSLcOW3g6+IEN0XszYhD6lQrbqkglVA8MtTvQWoomyDLn3sdfZzUJfshJVSv
	 9PCl4vcjqbKbLPRVrGQNHpLIxDpp4mgsy3pRtMMXtDX0oJ5DxDUEi74J4ryJnFEljPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kjKajpJZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 615BB606A6AF;
	Sun, 13 Dec 2026 16:16:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kjKajpJZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 704071F00936;
	Sun, 13 Dec 2026 16:16:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178566;
	bh=xwB7K1nAxlkmz/+X8qf3z+nflU11EsDFLB3+RziUNCA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kjKajpJZEGlrR42xvfcd4NcBlYbh+v024lrujT57qhh9qKeatn/MFjlRkqUkURUSh
	 0VsGXbpw46koLLrUr3rI345+X/GRPhahpE4gD+IiFNhwE+jD5plI8C7tjxI7pTf8/H
	 zlNa5u8hojh4sNlfpb6XanQuHIzcM+XrnppmtD1WHMkIbm7+20d4/Ts9QN5wI3LevG
	 oZonlOGAMm/e7fERB/fZosSr3JyJ06GnAj7JEuU945tUF7wBS+i9AXJgxsBcyK5CAY
	 +2894kXssFgwsh46Y8vut415J0jr/FlOapx3NYwB1i67byCc0hzx8HejhSqVBBTK/i
	 VgkKkc6+AzTFQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 07/10] platform/x86: lenovo-yogabook: Free IRQ before yogabook_remove()
Date: Sun, 13 Dec 2026 16:13:25 +0000
Message-ID: <20261213161447.3225155-8-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213161447.3225155-1-lee@kernel.org>
References: <20261213161447.3225155-1-lee@kernel.org>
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

yogabook_pdev_remove() calls yogabook_remove(data) before
free_irq(data->pen_touch_irq, data).  Because pen_touch_irq remains
enabled while yogabook_remove() cancels data->work and calls
device_reprobe() on kbd_dev and dig_dev, a pen-touch interrupt firing in
that window can re-schedule data->work concurrently with teardown and
unbind kbd_dev or dig_dev again after reprobing.

Free data->pen_touch_irq before calling yogabook_remove(data) so
teardown runs in reverse initialisation order and yogabook_remove()'s
cancel_work_sync(&data->work) drains the work item once and for all.

Fixes: 6df1523fa0b7 ("platform/x86: lenovo-yogabook: Add platform driver support")
Closes: https://sashiko.dev/#/bug/linux-5a6b0327-79af-4117-975f-cd362aa3feca
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 drivers/platform/x86/lenovo/yogabook.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/platform/x86/lenovo/yogabook.c b/drivers/platform/x86/lenovo/yogabook.c
index ea8173200ed2..102f078f168d 100644
--- a/drivers/platform/x86/lenovo/yogabook.c
+++ b/drivers/platform/x86/lenovo/yogabook.c
@@ -524,9 +524,8 @@ static void yogabook_pdev_remove(struct platform_device *pdev)
 {
 	struct yogabook_data *data = platform_get_drvdata(pdev);
 
-	yogabook_remove(data);
 	free_irq(data->pen_touch_irq, data);
-	cancel_work_sync(&data->work);
+	yogabook_remove(data);
 	put_device(data->dig_dev);
 	put_device(data->kbd_dev);
 }
-- 
2.56.1.987.g2ec0ab4260-goog

