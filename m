Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.165.54.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970941;
	b=rgNHnRRhgL0RM+Onpy8RyBII3iv/zJI4dVZvk2odTDGCtHrbSXosk8abfDfbklmOWM8V
	 FDaq8ngbUyys4KwRF3jw5K0dZjnd2UulPNUxbjCh6zHlOu234k5pETYJpWm0YVeEZ0cXg
	 AVw9WgSm1VgjMJTzEZ/CiRrcUJF9OitHEcBUmtn8lELps1Yn6DAvao+oPs8+bHjRr2m5+
	 gVsNLW56AMz/mD4yacuZb2YvnIrcRygva1r0reZVvM1DSgatrzO9+5kGLQUJ37bqzCGEt
	 yekw8zGR8c+ps8J/gYdGlkZoZ82QeVsZJTjtykIt+mEJlX7/HgPdrGNRsmIe14n/6xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970941;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:Message-ID:
	 Date:MIME-Version:User-Agent:From:To:Cc:Subject:Content-Language:
	 Content-Type:Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE;
	bh=7XaLUDT6wJ+B/Pcf2+4rneQ2BXzMbYU4hprq30nULTc=;
	b=3vDrUrt7vXcOhAlKc8kiP+Wrl1nEYhd5IkOCflrww5TH27zTi6HnN1NtxWJRbYGynd+k
	 hIpQ0mEJ6P0RDtjTjkj/8O2bwI2ocrJqvBPzuqyZzsOvWmx795mwS0gNdAccnZPxAys0v
	 M+D3pn8Vx+PjDJfzoKs99jJzFVOsYjccHU7lqY56ujNK9LOEJN0Kclq3wsfpr0YwjGTHE
	 5k+Mjn/ptiKP3HsxBpXZkWI9Oon/+Ez2yIi82FS8arIgD4PlyXdaGJXOAGFje/+5E8/Yq
	 M/9ZIRL3/fR83nC6bcEOetxTr5Mxlcy9aUaVk9DkYMrds1bZSpeUOXzBspvM1Cwnw9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=daluzduque.be;
	spf=pass smtp.mailfrom=daluzduque.be;
	arc=none smtp.remote-ip=188.165.54.143
Received: from 18.mo584.mail-out.ovh.net (18.mo584.mail-out.ovh.net [188.165.54.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 239AB606A334
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 20:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 239AB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=daluzduque.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=daluzduque.be
Received: from director2.ghost.mail-out.ovh.net (unknown [10.110.0.219])
	by mo584.mail-out.ovh.net (Postfix) with ESMTP id 4jv6444Wpkz8CrQ
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 20:22:12 +0000 (UTC)
Received: from ghost-submission-7d56dd4568-rbnwm (unknown [10.110.168.159])
	by director2.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 43466C057B;
	Tue, 22 Dec 2026 20:22:12 +0000 (UTC)
Received: from daluzduque.be ([37.59.142.105])
	by ghost-submission-7d56dd4568-rbnwm with ESMTPSA
	id uY2UBPTbKmsMZw4A9Mu7ow
	(envelope-from <nicolas@daluzduque.be>); Tue, 22 Dec 2026 20:22:12 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-105G006c9d028a3-a9fc-40ac-8ef8-06050f65f933,
                    1A3A18F57A07771D22A0D8E0B4BF3040D1D4438C) smtp.auth=postmaster@daluzduque.be
X-OVh-ClientIp:78.129.105.111
Message-ID: <abbb5d75-a29a-4357-879a-0125d6ede176@daluzduque.be>
Date: Tue, 22 Dec 2026 21:22:11 +0100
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
From: Nicolas da Luz Duque <nicolas@daluzduque.be>
To: amd-gfx@lists.freedesktop.org
Cc: regressions@lists.linux.dev, stable@vger.kernel.org
Subject: [REGRESSION] drm/amd/display: DCN 4.0.1 panic in
 dml21_program_dc_pipe on 7.3.9
Content-Language: en-US, fr-BE
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
x-ovh-tracer-id: 15849292992772469531
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: dmFkZTEFVYtlDtemquSvE3NUlXyexS03r9e1x1KYDqSTaXZUii/dJ95EhUDB268Z1yXGNcCGceTzPNBLwFW1Uvuwsfg5qaQf1yUzBYIxmhTXJ06qq+kxZ12xEleAWbpj0mRIhc4x4J4/KZ0Hg1YV232D+jDA0X98BO1cTHCQmeOXI0RmZ1UCO4bim6GszhOIZpfc2JiumtaPRVibR0EvngNy3BPTeu0I67BoEhstub955y0xAg8PkHrmKzIPWPLq7YT0+9/POmBf+S6YJKFb6QMkhnSa8UeRZ01PXyh40KcpY3a6+vmQu2BnomzTTK9LdnC6vxLQuyL0EVulb23jbD4+ISZojQ8zzb67/T1qm0GN0SkNZWr2poDUGy2omrIPjC3iGk0lNsIhoydr3vrKssZRNG7VvvfSH4ANRrWQfy+SyjuRxevbzIvnbklAE9CWUrwM8mZfobSdvHvr8PF2CamFlcKjs+iZ2QWxs9Ps+QNjaA5aTOPtEfrt1tvQN6w2unLdN8VjYx6subUyreYg8IFU/7IHCTOfgCpvEciHvAcQMflA0Nx/8u3j623mnr42+qGbU7Jb48aMnZ6/LOy9wZfqqDfdg3OaiBhlatQRrJH865W+3ExUjug+8LLVLoB/AR14N0ZMETT7LvF/e3MBLvHq/dLNKssyjmcKdkzkoHV8v/bbUA

On Fedora 45 with kernel 7.3.9-300.fc45.x86_64, my Navi 48 (1002:7550,
DCN 4.0.1) panicked during ordinary GNOME desktop use. No game or
intentional display change. I had used 7.3.8 on this machine without
observing this panic. Other users report the same version boundary.
This is intermittent; I have not bisected it or tested 7.3.10 or mainline.

Existing report and discussion:
https://gitlab.freedesktop.org/drm/amd/-/work_items/6307

The drm_panic QR trace starts mid-oops in commit_work. With matching
Fedora debuginfo and disassembly (amdgpu build ID
69287daef00a433bd955396893b4293af4569c40), the call sites are:

   memcpy+0xc/0x30 (RSI=0, CR2=0, RCX=RDX=0x160)
   dml21_program_dc_pipe+0x1e6/0x300 [amdgpu]
   dml21_calculate_rq_and_dlg_params.isra.0+0x1f2/0x8e0 [amdgpu]
   dml21_mode_check_and_programming+0x206/0x270 [amdgpu]
   dcn401_validate_bandwidth+0xca/0x230 [amdgpu]

The caller is the dc_main_pipes call at dml21_wrapper_fpu.c:114, not
the guarded phantom call at :117. The callee nevertheless takes the
SUBVP_PHANTOM branch at dml21_utils.c:222 with a null source for
phantom_plane.pipe_regs[0]. All 11 amdgpu frames and offsets match
https://gitlab.freedesktop.org/drm/amd/-/work_items/6327

Other reporters saw "Failed to allocate phantom plane" beforehand.
My local journal did not capture that message. The suspected trigger
is the kvmalloc fallback restriction in stable commit f0844aaa1144
(upstream 693c2e04e3f1), not a confirmed culprit. The analysis in
https://gitlab.freedesktop.org/drm/amd/-/work_items/6307#note_3867836
suggests a failed plane allocation may leave a phantom stream behind:
the stream is added first, while subsequent removal requires a plane.

Is anyone already handling the SubVP failure path? I am working on an
isolated regression test for cleanup and subsequent validation, and
would like to coordinate rather than duplicate work.

#regzbot introduced: v7.3.8..v7.3.9
#regzbot link: https://gitlab.freedesktop.org/drm/amd/-/work_items/6307

Analysis and drafting were AI-assisted using the local trace and
matching debug symbols and sources.

Nicolas da Luz Duque
