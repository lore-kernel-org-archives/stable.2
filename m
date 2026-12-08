Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796716726;
	b=uc+dNtjhgNXu/rdh3o7euhd9qPK8z4KZGzUy/LwlmaxBREukITrkt6eapltmz1qFZmIA
	 fFyZ9p4p3bjTyz3gVH8He1bXIsLqH2zZkolYiFgEYqLaPnfGJ+OXlKh7u77WUrOAD49+h
	 XYpqa+Xpy0WQsBA42s8YdnRxw/GvJ7NBkWQV7piRhTtejebk4Lq+CuEZT4jA1uvrCq3TI
	 pWy9t3vsDJfiht8TGXFjdkzjpkyrXNJs+8hpgrypqXM9sirCKHUFxyoqPyXCukioIuYHg
	 AOiXtplwGHUQq2bas23IY3Zm0fBW5Sk6HtDA1yD38X7JL55KexG1YXQcH/Is4JIypZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716726;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/Mi42q3vjBla/kQQiZ0Q80MH+06apRwOeAjqZ9xVpg8=;
	b=gq2Xcs6lWvTmmehRnxnlyKp39YbdyXagGjWJtplnDSOivHspcrEI5oyAOr4eR6vldmSF
	 uZHTMxn9ye4cGCrlR8sw1s5khMe2kaq25gwnwyO7Z5C5QaYVitDWADGihybVayKkmt1Po
	 IvuLSFGsXhLFBx3i8ONd5OsoPToSbvwo5Z8vGFBiGg7xLjeuXNhq2qJ/KlO/etEjLysfx
	 wohRyhAKe4nYiJZYIeM4htZge4VHk5PZD+a7ciee18B/3JG6OrKeFu0m6tpvvAZxtZ9hv
	 fwfZ9wDydancbJ6+nipamzyDrL6RdcNqmRA/TcyNfWgAk31Ahv7odvRtZqzManswhpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l2n2Ffxy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72906606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 07:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l2n2Ffxy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796716726;
	b=npSn7+NJxFNjGWblpGzdqzSUeZZyvBD/VjGWyu49Ok0EVSECTkqL3jLUU7ZWO+DfBKXl
	 rQUABGFzOpAi5lwEhE8g+EBvpIFDzPkONF/ZuKulI53Exx8rpjVfWFYmCc/i2TfYOmwXa
	 KETmZGq/wXbSbHY0BC2/9Ncs8Qf9iUVxddzJcHJV0N9KQTnGzf5lMQD4Me1HlDVQwESDS
	 PLm6DO33Sbiqd15x7PFfQ3iMyoxpof7jiki7pfY3F0FDLLZDE9qxn/HOx7eiUWv79hiRV
	 HOFedMU/y4m1tRxsNo4TXOlpd8L8YeMPKsLV6hTY77cRi440WGrsLK4AVU6od7MPMFg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796716726;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/Mi42q3vjBla/kQQiZ0Q80MH+06apRwOeAjqZ9xVpg8=;
	b=M84Na5PVbJEddT2hU8SyLwqueyT2ylxsBDit8WNOjUZVZwUYBJdvpFeZsnL7hCT3oL7C
	 MmiceyRxWMbGeviaI66qf47WQbRClnfQlE3cHEwVKbQ4HZX0OoWLUVakoYsNg0zt6+A80
	 IRnd+9uPNGBvNrIx4ITEU1ou/REdWSYoKCV0urWz9I/Wg/CprR6hRsXYZMJUkJHLJHYpr
	 LWg6Kt0eHNI+1HLvqWy1ovpTcs71M2Nj2PEjlG2CMC7t8lxmJ4wPb77seR6l7T2fUO8Bt
	 jaYCgUkmTJgz9+VE2Aj9qAp0jrUbwaWlinMFizb7k3cp3RW2BZiSoPKTK7kdsVFkFGA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 925651F0092B;
	Tue,  8 Dec 2026 07:58:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796716726;
	bh=/Mi42q3vjBla/kQQiZ0Q80MH+06apRwOeAjqZ9xVpg8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=l2n2Ffxy+2Ztaqx6/IbZyIlGmWx3K3F+tvxAMgjN+HT01CHmoDsi+AEBVck8fVGkx
	 kehtLsCN450yMr/UL3s2kFtd99jr6XsGib6fgzMzbAf81RdCUYaNUNJ9mAYhT/eWXJ
	 RuTo/yEAgmh5JfcyIZbDXJARih+AjA38am1AgXDkTBUIGL8uGCnz0OqTLrSeXqUBg9
	 l1Xx2zvxcT/RUdlmdNM87EGKIjEfyMJUhlzDj0FYIwf1Q6jss/XX3OmdtjK3GdLeem
	 6JjV1E54wECdOSErHNIZR6om2tDvGrP9QpKrpD2bbTW0vFbloGH+USUWF/khQkt8cX
	 ZE+a1MB38Rd5Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 202A6501B3;
	Tue,  8 Dec 2026 07:58:45 +0000 (UTC)
From: Lunfan Zhang via B4 Relay <devnull+Lunfan.Zhang.citrix.com@kernel.org>
Date: Tue, 08 Dec 2026 07:58:43 +0000
Subject: [PATCH] xen/xenbus: make XEN_BUS_ID_SIZE large enough for 5-digit
 domids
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
Message-Id: <20261208-xenbus-bus-id-size-v1-1-3569ee6e0f02@citrix.com>
X-B4-Tracking: v=1; b=H4sIALK4F2sC/yXMMQ6DMAyF4asgz7UUAoKkV6kYCDFghoBiQKiIu
 zeU4Q3f8P4ThCKTwDs7IdLOwnNIyF8ZdGMbBkL2yaCVrnKtajwouE3wHnsU/hJao2xpjWl94SA
 dl0g9H//op3ksm5uoW+8SXNcPcH37OHYAAAA=
X-Change-ID: 20261207-xenbus-bus-id-size-98094988ad3b
To: Juergen Gross <jgross@suse.com>, 
 Stefano Stabellini <sstabellini@kernel.org>, 
 Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>
Cc: xen-devel@lists.xenproject.org, stable@vger.kernel.org, 
 Lunfan Zhang <Lunfan.Zhang@citrix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796716724; l=2110;
 i=Lunfan.Zhang@citrix.com; s=20261208; h=from:subject:message-id;
 bh=tHRu0Cif0m4c6xO3gT9RWO1o1GTT6rghHY9SPmq2szo=;
 b=wx9yh6LQu2C/Zg++743frTS2h3VkE4SfbGAyybDEHA53T7gY25P7URR0Wc8S5BkOHP3wQTXqa
 V3FvUtK0zNfDhNIL6r9hILiGxJnLikbY219VHTlorz4plzXtVnNgkhy
X-Developer-Key: i=Lunfan.Zhang@citrix.com; a=ed25519;
 pk=FNtVwfTJHn/YMLhNWr+YEtYIVoYWZCxdRst5IRmYXYs=
X-Endpoint-Received: by B4 Relay for Lunfan.Zhang@citrix.com/20261208 with
 auth_id=1793
X-Original-From: Lunfan Zhang <Lunfan.Zhang@citrix.com>
Reply-To: Lunfan.Zhang@citrix.com
Content-Transfer-Encoding: 7bit

From: Lunfan Zhang <Lunfan.Zhang@citrix.com>

A backend device is named <type>-<frontend domid>-<devid>, and
backend_bus_id() returns -ENOSPC when the name does not fit in
XEN_BUS_ID_SIZE (20 bytes including the NUL). The device is then not
created, without any message, so no uevent is sent, the hotplug scripts
never run and the toolstack times out waiting for the device.

Extended block device numbers (xvdq and above, e.g. 268439552) take
9 digits, and domids go up to 32751. With a 4-character backend type
such as "vbd3", used by toolstacks that run blktap3 in user space, the
name "vbd3-10000-268439552" needs 21 bytes. So once the domid reaches
10000, every disk from the 17th on fails to attach. Domids are handed
out incrementally, so a long-running host gets there.

Raise the size to 32, which fits a type of up to 14 characters with any
domid and a 10-digit devid. The macro is private to xenbus and only
sizes on-stack buffers.

Fixes: df660251eb53 ("xen: add backend driver support")
Cc: stable@vger.kernel.org
Signed-off-by: Lunfan Zhang <Lunfan.Zhang@citrix.com>
---
Tested with the same change on a 6.6-based dom0 with XenServer "vbd3"
backends. At domid 10035, 40 disks were hot-plugged into a running
guest, 25 of them with extended devids, and data I/O was checked on
each one. After a reboot to domid 10036, the guest started with all 41
disks attached. Without the change, a guest at domid 10030 with 17
disks fails to start because the 17th backend device is never created.
---
 drivers/xen/xenbus/xenbus.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/xen/xenbus/xenbus.h b/drivers/xen/xenbus/xenbus.h
index daba7f5e05c4..0e016447b24c 100644
--- a/drivers/xen/xenbus/xenbus.h
+++ b/drivers/xen/xenbus/xenbus.h
@@ -36,7 +36,7 @@
 #include <linux/uio.h>
 #include <xen/xenbus.h>
 
-#define XEN_BUS_ID_SIZE			20
+#define XEN_BUS_ID_SIZE			32
 
 struct xen_bus_type {
 	char *root;

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-xenbus-bus-id-size-98094988ad3b

Best regards,
--  
Lunfan Zhang <Lunfan.Zhang@citrix.com>


