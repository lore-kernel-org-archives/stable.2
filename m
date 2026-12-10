Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918777;
	b=X4CsazrRMKPNNdrrvFLJEOIK10l/ruJUtyCQfV4YmAWt7FB6FizlAXRUaJxLmdpYSlmT
	 9NapS+R5kD4ijEsomRsMuHqPQ+N5sV0jJnXP3Y3yKsEkrZeVX6YlfZWuPpest6imiSSth
	 rBz8c2v9ZzSoYkwQzPKHg109eODHOusuqPiVlcwWVxjbFzOImT4pt9vN3X3+ua66LeZZ0
	 sRQYNQOza6A3sNuGd48/7d68qvljA2Vj33mnhQ9wgfZA/mvorvKbRd4zqeRsmMKe5gQ8n
	 AIwiCM6AmVDKTE5l5MJyy0pauzNUeH1ywtgucbvoVs4iApIH2FaxqlY+aLttLp9VbUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918777;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=bL/I+PjL4TyiF+tKtRsLp5i/iBQfUaoUX7O7pSZxipA=;
	b=URO+ZeyEiHjBvkROlZVXBY9hKOusifuIzr71iHMr2gWd1m0Scsc18dPSrVMpF+lkB+L3
	 pHLSWscR5fHZem39aM0U9eULBh/33E40Wm5aIsehsmf5J+UyPa1sVmL7BQlhMbmDyyG0i
	 wLdqEp7P/FJojtMoSx7Gph/79LUhNx0UesLVwbN+wMhJqqBqvP8kep/ryNPEL6wu6XEu/
	 mJ6jfCsj18/zFl3FbzRJ/DeS2pLHp1FLfo9An/FwtsVuZwJjkNYsvWDrL48d0occnb7Hk
	 2NGyvdAhRLUI6qS/lZh/nLxzibsGAa51SjMTCmYKMKOQ/0MMZp1Uh69DMxKuFXKcBog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GN1vf9eC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA7C6606A31D;
	Thu, 10 Dec 2026 16:06:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GN1vf9eC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EDE41F0092B;
	Thu, 10 Dec 2026 16:06:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918777;
	bh=bL/I+PjL4TyiF+tKtRsLp5i/iBQfUaoUX7O7pSZxipA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GN1vf9eCQrg7QTDnDGL1XU+k2IiKhg+gOcaNscbft+nvIEs6g8+2D+Q69IwE097NJ
	 rRXqZjytvHru66fM2Y/YVqGKAVbB6PZN7MyAxh7A5ZXt4g/I7NblBcX+w2cPWZUXxn
	 3Kj7Q5XRRPdJejOZ6U/aEkukK0rhZORo3bDlOInPrzPnPGP2XRpTDW/SuRXyhPDftt
	 WNtYe1nUVDeciGD93AYXVN/DMYdnmhGAx3G0rPp49ko6kTGz9cGXKyzB2q/VD0W896
	 OyVxLR4GIo3bnHeejsJPfY6aWLQ8nYfpdvTCtxO+nqZ6fnVLLmjGK1TWX5dmnlnCP5
	 ru/nJ6JgFguaQ==
Date: Thu, 10 Dec 2026 10:06:15 -0600
From: Rob Herring <robh@kernel.org>
To: Yin Li <yin.li@oss.qualcomm.com>
Cc: James Morse <james.morse@arm.com>,
	Shanker Donthineni <sdonthineni@nvidia.com>,
	Ben Horgan <ben.horgan@arm.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Reinette Chatre <reinette.chatre@intel.com>,
	Fenghua Yu <fenghuay@nvidia.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Gavin Shan <gshan@redhat.com>,
	Andre Przywara <andre.przywara@arm.com>,
	Drew Fustini <fustini@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
	trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
	ganapatrao.kulkarni@oss.qualcomm.com,
	Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
	Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
	devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>,
	stable@vger.kernel.org, kernel test robot <lkp@intel.com>,
	Jinjie Ruan <ruanjinjie@huawei.com>
Subject: Re: [PATCH v5 0/7] arm-mpam: Add basic device tree support for
 resctrl
Message-ID: <20261210160615.GA3224857-robh@kernel.org>
References: <20261109-mpam-resctrl-dt-knp-support-v5-0-150335a79381@oss.qualcomm.com>
 <911c4c79-2b93-4a1e-85cc-ff2a6dc558bf@oss.qualcomm.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <911c4c79-2b93-4a1e-85cc-ff2a6dc558bf@oss.qualcomm.com>

On Tue, Dec 08, 2026 at 02:03:20PM +0800, Yin Li wrote:
> 
> Hi Rob, Ben,
> 
> Gentle reminder for this change.
> Please let us know if you have any concerns or need additional information.

Please answer sashiko comments.

> 
> On 11/9/2026 6:05 PM, Yin Li wrote:
> > Arm Memory System Resource Partitioning and Monitoring (MPAM) with
> > resctrl requires device tree (DT) support before it can be enabled on
> > DT-based platforms. This series provides the foundational DT binding and
> > parsing support for MPAM.
> > 
> > The verification platform has been updated from Kaanapali to Nord.
> > 
> > The patches are based on earlier work by James Morse, Shanker Donthineni
> > and Rob Herring, with fixes and additions on top.
> > 
> > Standalone fixes to existing mainline code (placed first, independent
> > of the DT work):
> > - arm_mpam: fix the RIS index range check
> > - arm_mpam: fix the MSC MMIO window size (off-by-one)
> > 
> > Inherited (authorship preserved, with fixes noted in each patch):
> > - dt-bindings: MPAM MSC binding [1]
> > - cacheinfo: expose cache-id generation from a device_node [2]
> > - arm_mpam: device tree support for MSC probing [3]
> > - arm_mpam: memory controller MSC support on DT platforms [4]
> > 
> > [1] https://git.kernel.org/pub/scm/linux/kernel/git/morse/linux.git/commit/?h=mpam/snapshot+extras/v6.18-rc1&id=b38bed339681
> > [2] https://git.kernel.org/pub/scm/linux/kernel/git/morse/linux.git/commit/?h=mpam/snapshot+extras/v6.18-rc1&id=2af39084438c
> > [3] https://git.kernel.org/pub/scm/linux/kernel/git/morse/linux.git/commit/?h=mpam/snapshot+extras/v6.18-rc1&id=a6ab8b6c77cb
> > [4] https://git.kernel.org/pub/scm/linux/kernel/git/morse/linux.git/commit/?h=mpam/snapshot+extras/v6.18-rc1&id=c1be40782ace
> > 
> > The verification platform has been updated from Kaanapali to Nord. The
> > Nord DTS patch adds MSC nodes for the L2 caches as a local verification
> > example. The MSC register size is 0x2000, as the Nord platform implements
> > MPAM registers up to offset 0x1FFF (permitted when MPAMCFG_MBW_PBM is
> > not implemented).
> > 
> > Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
> > ---
> > Changes in v5:
> >    - Restore memory controller MSC support: a concrete platform user
> >      (DDR egress MSC) has been confirmed and verified on hardware.
> >    - Update binding: restore 'arm,mpam-memory-controller-msc' compatible
> >      and add a top-level memory controller MSC example.
> >    - Switch platform DTS from Kaanapali to Nord.
> >    - Rebase onto next-20261014.
> >    - Link to v4: https://patch.msgid.link/20261028-mpam-resctrl-dt-knp-support-v4-0-bdda1e445cba@oss.qualcomm.com
> > 
> > Changes in v4:
> >    - Reduce binding to minimal set covering only properties in current
> >      use: remove RIS child node support, memory controller support,
> >      arm,mpam-device, cpus and interrupt-names.
> >    - Drop memory controller MSC patch (no concrete platform user).
> >    - Drop RIS accessibility patch (no concrete platform user).
> >    - Update DNM Kaanapali DTS: fix node names, compatible, ranges/reg
> >      format; use 0x2000 register size reflecting platform implementation.
> >    - Rebase onto next-20261014.
> >    - Link to v3: https://patch.msgid.link/20261008-mpam-resctrl-dt-knp-support-v3-0-35196c2b43bf@oss.qualcomm.com
> > 
> > Changes since RFC v2:
> >    - Fold the binding schema/example fixes into the binding patch.
> >    - Fold the foundling MSC fix into the DT support patch; remove the
> >      unnecessary parent cache availability check from
> >      mpam_dt_create_foundling_msc() to keep it consistent with
> >      mpam_dt_count_msc().
> >    - Remove the #ifdef CONFIG_OF guard around the cache_of_calculate_id()
> >      prototype in cacheinfo.h.
> >    - Remove the [Yin Li:] annotation from the cacheinfo patch.
> >    - Rebase onto next-20260918.
> > 
> > Changes since RFC v1:
> >    - Fold fixes to inherited patches into their respective patches with
> >      [Yin Li: ...] annotations, as requested by Ben and Andre.
> >    - Move the RIS index range-check and MSC MMIO window size fixes to the
> >      front as standalone fixes with Fixes: tags.
> >    - MSC MMIO window size: genuine off-by-one fix; the ">" bounds checks
> >      include the access width and are kept as-is.
> >    - ris_idx: validate range after of_property_read_reg() and keep u8
> >      downstream, instead of widening the call chain to u64.
> >    - cache-id sentinel: keep ~0U notation, leave cacheinfo.c unchanged,
> >      replace unsigned long with u32.
> >    - Convert mpam_get_cpumask_from_cache_id() and the cache/component-id
> >      variables from unsigned long to u32.
> >    - Fold the device_node refcount fix (of_node_get()), reviewed by Andre
> >      Przywara in RFC v1, into the DT support and memory-controller MSC
> >      patches.
> >    - Drop the "clear mask on error" patch.
> > 
> > Previous versions:
> >    v4: https://lore.kernel.org/all/20261028-mpam-resctrl-dt-knp-support-v4-0-bdda1e445cba@oss.qualcomm.com/
> >    v3: https://lore.kernel.org/all/20261008-mpam-resctrl-dt-knp-support-v3-0-35196c2b43bf@oss.qualcomm.com/
> >    RFC v2: https://lore.kernel.org/all/20260914-mpam-resctrl-dt-knp-support-v2-0-bf6645bb2f65@oss.qualcomm.com/
> >    RFC v1: https://lore.kernel.org/all/20260811-mpam-resctrl-dt-knp-support-v1-0-ea6397bead59@oss.qualcomm.com/
> > 
> > To: James Morse <james.morse@arm.com>
> > To: Rob Herring <robh@kernel.org>
> > To: Shanker Donthineni <sdonthineni@nvidia.com>
> > To: Ben Horgan <ben.horgan@arm.com>
> > To: Krzysztof Kozlowski <krzk+dt@kernel.org>
> > To: Conor Dooley <conor+dt@kernel.org>
> > To: Catalin Marinas <catalin.marinas@arm.com>
> > To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> > To: "Rafael J. Wysocki" <rafael@kernel.org>
> > To: Danilo Krummrich <dakr@kernel.org>
> > To: Reinette Chatre <reinette.chatre@intel.com>
> > To: Fenghua Yu <fenghuay@nvidia.com>
> > To: Jonathan Cameron <jic23@kernel.org>
> > To: Bjorn Andersson <andersson@kernel.org>
> > To: Konrad Dybcio <konradybcio@kernel.org>
> > To: Gavin Shan <gshan@redhat.com>
> > Cc: Andre Przywara <andre.przywara@arm.com>
> > Cc: Drew Fustini <fustini@kernel.org>
> > Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
> > Cc: Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>
> > Cc: trilok.soni@oss.qualcomm.com
> > Cc: aiqun.yu@oss.qualcomm.com
> > Cc: ganapatrao.kulkarni@oss.qualcomm.com
> > Cc: Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>
> > Cc: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
> > Cc: linux-arm-kernel@lists.infradead.org
> > Cc: linux-arm-msm@vger.kernel.org
> > Cc: linux-kernel@vger.kernel.org
> > Cc: driver-core@lists.linux.dev
> > Cc: devicetree@vger.kernel.org
> > Cc: Ping Li <leeonion.muyu@gmail.com>
> > 
> > ---
> > James Morse (2):
> >        cacheinfo: Expose the code to generate a cache-id from a device_node
> >        arm_mpam: Add device tree support for MSC probing
> > 
> > Rob Herring (1):
> >        dt-bindings: arm: Add MPAM MSC binding
> > 
> > Shanker Donthineni (1):
> >        arm_mpam: Add support for memory controller MSC on DT platforms
> > 
> > Yin Li (3):
> >        arm_mpam: Fix the RIS index range check in mpam_ris_create_locked
> >        arm_mpam: Fix MSC MMIO window size off-by-one with resource_size()
> >        arm64: dts: qcom: nord: Add MPAM MSC nodes for the L2 caches
> > 
> >   .../devicetree/bindings/arm/arm,mpam-msc.yaml      |  62 +++++
> >   arch/arm64/boot/dts/qcom/nord.dtsi                 |  72 ++++--
> >   drivers/base/cacheinfo.c                           |  17 +-
> >   drivers/resctrl/mpam_devices.c                     | 278 +++++++++++++++++++--
> >   drivers/resctrl/mpam_internal.h                    |   2 +-
> >   include/linux/cacheinfo.h                          |   1 +
> >   6 files changed, 389 insertions(+), 43 deletions(-)
> > ---
> > base-commit: ddfe51b0a0f5dc9e415cc2c8ad8db17532dd426b
> > change-id: 20260731-mpam-resctrl-dt-knp-support-c15dcc3a4a98
> > 
> > Best regards,
> > --
> > Yin Li <yin.li@oss.qualcomm.com>
> > 
> 
> -- 
> Thx and BRs,
> Yin
> 
