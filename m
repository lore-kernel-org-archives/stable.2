Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.239.133.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067302;
	b=gC84VmPSE50hKAzw9P5/r4qyGQAxeBKDeF+FR6tGQ+2w/sHqBgkl988o2taZ17f+dbcw
	 9Sqp5P7Fetc0nzKZ8/AToqHKAOASlJgm1TLayCyuP9FpCGTtztv85p1qaLazAeGLXHmbL
	 Cu8wt6H51IWT2shxBTHAxu2TYap9a/kGq1I5aLfDFD7zUWLO2KKi1Yk9VSZP1oYTPmYvO
	 +89cR+HlvLt0F0Szu34j/wDRDEZ19RJDYk8V+dUdDPhehKqQTWAwDbudP5GMM0TBOQvN5
	 Dsb2DYvU1s/geYSPqUz/JxD4cwgdlFct+oeIWRCInmctBz9XLdO8AhHFDX/iJ/XR+GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067302;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authenticated-Id;
	bh=fKkTMHWWw6d3O8cX8at13YvWHInQdYS+TwnNuSN7XH4=;
	b=5Ls0Mrstl8V3PsyGNkBk+3jYEVlmdER0GnJiPzr9O6i7FQggvy3cJ4PY/fMx1aSYKREL
	 2M+VaAXYDcdHdBtsuO92rVjeuUeiVEyXPKxCrE8Hw4J1yE+NAWcBVCOi7MlnODIq1W40P
	 I8LLwFWcSiIICqcO5k/pRLz3kQtsOufQEEsZhK4KZ2ccvschEWcGYE3mbypION5RhEq0k
	 0yUrcBy5FxMwiHqz8Cy3KQ5hfcMEIgtoLSL5wkpYuw9xechFFRdZPT6MFBemVGo4VqoKT
	 +mHfnLxTpwwNojGQprhNAr+6fuWIUFI1gR3+9Uoc2hbvS1tDoKt2/38SgizqWlIPZNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kubik.pl;
	spf=pass smtp.mailfrom=kubik.pl;
	arc=none smtp.remote-ip=213.239.133.37
Received: from mail-e842.seohost-mail.eu (mail-e842.seohost-mail.eu [213.239.133.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8465606A325;
	Mon, 30 Nov 2026 19:35:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8465606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kubik.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kubik.pl
Received: from static-46-238-236-132.awacom.net ([46.238.236.132] helo=[192.168.8.166])
	by h84.seohost.pl with esmtpa (Exim 4.99.5)
	(envelope-from <piotr@kubik.pl>)
	id 1xY79P-0000000D57T-11x8;
	Mon, 30 Nov 2026 20:34:59 +0100
Message-ID: <76f74f5f-11c5-4a25-839e-f3c5f0273c68@kubik.pl>
Date: Mon, 30 Nov 2026 20:34:39 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] USB: cdc-acm: restore the line coding after a
 reset-resume
To: Oliver Neukum <oneukum@suse.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
 Francesco Lavra <francescolavra@interfree.it>, stable@vger.kernel.org
References: <20261120171809.1494779-1-piotr@kubik.pl>
 <51674f53-673c-4115-af66-c0fae252fcd3@suse.com>
Content-Language: en-US
From: Piotr Kubik <piotr@kubik.pl>
In-Reply-To: <51674f53-673c-4115-af66-c0fae252fcd3@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Authenticated-Id: piotr@kubik.pl

On 11/23/26 11:23, Oliver Neukum wrote:
> On 20.11.26 18:18, Piotr Kubik wrote:
>> +=C2=A0=C2=A0=C2=A0 if (last)
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 __acm_ctrl_msg(acm, USB_CD=
C_REQ_SET_LINE_CODING, 0,
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 &acm->line, sizeof(acm->line));
>
> Thank you, I was a bit premature unfortunately. Could you use
> the acm_set_line() macro, so that the driver stays consistent
> in that regard?=20

Hi Oliver,

acm_set_line() goes through acm_ctrl_msg(), which takes an autopm
reference. reset_resume also runs in a runtime resume: for a device
with USB_QUIRK_RESET_RESUME, and when finish_port_resume() retries a
failed resume as a reset-resume. There, usb_autopm_get_interface()
waits for the resume that called acm_reset_resume(), and it never
returns.

I tested this in the same QEMU setup with the CH344, with
usbcore.quirks=3D1a86:55d5:b. The ports are closed, the device
autosuspends, and an open of the tty resumes it. With acm_set_line()
in place of __acm_ctrl_msg(), the open stays in D state, and the
runtime status of the device stays "resuming". SysRq-w shows:

=C2=A0rpm_resume
=C2=A0rpm_resume
=C2=A0__pm_runtime_resume
=C2=A0usb_autopm_get_interface
=C2=A0acm_ctrl_msg
=C2=A0acm_reset_resume
=C2=A0usb_resume_interface
=C2=A0usb_resume_both
=C2=A0__rpm_callback
=C2=A0rpm_callback
=C2=A0rpm_resume
=C2=A0rpm_resume
=C2=A0__pm_runtime_resume
=C2=A0usb_autopm_get_interface
=C2=A0acm_port_activate
=C2=A0tty_port_open
=C2=A0tty_open

With v2 the same open returns. After a system suspend with a power cut
of the adapter, acm_set_line() works, because no runtime resume is
involved there.

To keep the driver consistent, I can add a macro next to
acm_set_line(), something like:

#define __acm_set_line(acm, line) \
=C2=A0 =C2=A0 __acm_ctrl_msg(acm, USB_CDC_REQ_SET_LINE_CODING, 0, line, s=
izeof *(line))

and use it in acm_reset_resume(). Is that fine with you?

Regards,
/Piotr



