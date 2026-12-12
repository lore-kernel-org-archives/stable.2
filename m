Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797059592;
	b=gaMOLEj/ywZSh4Uq97v24DXH+EQXq8hb17r+Z0CNP1jBg/R9sgNPrySL94J8LsGb0DPu
	 +LG6tgq+shpkmRVk0/C1Ovj8d3fqZY+bpL52ENgg0Qt2pawuF4PQx70FqrQtE71hyXVQU
	 0yManIMRaMT2KPWTORPAHU/YYQckmxs0t2XfooA2WkNCY7d+/AJNVTJTmyw4a9ecHMtMY
	 jx34plj7hyCGcRQsvArBwb9XpWeUX6ysaPRTPFMmp2pQnXEE2uGvjFetSHW84BtFgRnm4
	 PVnAR31DZJgPWKFqpxnDhphtZvN/riVlhlOwJkDV322YM73TRQRAU2fpghQmcWzagzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797059592;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+VBJrLIRasSHVHI0J1UumoSwOdwFtd48TU/i45wu0RE=;
	b=e6EuAfePQAUn7XDrNLkVLVrB0/RNIQUKnZWct3zDszWCTahu4bZjMI4qjgikeKWHrSCX
	 BitIjmJoHHO1A2DQ4UTNYluhpKEyxR9LWGvkdjBgAM2qSxHkc2Xct0x2Ufud9Iuzng+J3
	 KVGDC+SWCYFBspcJ8ip+Mxb3YW6ExT5WZV8YSN8roIuJp7b1IUvaNbtwXHfsEI+Umxaoe
	 pIx2X838ojOd3/U6/N+T80lNeZfWnY0+nUcAS5WZebyt4itjGGua+PWa/nePNKGejBt9J
	 GhYaxq2CRA8DAxrp1x+uv5hTCJ4dF0D2PXZrNO0RJAYIHaDm7qx3veZ0qsKs5KK1xXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=ID82JeBc;
	arc=none smtp.remote-ip=162.62.58.216
Received: from out162-62-58-216.mail.qq.com (out162-62-58-216.mail.qq.com [162.62.58.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E0AF606A325;
	Sat, 12 Dec 2026 07:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E0AF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=ID82JeBc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797059578;
	bh=+VBJrLIRasSHVHI0J1UumoSwOdwFtd48TU/i45wu0RE=;
	h=From:To:Cc:Subject:Date;
	b=ID82JeBc7BoB8YU3ZXgtkErsCg3xoQCv4kv9p8PvuS4heZItTNi86co2bOkameG/w
	 T86xDttgSesVoRnId26SaDWlxhigUUX9JrsIGhPQmvp6D13erK1iSw7AtMXnKimOur
	 SQE/IgHROIvqu+FEJ9vZJ4FOcLxjLVfgGIGlueD8=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 33783EC2; Sat, 12 Dec 2026 15:12:55 +0800
X-QQ-mid: xmsmtpt1797059575ty9p8zhpb
Message-ID: <tencent_D7773C06715D3F78903D601C3A4EA200D808@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb5TUWv5YYR5pFwN6a0o5YpOACA6Csuv+otczXj4ajjeGMCUWbfpp
	 udAdpXVcgszYghCYnsdyEavu2oC1G4btFRjvNqkNCf4Ei0gVDjJNA/6KCT4/E3ZssoP9h0KIDmr/
	 Wio09j+EWN8km99ORCUQskTtTJcTrG/th5Gp65v8cA5NzkaJ/r5cCfDoB6pcb3TluFD+BnHUQAv9
	 hvdWG5H+rUgi55YFluiGrC+qM81KJaXqaUvvG/azxeOuKwC+3SfI+vbAkHXLFOwqFviYoYeuABYu
	 ErlcujLuD9XsJn5hUaIYJRzDrIIh+FKj4dcFdxyzF0JYbofWQiGlxIMeN2QEhXDr4ehm0Uxw8D+k
	 dtPYEOuPJ0EAKuJ7QO+1DsJ7hOwqlG5oJwhHtPNYea5cldF4TAIeo1aNKLYoRaLPOTfTSiIHwYwa
	 lGzx5ro+8fT/p/CwNQ0ZRMaPSwygIz12HFXb4Dk46Kpy1iFFHaIfrAvfCn7ARg/HmrtzgusyYpsL
	 4HD9La4J8ZOUAtKeEwCZS4RybvDvzQta+NEjCRbr5NmlNqgIraPl10Uylan6cTxbTV0x/V1VApnL
	 cUWStPw4URn+iqKhD7wB6c5AesB/DGYmfl75u3IRnF/0kp0IorPkl6g3Swcp/Wm4Gp2caH+oaq6F
	 JEuqBPkh+Nw5B0F2eh8TZnVDVqIYDI4SPEzYBj9wpMPSadf+yePfiNp9XPzjaj9l3Aoib0VRzKLE
	 4VOkXb9GI9kOKPoZcef+6mMshWRX0Bg+mJEnh5wY+liT3E9OVgNxtu4VNab7jC7A1wzLmu8sJE6w
	 znm+SxrGcCrgYZmd902IAbFUKNgAe81s8ntUbUbkMPHI6iXuN4AAM0PcMCdxOfo5IFW7D3oUylp+
	 LILRpMCwQyv31Vvvji6eWCmtLxkiXJPJXCbKShyJHubr8eGnGkO6pwcjIPFtIRRXwukv+MxG8Eui
	 jfEa16AJ0wv2ZsFVou7yUUXMI87lCbpzUjGofoxZmJL6sE3NnTmbVuXlrF+RTv2WSuQnQY4khwCC
	 tg7Xd9XZ0M04JiFMGTrlr/viJhzqT2E5iNTlkQm1Bt0FKf3DN4aNZJ+uTRvCmmcixQDEQVRqkuZH
	 boFDC5
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Peter Rosin <peda@lysator.liu.se>,
	linux-i2c@vger.kernel.org
Cc: Phil Reid <preid@electromag.com.au>,
	linux-kernel@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] i2c: muxes: pca954x: Free the parent IRQ before removing the IRQ domain
Date: Sat, 12 Dec 2026 07:12:14 +0000
X-OQ-MSGID: <20261212071214.541403-1-chenglingfei@foxmail.com>
X-Mailer: git-send-email 2.43.0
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

pca954x_cleanup() removes the IRQ domain before the managed parent IRQ is
freed. A concurrent pca954x_irq_handler() can therefore resolve a mapping
through a freed irq_domain.

Free and synchronize the parent IRQ at the start of pca954x_remove(), before
pca954x_cleanup() removes the domain. Test the domain pointer so chips
without an IRQ controller do not call devm_free_irq() for an IRQ that was
never requested.

Fixes: f2114795f721 ("i2c: mux: pca954x: Add interrupt controller support")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: stable@vger.kernel.org
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---
Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) with KASAN and
CONFIG_DEBUG_TEST_DRIVER_REMOVE enabled. With synthetic IRQ injection,
the unmodified driver triggered a KASAN slab-use-after-free in
__irq_resolve_mapping() during probe-time removal in all three runs.

With this patch, the pca9542 test completed without the KASAN report
or a devm_free_irq() warning. The pca9540 test also completed without
that warning, even with an IRQ specified for a chip that has no
interrupt controller.

A reproducer is available privately on request.

 drivers/i2c/muxes/i2c-mux-pca954x.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/i2c/muxes/i2c-mux-pca954x.c b/drivers/i2c/muxes/i2c-mux-pca954x.c
--- a/drivers/i2c/muxes/i2c-mux-pca954x.c
+++ b/drivers/i2c/muxes/i2c-mux-pca954x.c
@@ -677,6 +677,10 @@
 static void pca954x_remove(struct i2c_client *client)
 {
 	struct i2c_mux_core *muxc = i2c_get_clientdata(client);
+	struct pca954x *data = i2c_mux_priv(muxc);
+
+	if (data->irq)
+		devm_free_irq(&client->dev, client->irq, data);
 
 	device_remove_file(&client->dev, &dev_attr_idle_state);
 

