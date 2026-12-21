Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864343;
	b=PXogducdxOgLrBj+eTsAfWK8CnfPaJ454VCde6SRrg/R4Ulufhgso3S9qJxwSOsgLVpX
	 dY9M7v4/puYrPMCoJ56l8mksZhwoJfeqRomWkCgALsVzRiqbJ38d9wI4OrDezmiJyxIW3
	 U0QmmUqZF5mFWTIWcKUY7IQrv5PWVK6w8g7DQ1/+nTZRGuAMd2UaFlhFOQalkCUCZUxVE
	 qKMhBOdTUiQ5KkV8/MgSVhiha8Hab6+1wymiYeaFz+iZNSZJgtD5izStYIQCYODbxP3G2
	 VJaiKBnjK3squJ8cT+I8d73vPjZ1G81bERNko4MMUqILK1vs/rkV6lsuVU6cQfrCqZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864343;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=llKc7tXrBCGaatmdQYKpM8bXUnqGcrjIB6eZXdtAM5U=;
	b=DXLo/TT4SC1vZEIVtvjVBlU/f5bOKV/jy2jAz+M61wUl8E+5R1eIFOFXiKpSs/bOryBu
	 CUffRLRNk9YGviYFlPLs/Zvok0f/cZ12acfshSHr3Bh+ZXPyjvE39LEcnQ1IjtsPhE6JM
	 AfUkjx97IAbzMCNgpjlqmX19TDplAANihf8hwplIv+CkVnPVKFipi+NcWC3oF0NwnhRH5
	 5AISb4G/gNBvPHEuljGV3p3CWUY6ATz+tILwP7p9u7tQegeXQDvHFHXgwSpJsHic6EMqv
	 3UFIkLuGIR80gPdA6wWMMcwC32UJMonAiN4vm/6eA522QgaHlNH7kHQw42o0esfjw7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=qEofMPhN;
	arc=none smtp.remote-ip=43.163.128.52
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F82606A31A;
	Mon, 21 Dec 2026 14:45:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7F82606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=qEofMPhN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797864338;
	bh=llKc7tXrBCGaatmdQYKpM8bXUnqGcrjIB6eZXdtAM5U=;
	h=From:To:Cc:Subject:Date;
	b=qEofMPhNPnNbeH8bWwXxpzxitV9jRU8qb/8d/VpR1o/xUficGOexlZYxDqGchJggr
	 aCbr30OOfqLe98bJeG6m7aV+7OLy3Cn/Www0NXMmTFSD0H6ttf++r6tMSyqEI2g7Kx
	 JEbpc8P/8UO+4902ewgX19xsqn2lNa3eFqA62K+s=
Received: from localhost.localdomain ([240e:3bb:302a:80a1:1c72:9185:ece:73bb])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id B642C84C; Mon, 21 Dec 2026 22:45:36 +0800
X-QQ-mid: xmsmtpt1797864336tf5vc2m67
Message-ID: <tencent_210C2814C2409CD3CC4A40EB515BE8CBAF08@qq.com>
X-QQ-XMAILINFO: MCbI8wyd6mEfj1ftCmioFpywScSwiL+JCd4eHy3Ing9uikiKkHXqB0RY1hyQYS
	 4HNSPmYHgeqm3avH/fFZdD7SgY+cJeMrATbPPNv6XV09u3GtIDeBINJtzbUmphF6a9TSrJzSZyMo
	 sz40tpk9GgTK270UAf6iJV4Fd+51iTzPggmHJtxJOiinpzyV/+hoxLH3aRS5S8W91P2AdXJg7fLw
	 R/G+Jf16We7K1kkAoEs5/m4D7X7VRBvDq+8A5st4c1s27fK2od6+4HD7u8svQ14t04Ex96nvUUdG
	 H+eiaRJiI0ZELnPSv+KfTtoY0au4KjLkEsh9HuY8/hUIBH5I/YHZ93FWz0kB/Y3YdvyTlCqQet53
	 oJRa/2pypGiijy9eNiUB14fudY6I/ZW1c3UHqWUkaNAPmZUvNwYsGmkr7D3kZT1fiFVe3OGLfPk4
	 Lt2t/mCpzIGoFltscNiy5d1FvgbHfvi3NepwLRAKn15PpFDkPcXO5qZQmnyyFmtP9OFZDZqsqJTT
	 /vrdgpXLr5gWveamlIK/K32s9mHcmNNM2ELWMyxqvW0jofW5FC9MYJQW1ZxwYi6BTqWVKqmZIvrZ
	 Z6uydR7ATiOvAokuqEAmYANgqPPtuXBZgN233elVnQ4xGf7WP140dD3c4Sk51iLDUcF7Bo/Ss+mK
	 XqlVHUTTlqsGm7pPKV0h2JqcbkX2eLw7Zg5twH9JoqQDL8a+Epby8luxiD5XoZuevcQHlmjDGvkU
	 PIa9A8E52qAGvY1scC2k4M/XmOelvTebhDWsKuCV3P/hUBeVQFDXYXAMbFBI5voQ1TfNMwCpKaP/
	 wHi4YU2nBAjPWWEJeMIuUpSoBnifZAQnD6ef7UAX29/5h7hPr3FrE6MY+V0EGCrAIz4+Vwoy7b6M
	 Qun5F/tXpqoK0W/MNYCkC3P549r5pBgDOTzqT2qDFtogq+Hn8mbqmcgLKf8sYdZSyk/weaYpneKI
	 Qz5O6+P3NOTgDQIUViEEbwjARhu6yAMfcC/8wYBow+QSsStlgMGgItFnTUcP+c+v3YKgNzt9ctF0
	 C7m1fd8tj8V7eXTcjE9YX9skxMr+7S6qxHo/TKZti/F130Pqb4OBOCZl90jpAw82RXsfPgsGE2LF
	 v3eibvhCVc7PwMv7J0iUEId+NkUICZCFucDqqSxosLPt7amrX5gWoQ1z+J81cDepj7cOKMfHo2td
	 GSfmLgD3+D9XD36A==
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Zhang Hewei <memoriaru@foxmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-usb@vger.kernel.org,
	badhri@google.com,
	gregkh@linuxfoundation.org,
	stable@vger.kernel.org
Subject: [PATCH usb v6 0/2] usb: typec: tcpm: fix Soft Reset handling on SOP'
Date: Mon, 21 Dec 2026 22:45:35 +0800
X-OQ-MSGID: <20261221144535.73533-1-memoriaru@foxmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

Hi Heikki,

This is v6 of the series. It addresses the findings reported by
sashiko-bot on the v5 resend. v5 is at
https://patchwork.kernel.org/project/linux-usb/list/?series=1245642

tcpm answers a Soft Reset received on SOP' the way it answers one
received on SOP: it enters SOFT_RESET, which resets the SOP MessageID
counters, sends Accept on SOP and tears down the contract with the
port partner. The cable plug that asked for the reset gets no Accept,
and the port partner loses its contract over a reset that did not
target it.

Patch 1/2 adds the MessageID duplicate check exemption for Soft Reset
to the SOP' path, where it was missing, and limits it on both paths to
Control Messages.

Patch 2/2 answers a Soft Reset on SOP' directly in
tcpm_pd_ctrl_request(): the plug's counters are reset and the Accept
is sent on SOP'. The port stays in its state, so an SOP transition in
progress is no longer aborted, and the contract with the port partner
is left alone. A VDM that was in flight is stopped, as for any other
interrupting Message. The port then either continues with
Source_Capabilities (in SRC_VDM_IDENTITY_REQUEST) or repeats the
interrupted discovery step (in a ready state), so that the discovery
is not left unfinished. The step is repeated at most once until the
plug sends a Data Message.

The repeat goes through tcpm_vdm_discovery_work(). Its two Discover
Modes steps mix up the SVID list and the index on mainline. That bug is
separate from this series and fixed by a patch sent separately:
https://patchwork.kernel.org/project/linux-usb/patch/tencent_758FD31C4A57EBA75B14CB050CA514794008@qq.com/

Changes since v5, addressing the sashiko-bot findings on the resend:

2/2 (was 1/2)
- Does not go through SOFT_RESET and the main state machine anymore.
  v5 stored the receive channel in a single port field and entered
  SOFT_RESET whatever state the port was in. That aborted an SOP
  transition in progress and, when SRC_READY was entered again,
  reported a pending swap as successful. The channel is now taken from
  the received Message, and the port state is not touched.
- Does not set the port state after the Accept on SOP' anymore. In v5
  the SOFT_RESET state finished with tcpm_ams_finish() and
  tcpm_set_state(port, ready_state(port), 0) after
  tcpm_pd_send_control() had dropped port->lock, so a PORT_RESET set
  in that window was overwritten.
- Leaves an AMS in progress on SOP alone, and keeps the Accept on SOP'
  from marking it as started.
- Takes care of a VDM in flight instead of relying on re-entering the
  ready state for that.
- Names the right function in the commit message.

1/2 (was 2/2)
- The exemption is limited to Control Messages on both paths. The
  Message Type value of PD_CTRL_SOFT_RESET is also used by the
  Extended Message Country_Info and by a reserved Data Message type.

Testing: build-tested with CONFIG_TYPEC_TCPM=y on top of v7.4-rc7.
1/2 also applies to and builds on 6.12.122 as is. 2/2 only applies
to v7.3 and later; on 6.12.122 I have build-tested a variant in
which two hunks are applied by hand and
mod_vdm_discovery_delayed_work() is replaced with
mod_send_discover_delayed_work(). Not tested on hardware.

Not addressed here: tcpm_pd_send_control() builds the header of SOP'
control messages with port->negotiated_rev, while tcpm_pd_transmit()
passes port->negotiated_rev_prime to the TCPC for SOP'. That predates
this series.

Best regards,
Zhang Hewei

