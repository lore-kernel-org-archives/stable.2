Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420527;
	b=PqUNdsxhiv2boXuvU1R1fGFLzdRmJphEgRLCgziyo9W1kDosyfznqtUM00p5p1fCf/Sn
	 RM+5Eb1Sn+YHxJgwzSj6w7+ZgXHFBT2j2STh24D+c+upBJnhqUmPdr3B5tA0uerx4bb3R
	 1cX6BMAekUhms4dnlttSt+V3D/gmsta/zijRNujBl81DzI0B1NUP5mPfUnTAqsgO/JV/6
	 lMPibiZW5OemsdkjB4ghIVbMCS4dOWVVDfWM35Sv8IIlNP2fcwtOHlsDCce4JZAGOdDdB
	 PYEp+xv9OgmCM3BDlLTsGiMWI0HP+YYI8v7QVMoDU/lfn3gClyQ10b4mNJYOCSsWDCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420527;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/gJEETc0hXFk7Q2k6ucCMlaMJl3QaThdlvnzO41YWlw=;
	b=4PfenvU6dw7yuiMtr6li058HrQcWZwAbi9CuUDSXUUajAsDeJ7AnebLdtoBf78LfiPfX
	 AG3UwEny5PCZSWkYQFEqV6yPTrZwYUBbEoKhjElPLPJMJoEr8frM2TBGwTePQpM1Evavi
	 eCLdCUi4v62+7lfZELtk0pG678Q/nl5hxWl+EShLS4YZSoCjCXRnjio3VUj7t55Es3wCv
	 IV0hWUqDMKlj6slbCuD6k6oUeIjeIGI2Cvqi0DrL746GhyHPd7IFA/fvmmalua7H13b2D
	 O4RgSyf8CjQ7DggZt6nr3QEhjUXbNL2Cw3xI9Z8tLLkOIL0fWK4cFR0GRPZg3fuO0aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nbB8u2JI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A9F606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:28:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nbB8u2JI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 340A21F00936;
	Wed, 16 Dec 2026 11:28:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420527;
	bh=/gJEETc0hXFk7Q2k6ucCMlaMJl3QaThdlvnzO41YWlw=;
	h=Subject:To:Cc:From:Date;
	b=nbB8u2JI1WQgPeMjM29b5etDJ6BtSDwZz0HyYAM3KH/jvPmZtOkQGsKNO4tQV8vXC
	 Lp0y9XMy/qaQHuIcEvGv9hRrQrpsu6ONs43uvRnu4uhaMBtsWoP4smn93sRdRgr/LA
	 DoSLjeVMslknY9QHxn6MF2PhEVxsD94rObUBGDiI=
Subject: FAILED: patch "[PATCH] nvmem: core: reject reads and writes beyond the device size" failed to apply to 7.3-stable tree
To: psanman@juniper.net,gregkh@linuxfoundation.org,srini@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:45:03 +0100
Message-ID: <2026121603-satchel-synthetic-02a7@gregkh>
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


The patch below does not apply to the 7.3-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-7.3.y
git checkout FETCH_HEAD
git cherry-pick -x ae35ac13e1a527e9daae791598cbb1c11e0026f9
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121603-satchel-synthetic-02a7@gregkh' --subject-prefix 'PATCH 7.3.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From ae35ac13e1a527e9daae791598cbb1c11e0026f9 Mon Sep 17 00:00:00 2001
From: Sanman Pradhan <psanman@juniper.net>
Date: Tue, 1 Dec 2026 23:26:56 +0000
Subject: [PATCH] nvmem: core: reject reads and writes beyond the device size

The nvmem core passes the requested offset and length to the provider
callbacks without checking them against the device size. The sysfs
binary attribute is bounded by its size, but the in-kernel device and
cell APIs are not, so a caller can request a range that extends past
the end of the device.

Add a bounds check to nvmem_access_locked(), the common entry point for
device and cell reads and writes, so out-of-range requests are rejected
before keepout processing or provider access, rather than relying on
each provider to validate. The subtraction-based test avoids an
offset + bytes overflow.

Fixes: 69aba7948cbe ("nvmem: Add a simple NVMEM framework for consumers")
Suggested-by: Srinivas Kandagatla <srini@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Sanman Pradhan <psanman@juniper.net>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
Link: https://patch.msgid.link/20261201232657.537736-10-srini@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index b334a64b85fc..fe9b8a3a5ea0 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -93,6 +93,9 @@ static int nvmem_access_locked(struct nvmem_device *nvmem,
 	const struct nvmem_keepout *keepoutend;
 	int rc;
 
+	if (offset > nvmem->size || bytes > nvmem->size - offset)
+		return -ERANGE;
+
 	if (!nvmem->nkeepout)
 		return nvmem_access_chunk(nvmem, ops, offset, val, bytes, write);
 

