Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436720;
	b=Lu6EQBxBVsu0XqptBI889XbVsxpi0GQsBds4veZiDbyH49I51yHqfk2gdfzWHrnWgGRS
	 4+kNRAJk+GyzZOu7P3DuAzjWqBIYoyUzPi49l4tUXbVIjtLB/93Y0nPu5Z7tIfjk/nKUT
	 Ssb9dytEcolXhzc3Ur7nHVQYuJ6l7mHUxa1FPJtIl1xOG1xUv54OmQwgEl7TzX68xTnWA
	 cPzDPihBn0kP6LekqYhRNPRvM3zE84UaVR5ZOQrcS+wvPSj+xK+bT3wJVqQLP2Zj4PtmV
	 VtbVUa3AC+L+T8xOs+jLW9OS1N3VbjcycKEhSbL8J6jbzTxbvtoErYXIocatdpMl9Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436720;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Content-Type:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To;
	bh=P7TRSMY1XcE5c0GujAzWUDd7nKV63EU3f5ZurvHWsAE=;
	b=HLCZYcR1AIZrDwmtthMthRBzo8GsGXEh85qDaQ9/iymquqzFQI+mf22/+FIku20lgRpo
	 3DmYraX1q6YP9UsmFUZZ7NHdE8bLDEvZHj5PuV26Tu3TCBxk0V1CEGwzaXPm/CHLvUN8s
	 1nrJ/015QXDAp9QkJjy2M0hTWNAZvlD79hDAE6Zgw/Tqme4LclEFQF4Zjbl195mfEOsMu
	 uKATr0DxoHS7NKxSBWKyKseHcZ6E1AJUHu/pa+VpxFd/jgYjARue9aDV7bLwe6V4gAIpA
	 jRp8+9i4e4BSBtkqzG9At7emZJWih19gTftQOAehoG/IkeVeryYwpR2IoUEOeyGNb8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZoTtauVo;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B2D606A31D;
	Wed, 16 Dec 2026 15:58:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73B2D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZoTtauVo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797436720; x=1828972720;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to;
  bh=P7TRSMY1XcE5c0GujAzWUDd7nKV63EU3f5ZurvHWsAE=;
  b=ZoTtauVoUsFKJbE3gZfOo9tPQLUEPKue38V0Sfri5gIoN7cHD5G/CobE
   hdRm+xTWu905Tx7c0usv4JRq2cVgFvSNtx6maroS3YI38/0LAoKINpYpp
   e3K0ONAwB18SEvOEhHB/x3bLOuYjqGQU52NXOH7Tbw/+4AW6QXqB7zQ0t
   Z/qOkrYy0Ntb2v5/w6qS9ZbwZYUKVxP9ZbYMdOqBLZGN6DmHfZPm1Vba4
   L94lcrBbzfThOxW4/a0xY8n//ave2DYCR5aVYA6/BXqrl5ASkPxYudOqf
   uhzgacwFQBtclIaSdfMNrSEL6HALhF55V4kq3gIV9t3xPSfQUnHj+OYdD
   g==;
X-CSE-ConnectionGUID: 98bWPF8NSPOJhOTKXpl7yg==
X-CSE-MsgGUID: 5iMymHzHQtilokotnXcEqQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6435358"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208,223";a="6435358"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 07:58:38 -0800
X-CSE-ConnectionGUID: PiYtHba5RiSMZ9+9PD5shw==
X-CSE-MsgGUID: tEztyY9sQFuIo2NXWZGAiQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208,223";a="17890767"
Received: from kniemiec-mobl1.ger.corp.intel.com (HELO [10.245.245.11]) ([10.245.245.11])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 07:58:36 -0800
Content-Type: multipart/mixed; boundary="------------BJbYi66E1QTSsI5Quc4tLnfw"
Message-ID: <2059bd96-d139-4d62-8640-4c0f3a7f38dd@linux.intel.com>
Date: Wed, 16 Dec 2026 17:58:33 +0200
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
Subject: Re: [REGRESSION] Sony VAIO SVP13215PXB hangs at xHCI handoff on
 6.18.67
To: Michal Pecio <michal.pecio@gmail.com>,
 Antoine Leung <leungantoine@gmail.com>
Cc: Mathias Nyman <mathias.nyman@intel.com>, linux-usb@vger.kernel.org,
 stable@vger.kernel.org, regressions@lists.linux.dev,
 Mario Limonciello <superm1@kernel.org>
References: <CALwWL8V4ttU5127i8RnjnFcP9dAgSCFrEL1462pHq_P4nf8TRw@mail.gmail.com>
 <20261211231225.5c512aff.michal.pecio@gmail.com>
Content-Language: en-US
From: Mathias Nyman <mathias.nyman@linux.intel.com>
In-Reply-To: <20261211231225.5c512aff.michal.pecio@gmail.com>

This is a multi-part message in MIME format.
--------------BJbYi66E1QTSsI5Quc4tLnfw
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/26 00:12, Michal Pecio wrote:
> On Fri, 11 Dec 2026 02:50:19 -0500, Antoine Leung wrote:
>> Hi,
>>
>> A Sony VAIO Pro 13 (SVP13215PXB) hangs during a cold boot from its
>> internal SSD with Arch 6.18.67-1-lts. Arch 6.18.65-1-lts cold-boots
>> on the same machine.
>>
>>    BIOS          AMI R1021V7 (2013-08-08), x86-64 UEFI
>>    USB           0000:00:14.0 Intel 8 Series xHCI [8086:9c31] rev 04
>>    Subsystem     Sony [104d:90b6]
>>
>> Both LTS boot entries used systemd-boot, separate kernel and initramfs
>> images, and the same kernel arguments. Both initramfs images were built
>> without the mkinitcpio kms hook. The trace arguments were
>>
>>    ignore_loglevel efi=debug earlycon=efifb initcall_debug keep_bootcon
>>
>> On 6.18.67 the screen stopped at these lines, before mounting root.
>>
>>    [23.147164] calling  pci_apply_final_quirks+0x0/0x140 @ 1
>>    [23.167759] pci 0000:00:14.0: calling  quirk_usb_early_handoff+0x0/0x7a0 @ 1
>>
>> On 6.18.65 the saved kernel log shows the same PCI fixup returning and
>> xHCI registering its buses. The machine then reaches login.
>>
>>    [53.059351] pci 0000:00:14.0: calling  quirk_usb_early_handoff+0x0/0x7f0 @ 1
>>    [53.060053] initcall pci_apply_final_quirks+0x0/0x140 returned 0
>> after 103361 usecs
>>    [53.072092] xhci_hcd 0000:00:14.0: new USB bus registered, assigned
>> bus number 2
>>
>> Arch 7.3.8-arch1-1 also hangs with separate kernel and initramfs files.
>> Arch 7.3.6-arch1-2 boots the same SSD. The trace above is from LTS.
>>
>> The suspect is upstream commit 555040535119 ("usb: pci-quirks: always
>> assert xHCI OS ownership"), backported to 6.18.66 as fc92d5c22a91 and
>> 7.3.7 as 2d181665cbb9.
> 
> Hi,
> 
> That's very likely the case and it seems to be happening on other> machines too.
> 
>> The evidence so far is from the released Arch kernels. A single-
>> commit revert would help confirm the cause.
> 
> No doubt about it :)
> 
> But the culprit is almost guaranteed to be this commit. If you can test
> kernel patches, you could try the workaround proposed here:
> 
> https://lore.kernel.org/linux-usb/e40869c6-cc42-4175-983e-79527f888f82@kernel.org/
> 
> If this (or something else) doesn't work for you and others, I guess
> 555040535119 will end up on the chopping block...
There is one more attempt to solve it before reverting that commit.

https://lore.kernel.org/linux-usb/83d130ff-0bdb-4961-821d-5c70cf126282@linux.intel.com/

Any chanhce you could try it out?
Same code attached as a proper patch for convenience

Thanks
Mathias
--------------BJbYi66E1QTSsI5Quc4tLnfw
Content-Type: text/x-patch; charset=UTF-8;
 name="0001-usb-pci-quirks-avoid-writing-a-stale-xHCI-BIOS-Owned.patch"
Content-Disposition: attachment;
 filename*0="0001-usb-pci-quirks-avoid-writing-a-stale-xHCI-BIOS-Owned.pa";
 filename*1="tch"
Content-Transfer-Encoding: base64

RnJvbSA4MDQ2MGFmZTgxMDRhZjlmZTE2MzMwOWE1OWZiMDY2MjIzYzQzOTBiIE1vbiBTZXAg
MTcgMDA6MDA6MDAgMjAwMQpGcm9tOiBNYXRoaWFzIE55bWFuIDxtYXRoaWFzLm55bWFuQGxp
bnV4LmludGVsLmNvbT4KRGF0ZTogV2VkLCAxNiBEZWMgMjAyNiAxNjoyMDowMCArMDIwMApT
dWJqZWN0OiBbUEFUQ0hdIHVzYjogcGNpLXF1aXJrczogYXZvaWQgd3JpdGluZyBhIHN0YWxl
IHhIQ0kgQklPUyBPd25lZCBiaXQgaW4KIGhhbmRvZmYKCnF1aXJrX3VzYl9oYW5kb2ZmX3ho
Y2koKSBzZXRzIHRoZSBIQyBPUyBPd25lZCBzZW1hcGhvcmUgd2l0aCBhIDMyLWJpdApyZWFk
LW1vZGlmeS13cml0ZSBvZiBVU0JMRUdTVVAuIElmIGZpcm13YXJlIGNsZWFycyBIQyBCSU9T
IE93bmVkIGJldHdlZW4KdGhlIHJlYWQgYW5kIHRoZSB3cml0ZSwgdGhlIHdyaXRlIHNldHMg
aXQgYWdhaW4uIFRoZSBoYW5kb2ZmIHRoZW4gdGltZXMKb3V0LCBhbmQgdGhlIGRyaXZlciBm
b3JjZXMgQklPUyBPd25lZCBjbGVhciBhZnRlciBhIG9uZSBzZWNvbmQgZGVsYXkuCgpXcml0
ZSBvbmx5IFVTQkxFR1NVUCBieXRlIDMsIHdoaWNoIGhvbGRzIEhDIE9TIE93bmVkLCBzbyB0
aGUgSEMgQklPUwpPd25lZCBiaXQgaW4gYnl0ZSAyIGlzIG5ldmVyIHdyaXR0ZW4uIFRoZSBF
SENJIGhhbmRvZmYgd3JpdGVzIGl0cyBPUwpzZW1hcGhvcmUgYnl0ZSB0aGUgc2FtZSB3YXku
CgpTaW5jZSBjb21taXQgNTU1MDQwNTM1MTE5ICgidXNiOiBwY2ktcXVpcmtzOiBhbHdheXMg
YXNzZXJ0IHhIQ0kgT1MKb3duZXJzaGlwIikgT1MgT3duZWQgaXMgYXNzZXJ0ZWQgZXZlbiBp
ZiBCSU9TIGRvZXMgbm90IG93biB0aGUgaG9zdApjb250cm9sbGVyLiBJbiB0aGF0IGNhc2Ug
b25seSBhc3NlcnQgaXQgaWYgT1MgT3duZWQgaXMgbm90IGFscmVhZHkgc2V0LAphbmQgbm8g
U01JcyBhcmUgZW5hYmxlZCBvciBwZW5kaW5nIGluIFVTQkxFR0NUTFNUUywgYXMgdGhlIG93
bmVyc2hpcApjaGFuZ2UgY291bGQgdHJpZ2dlciBhbiBTTUkuCgpVU0JMRUdDVExTVFMgaXMg
bm93IHJlYWQgYmVmb3JlIHRoZSBoYW5kb2ZmIHRvIGNoZWNrIHRoZSBTTUkgYml0cywgYW5k
CnJlYWQgYWdhaW4gYWZ0ZXIgYSBoYW5kb2ZmLCBhcyBCSU9TIG1heSBjaGFuZ2UgaXQgZHVy
aW5nIHRoZSBoYW5kb2ZmLgoKU2lnbmVkLW9mZi1ieTogTWF0aGlhcyBOeW1hbiA8bWF0aGlh
cy5ueW1hbkBsaW51eC5pbnRlbC5jb20+Ci0tLQogZHJpdmVycy91c2IvaG9zdC9wY2ktcXVp
cmtzLmMgfCAzNCArKysrKysrKysrKysrKysrKysrKysrKysrLS0tLS0tLS0tCiAxIGZpbGUg
Y2hhbmdlZCwgMjUgaW5zZXJ0aW9ucygrKSwgOSBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQg
YS9kcml2ZXJzL3VzYi9ob3N0L3BjaS1xdWlya3MuYyBiL2RyaXZlcnMvdXNiL2hvc3QvcGNp
LXF1aXJrcy5jCmluZGV4IDZhNDBkM2FiNDNiNS4uNWZjN2E0MDA3YTViIDEwMDY0NAotLS0g
YS9kcml2ZXJzL3VzYi9ob3N0L3BjaS1xdWlya3MuYworKysgYi9kcml2ZXJzL3VzYi9ob3N0
L3BjaS1xdWlya3MuYwpAQCAtMTE2OCw3ICsxMTY4LDcgQEAgc3RhdGljIHZvaWQgcXVpcmtf
dXNiX2hhbmRvZmZfeGhjaShzdHJ1Y3QgcGNpX2RldiAqcGRldikKIAl2b2lkIF9faW9tZW0g
KmJhc2U7CiAJaW50IGV4dF9jYXBfb2Zmc2V0OwogCXZvaWQgX19pb21lbSAqb3BfcmVnX2Jh
c2U7Ci0JdTMyIHZhbDsKKwl1MzIgdmFsLCBjdGxzdHM7CiAJaW50IHRpbWVvdXQ7CiAJaW50
IGxlbiA9IHBjaV9yZXNvdXJjZV9sZW4ocGRldiwgMCk7CiAKQEAgLTExOTQsNiArMTE5NCw3
IEBAIHN0YXRpYyB2b2lkIHF1aXJrX3VzYl9oYW5kb2ZmX3hoY2koc3RydWN0IHBjaV9kZXYg
KnBkZXYpCiAJCWdvdG8gaW91bm1hcDsKIAl9CiAJdmFsID0gcmVhZGwoYmFzZSArIGV4dF9j
YXBfb2Zmc2V0KTsKKwlkZXZfaW5mbygmcGRldi0+ZGV2LCAiVVNCTEVHU1VQICUwOHhcbiIs
IHZhbCk7CiAKIAkvKiBBdXRvIGhhbmRvZmYgbmV2ZXIgd29ya2VkIGZvciB0aGVzZSBkZXZp
Y2VzLiBGb3JjZSBpdCBhbmQgY29udGludWUgKi8KIAlpZiAoKHBkZXYtPnZlbmRvciA9PSBQ
Q0lfVkVORE9SX0lEX1RJICYmCkBAIC0xMjAyLDEyICsxMjAzLDI2IEBAIHN0YXRpYyB2b2lk
IHF1aXJrX3VzYl9oYW5kb2ZmX3hoY2koc3RydWN0IHBjaV9kZXYgKnBkZXYpCiAJCQkgJiYg
cGRldi0+ZGV2aWNlID09IDB4MDAxNCkpIHsKIAkJdmFsID0gKHZhbCB8IFhIQ0lfSENfT1Nf
T1dORUQpICYgflhIQ0lfSENfQklPU19PV05FRDsKIAkJd3JpdGVsKHZhbCwgYmFzZSArIGV4
dF9jYXBfb2Zmc2V0KTsKLQl9IGVsc2UgeworCX0KKworCWN0bHN0cyA9IHJlYWRsKGJhc2Ug
KyBleHRfY2FwX29mZnNldCArIFhIQ0lfTEVHQUNZX0NPTlRST0xfT0ZGU0VUKTsKKwlkZXZf
aW5mbygmcGRldi0+ZGV2LCAiVVNCTEVHQ1RMU1RTICUwOHhcbiIsIGN0bHN0cyk7CisKKwkv
KgorCSAqIFBlcmZvcm0gdGhlIHN0YW5kYXJkIGhhbmRvZmYgaWYgQklPUyBvd25zIHRoZSBI
Qy4gSWYgbmVpdGhlciBCSU9TCisJICogbm9yIE9TIG93bnMgaXQsIG9ubHkgYXNzZXJ0IE9T
IG93bmVyc2hpcCBpZiBubyBTTUlzIGFyZSBlbmFibGVkIG9yCisJICogcGVuZGluZywgYXMg
dGhlIG93bmVyc2hpcCBjaGFuZ2UgY291bGQgdHJpZ2dlciBvbmUuCisJICogTGVhdmUgT1Mg
b3duZXJzaGlwIHNldCB0byBrZWVwIHRoZSBCSU9TIGF0IGJheSBkdXJpbmcgc3Vic2VxdWVu
dAorCSAqIHN1c3BlbmRzLgorCSAqLworCWlmICgodmFsICYgWEhDSV9IQ19CSU9TX09XTkVE
KSB8fAorCSAgICAoISh2YWwgJiBYSENJX0hDX09TX09XTkVEKSAmJiAhKGN0bHN0cyAmIH5Y
SENJX0xFR0FDWV9ESVNBQkxFX1NNSSkpKSB7CiAJCS8qCi0JCSAqIFBlcmZvcm0gdGhlIHN0
YW5kYXJkIGhhbmRvZmYgYW5kIGxlYXZlIE9TIG93bmVyc2hpcCBzZXQgdG8KLQkJICoga2Vl
cCB0aGUgQklPUyBhdCBiYXkgZHVyaW5nIHN1YnNlcXVlbnQgc3VzcGVuZHMuCisJCSAqIEhD
IE9TIE93bmVkIGlzIGJpdCAwIG9mIFVTQkxFR1NVUCBieXRlIDMuIFdyaXRlIG9ubHkgdGhh
dAorCQkgKiBieXRlLCB3cml0aW5nIHRoZSB3aG9sZSByZWdpc3RlciBjb3VsZCB3cml0ZSBi
YWNrIGEgc3RhbGUKKwkJICogSEMgQklPUyBPd25lZCBiaXQgaWYgQklPUyBjbGVhcmVkIGl0
IGFmdGVyIGl0IHdhcyByZWFkLgogCQkgKi8KLQkJd3JpdGVsKHZhbCB8IFhIQ0lfSENfT1Nf
T1dORUQsIGJhc2UgKyBleHRfY2FwX29mZnNldCk7CisJCXdyaXRlYihYSENJX0hDX09TX09X
TkVEID4+IDI0LCBiYXNlICsgZXh0X2NhcF9vZmZzZXQgKyAzKTsKIAogCQkvKiBXYWl0IGZv
ciAxIHNlY29uZCB3aXRoIDEwIG1pY3Jvc2Vjb25kIHBvbGxpbmcgaW50ZXJ2YWwgKi8KIAkJ
dGltZW91dCA9IGhhbmRzaGFrZShiYXNlICsgZXh0X2NhcF9vZmZzZXQsIFhIQ0lfSENfQklP
U19PV05FRCwKQEAgLTEyMjUsMTUgKzEyNDAsMTYgQEAgc3RhdGljIHZvaWQgcXVpcmtfdXNi
X2hhbmRvZmZfeGhjaShzdHJ1Y3QgcGNpX2RldiAqcGRldikKIAkJCSAgICAgICB+WEhDSV9I
Q19CSU9TX09XTkVELAogCQkJICAgICAgIGJhc2UgKyBleHRfY2FwX29mZnNldCk7CiAJCX0K
KwkJLyogQklPUyBtYXkgaGF2ZSBjaGFuZ2VkIFVTQkxFR0NUTFNUUyBkdXJpbmcgdGhlIGhh
bmRvZmYgKi8KKwkJY3Rsc3RzID0gcmVhZGwoYmFzZSArIGV4dF9jYXBfb2Zmc2V0ICsgWEhD
SV9MRUdBQ1lfQ09OVFJPTF9PRkZTRVQpOwogCX0KIAotCXZhbCA9IHJlYWRsKGJhc2UgKyBl
eHRfY2FwX29mZnNldCArIFhIQ0lfTEVHQUNZX0NPTlRST0xfT0ZGU0VUKTsKIAkvKiBNYXNr
IG9mZiAodHVybiBvZmYpIGFueSBlbmFibGVkIFNNSXMgKi8KLQl2YWwgJj0gWEhDSV9MRUdB
Q1lfRElTQUJMRV9TTUk7CisJY3Rsc3RzICY9IFhIQ0lfTEVHQUNZX0RJU0FCTEVfU01JOwog
CS8qIE1hc2sgYWxsIFNNSSBldmVudHMgYml0cywgUlcxQyAqLwotCXZhbCB8PSBYSENJX0xF
R0FDWV9TTUlfRVZFTlRTOworCWN0bHN0cyB8PSBYSENJX0xFR0FDWV9TTUlfRVZFTlRTOwog
CS8qIERpc2FibGUgYW55IEJJT1MgU01JcyBhbmQgY2xlYXIgYWxsIFNNSSBldmVudHMqLwot
CXdyaXRlbCh2YWwsIGJhc2UgKyBleHRfY2FwX29mZnNldCArIFhIQ0lfTEVHQUNZX0NPTlRS
T0xfT0ZGU0VUKTsKKwl3cml0ZWwoY3Rsc3RzLCBiYXNlICsgZXh0X2NhcF9vZmZzZXQgKyBY
SENJX0xFR0FDWV9DT05UUk9MX09GRlNFVCk7CiAKIGhjX2luaXQ6CiAJaWYgKHBkZXYtPnZl
bmRvciA9PSBQQ0lfVkVORE9SX0lEX0lOVEVMKQotLSAKMi40My4wCgo=

--------------BJbYi66E1QTSsI5Quc4tLnfw--
