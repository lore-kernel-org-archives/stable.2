Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682006;
	b=DQQgh3tB9Z7KOr3U08Din5cUj9QzDQBIapBC0zP6g8fz3La/eJM/1EVKI9cX7pruVVeR
	 JWPHvrVKzyIb9WWwOU5YRfJ9zTBTuNQQlh9eXUja7JA3bjisxU0WlGslDE/bd8+fCYL8v
	 5yM3ZuQk2j/GkGDwQOz3Z3BLxUbTE1Q41pV5bgNq/MBFci87Sn17eUJMLBT+aTj99Lx0v
	 YLvo8QerBfYp8gzEpVH3NTI73bnCOJSP1xNp782ueGOHaDlLpYvKO7mk0SUY4cRzdBffE
	 u4h4RoyHqYN8bOsX+j2YvXmlsXasVqKbp2pxe6ezy0sZrKT6cq5zCaiDQKrb3Un/w6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682006;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=duOBCY1FOBLUowVlv3hOikCx8uKdyXxJZwPBQ1ie8H0=;
	b=wskzk27DlFYoSr6TTxNb9OolRStxzbrBVb73ecdfX2Zbs5fEJ9/EOP4uVbAcBiEjBKA4
	 tWHXcEoN5grWTMylR0AH7xeJsOhGGUIaSjBfuG9sv15HrqSn8CJ4w8BbQrbOd2g2HF5HW
	 8zI1hgOUnRjJPuWERC8GMkZsjicONiozeO5dfZ+ELMr49A5+11lhW+C37oEx6KLDQFBF8
	 Or2yitJowktaBmNeMAomMUmcD4F2ISvtQU7rup/9g2xZrMXhOlWPhxLtd46D8HysZfZLp
	 M0mKPeeXPTjDIPijWF3bbXiFy+6wwc+77FPs9pXCPIJpwc0zd2q9FqAI2icUHP6xQkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WiPxOfdU;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F68C606A682
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 22:20:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F68C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WiPxOfdU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796682006;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=duOBCY1FOBLUowVlv3hOikCx8uKdyXxJZwPBQ1ie8H0=;
	b=WiPxOfdUkTpZRvVVf/37Od6htrCc/CrgkXuKlEQ7TJTvClRCHEm2l9vjBD73Xv2iX1PrXX
	LFo54g8Ns+3yqYkRqpqGDaxdJrEWAnbv9rfv8o87JbfHFasXu/MDVHiM1Z4jazbR7aPOUO
	vL0MFlJ1YmQaWclBElPkUqabvVvKjZM=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-244-SpDPZvb9P62jZDbA6PNw2w-1; Mon,
 7 Dec 2026 22:20:01 +0000
X-MC-Unique: SpDPZvb9P62jZDbA6PNw2w-1
X-Mimecast-MFC-AGG-ID: SpDPZvb9P62jZDbA6PNw2w_1796682000
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B00A319540DF;
	Mon,  7 Dec 2026 22:19:59 +0000 (UTC)
Received: from acaringi-thinkpadx1carbongen12.rmtbr.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 4F0B31955DA2;
	Mon,  7 Dec 2026 22:19:55 +0000 (UTC)
From: Augusto Caringi <acaringi@redhat.com>
To: christian.poetzsch@kernkonzept.com
Cc: linux-acpi@vger.kernel.org,
	linux-usb@vger.kernel.org,
	rafael@kernel.org,
	mika.westerberg@linux.intel.com,
	sashal@kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org,
	Augusto Caringi <acaringi@redhat.com>
Subject: Re: [REGRESSION] 6.12.119+: USB-A ports on ThinkPad T480 lose power, EC.PUBS power resource left off
Date: Mon,  7 Dec 2026 19:19:52 -0300
Message-ID: <20261207221953.212882-1-acaringi@redhat.com>
In-Reply-To: <20261207204041.9687-1-christian.poetzsch@kernkonzept.com>
References: <20261207204041.9687-1-christian.poetzsch@kernkonzept.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

On Mon, Dec 07, 2026 at 09:43:41PM +0100, Christian Pötzsch wrote:
> since 6.12.119 the USB-A ports of my ThinkPad T480 [...] lose their 5V
> supply. [...] Reverting these two commits on top of 6.12.121 restores
> the 6.12.118 state:
>
>   5b9a6f177d60 ACPI: PM: Avoid initializing power management for absent devices
>                (upstream b91ad39f29ce)
>   4c20b872f666 ACPI: scan: Stop calling acpi_bus_init_power() early
>                (upstream 2f4ddf2bd1ba)

We have a related report in Fedora that appears to be the same class of
regression, but on a different subsystem and stable tree:

  https://bugzilla.redhat.com/show_bug.cgi?id=2592640

Machine:  NERPA ALOSO I342-14MB165202G (Intel Core i3-1215U, Alder Lake)
Device:   SYNA3602:00 (Synaptics I2C HID touchpad, 36B6:C001)
Driver:   i2c_hid_acpi + i2c_designware
Kernel:   7.3.8-300.fc45.x86_64

The touchpad fails to probe on 3 out of 4 boots with:

  i2c_designware i2c_designware.0: controller timed out
  i2c_hid_acpi i2c-SYNA3602:00: reading report descriptor failed
  i2c_hid_acpi i2c-SYNA3602:00: can't add hid device: -110

The relevant power resource is \_SB_.PC00.I2C0.PXTC.  Manually
rebinding the driver via sysfs after boot restores the touchpad until
the next reboot.

In the 7.3.y stable tree the commit that introduced the regression is:

  29f3bb41bb31 ACPI: PM: Avoid initializing power management for
               absent devices
               [ Upstream commit b91ad39f29ce ]

One key difference from Christian's report: 2f4ddf2bd1ba ("ACPI: scan:
Stop calling acpi_bus_init_power() early") has been in the 7.3.y tree
since v7.3-rc2.  Kernel 7.3.6 — which carries 2f4ddf2bd1ba but not
b91ad39f29ce — works correctly on the NERPA machine.

Happy to ask the Fedora reporter to collect the dyndbg boot log you
requested (dyndbg="file device_pm.c +p; file glue.c +p") if that would
help diagnose the 7.3.y case.

