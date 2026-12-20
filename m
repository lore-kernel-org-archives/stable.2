Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784757;
	b=1KuOaHWXubRAjA3jTt1y/ypuUk5f4HtehaD/FLgaOpKf3hQQuACe6p99kNKSlGkakhDz
	 2YttyvooiH8wZYOLpq/kj4xZnFGHbumYFOJbbmZBcUCRa9GNGlNRRr+50VsjYZD+2eZQE
	 5on6+zOnezbU2VVfed5Q5jsg50aQZdDgrYmbkipvtOceFg2WmJ1GbyyADbDfm/4fQ4rTG
	 X5gl0FucMDdkgsqG39F9BErDBIh19nXgJEZqglCORK/tsivsR7N4wUEmarVLo/xmXjmMx
	 s/229oVmqLs7FE926N3rcKXiFCKD/r1rP2UUnMnqJvq0nFtbASkdVcT+KZ0EqOcF9Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784757;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ATmpfd4ae+x588PoLA0ihnBjq8bwC7qbWv9u8OY+8lU=;
	b=CoUD6EwGWtq9FcHExS+04GS936LM0HISUkQ/lhSU4uEDBwOUS1oePRcQhjMMndfFRGo3
	 OxE4jFRlbZtRvHpNUTzP1s27WLUVps2h4a1y1j891BYyJy85Gqk5CSpztLg9FSA1ekXk3
	 ik9hEMfus/Cy1+mWNtFQwjcefkepc8+CXafhTCFqhxxbkwUJOfEYifBo/69nIAtaaEth2
	 w80xR7CZuv48qebLVQS5IbmUgXyR+oFM0Gmr+0VAAUxgHIbA1MwNWycJ4mxuAv7dwKZbr
	 d4rJKsZ/LkgeyTpyEtNt1aISNADlke8RdH1p4Tv+gTFGiUWNFYyKNWxq5HIevvbog8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WRSeLyrL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8488606A325
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 16:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WRSeLyrL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D953C1F000D9;
	Sun, 20 Dec 2026 16:39:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797784757;
	bh=ATmpfd4ae+x588PoLA0ihnBjq8bwC7qbWv9u8OY+8lU=;
	h=Subject:To:Cc:From:Date;
	b=WRSeLyrL3JlYJAIye05pD+FDae+8A4P+inQUF+g8OdTha7EVGkRwRhJlH4AGRzDja
	 lVfgj7U5DRQoM7WjTJAn2OoLVndMNIHkqIN+os2jfs/Ug1UKN0i64uW6DkWVGCLWL0
	 wPqo3bZNaRxvURT9Zh8zfTg4lJ87qpBXNIV3nLpE=
Subject: FAILED: patch "[PATCH] i2c: muxes: pca954x: free parent IRQ before dismantling IRQ" failed to apply to 6.1-stable tree
To: psanman@juniper.net,andi.shyti@kernel.org,stable@vger.kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 17:37:12 +0100
Message-ID: <2026122012-morbidly-roundup-d7da@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x d4f750317ec2bee784c3ee64f598883b737ba622
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122012-morbidly-roundup-d7da@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From d4f750317ec2bee784c3ee64f598883b737ba622 Mon Sep 17 00:00:00 2001
From: Sanman Pradhan <psanman@juniper.net>
Date: Thu, 3 Sep 2026 23:44:31 +0000
Subject: [PATCH] i2c: muxes: pca954x: free parent IRQ before dismantling IRQ
 domain

When the chip has an interrupt, the parent IRQ threaded handler reads the
mux status register and dispatches nested child IRQs via
handle_nested_irq(irq_find_mapping(data->irq, ...)).  The parent IRQ is
requested with devm_request_threaded_irq(), so without an explicit free
it is only released after pca954x_remove() returns, i.e. after the IRQ
domain has already been removed in pca954x_cleanup().  A parent interrupt
arriving in that window would look up a mapping in a domain that no
longer exists.

Track whether the parent IRQ was requested and free it in
pca954x_cleanup() before the IRQ domain is torn down.  The parent IRQ is
requested with IRQF_SHARED, so free it only after the child adapters have
been removed: this lets the child drivers quiesce their own interrupt
sources first and avoids leaving the shared line asserted with no handler
while children still exist.  This keeps the ordering as: remove child
adapters, free the parent IRQ, dispose the child mappings and remove the
domain, then disable the regulator.

The flag also keeps the probe error-unwind path correct, since
pca954x_cleanup() is reused there and the parent IRQ may not have been
requested yet.

Fixes: f2114795f721 ("i2c: mux: pca954x: Add interrupt controller support")
Signed-off-by: Sanman Pradhan <psanman@juniper.net>
Cc: <stable@vger.kernel.org> # v4.11+
Signed-off-by: Andi Shyti <andi.shyti@kernel.org>
Link: https://patch.msgid.link/20260903234410.1896930-3-sanman.pradhan@hpe.com

diff --git a/drivers/i2c/muxes/i2c-mux-pca954x.c b/drivers/i2c/muxes/i2c-mux-pca954x.c
index 12b7eccd2fef..c698f6e8d80c 100644
--- a/drivers/i2c/muxes/i2c-mux-pca954x.c
+++ b/drivers/i2c/muxes/i2c-mux-pca954x.c
@@ -116,6 +116,7 @@ struct pca954x {
 	struct irq_domain *irq;
 	unsigned int irq_mask;
 	raw_spinlock_t lock;
+	bool irq_requested;
 	struct regulator *supply;
 
 	struct gpio_desc *reset_gpio;
@@ -468,6 +469,11 @@ static void pca954x_cleanup(struct i2c_mux_core *muxc)
 
 	i2c_mux_del_adapters(muxc);
 
+	if (data->irq_requested) {
+		devm_free_irq(&data->client->dev, data->client->irq, data);
+		data->irq_requested = false;
+	}
+
 	if (data->irq) {
 		for (c = 0; c < data->chip->nchans; c++) {
 			irq = irq_find_mapping(data->irq, c);
@@ -656,6 +662,7 @@ static int pca954x_probe(struct i2c_client *client)
 						"pca954x", data);
 		if (ret)
 			goto fail_cleanup;
+		data->irq_requested = true;
 	}
 
 	/*

