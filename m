Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261744;
	b=aa9oaqfpRngj31EIa3UtyTcc0imXzdYmj0gYvycsq5BH9ycK9DsOkH+GbjpraG619LPB
	 E+nYBXg7oBYaqCJ3gRF6CrAA8mFL9Wzw8iUjQwOgN90tt3z1lM0mWLtK6oQnPrTzAPYFH
	 hVoLYVE9eKkBC20R542LBxUxCnOQydyeOg0lgeniSC6pKBcckORyV4jF/AFxnWWq71CJZ
	 kMW7RR8evN3kgFyZlQ+4AVOFdKCd+T78z+hMH7Eg6wR5loGgtgurXIVhdXv5Ptlo5NgoH
	 8OzUS9IERDZREkDMYDEK5JLDJT2Ua3Lt9r5oM9LJ6Z0AwBXh6iRYWjrzHY97Xadht0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=1eCHTCdSl5/UN1ohzVRb2Qvx8AtvUeorVvMWUM6MLWs=;
	b=uBPlsgvR585r1it+38BupBPQiZ3lPJB3shS0HZ6Udl76sA/YaGeujLo5GgRK9A+BG+aJ
	 pMRaWj7pZusHXZALJEuQnxm6/PEEFuQbJzyFwf/ds2nntujWfs5izCiXgb9ajHX3QkFbt
	 IHIiyzwLZuC5uzSzfNBmOcWRuai9LnsbpQZ7tv79OwR3qrb1GTDA9j5LIAQFdqc+5Aoh9
	 zBPA6fcD8JvDreijeBYpOEthrod9XQPhcmihWCFUAID2f2NcHbb/zFnBrva8h0boYK562
	 LmxSO8catIpumJzIlbmhBj/FnmwmeZyZ05Q8bR92vtTZLkVRgEthG8F8lbSFXJ/QdTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P/PsNcgP";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 669E8606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 01:35:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 669E8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P/PsNcgP
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38431138772so18726497eec.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 17:35:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796261743; x=1796866543; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1eCHTCdSl5/UN1ohzVRb2Qvx8AtvUeorVvMWUM6MLWs=;
        b=P/PsNcgPJ7E5yzRNNP4Y1keTW1mYRp4q2j4C/cfKM/B5snPtVB3kpllG0Pc/JySNJz
         XxtRoLWSNxDzqFRfOZe/EtnoTKkW6kZDtPVT3PCnp/NoKsGtraIVssDaKYQ9TTzcIzN1
         /jUHLqjjmeUM8b46Vl1GjhSJz7Vk/XfRS6lMwBn6oGBNg+UL4LY5dfZ594g0YPZXDvcL
         GpnI8l9GcaJm9GfL1CSeessFtfZKTAnfpEUP3tajcb7VDNzRN5ZwT+Og4tDvHRNDkQ2z
         L3VERUGj2xaVRrK3C6z40uncvhVAmxi1FBb1EaiNgw/p6KHb86fjVkHrMp2+CfuZBxRK
         T5Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261743; x=1796866543;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1eCHTCdSl5/UN1ohzVRb2Qvx8AtvUeorVvMWUM6MLWs=;
        b=mGwjrKNP23C0BlkejX8+qBoxCfrTt8X0O0fpoG0kZnneIVBF0GY/deUm1FXdQm6JuV
         I6911Aw1d6n4ykZerjAKzi4msQ0eFdI0ilVKzw2TBj21fip3icFjQRQO61aWUQjkwHxz
         Q0jDTDyG3v9/11YgYTzzCHKIKp1z5wE6yvVShQAM9+aOtQunNj/lUtrAbs2EPP7+HKAh
         OY0k/UrtOaDzPHJII3OVxJO0RWRUcKzvRFK8FdHkEDYew0OGlUscQpYbFLBgjE3KN7yo
         lYkaumiJNC3Q1C1neKs6kOX3dktML65rZWndf2HVBZaWgxjvYiWzRSiA9UmkWdf6CEIt
         DAKA==
X-Forwarded-Encrypted: i=1; AL+hErGa3GBu4GPtA1Y88dR/sn+2pUWq1L1rxQSPtsmZ2QCED5oh1QvglQ6zekXxbWpf0IWOpDixvDs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9iirpEAKck1zxAS0VWidc4xlV9zYhSsvcc+Wv42tPjoLit3VRh
	MG+u+8p0SFRclXfDurmQ70Sp2V78dU6KlSZEbix8h79kIde2bGsKEk6/
X-Gm-Gg: AZFdTZeXN5ZzTqB0UBp1rDnRuRuYn/SZWK26H1xhNsjXUrSZ7gUuNcT5UH38BXse5tQ
	ItrE6EeKe5x+Nni4kYhO7Xa/6Nfl4T+c+VCc6ACAWNDKi/FQxzXYs4esOCvA83k7ByqN6gaQD0g
	8CjtcoN5tWhM501Owi01OIJerFNxKkiCas9nEC0/9TaN3J+sD+D5cid7wSFtng/b0cFRmwfUTOA
	CQryrslcW92NynDn5vqEZCvn6QetgqAWuMDQh+ecDG7uhKdnQ/z8fYyT9qvt5LPVVsiOAabW9oX
	zRIRPqxVhDkHI1CnkZG2Cm+KYld/116I+8gRLPEo4TQsmes714zcSxlH7jpx3uBRDhuhMsOKGbK
	NxYE24DP9+ZN7a9sWR1KZGLQssTwXC/M/wDh4E/DehmJ0Zm/lwv3Qsz3LwV08bsKBNsD6vr0j8U
	Byek7yWl2Z3jUaX0pth+GiI087/C4l+GBljWoj8V0KzP2xff/5b+tBJWLfCczkEKp/zVUNF1cor
	BUvQAtezFlDpfj7tmAIbSstBFBVECUYjP08uez+bHd2SWkalaeUfyx7mA5VvODWTS75OZZcPqdp
	uv+1c46HQxR5OpcBGnVwmaASVqSOu/V9ehitBEbGR0oRmQMkpl+BZKFt6eiGnErcpxcCVUJWK1R
	WAjmNNcHRfHFkm8T6
X-Received: by 2002:a05:693c:41c3:20b0:387:cb1:2214 with SMTP id 5a478bee46e88-3870cb12290mr12098851eec.22.1796261743175;
        Wed, 02 Dec 2026 17:35:43 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:5b9e:6509:7a57:220])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm155432860eec.11.2026.12.02.17.35.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 17:35:42 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 0/3] driver core: swnode: fix release with shared primary
 fwnode
Date: Wed, 02 Dec 2026 17:34:48 -0800
Message-Id: <20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIADnHEGsC/yXMQQ6CQAyF4auQrm3CjCNEr2JYVKZITRxIC4Ih3
 N1Rl99L3r+BsQobXIoNlF9iMqQMdyig7SndGSVmgy995Xzp0JY0REbrSTniqPIkfWMnKxIFd+q
 OIdC5hvwflfP8a1+bv22+PbidvkHY9w9PbgONfQAAAA==
X-Change-ID: 20261201-swnode-shared-primary-fix-aa415f344a97
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Daniel Scally <djrscally@gmail.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Bartosz Golaszewski <brgl@kernel.org>, driver-core@lists.linux.dev, 
 linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev

This series fixes secondary software node reference count corruption
and premature detachment when a child device shares its parent's
primary firmware node that has a secondary software node attached,
causing reference count underflow and use-after-free in the ACPI case
or early detachment and a leaked reference and sysfs link in the
non-ACPI case.

The issue came up while converting Windows ACPI GPIO lookups in
drivers/mfd/arizona-spi.c to a secondary software node, and also
affects existing ACPI MFD parents sharing their companion fwnode with
child platform devices such as
drivers/platform/x86/x86-android-tablets/lenovo.c.

When an ACPI-shared primary firmware node is detached from a child via
set_primary_fwnode(..., NULL), the child's firmware node pointer is
still left pointing to the parent's secondary software node, and
platform_device_release() drops an extra reference per child via
device_remove_software_node() or fwnode_handle_put(). When a non-ACPI
shared primary node stays attached through release,
device_remove_software_node() unconditionally clears the shared
secondary link and drops one of the parent's references, leaving the
other reference and sysfs link leaked.

The first patch adds a per-device flag tracking whether the device
attached a secondary software node, uses it in set_primary_fwnode() to
avoid leaving a shared primary node's secondary node on the child or
modifying the secondary link unless owned by the device, and gates
secondary software node removal and managed creation reference release
on that flag.

The second patch replaces the un-refcounted owner pointer in struct
swnode with a managed bitfield now that per-device ownership is tracked
via the new device flag.

The third patch adds KUnit regression tests covering shared primary
fwnodes with unmanaged and managed secondary software nodes, detachment
before release, child-owned secondary nodes on shared primary fwnodes,
release of unregistered devices with managed software nodes, and
device_remove_software_node() on a registered managed device.

This series is intentionally kept minimal for stable backporting.
Storing the secondary pointer directly on the shared struct
fwnode_handle still leaves broader limitations unaddressed:
set_primary_fwnode() only detects direct parent sharing (not grandparent
or sibling sharing), parent and child or sibling devices sharing a
primary node still contend for a single secondary slot, and cross-device
lookups of fwnode->secondary are not synchronized against concurrent
removal. A separate follow-up (such as an immutable composite
fwnode_handle) would be needed to address those cleanly.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
Dmitry Torokhov (3):
      driver core: swnode: only release owned secondary software nodes
      software node: replace owner pointer with managed bitfield
      driver core: platform: tests: add shared primary fwnode swnode tests

 drivers/base/core.c                      |  15 +-
 drivers/base/swnode.c                    |  19 +-
 drivers/base/test/platform-device-test.c | 328 +++++++++++++++++++++++++++++++
 include/linux/device.h                   |   7 +
 4 files changed, 358 insertions(+), 11 deletions(-)
---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20261201-swnode-shared-primary-fix-aa415f344a97

Thanks.

-- 
Dmitry

