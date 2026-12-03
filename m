Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286514;
	b=l7sp/Ed9yPayYB16eMLpnnvGDF/C+TORkora4Tn0QIIdAsBuXGM6G0XwgZyPdldIbpKU
	 3x9LtsklidVeqnYtMMonT80HlCwF4edwn/3sLJEPrzRr758zHNg2RuJDlKPIl9QhH05f/
	 DO3SJG6fPuJJe3rtImQ9cXy+fNXglMeb1u0tFDC/+sSEqnmsFwBgXcyAxlyXd0JsBKR5X
	 hLxFQ6BXJDweD9xCGUtNMCXday9/NR/3rPF0CHQ0nAEh0M7pwhXQE3QFtogJBcrkhCo4+
	 Fhzo3M427W6AvoYr1Ab8bIDx/1XEFFpGUkdP80Y+zuKZErZnetaU24xtjZevxf4xUJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286514;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vrpjkFn4uASjMhVXaX9h2624Q8OBVNqc9UUECUQvAUA=;
	b=xbEuBSppSR+4I17nvTOTmtCJ1Shs+gbSKp0+7yxY1TxeNfkk97cxG4+5TJD7Vj3y0Ii6
	 LwWGnL0jQeDkljtQV2TapUnrbdTqri3RtgqBZ7R4Vfb8rKSDiPrG4FBOPLxkAm3E81DUM
	 Q7LjjbYm/oRozsIu4aKeMUIuAGG1o1vuqj+pn2DgXPXF9isrzuFMCzHSWrxfDKqKWVX4O
	 R4AWlR74QwnURHFoxzebh/95kQLv3LrrzHVWbJ65wkDbGgrp2AKWkQnz/6niL0Gn4Ey5g
	 OsTERZeprkO8C2dVlmWf6Rpg2qjelrcoYpQm92ETZR8jLiVhOIMmKplo9c6PkbkgxyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="muog/fO6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A91606A685;
	Thu,  3 Dec 2026 08:28:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=muog/fO6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF9471F00930;
	Thu,  3 Dec 2026 08:28:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286513;
	bh=vrpjkFn4uASjMhVXaX9h2624Q8OBVNqc9UUECUQvAUA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=muog/fO6Aufiin1qCY3pjBcKejCOFg/OPB5tj9WW2Uyggb2kwLkiU9T1KIUWEnKmk
	 kw6rMoXmkpc6TrfTdM7z1Z9lyYoIjw0UYW4C+I4gQ4mkaU+9Js6AcUW/jqvUlUKiJO
	 x8joPfzUpnuYlA9SxtZV1d7b6faBWA7s2gqPOVXz/jLrdJSUaybkF2D+vUtLguTOly
	 qThHTqvCC0D1kDVcRvORm9j5Y4TSXIaq1ah8o/nZ5jJPAuKkLFeNGJJfhN81EKPZvE
	 wtgshgX3tL/SlSjp+yssc1/0N2eFSOYFICFu6Xb845J+EfjP3HgRY0CGcnJdAwIQrd
	 CneTIpsD5y35w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Beleswar Padhi <b-padhi@ti.com>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Nishanth Menon <nm@ti.com>
Subject: [PATCH 10/10] mailbox: ti-msgmgr: Return -EIO on queue error in ti_msgmgr_send_data()
Date: Thu,  3 Dec 2026 08:28:10 +0000
Message-ID: <8e455ea37e1e8b0f1d477ebceced8e622cc26ecc.1796286447.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796286447.git.lee@kernel.org>
References: <cover.1796286447.git.lee@kernel.org>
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
Content-Transfer-Encoding: 8bit

ti_msgmgr_send_data() returns int, yet on a queue error it executes
return false, which evaluates to 0.  The mailbox core therefore treats
the failed submission as successful, marks the message active, and
stalls the channel.

Return -EIO when ti_msgmgr_queue_is_error() reports a queue error.

Fixes: a2b79838b891 ("mailbox: ti-msgmgr: Add support for Secure Proxy")
Closes: https://sashiko.dev/#/bug/linux-3733bc16-e5d3-42b3-b348-59454a5c7caf
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

Cc: Beleswar Padhi <b-padhi@ti.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Nishanth Menon <nm@ti.com>

 drivers/mailbox/ti-msgmgr.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mailbox/ti-msgmgr.c b/drivers/mailbox/ti-msgmgr.c
index d2d917b53c94..531c027edcf7 100644
--- a/drivers/mailbox/ti-msgmgr.c
+++ b/drivers/mailbox/ti-msgmgr.c
@@ -408,7 +408,7 @@ static int ti_msgmgr_send_data(struct mbox_chan *chan, void *data)
 
 	if (ti_msgmgr_queue_is_error(desc, qinst)) {
 		dev_err(dev, "Error on channel %s\n", qinst->name);
-		return false;
+		return -EIO;
 	}
 
 	if (desc->max_message_size < message->len) {
-- 
2.56.1.911.g883d8bcb20-goog

