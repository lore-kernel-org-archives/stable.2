Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214134;
	b=S7UK4LDz2E0tAX86Zso8NUkWIQsMgbUCESiMi+7msfjhS645T+P1JRAWxeUbsoNeFOMz
	 zUEJr6QQz/7x2QQvbNYzaWtRy36Wm6pM0j1Dh+h0TwIS0OMyytdn8B/sMGyd2t8WL0Tt7
	 mmkvXLU/XDKiaHtYcByGOb/qQ9oIHlhR7JL+SbFjNHJ7d6qjnrTY78L0ZOgLn/lUySNR5
	 ABfZCUCa3iqlylYXlq4TDdlKprzNLe3JosuKRMbN2dthuPkTcgZVcFeAV/rZyXimmhErb
	 MI3f87JUeytdSN2NHv0DeEPQJRK4lmYv/HkjEOtYuN4P6Fs/4NkJUeC0bpZz05Ov7Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214134;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Ejvj49m7ZYgEtqJec+RIWSwG5tatzuEAOjabz830rko=;
	b=0cDBX/slsMsw3p+gO5cwyCZ6XgIu3S17ucAY8BCoxUm4Grb6h4ucjjhar6TdvHqLrtWH
	 +leK69YGo9eHDQ2QIEi59tQzDEobp5pWkl52NyU3Mkf5XkW2/U02c15c42GzZeWp7SW74
	 nPnM4Uxmoqv4wsRScPPvoqvHvxLqi+3gIt/v81kpldoqgDOteWDdaKHh09j5OMB0i8EXg
	 mApYYpb9vvgvOboBI9iC85/WZf0EFt5jQHxV6EGyHgGB+xr+fQ/51u5UDG5kDjuI/fX/m
	 0hHwF/CcWGNWQTp1vrL8wKwVLT5/njbzRNTbzDrDqX/9544Kvn+GlvvzVtHNmDHOmQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IjnsUqqf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9B7B606A322;
	Wed,  2 Dec 2026 12:22:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IjnsUqqf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E4A71F000C1;
	Wed,  2 Dec 2026 12:22:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796214133;
	bh=Ejvj49m7ZYgEtqJec+RIWSwG5tatzuEAOjabz830rko=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=IjnsUqqfvazazd65alArsQnIr5WQyqiajd19Jqt80IWjk4g7vZ0i+ZLjCtE+faGpe
	 Lkr8l+q2d9p56VDwTI+2E3Y/iOioRSq1qOq6N7XJ4eEMM2Q1sXpKQgURL09BY46y2c
	 /USS3yu8pTeTVIBaI1oUNJiYI6xA8dZ5Wuu+L0LqvS5n4QljtSPyLH8xswaJJXkYYa
	 s8VLw2ygzNlfAs+kpnZG4I+3Eaa8+VWZe+K7lPYysMj3koDCdI3NDQncVw9ythmw/f
	 buBXvyaeIIMe6effELYo+3O/fNLqcQ1TleIoUSBSnCBNBjWePizH0Y7GOYR58nhWzY
	 r5t85KFXV1CZg==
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
Subject: Re:Re: [PATCH] bus: mhi: host: Only expose controller sysfs
 attributes on the controller device
From: Manivannan Sadhasivam <mani@kernel.org>
To: Slark Xiao <slark_xiao@163.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, 
 Jeff Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <30037a03.15b5.1a23470762a.Coremail.slark_xiao@163.com>
References: <20261111115659.11943-1-slark_xiao@163.com>
 <826c1746-137b-4a5a-968e-8e0449a25e78@oss.qualcomm.com>
 <3cb75687.54e4.1a1ed794488.Coremail.slark_xiao@163.com>
 <ca6de262-80e3-4c38-8f3c-122712d3f54d@oss.qualcomm.com>
 <179614644105.121678.8972170254912502442.b4-reply@b4>
 <30037a03.15b5.1a23470762a.Coremail.slark_xiao@163.com>
Date: Wed, 02 Dec 2026 17:52:06 +0530
Message-Id: <179621412688.121678.17368488975674313839.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5662;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=vCceCqJ4gajq2xokTlGqJiXjXekookJqF+nP/2dAb5U=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrEA1ynHS7s3n8gXyTXSF4mheppC7INJl6An67O
 O4heODDOniJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxANcgAKCRBVnxHm/pHO
 9aulB/sGybSmQEIe0Z9gDknZTHN1SlM+kt6AxTeNpMKglopfo2StBlekkjQZ/W/kT4stbaZ+EqM
 xqxBPZkQzo3MOmSpMUrpuMXg7nBWcih/qPWpOhk/587SVpBrUgY+N0fJu/iMPpPG6ak8ZVsiD56
 DRELjLjWUd/M2DwPpxw8k7IV0usGwXJiXJmGSgbNuHBrp9V1s+2VDe4+NhVVlMY4x8oPpUNOC8X
 5C7hKCCiihJn/ZneBUlOJusWmZb8CGrRQ+TQ860e8BUJ9Re1IiGmflhTvC/8/XzXewOr4MtFpYW
 R1ZZu5Bs/ygw7s6ZulBS1rr+c2vnyGk7ajll0lPwFWPf/b8h
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-12-02 09:48 +0800, Slark Xiao wrote:
> 
> At 2026-12-02 01:34:01, "Manivannan Sadhasivam" <mani@kernel.org> wrote:
> >On 2026-11-20 09:45 -0700, Jeff Hugo wrote:
> >> On 11/18/2026 12:05 AM, Slark Xiao wrote:
> >> > 
> >> > At 2026-11-14 02:42:46, "Jeff Hugo" <jeff.hugo@oss.qualcomm.com> wrote:
> >> >> On 11/11/2026 4:56 AM, Slark Xiao wrote:
> >> >>> The serial_number, oem_pk_hash and soc_reset attributes are registered
> >> >>> through mhi_bus_type.dev_groups, so the driver core creates them for
> >> >>> every device on the MHI bus.  MHI client devices (the per-channel
> >> >>> devices such as mhi0_DUN or mhi0_MBIM) are also MHI bus devices, so
> >> >>> each of them ends up with its own copies of these files even though
> >> >>> they all operate on the same mhi_controller:
> >> >>>
> >> >>>     $ ls /sys/bus/mhi/devices/mhi0_DUN/
> >> >>>     driver  oem_pk_hash  power  serial_number  soc_reset  subsystem  uevent
> >> >>>
> >> >>> This is wrong for several reasons:
> >> >>>
> >> >>>     - The attributes describe the controller, not the channel.  Their
> >> >>>       callbacks all dereference mhi_dev->mhi_cntrl and read BHI registers
> >> >>>       or issue a controller-wide SoC reset, so writing soc_reset through
> >> >>>       mhi0_DUN resets the whole device while looking like a per-channel
> >> >>>       operation.
> >> >>>     - oem_pk_hash reports failures with dev_err(dev, ...), so a single
> >> >>>       failing controller produces one log line per registered channel
> >> >>>       device instead of one.
> >> >>>     - Userspace has no way to tell which copy is authoritative.
> >> >>>
> >> >>> Move the attributes off the bus and attach them to the controller
> >> >>> device only.  mhi_register_controller() now installs the group via
> >> >>> mhi_dev->dev.groups before device_add(), while the channel devices
> >> >>> created by mhi_create_devices() are left untouched.  No functional
> >> >>> change for the controller device; the files stay at the paths listed
> >> >>> in Documentation/ABI/stable/sysfs-bus-mhi.
> >> >>>
> >> >>> Note that trigger_edl was already handled this way, through an explicit
> >> >>> sysfs_create_file() on the controller kobject, which is why it never
> >> >>> appeared on the channel devices.
> >> >> I agree with the rationale, but this does appear to change uAPI. Are you
> >> >> sure no one is using these on the channel devices?
> >> >>
> >> >> -Jeff
> >> > Hi Jeff,
> >> > For oem_pk_hash and serial_number, all interface returns same value.
> >> > I think there is no need to keep these interfaces under the channel
> >> > devices.
> >> > 
> >> > For soc_reset, it write the register directly and it works for the entire
> >> > device rather than a single channel.
> >> > 
> >> > So I think there is no problem to remove them.
> >> 
> >> These are uAPI. The golden rule of the kernel is that we do not break 
> >> userspace. It does not matter that their existence is a "bug", if there 
> >> is userspace using them, then we must keep them.
> >> 
> >
> >That's certainly true.
> It seems unrealistic to expect an MHI  contributor to prove that there are
> no users utilizing it at the user level. I can't guarantee that there isn't someone
> using the interface under channel device. Instead, I believe the original
> submitter should clarify the intent behind this design. Unfortunately,
> the original submitter seems to be unreachable.  His email is no longer
> valid.
> 

He is no longer working with Qcom. But judging from the code, I would assume
that exposing these attributes from controller devices were an oversight.

> >
> >> I could agree with you assessment that having these items on the channel 
> >> device is a mistake (and I do), but that does not change the rule.
> >> 
> >> So far you have not provided any data to say that userspace is in fact 
> >> not using these, and therefore removing them would have no impact.
> >> 
> >> Without that analysis, I am sorry to say I am uncomfortable proceeding 
> >> with this change.  Mani is free to ignore my concerns and apply this 
> >> patch at his own risk.
> >> 
> >
> >No. I didn't suggest dropping the sysfs attributes from the channel devices
> >altogether. Since these channel attributes are ABIs, they need to be documented
> >in 'obsolete' directory in the ABI documentation first with a proposed removal
> >version and then the existing entries in 'stable' needs to be tweaked to be
> >controller specific. And then we can remove the channel specific attributes
> >only after the proposed kernel version.
> >
> >But now I'm really thinking if it is worth doing or not.
> >
> >- Mani
> >
> In fact, as a long-term contributor and user of MHI, I have never utilized the sysfs
> interface under the channel. Additionally, nearly half of the devices that support
> MHI are products from Foxconn. I haven't heard of any demand for such usage
> from factories, ODM manufacturers, PC vendors, or end users. While I cannot
> represent all products, this does reflect some genuine feedback regarding MHI
> products.
> 

No matter what, stable ABIs are meant not to be broken. But there is a process
for marking them obsolete and removing them, which I quoted in my reply.

> I have to say that during use, seeing these extra enumerated ports really makes
> me feel uncomfortable( I am not quite sure if I might be a bit obsessive).
> 
> If you still have a  plan to fix this, please let me know.
> 

Sorry, I don't have a plan to fix it now. I have more boiling issues to fix than
this ;)

- Mani


