Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797594675;
	b=13Tbe+zdZ3eoFwQkp1kkhWxJVuUj393Rgvj5csvOcUaXxEIDN5rVjTDETY63mFSF5iXj
	 b/JH6nvyNDvirSQ2m69WNJ1NuOXYleDJG8BPoYVfiB70RUgsMWWq5WiAmESxK45eiUsuz
	 koEyHnJ1kkbsu2Ef6Ln4OvN+QffN0xTDGP76SxsQmnEFbKo/MXIgdtc2FfZIFo4pcjt1a
	 arImPtZw4dtuxBYvAWI6v/VjTHfs5tBVkOgTfZL+SyfWySyqx4drBFKP6XfE2o4PrgRku
	 VFH+3zRzGUUHEubeelwiGQkXwISNTq++vtWutOof9LbuHA4pGY03nmKE4eeHlZ+JIAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594675;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Q0NCdWPSqkWngDyNdbSCbETSeSTihPlw8NasmNQRoPE=;
	b=nJimqQk1KIa+j0ecbV6O3JpfuQllwpa41dn2LcK4PzXq43G2mAGlvOHv5t2VImVaLa2e
	 NxmfQg4q9XWAEpRmjMEHw4GhJnwafRhYPqVEB8nay/l048zbRZJXBSEKzsb/0y6/cY0m4
	 kP4gumlO656HSS8oFCjxrwQGdHlok6mEj/L6T4mzH5AKvFQnkc0HvUMcagtbDnhnIWPOL
	 8b791t3csOqlnjfq95tDbUk4tr0fG1cX3dRARNaa34RJm/YAsiR8IeJtmNc97MhTcD3gq
	 7rpBYblERlyd1PdUt1p6iCf+X0KOmalG7suhETcxGOTTb/bV/NsWEMtQeULwVK97baw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kbbk+kmk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A3C606A32D;
	Fri, 18 Dec 2026 11:51:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kbbk+kmk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797594675;
	b=Q1Nc9ApvTBUsaQ7CpmppaPQqLcSpSK+lMnpUBnM+wZzByR0bGIeMQxvPZ9EJ1cnItQGB
	 1K8F9CTUPi8MVcBJ0TyyAFzp90LDhkiaWeh1obDKD5gpBGCp6v1jNocLFiiAVu2NjxzVe
	 MRK1vy+/zunxH6/aCoFmflptQbWRVG6l4+0CVqogtM6EuKVDjfnLS0uG7FGjWoRAvxUcp
	 una9KE56k2kJpCUA/PZ3N55kB+TYeBeRFmP57U/8fubAkerOsFMO1cbaAPwVmuz1Ykxxx
	 szosqHhAGYW7oK8VsztSZQ7oxNX9UKBo29NILwclaeSN81qmVNvVgmbcfsSSOU90VGw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797594675;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Q0NCdWPSqkWngDyNdbSCbETSeSTihPlw8NasmNQRoPE=;
	b=m2dkVRoCVgaxx7+xbE+n1iOPw3Lm8WZmdHk0RPGXiDNfuVnKSvsHe+CyOBiJ1dbVPub7
	 kndJ3jVDIjXcfoWnWskFtJ17gSRoSoJgUIHfRE5SF4O7K5AkSnzfPlRyvAXz9CjV3OBot
	 d+rkaBxez8szX1CORJBCsgj4v61O8iRkURtCKNagc39uo5iaQT7pPJYrDbsqOAIxHGJhc
	 VZ0kOvpkLXl/TItIr5PjeXt2bR+TrXnALqR4T6u0WhLa7q9xY0vG1ZFc+hBTuJnHtVs7V
	 amkugnpTH28jAKSNHBaIjqV7XMlURnIiANt6op2Hdtf4BcYWPf0oBiVozFZRyaeItLw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E51AB1F000DA;
	Fri, 18 Dec 2026 11:51:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797594675;
	bh=Q0NCdWPSqkWngDyNdbSCbETSeSTihPlw8NasmNQRoPE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Kbbk+kmkLyMyyJAhLi81cfgJnafDh0sflt3arRR5gJ21s15EToq03o0TN4iGm24Ec
	 8bOAWM3Jfpce6guTpYQhLcaPSIy5EkKfCBKke89CaODJ+xe1K9V7GqJ+HyO10heuhG
	 s/KEmLqeTnmTw9RMyIC0twSGerBZ2zXhMjyQKsMWn/eUNsmDvlz7Oo6pcnfTGxO4Vv
	 zy83J4Ksh6NLifbXRS+wR+mUHjFiL8HP/9EEVuIivst+V5lj3EAbKaPKhG+PMrbuiY
	 Qi3StxoeOZnGK4DgaVwrNd9l0Uf1LmxWXjT0EQ3CDbiqkcrZ6iBE4E4R1/MWSpqNN8
	 J8CI7fU2eizBA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 41D6B55294;
	Fri, 18 Dec 2026 11:51:14 +0000 (UTC)
From: Alexandru Marc Serdeliuc via B4 Relay <devnull+serdeliuk.yahoo.com@kernel.org>
Date: Fri, 18 Dec 2026 12:52:18 +0100
Subject: [PATCH] misc: fastrpc: Do not let userspace request a privileged
 process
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
Message-Id: <20261218-b4-fastrpc-privileged-v1-1-6e57a7b9b221@yahoo.com>
X-B4-Tracking: v=1; b=H4sIAHEeJWsC/x3MQQqAIBBA0avErBtIK4uuEi2sxhqIkjEkkO6et
 HyL/xMEEqYAQ5FAKHLg68xQZQHLbs+NkNds0JU2SiuDc4POhlv8gl448kEbrdg5qvu+NdrMNeT
 WCzl+/u84ve8HvWAsimcAAAA=
X-Change-ID: 20261216-b4-fastrpc-privileged-7fe3885626b3
To: Srinivas Kandagatla <srini@kernel.org>, 
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Thierry Escande <thierry.escande@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 stable@vger.kernel.org, Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797594738; l=2250;
 i=serdeliuk@yahoo.com; s=20240326; h=from:subject:message-id;
 bh=XIXhVZa3IGOxRuZBJlnnYYzU6FHUIfDRT3RVrQimxsk=;
 b=U6sf8GmKS8txad5KtBtKWgXT5b/2uRm07lfLz4T5WeMnUkKjrTzUMNaW0+XHofPv5YoNBCYAq
 UQ3kQTHPdrPCgZAbTPpsw9mS53Qa+MdEHJxR/bTIrc+IYjjVqPEP35L
X-Developer-Key: i=serdeliuk@yahoo.com; a=ed25519;
 pk=aWyveUE11qfDOOlRIFayXukrNn39BvZ9k9uq94dAsgY=
X-Endpoint-Received: by B4 Relay for serdeliuk@yahoo.com/20240326 with
 auth_id=147
X-Original-From: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
Reply-To: serdeliuk@yahoo.com
Content-Transfer-Encoding: 7bit

From: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>

When userspace creates a process on the DSP with
FASTRPC_IOCTL_INIT_CREATE, the driver copies the attribute flags from
the request and sends them to the DSP unchanged.

One of these flags is FASTRPC_MODE_PRIVILEGED. It marks the new process
as privileged, and the DSP firmware gives such a process more rights
than a normal one. Because the driver does not check the flags, any
user who can open the fastrpc device can ask for a privileged process.

The flag is meant to be set by the kernel. Qualcomm's userspace library
(github.com/qualcomm/fastrpc) never sets it and notes next to it that
the attribute "will be populated in kernel". This driver has no policy
for it, so clear it on every request.

No current user is affected. The library does not set the flag, and
hexagonrpcd passes 0 in the attributes. The change only clears the flag
and does not refuse any request, unlike commit bab2f5e8fd5d ("misc:
fastrpc: Restrict untrusted app to attach to privileged PD"), which was
reverted because it broke hexagonrpcd.

The same problem was raised in the review of the accel/qda driver.

Link: https://lore.kernel.org/all/ee38ceff-cd30-4e9a-aa22-79fd5e5463cb@oss.qualcomm.com/
Fixes: d73f71c7c6ee ("misc: fastrpc: Add support for create remote init process")
Cc: stable@vger.kernel.org
Signed-off-by: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
---
 drivers/misc/fastrpc.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index ca5af64f393155dade934aaf410571e2ccc76d6e..c8e942974459d369432ead12fd1fd23f4d176615 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -1692,6 +1692,12 @@ static int fastrpc_init_create_process(struct fastrpc_user *fl,
 		goto err;
 	}
 
+	/*
+	 * FASTRPC_MODE_PRIVILEGED must be set by the kernel, not by the
+	 * caller. The driver has no policy to grant it, so always clear it.
+	 */
+	init.attrs &= ~FASTRPC_MODE_PRIVILEGED;
+
 	if (init.attrs & FASTRPC_MODE_UNSIGNED_MODULE)
 		unsigned_module = true;
 

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261216-b4-fastrpc-privileged-7fe3885626b3

Best regards,
-- 
Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>


