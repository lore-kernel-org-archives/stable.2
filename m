Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649410;
	b=jaTZzzvCUGb0GYyX6YmG4pm761HPTTi42BBTso6CEfHsHlWefeFNeOhVY3mNA3OmQLXo
	 Gyg63d4gglvu2BWS1OK7O8Uhn3PhdB2dAk1tTVjGBipd3YwtWSbCrsw8IEmX9PhKCZia9
	 gsPDEfxi2+c5jCfxNLiIWoU/x0DetGdD9L4M1z+9iqhYeY95keGBJrDAmN/apZpbruA1Z
	 mjk9RPIo9nL5Ls2/qlpwWFSiiCy9SdYr5n09YH2ujYD0UBMp8k6SiZ13lL9fnqahmqrDk
	 2HwXKhtnpVzP8OWBh2CjUexIJifJpQ0hN1jjIzdOSn7MdnYy3kMP/06R8rDtGQ5WwIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649410;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mUgwKnV36ZUtWTuLIF2K9zsg+GrauFDDIx2uuE0U6Hs=;
	b=tER7X9Z4McytR9HL61NPAYFd4Nhl7LSbDX29DaXEXgiZHRC4T+Ffb9zNSvL431E69/tk
	 Dp6BFx0AFMZPAizpbEZGQrAvR/WoomaAn7eK6QlYmrFs6OzOy6stXHSdJcnGAtUTCgry6
	 CasswZBl2XjTkIYIhD59G3lywqvfnHtfnjh8MIwYIyb8P6dEizmr2vMa+OB0jvlKdRCoK
	 2sI64RXwell6HHW0N/wzIlXtHP8HOzyEdJFRBbKyL4Oe9r3iioM5TVpPng+qApZhXUXL/
	 6dLgJFe6+DsJxUb/o0RlNAN7gXzJ+nMJyIawspoFpznmIfqgmeq7syQWLlLb9JgiVwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LqGQjThK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA4C6606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LqGQjThK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BCD11F0093B;
	Mon,  7 Dec 2026 13:16:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796649410;
	bh=mUgwKnV36ZUtWTuLIF2K9zsg+GrauFDDIx2uuE0U6Hs=;
	h=Subject:To:Cc:From:Date;
	b=LqGQjThKWDYDId3liyJLv7aBRgLwROZ6fX7nYDNrIm1Z382+yilm/tlHFzXcwGp3t
	 bhZk568fXIgItPozCAl1Y7qgaXEWTbszz6uS8E9BgofTIf9shRfP3tnrXwOFJ48DMS
	 FRBspbXdSSfHVpp8v1rosJ9rX87bh1ZuXzG+oPmw=
Subject: FAILED: patch "[PATCH] net: hinic: Don't fail probe when firmware lacks" failed to apply to 6.6-stable tree
To: ruanjinjie@huawei.com,pabeni@redhat.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 22:16:40 +0900
Message-ID: <2026120740-defiant-lisp-bf8a@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x c712df600d056cc35ef7621e43c8e12513bae886
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120740-defiant-lisp-bf8a@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From c712df600d056cc35ef7621e43c8e12513bae886 Mon Sep 17 00:00:00 2001
From: Jinjie Ruan <ruanjinjie@huawei.com>
Date: Tue, 24 Nov 2026 11:09:45 +0800
Subject: [PATCH] net: hinic: Don't fail probe when firmware lacks
 rx-vlan-filter

nic_dev_init() calls set_features() with force_change set, so it
unconditionally sends HINIC_PORT_CMD_SET_VLAN_FILTER because
NETIF_F_HW_VLAN_CTAG_FILTER is advertised.  Firmware that predates
rx-vlan-filter support answers with HINIC_MGMT_CMD_UNSUPPORTED (0xff).

set_features() treats that as fatal: it folds it into err and returns
-EIO, so nic_dev_init() bails out and the only visible symptom is

	hinic 0000:29:00.0: Failed to initialize NIC device
	hinic 0000:29:00.0: probe with driver hinic failed with error -5

although nothing is actually broken.  The bit is not in hw_features
either, so ethtool cannot turn it off.

Keep the feature advertised and let the probe succeed.

Also make hinic_set_vlan_fliter() trust the reply status only once the
command has been delivered and a full reply has come back.  On a send
error or a timeout nothing is written to buf_out, so the status read back
is stale stack contents, and a stray 0xff would now be mistaken for
"firmware does not support this" instead of failing the probe.

Fixes: 2acf960e3be6 ("net: hinic: Add support for configuration of rx-vlan-filter by ethtool")
Cc: stable@vger.kernel.org
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Link: https://patch.msgid.link/20261124030946.1229396-2-ruanjinjie@huawei.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>

diff --git a/drivers/net/ethernet/huawei/hinic/hinic_main.c b/drivers/net/ethernet/huawei/hinic/hinic_main.c
index 34ed5ea9e46e..3c5d5c7de307 100644
--- a/drivers/net/ethernet/huawei/hinic/hinic_main.c
+++ b/drivers/net/ethernet/huawei/hinic/hinic_main.c
@@ -1098,9 +1098,12 @@ static int set_features(struct hinic_dev *nic_dev,
 		ret = hinic_set_vlan_fliter(nic_dev,
 					    !!(features &
 					       NETIF_F_HW_VLAN_CTAG_FILTER));
-		if (ret) {
+		if (ret && ret != HINIC_MGMT_CMD_UNSUPPORTED) {
 			err = ret;
 			failed_features |= NETIF_F_HW_VLAN_CTAG_FILTER;
+		} else if (ret) {
+			dev_info(&nic_dev->hwdev->hwif->pdev->dev,
+				 "Firmware does not support rx-vlan-filter, feature left enabled\n");
 		}
 	}
 
diff --git a/drivers/net/ethernet/huawei/hinic/hinic_port.c b/drivers/net/ethernet/huawei/hinic/hinic_port.c
index 7bb6eb2a8917..ad271d7aa52b 100644
--- a/drivers/net/ethernet/huawei/hinic/hinic_port.c
+++ b/drivers/net/ethernet/huawei/hinic/hinic_port.c
@@ -462,19 +462,25 @@ int hinic_set_vlan_fliter(struct hinic_dev *nic_dev, u32 en)
 	err = hinic_port_msg_cmd(hwdev, HINIC_PORT_CMD_SET_VLAN_FILTER,
 				 &vlan_filter, sizeof(vlan_filter),
 				 &vlan_filter, &out_size);
-	if (vlan_filter.status == HINIC_MGMT_CMD_UNSUPPORTED) {
-		err = HINIC_MGMT_CMD_UNSUPPORTED;
-	} else if ((err == HINIC_MBOX_VF_CMD_ERROR) &&
-			   HINIC_IS_VF(hwif)) {
-		err = HINIC_MGMT_CMD_UNSUPPORTED;
-	} else if (err || !out_size || vlan_filter.status) {
-		dev_err(&pdev->dev,
-			"Failed to set vlan filter, err: %d, status: 0x%x, out size: 0x%x\n",
-			err, vlan_filter.status, out_size);
-		err = -EINVAL;
+	if (err == HINIC_MBOX_VF_CMD_ERROR && HINIC_IS_VF(hwif))
+		return HINIC_MGMT_CMD_UNSUPPORTED;
+
+	if (err || !out_size) {
+		dev_err(&pdev->dev, "Failed to set vlan filter, err: %d, out size: 0x%x\n",
+			err, out_size);
+		return -EINVAL;
 	}
 
-	return err;
+	if (vlan_filter.status == HINIC_MGMT_CMD_UNSUPPORTED)
+		return HINIC_MGMT_CMD_UNSUPPORTED;
+
+	if (vlan_filter.status) {
+		dev_err(&pdev->dev, "Failed to set vlan filter, status: 0x%x\n",
+			vlan_filter.status);
+		return -EINVAL;
+	}
+
+	return 0;
 }
 
 int hinic_set_max_qnum(struct hinic_dev *nic_dev, u8 num_rqs)

