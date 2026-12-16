Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407971;
	b=hVc+Xlp1f46w01E5v5DRirzvwBuiGWe88Jo1vnlMt6xO/IgMH9J6VHDshkZHtldDx4UZ
	 4WfcviccMiXZKw9qWdXCn8kMVx8fx4X+npxx3KTgTzZaumRzZS7th3u0nbegk0K/lRseO
	 y/yZ0bCcHthPcNCDi4/71Bh5EyxhC1AdhRXNVMOmjnNDUbDe5UPM/eY26MYaT3bweJ0d4
	 qSXZoGq9XUWgUXDT9I+76DjDnrVTbJ1DqsCpNgMe3N7jjyC91EhjZmVDXYVYC7+zibtTX
	 lUQfzwGqEF0owKNOVY/V1mpnUBMy+i1kS8Zb1bLdFXZHcTZ6LVoIcwKZ1ySvBXzXR1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407971;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=XTaouLv21aBqeChzYn2mSc58XRijynZmtDfnxXBlCHc=;
	b=IiCISpb6Iu3X8AuBEXY6HOjXeSkceS1NBbU/YoUTLMPJwUHJbkGQa+eTUyUZEv9p8FIF
	 nwbRscIRp0vzvIURdDJwXD2dxYwEDHsmw7ASj7FYH59K2l5n0e6tfhmiVGZoqICpGKIVh
	 WNV3ft0qWzWC+xHZLwOFHEDKhyevtfVyIOHwhiUBQwSFhmpAM+PSFgN3J+4A+hZe7qudd
	 Tsbgdb09R8usTDRqnrTt2nzalShh8iNNa1GPoysfM9A86ycFC45xv0K3RDePaTGLhvg6l
	 LmW/uf3MIhUgcnIfA34V/YwiQ86c8mpBE56Fb/8L1kw0RnKTeaqNT53DSVtQV34s4hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BypNrES6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6654606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 07:59:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BypNrES6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06F7C1F00936;
	Wed, 16 Dec 2026 07:59:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797407971;
	bh=XTaouLv21aBqeChzYn2mSc58XRijynZmtDfnxXBlCHc=;
	h=Subject:To:Cc:From:Date;
	b=BypNrES6dfWgK0WdMt7B2qg0fAmqf4UDcFzaT+j3BLkCCKvSB7NybwUooZgfIhj7k
	 wODCGS4fDWjReYaxuyovDLNH2Cew26VcGoqJTEd0j1T/Dq3weYd5QMnamEQR9ZEi5d
	 aQR4+0jjKA+9bww/w8AuSCKa2A3PA93qZB8xXJ8Y=
Subject: FAILED: patch "[PATCH] Input: pinephone-keyboard - fix firmware node reference leak" failed to apply to 6.1-stable tree
To: vulab@iscas.ac.cn,dmitry.torokhov@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 08:55:51 +0100
Message-ID: <2026121651-snitch-pulverize-15b0@gregkh>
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
git cherry-pick -x 7b4177c6edc89f3626798007704cb730d225fd94
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121651-snitch-pulverize-15b0@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 7b4177c6edc89f3626798007704cb730d225fd94 Mon Sep 17 00:00:00 2001
From: Wentao Liang <vulab@iscas.ac.cn>
Date: Fri, 6 Nov 2026 19:03:32 +0800
Subject: [PATCH] Input: pinephone-keyboard - fix firmware node reference leak

of_get_child_by_name() returns a reference which is stored in the
adapter's device but never released, leaking one reference on every
probe.

The adapter device needs its firmware node while it is registered, so keep
the reference for as long as the adapter lives: register the release as a
devres action before the adapter is added, so that it runs after the
adapter has been removed.

While here, use device_set_node() so that dev.fwnode and dev.of_node point
to the same node.

Fixes: 63c5eb157cfd ("Input: pinephone-keyboard - support the proxied I2C bus")
Reported-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Closes: https://lore.kernel.org/all/aqwBtYAcIiwSSMmK@google.com/
Cc: stable@vger.kernel.org
Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
Link: https://patch.msgid.link/20261106110332.422167-1-vulab@iscas.ac.cn
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>

diff --git a/drivers/input/keyboard/pinephone-keyboard.c b/drivers/input/keyboard/pinephone-keyboard.c
index 472bef6177f2..46a8cf58f79d 100644
--- a/drivers/input/keyboard/pinephone-keyboard.c
+++ b/drivers/input/keyboard/pinephone-keyboard.c
@@ -317,13 +317,18 @@ static void ppkb_close(struct input_dev *input)
 	ppkb_set_scan(client, false);
 }
 
+static void ppkb_put_fwnode(void *data)
+{
+	fwnode_handle_put(data);
+}
+
 static int ppkb_probe(struct i2c_client *client)
 {
 	struct device *dev = &client->dev;
 	unsigned int phys_rows, phys_cols;
 	struct pinephone_keyboard *ppkb;
 	u8 info[PPKB_MATRIX_SIZE + 1];
-	struct device_node *i2c_bus;
+	struct fwnode_handle *fwnode;
 	int ret;
 	int error;
 
@@ -371,15 +376,20 @@ static int ppkb_probe(struct i2c_client *client)
 
 	i2c_set_clientdata(client, ppkb);
 
-	i2c_bus = of_get_child_by_name(dev->of_node, "i2c");
-	if (i2c_bus) {
+	fwnode = device_get_named_child_node(dev, "i2c");
+	if (fwnode) {
 		ppkb->adapter.owner = THIS_MODULE;
 		ppkb->adapter.algo = &ppkb_adap_algo;
 		ppkb->adapter.algo_data = client;
 		ppkb->adapter.dev.parent = dev;
-		ppkb->adapter.dev.of_node = i2c_bus;
 		strscpy(ppkb->adapter.name, DRV_NAME, sizeof(ppkb->adapter.name));
 
+		error = devm_add_action_or_reset(dev, ppkb_put_fwnode, fwnode);
+		if (error)
+			return error;
+
+		device_set_node(&ppkb->adapter.dev, fwnode);
+
 		error = devm_i2c_add_adapter(dev, &ppkb->adapter);
 		if (error) {
 			dev_err(dev, "Failed to add I2C adapter: %d\n", error);

