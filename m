Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685890;
	b=bXS2ZvnqBmSJtjlGITlHCrIIArHzEFRHbMDUerGCw30ivtYOfV3IFlix7VwvHptiTZGz
	 Y1rkAXyaH02U4ff+17kwxPYS1Zui20aeJiatC+ZFPyaPSdh/UpfL9WFth3LwBOq2w96PX
	 9QUcVYBUHxae1PbAlP9AkAwy4m1FpTbCFNaCK1cka7Rd0Sscgj4dD/Wtz4r719EpPNjSs
	 JxpGD2GVdEsrcEYiUJfjnXYmRaWDxou2TTZkKnL/iEZD3aRnbHoy7cdhtSN6oYgGeUQiv
	 txKgg7MHATZ+kf/cqaVbGZyVvqayqrU4g2rKcvyDhg2cJoPibTyN/InCYFTo81Ze+Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685890;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=a9A2Y0zq+9ImdbTxm2F2ZMXaH3UYQfCfFcH822SZ6/0=;
	b=O9YWDHOmeAg+JfNzQzfvj4ofGtkXNNUaduH13Rv/ASox2UHLd9agKY/yvc1RvfngifWF
	 x+XKmR4qDWlYi9cvdCZYckQ8Mlac+FvfhsevLhAg2YgCkVwzqGVHLNzPhZgcliIrlm676
	 i8vcYtpQ0MEV0ViCZ/Kef8QqPsLmCXU7osiBTX9Yc0mdy8Ie0sqTiQAmpeKemQWmAZl/q
	 4/H7DL5TDzNZ1sS9gfvT0HoxuxO/QH4Qr6NDy8UQ4n5nbUInReMDxEEPvd/lAxvTXe7jf
	 dXlgNYDEhkzvXTlXAfo/2cWcsaSHKihv+BcskM69tmLa08YYS0lpemchq1d1bYvxYlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tzftAO33;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7EC4606A333;
	Sat, 19 Dec 2026 13:11:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tzftAO33
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD5661F000D9;
	Sat, 19 Dec 2026 13:11:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797685890;
	bh=a9A2Y0zq+9ImdbTxm2F2ZMXaH3UYQfCfFcH822SZ6/0=;
	h=From:To:Cc:Subject:Date;
	b=tzftAO33UnUyABLq0w7bVjYY/XEMrq/kPY7XlsVYR/wz4ivyniCG91UgQLe9zLiM+
	 vl10YYDw6urhXWy5SPJ7Fkkf2VakyuOYg6ZnoQwojF4zVKausy8WqltcBmvBzg+iG4
	 CsTryoZSr9VjSW7dXQayb0jD6MmRJ8LiPImEPOxE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org,
	torvalds@linux-foundation.org,
	stable@vger.kernel.org
Cc: lwn@lwn.net,
	jslaby@suse.cz,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Linux 7.3.10
Date: Sat, 19 Dec 2026 14:02:22 +0100
Message-ID: <2026121923-pavement-sabbath-1368@gregkh>
X-Mailer: git-send-email 2.56.1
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

I'm announcing the release of the 7.3.10 kernel.

All users of the 7.3 kernel series must upgrade.

The updated 7.3.y git tree can be found at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git linux-7.3.y
and can be browsed at the normal kernel.org git web browser:
	https://git.kernel.org/?p=linux/kernel/git/stable/linux-stable.git;a=summary

thanks,

greg k-h

------------

 Documentation/admin-guide/kernel-parameters.txt                             |    2 
 Documentation/bpf/map_sockmap.rst                                           |    4 
 Documentation/hwmon/yogafan.rst                                             |   50 
 Documentation/networking/can.rst                                            |   16 
 Documentation/networking/device_drivers/ethernet/mellanox/mlx5/counters.rst |    7 
 Documentation/security/keys/core.rst                                        |    7 
 Documentation/sound/codecs/cs35l56.rst                                      |    2 
 Documentation/userspace-api/landlock.rst                                    |    3 
 Documentation/watchdog/watchdog-parameters.rst                              |    7 
 Makefile                                                                    |    2 
 arch/arm/boot/dts/samsung/exynos4210-i9100.dts                              |    4 
 arch/arm/boot/dts/samsung/exynos4210-trats.dts                              |   16 
 arch/arm/boot/dts/samsung/exynos4210-universal_c210.dts                     |   18 
 arch/arm/boot/dts/samsung/exynos4412-p4note.dtsi                            |    1 
 arch/arm64/boot/dts/nvidia/tegra194.dtsi                                    |    3 
 arch/arm64/boot/dts/nvidia/tegra210.dtsi                                    |    1 
 arch/arm64/boot/dts/qcom/agatti.dtsi                                        |    2 
 arch/arm64/boot/dts/qcom/glymur.dtsi                                        |   14 
 arch/arm64/boot/dts/qcom/kodiak.dtsi                                        |    2 
 arch/arm64/boot/dts/qcom/sm8250.dtsi                                        |    2 
 arch/arm64/boot/dts/qcom/sm8750.dtsi                                        |    2 
 arch/arm64/boot/dts/qcom/talos.dtsi                                         |    2 
 arch/arm64/boot/dts/ti/k3-am69-aquila-clover.dts                            |    2 
 arch/arm64/boot/dts/ti/k3-am69-aquila-dev.dts                               |    2 
 arch/arm64/boot/dts/ti/k3-j722s-evm.dts                                     |    2 
 arch/arm64/include/asm/kernel-pgtable.h                                     |   13 
 arch/arm64/include/asm/module.h                                             |    3 
 arch/arm64/kernel/image-vars.h                                              |   11 
 arch/arm64/kernel/module-plts.c                                             |   23 
 arch/arm64/kernel/module.c                                                  |   59 
 arch/arm64/kernel/pi/map_kernel.c                                           |    1 
 arch/arm64/mm/fixmap.c                                                      |   17 
 arch/arm64/mm/proc.S                                                        |    1 
 arch/parisc/boot/compressed/vmlinux.lds.S                                   |    3 
 arch/parisc/include/asm/uaccess.h                                           |    5 
 arch/parisc/kernel/smp.c                                                    |   11 
 arch/parisc/kernel/traps.c                                                  |    2 
 arch/parisc/kernel/unaligned.c                                              |    2 
 arch/parisc/kernel/unwind.c                                                 |   17 
 arch/powerpc/net/bpf_jit_comp.c                                             |    2 
 arch/powerpc/perf/vpa-dtl.c                                                 |    2 
 arch/powerpc/platforms/pasemi/pasemi.h                                      |    6 
 arch/powerpc/platforms/pasemi/pci.c                                         |    5 
 arch/powerpc/platforms/pasemi/setup.c                                       |   12 
 arch/riscv/include/asm/pgtable.h                                            |    1 
 arch/s390/kernel/machine_kexec.c                                            |    7 
 arch/s390/mm/pageattr.c                                                     |   53 
 arch/x86/Makefile                                                           |    2 
 arch/x86/kernel/kprobes/opt.c                                               |    2 
 arch/x86/kvm/mmu/mmu.c                                                      |   12 
 crypto/aes.c                                                                |   17 
 drivers/accel/qaic/qaic_data.c                                              |   16 
 drivers/accel/rocket/rocket_core.c                                          |    4 
 drivers/accel/rocket/rocket_core.h                                          |   10 
 drivers/accel/rocket/rocket_drv.c                                           |    8 
 drivers/accel/rocket/rocket_drv.h                                           |    1 
 drivers/accel/rocket/rocket_job.c                                           |   57 
 drivers/android/binder/error.rs                                             |    6 
 drivers/android/binder/node.rs                                              |   50 
 drivers/android/binder/process.rs                                           |   15 
 drivers/android/binder/rust_binder_main.rs                                  |    5 
 drivers/android/binder/thread.rs                                            |   26 
 drivers/ata/ahci.c                                                          |   18 
 drivers/ata/libata-core.c                                                   |    4 
 drivers/block/nbd.c                                                         |    1 
 drivers/block/ublk_drv.c                                                    |   10 
 drivers/bluetooth/btintel.c                                                 |   11 
 drivers/bluetooth/btintel_pcie.h                                            |    2 
 drivers/bluetooth/btrtl.c                                                   |    9 
 drivers/bluetooth/hci_mrvl.c                                                |   14 
 drivers/bluetooth/hci_qca.c                                                 |   33 
 drivers/bluetooth/hci_serdev.c                                              |   89 +
 drivers/bluetooth/hci_vhci.c                                                |    5 
 drivers/clk/samsung/clk-exynos-audss.c                                      |   33 
 drivers/clk/samsung/clk-exynos5-subcmu.c                                    |   27 
 drivers/cpuidle/cpuidle-psci-domain.c                                       |   10 
 drivers/cxl/core/region.c                                                   |   11 
 drivers/cxl/port.c                                                          |   16 
 drivers/dma-buf/dma-fence.c                                                 |    9 
 drivers/edac/versalnet_edac.c                                               |   55 
 drivers/firewire/core-device.c                                              |    2 
 drivers/firewire/core-iso.c                                                 |   13 
 drivers/firewire/ohci.c                                                     |   10 
 drivers/firmware/efi/efi-pstore.c                                           |   39 
 drivers/firmware/efi/efi.c                                                  |    6 
 drivers/firmware/efi/libstub/arm64.c                                        |    1 
 drivers/firmware/efi/vars.c                                                 |    4 
 drivers/firmware/qcom/qcom_pas_tee.c                                        |    5 
 drivers/firmware/stratix10-svc.c                                            |    3 
 drivers/gpio/gpio-arizona.c                                                 |    3 
 drivers/gpio/gpio-cadence.c                                                 |    6 
 drivers/gpio/gpio-cros-ec.c                                                 |   26 
 drivers/gpio/gpio-mpsse.c                                                   |   33 
 drivers/gpio/gpio-mvebu.c                                                   |  182 +-
 drivers/gpio/gpio-mxs.c                                                     |    8 
 drivers/gpio/gpio-omap.c                                                    |   12 
 drivers/gpio/gpio-pca953x.c                                                 |   15 
 drivers/gpio/gpio-shared-proxy.c                                            |    2 
 drivers/gpio/gpio-tps6586x.c                                                |    3 
 drivers/gpio/gpio-tps65910.c                                                |    3 
 drivers/gpio/gpio-twl6040.c                                                 |    3 
 drivers/gpio/gpio-virtuser.c                                                |    4 
 drivers/gpio/gpio-wm831x.c                                                  |    3 
 drivers/gpio/gpiolib-cdev.c                                                 |  158 +-
 drivers/gpio/gpiolib-of.c                                                   |   10 
 drivers/gpio/gpiolib-of.h                                                   |   15 
 drivers/gpio/gpiolib-sysfs.c                                                |    1 
 drivers/gpio/gpiolib.c                                                      |   42 
 drivers/gpu/drm/amd/amdgpu/amdgpu.h                                         |    7 
 drivers/gpu/drm/amd/amdgpu/amdgpu_acp.c                                     |    6 
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c                            |    3 
 drivers/gpu/drm/amd/amdgpu/amdgpu_bios.c                                    |   44 
 drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c                                     |    4 
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c                                  |   94 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c                                     |   32 
 drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c                                   |    7 
 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c                                     |   10 
 drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c                                     |   20 
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c                                     |    4 
 drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c                                     |   30 
 drivers/gpu/drm/amd/amdgpu/amdgpu_psp.h                                     |    1 
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c                                    |   25 
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h                                    |    1 
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c                                     |    9 
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c                                   |   35 
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h                                   |    9 
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c                                   |    2 
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h                                   |    2 
 drivers/gpu/drm/amd/amdgpu/amdgpu_vcn.c                                     |    4 
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c                                      |  203 +--
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h                                      |   32 
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c                                  |    6 
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c                                 |    3 
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_tlb_fence.c                            |    2 
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c                                      |   30 
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c                                      |    3 
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c                                      |   81 -
 drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c                                       |  109 +
 drivers/gpu/drm/amd/amdgpu/gfx_v9_4_3.c                                     |    6 
 drivers/gpu/drm/amd/amdgpu/imu_v11_0.c                                      |   29 
 drivers/gpu/drm/amd/amdgpu/mes_userqueue.c                                  |    4 
 drivers/gpu/drm/amd/amdgpu/mes_v11_0.c                                      |    8 
 drivers/gpu/drm/amd/amdgpu/nbio_v2_3.c                                      |    4 
 drivers/gpu/drm/amd/amdgpu/psp_v15_0.c                                      |   47 
 drivers/gpu/drm/amd/amdgpu/psp_v15_0.h                                      |    1 
 drivers/gpu/drm/amd/amdgpu/sdma_v6_0.c                                      |    2 
 drivers/gpu/drm/amd/amdgpu/soc_v1_0.h                                       |   22 
 drivers/gpu/drm/amd/amdgpu/vpe_v2_0.c                                       |    5 
 drivers/gpu/drm/amd/amdgpu/vpe_v6_1.c                                       |    4 
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c                                    |   18 
 drivers/gpu/drm/amd/amdkfd/kfd_debug.c                                      |    4 
 drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager_v12_1.c                 |   18 
 drivers/gpu/drm/amd/amdkfd/kfd_events.c                                     |  122 +
 drivers/gpu/drm/amd/amdkfd/kfd_events.h                                     |    6 
 drivers/gpu/drm/amd/amdkfd/kfd_migrate.c                                    |   21 
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12_1.c                          |    1 
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h                                       |    5 
 drivers/gpu/drm/amd/amdkfd/kfd_process.c                                    |   60 
 drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c                      |    3 
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c                                        |   57 
 drivers/gpu/drm/amd/amdkfd/kfd_svm.h                                        |    4 
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c                           |    3 
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c                      |    2 
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.h                      |    2 
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c                       |   17 
 drivers/gpu/drm/amd/display/dc/basics/dce_calcs.c                           |    2 
 drivers/gpu/drm/amd/display/dc/core/dc_resource.c                           |    4 
 drivers/gpu/drm/amd/display/dc/dc_hw_types.h                                |    2 
 drivers/gpu/drm/amd/display/dc/dce/dce_mem_input.c                          |   42 
 drivers/gpu/drm/amd/display/dc/dce/dce_mem_input.h                          |    6 
 drivers/gpu/drm/amd/display/dc/dce110/dce110_mem_input_v.c                  |    1 
 drivers/gpu/drm/amd/display/dc/dml/calcs/dcn_calcs.c                        |    7 
 drivers/gpu/drm/amd/display/dc/dpp/dcn10/dcn10_dpp.c                        |    3 
 drivers/gpu/drm/amd/display/dc/dpp/dcn20/dcn20_dpp.c                        |    3 
 drivers/gpu/drm/amd/display/dc/dpp/dcn201/dcn201_dpp.c                      |    3 
 drivers/gpu/drm/amd/display/dc/dpp/dcn30/dcn30_dpp.c                        |    3 
 drivers/gpu/drm/amd/display/dc/dpp/dcn401/dcn401_dpp.c                      |    3 
 drivers/gpu/drm/amd/display/dc/dpp/dcn42/dcn42_dpp.c                        |    3 
 drivers/gpu/drm/amd/display/dc/dpp/dcn50/dcn50_dpp.c                        |    3 
 drivers/gpu/drm/amd/display/dc/dpp/dcn60/dcn60_dpp.c                        |    3 
 drivers/gpu/drm/amd/display/dc/hubbub/dcn10/dcn10_hubbub.c                  |    1 
 drivers/gpu/drm/amd/display/dc/hubbub/dcn20/dcn20_hubbub.c                  |    1 
 drivers/gpu/drm/amd/display/dc/hubbub/dcn401/dcn401_hubbub.c                |    1 
 drivers/gpu/drm/amd/display/dc/hubp/dcn10/dcn10_hubp.c                      |    4 
 drivers/gpu/drm/amd/display/dc/hubp/dcn20/dcn20_hubp.c                      |    4 
 drivers/gpu/drm/amd/display/dc/hubp/dcn35/dcn35_hubp.c                      |    4 
 drivers/gpu/drm/amd/display/dc/hubp/dcn42/dcn42_hubp.c                      |    4 
 drivers/gpu/drm/amd/display/dc/hubp/dcn50/dcn50_hubp.c                      |    4 
 drivers/gpu/drm/amd/display/dc/hwss/dce/dce_hwseq.c                         |    1 
 drivers/gpu/drm/amd/display/dc/hwss/dce110/dce110_hwseq.c                   |    1 
 drivers/gpu/drm/amd/display/dc/link/link_detection.c                        |   15 
 drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c               |    4 
 drivers/gpu/drm/amd/display/dc/optc/dcn31/dcn31_optc.c                      |    4 
 drivers/gpu/drm/amd/display/dc/optc/dcn314/dcn314_optc.c                    |    4 
 drivers/gpu/drm/amd/display/dc/optc/dcn35/dcn35_optc.c                      |    4 
 drivers/gpu/drm/amd/display/dmub/dmub_srv.h                                 |    2 
 drivers/gpu/drm/amd/display/dmub/src/dmub_srv.c                             |   41 
 drivers/gpu/drm/amd/display/modules/inc/mod_power.h                         |    1 
 drivers/gpu/drm/amd/display/modules/power/power_replay.c                    |    1 
 drivers/gpu/drm/amd/pm/amdgpu_dpm.c                                         |   21 
 drivers/gpu/drm/amd/pm/inc/amdgpu_dpm.h                                     |    2 
 drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c                                   |   39 
 drivers/gpu/drm/ast/Kconfig                                                 |    9 
 drivers/gpu/drm/ast/ast_mm.c                                                |   13 
 drivers/gpu/drm/drm_atomic_uapi.c                                           |    8 
 drivers/gpu/drm/drm_edid.c                                                  |    8 
 drivers/gpu/drm/etnaviv/etnaviv_drv.c                                       |   26 
 drivers/gpu/drm/exynos/exynos_hdmi.c                                        |    6 
 drivers/gpu/drm/i915/display/intel_alpm.c                                   |   15 
 drivers/gpu/drm/i915/display/intel_bios.c                                   |    5 
 drivers/gpu/drm/i915/display/intel_dp.c                                     |   12 
 drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c                       |   23 
 drivers/gpu/drm/i915/display/intel_dp_link_training.c                       |   16 
 drivers/gpu/drm/i915/display/intel_hdmi.c                                   |   17 
 drivers/gpu/drm/i915/display/intel_initial_plane.c                          |    4 
 drivers/gpu/drm/i915/display/intel_modeset_setup.c                          |   24 
 drivers/gpu/drm/i915/display/intel_modeset_setup.h                          |    1 
 drivers/gpu/drm/i915/display/intel_pps.c                                    |   57 
 drivers/gpu/drm/i915/display/intel_pps.h                                    |    2 
 drivers/gpu/drm/i915/display/intel_quirks.c                                 |   14 
 drivers/gpu/drm/i915/display/intel_quirks.h                                 |    1 
 drivers/gpu/drm/i915/display/intel_vdsc.c                                   |   10 
 drivers/gpu/drm/i915/gem/i915_gem_execbuffer.c                              |    4 
 drivers/gpu/drm/i915/gem/i915_gem_shmem.c                                   |  111 -
 drivers/gpu/drm/i915/gt/intel_gt_pm.h                                       |   24 
 drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c                           |   31 
 drivers/gpu/drm/i915/i915_pmu.c                                             |   11 
 drivers/gpu/drm/i915/pxp/intel_pxp_tee.c                                    |    7 
 drivers/gpu/drm/imagination/pvr_hwrt.c                                      |    2 
 drivers/gpu/drm/imagination/pvr_hwrt.h                                      |    2 
 drivers/gpu/drm/imagination/pvr_power.c                                     |    3 
 drivers/gpu/drm/imagination/pvr_rogue_fwif_client.h                         |    2 
 drivers/gpu/drm/mediatek/mtk_drm_drv.c                                      |    1 
 drivers/gpu/drm/mediatek/mtk_dsi.c                                          |   11 
 drivers/gpu/drm/meson/meson_dw_hdmi.c                                       |    4 
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c                                       |   20 
 drivers/gpu/drm/msm/adreno/a6xx_gmu.h                                       |    1 
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c                                       |    2 
 drivers/gpu/drm/msm/adreno/a6xx_gpu.h                                       |    1 
 drivers/gpu/drm/msm/adreno/a6xx_hfi.c                                       |    2 
 drivers/gpu/drm/msm/adreno/a6xx_preempt.c                                   |   37 
 drivers/gpu/drm/msm/adreno/a8xx_preempt.c                                   |   11 
 drivers/gpu/drm/msm/msm_gpu.h                                               |   24 
 drivers/gpu/drm/msm/msm_gpu_devfreq.c                                       |    3 
 drivers/gpu/drm/msm/msm_submitqueue.c                                       |   11 
 drivers/gpu/drm/msm/registers/adreno/a6xx_gmu.xml                           |    1 
 drivers/gpu/drm/nouveau/dispnv50/disp.c                                     |    2 
 drivers/gpu/drm/nouveau/nouveau_fence.c                                     |    1 
 drivers/gpu/drm/nouveau/nvkm/core/intr.c                                    |    4 
 drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c                             |   10 
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/uchan.c                            |    3 
 drivers/gpu/drm/radeon/radeon_bios.c                                        |   42 
 drivers/gpu/drm/scheduler/sched_main.c                                      |   15 
 drivers/gpu/drm/stm/Kconfig                                                 |    1 
 drivers/gpu/drm/stm/ltdc.c                                                  |    1 
 drivers/gpu/drm/ttm/ttm_bo_util.c                                           |   20 
 drivers/gpu/drm/v3d/v3d_drv.h                                               |    6 
 drivers/gpu/drm/v3d/v3d_sched.c                                             |   40 
 drivers/gpu/drm/v3d/v3d_submit.c                                            |  142 --
 drivers/gpu/drm/vc4/vc4_dsi.c                                               |    7 
 drivers/gpu/drm/verisilicon/vs_bridge.c                                     |    8 
 drivers/gpu/drm/verisilicon/vs_cursor_plane.c                               |   40 
 drivers/gpu/drm/verisilicon/vs_primary_plane.c                              |   48 
 drivers/gpu/drm/vmwgfx/vmwgfx_gem.c                                         |    6 
 drivers/gpu/drm/vmwgfx/vmwgfx_stdu.c                                        |   17 
 drivers/gpu/drm/xe/xe_bb.c                                                  |    4 
 drivers/gpu/drm/xe/xe_bb.h                                                  |    9 
 drivers/gpu/drm/xe/xe_bo.c                                                  |   15 
 drivers/gpu/drm/xe/xe_guc_ads.c                                             |    5 
 drivers/gpu/drm/xe/xe_guc_buf.c                                             |    4 
 drivers/gpu/drm/xe/xe_guc_submit.c                                          |    2 
 drivers/gpu/drm/xe/xe_irq.c                                                 |    6 
 drivers/gpu/drm/xe/xe_migrate.c                                             |   10 
 drivers/gpu/drm/xe/xe_oa.c                                                  |   50 
 drivers/gpu/drm/xe/xe_page_reclaim.c                                        |    2 
 drivers/gpu/drm/xe/xe_preempt_fence.c                                       |   19 
 drivers/gpu/drm/xe/xe_preempt_fence_types.h                                 |    4 
 drivers/gpu/drm/xe/xe_ras.c                                                 |    2 
 drivers/gpu/drm/xe/xe_sa.c                                                  |    6 
 drivers/gpu/drm/xe/xe_sa.h                                                  |    9 
 drivers/gpu/drm/xe/xe_vm.c                                                  |   37 
 drivers/hwmon/Kconfig                                                       |    4 
 drivers/hwmon/aquacomputer_d5next.c                                         |    5 
 drivers/hwmon/cgbc-hwmon.c                                                  |    1 
 drivers/hwmon/coretemp.c                                                    |    9 
 drivers/hwmon/da9052-hwmon.c                                                |   44 
 drivers/hwmon/emc2305.c                                                     |    2 
 drivers/hwmon/gpd-fan.c                                                     |    3 
 drivers/hwmon/it87.c                                                        |   55 
 drivers/hwmon/pmbus/max34440.c                                              |    9 
 drivers/hwmon/pmbus/xdp710.c                                                |    1 
 drivers/hwmon/scmi-hwmon.c                                                  |    7 
 drivers/hwmon/tmp513.c                                                      |    9 
 drivers/hwmon/vexpress-hwmon.c                                              |    4 
 drivers/hwmon/yogafan.c                                                     |   13 
 drivers/i2c/busses/i2c-cgbc.c                                               |   43 
 drivers/i2c/busses/i2c-imx-lpi2c.c                                          |    4 
 drivers/i2c/busses/i2c-k1.c                                                 |    2 
 drivers/i2c/busses/i2c-octeon-core.c                                        |    4 
 drivers/i2c/busses/i2c-omap.c                                               |    3 
 drivers/i2c/busses/i2c-qcom-geni.c                                          |    2 
 drivers/i2c/busses/i2c-riic.c                                               |   36 
 drivers/i2c/busses/i2c-rtl9300.c                                            |    7 
 drivers/i2c/busses/i2c-sh_mobile.c                                          |    5 
 drivers/iio/accel/Kconfig                                                   |    2 
 drivers/iio/adc/mcp3564.c                                                   |    3 
 drivers/iio/adc/qcom-spmi-adc5-gen3.c                                       |    5 
 drivers/iio/common/cros_ec_sensors/cros_ec_sensors.c                        |    5 
 drivers/iio/dac/ad5758.c                                                    |    4 
 drivers/iio/dac/mcp47feb02.c                                                |    3 
 drivers/iio/light/hid-sensor-als.c                                          |   16 
 drivers/infiniband/core/nldev.c                                             |    5 
 drivers/infiniband/core/uverbs_cmd.c                                        |    4 
 drivers/infiniband/hw/bnxt_re/ib_verbs.c                                    |    9 
 drivers/infiniband/hw/bnxt_re/ib_verbs.h                                    |    1 
 drivers/infiniband/hw/bnxt_re/qplib_rcfw.c                                  |   73 -
 drivers/infiniband/hw/irdma/ctrl.c                                          |    4 
 drivers/infiniband/hw/irdma/defs.h                                          |    1 
 drivers/infiniband/hw/irdma/hw.c                                            |    4 
 drivers/infiniband/hw/irdma/utils.c                                         |   22 
 drivers/infiniband/hw/irdma/verbs.c                                         |  170 +-
 drivers/infiniband/hw/mlx4/mr.c                                             |    3 
 drivers/infiniband/hw/mlx5/ib_rep.c                                         |   23 
 drivers/infiniband/hw/mthca/mthca_memfree.c                                 |    2 
 drivers/infiniband/hw/usnic/usnic_ib_qp_grp.c                               |   13 
 drivers/input/joystick/stinger.c                                            |    2 
 drivers/input/joystick/xpad.c                                               |    1 
 drivers/input/keyboard/applespi.c                                           |    1 
 drivers/input/keyboard/atkbd.c                                              |   24 
 drivers/input/keyboard/matrix_keypad.c                                      |   10 
 drivers/input/keyboard/mt6779-keypad.c                                      |    8 
 drivers/input/keyboard/pinephone-keyboard.c                                 |   30 
 drivers/input/misc/axp20x-pek.c                                             |    6 
 drivers/input/misc/xen-kbdfront.c                                           |   19 
 drivers/input/mouse/cyapa_gen5.c                                            |   31 
 drivers/input/rmi4/rmi_driver.c                                             |    2 
 drivers/input/touchscreen/goodix_fwupload.c                                 |   13 
 drivers/input/touchscreen/ili210x.c                                         |   17 
 drivers/input/touchscreen/raydium_i2c_ts.c                                  |   18 
 drivers/input/touchscreen/stmfts.c                                          |    5 
 drivers/input/touchscreen/sx8654.c                                          |   13 
 drivers/input/touchscreen/wacom_w8001.c                                     |    2 
 drivers/iommu/vsi-iommu.c                                                   |   48 
 drivers/irqchip/qcom-pdc.c                                                  |    3 
 drivers/media/common/videobuf2/videobuf2-core.c                             |   89 +
 drivers/media/pci/intel/ipu6/ipu6-dma.c                                     |   44 
 drivers/media/pci/intel/ipu6/ipu6-isys-csi2.c                               |    2 
 drivers/media/pci/intel/ipu6/ipu6-isys-video.c                              |    6 
 drivers/media/pci/intel/ipu6/ipu6-mmu.c                                     |    2 
 drivers/media/pci/intel/ipu6/ipu6-mmu.h                                     |    2 
 drivers/media/pci/intel/ivsc/mei_csi.c                                      |   15 
 drivers/media/platform/amd/isp4/isp4_subdev.c                               |   15 
 drivers/media/platform/amd/isp4/isp4_video.c                                |    2 
 drivers/memory/atmel-ebi.c                                                  |   27 
 drivers/memory/fsl_ifc.c                                                    |  107 -
 drivers/memstick/core/memstick.c                                            |    2 
 drivers/memstick/core/ms_block.c                                            |   13 
 drivers/memstick/core/mspro_block.c                                         |    9 
 drivers/memstick/host/r592.c                                                |    2 
 drivers/memstick/host/rtsx_usb_ms.c                                         |    2 
 drivers/misc/fastrpc.c                                                      |   81 -
 drivers/misc/rpmb-core.c                                                    |   20 
 drivers/mmc/core/block.c                                                    |    1 
 drivers/mmc/core/card.h                                                     |    1 
 drivers/mmc/core/core.c                                                     |   19 
 drivers/mmc/core/mmc_test.c                                                 |    1 
 drivers/mmc/core/queue.c                                                    |    2 
 drivers/mmc/core/quirks.h                                                   |    9 
 drivers/mmc/core/sd.c                                                       |    4 
 drivers/mmc/core/sdio_bus.c                                                 |   24 
 drivers/mmc/host/bcm2835.c                                                  |   13 
 drivers/mmc/host/dw_mmc.c                                                   |    9 
 drivers/mmc/host/mmci.c                                                     |   63 
 drivers/mmc/host/mmci.h                                                     |    4 
 drivers/mmc/host/mmci_stm32_sdmmc.c                                         |   28 
 drivers/mmc/host/rtsx_usb_sdmmc.c                                           |    8 
 drivers/mmc/host/sdhci-pci-gli.c                                            |   29 
 drivers/mmc/host/sh_mmcif.c                                                 |   91 -
 drivers/mmc/host/sunxi-mmc.c                                                |    6 
 drivers/mtd/chips/cfi_cmdset_0002.c                                         |   13 
 drivers/mtd/nand/spi/core.c                                                 |    2 
 drivers/net/amt.c                                                           |  663 +++++++---
 drivers/net/bonding/bond_main.c                                             |    7 
 drivers/net/can/dev/netlink.c                                               |   22 
 drivers/net/can/flexcan/flexcan-core.c                                      |   12 
 drivers/net/can/spi/mcp251x.c                                               |   36 
 drivers/net/can/usb/gs_usb.c                                                |    2 
 drivers/net/ethernet/amazon/ena/ena_com.c                                   |    2 
 drivers/net/ethernet/amazon/ena/ena_netdev.c                                |    1 
 drivers/net/ethernet/broadcom/bnxt/bnxt.c                                   |  197 ++
 drivers/net/ethernet/broadcom/bnxt/bnxt.h                                   |    2 
 drivers/net/ethernet/broadcom/bnxt/bnxt_hwrm.c                              |   51 
 drivers/net/ethernet/freescale/dpaa2/dpaa2-xsk.c                            |    3 
 drivers/net/ethernet/freescale/fec_main.c                                   |   21 
 drivers/net/ethernet/google/gve/gve_main.c                                  |   22 
 drivers/net/ethernet/google/gve/gve_rx_dqo.c                                |   84 +
 drivers/net/ethernet/intel/ice/ice_dpll.c                                   |   37 
 drivers/net/ethernet/intel/ice/ice_lag.c                                    |    5 
 drivers/net/ethernet/intel/ice/ice_ptp.c                                    |    6 
 drivers/net/ethernet/intel/ice/ice_ptp_hw.c                                 |   42 
 drivers/net/ethernet/intel/ice/ice_sriov.c                                  |    7 
 drivers/net/ethernet/intel/ice/ice_txrx.c                                   |   12 
 drivers/net/ethernet/mediatek/mtk_eth_soc.c                                 |    8 
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.c                    |   70 -
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.h                    |   21 
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c                 |  171 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_offload.c            |   27 
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.c                 |   21 
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c                           |   19 
 drivers/net/ethernet/mellanox/mlx5/core/en_rep.c                            |   21 
 drivers/net/ethernet/mellanox/mlx5/core/en_rx.c                             |    7 
 drivers/net/ethernet/mellanox/mlx5/core/en_tx.c                             |    8 
 drivers/net/ethernet/mellanox/mlx5/core/en_txrx.c                           |   39 
 drivers/net/ethernet/mellanox/mlx5/core/esw/ipsec_fs.c                      |    8 
 drivers/net/ethernet/mellanox/mlx5/core/health.c                            |   12 
 drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.c                        |   14 
 drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.h                        |    2 
 drivers/net/ethernet/mellanox/mlx5/core/lib/vxlan.c                         |   24 
 drivers/net/ethernet/mellanox/mlx5/core/main.c                              |    1 
 drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h                         |    1 
 drivers/net/ethernet/mellanox/mlx5/core/rdma.c                              |    3 
 drivers/net/ethernet/microchip/sparx5/lan969x/lan969x_fdma.c                |   11 
 drivers/net/ethernet/microchip/sparx5/sparx5_fdma.c                         |   12 
 drivers/net/ethernet/microchip/sparx5/sparx5_mactable.c                     |    6 
 drivers/net/ethernet/pensando/ionic/ionic_dev.h                             |    3 
 drivers/net/ethernet/pensando/ionic/ionic_ethtool.c                         |    7 
 drivers/net/ethernet/pensando/ionic/ionic_lif.c                             |   10 
 drivers/net/ethernet/spacemit/k1_emac.c                                     |   19 
 drivers/net/ethernet/stmicro/stmmac/common.h                                |    1 
 drivers/net/ethernet/stmicro/stmmac/dwmac4_dma.h                            |    5 
 drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c                            |    2 
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c                         |    1 
 drivers/net/ethernet/stmicro/stmmac/stmmac.h                                |    1 
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c                           |   51 
 drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c                            |    9 
 drivers/net/ethernet/via/via-rhine.c                                        |   12 
 drivers/net/gtp.c                                                           |    2 
 drivers/net/phy/bcm-phy-ptp.c                                               |   19 
 drivers/net/pse-pd/tps23881.c                                               |    4 
 drivers/net/tap.c                                                           |    2 
 drivers/net/team/team_core.c                                                |    8 
 drivers/net/tun.c                                                           |   97 -
 drivers/net/usb/usbnet.c                                                    |    8 
 drivers/net/veth.c                                                          |    9 
 drivers/net/virtio_net.c                                                    |    3 
 drivers/net/wireless/ath/ath10k/wmi.c                                       |    2 
 drivers/net/wireless/ath/ath9k/ath9k.h                                      |    3 
 drivers/net/wireless/ath/ath9k/beacon.c                                     |   10 
 drivers/net/wireless/ath/ath9k/htc.h                                        |    2 
 drivers/net/wireless/ath/ath9k/htc_drv_beacon.c                             |   10 
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c                   |    3 
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.c                     |    2 
 drivers/net/wireless/intel/iwlwifi/mvm/fw.c                                 |    3 
 drivers/net/wireless/intel/iwlwifi/mvm/rx.c                                 |    4 
 drivers/net/wireless/nxp/nxpwifi/11h.c                                      |   23 
 drivers/net/wireless/nxp/nxpwifi/11n.c                                      |   16 
 drivers/net/wireless/nxp/nxpwifi/11n_rxreorder.c                            |   11 
 drivers/net/wireless/nxp/nxpwifi/cfg80211.c                                 |   72 -
 drivers/net/wireless/nxp/nxpwifi/cmdevt.c                                   |   14 
 drivers/net/wireless/nxp/nxpwifi/fw.h                                       |   10 
 drivers/net/wireless/nxp/nxpwifi/main.h                                     |    2 
 drivers/net/wireless/nxp/nxpwifi/scan.c                                     |   44 
 drivers/net/wireless/nxp/nxpwifi/sta_cmd.c                                  |   37 
 drivers/net/wireless/nxp/nxpwifi/uap_txrx.c                                 |   13 
 drivers/net/wireless/realtek/rtw89/coex.c                                   |    3 
 drivers/net/wwan/iosm/iosm_ipc_task_queue.c                                 |    2 
 drivers/nvdimm/namespace_devs.c                                             |   11 
 drivers/nvme/host/core.c                                                    |   13 
 drivers/nvme/host/fc.c                                                      |   26 
 drivers/nvme/host/multipath.c                                               |    3 
 drivers/nvme/host/nvme.h                                                    |    2 
 drivers/nvme/host/pci.c                                                     |   15 
 drivers/nvme/host/pr.c                                                      |    6 
 drivers/nvme/host/tcp.c                                                     |    5 
 drivers/nvme/host/trace.c                                                   |    2 
 drivers/nvme/target/admin-cmd.c                                             |    1 
 drivers/nvme/target/auth.c                                                  |   67 -
 drivers/nvme/target/configfs.c                                              |    4 
 drivers/nvme/target/fcloop.c                                                |   28 
 drivers/nvmem/airoha-smc-efuses.c                                           |    4 
 drivers/nvmem/core.c                                                        |    4 
 drivers/nvmem/imx-ocotp-scu.c                                               |    7 
 drivers/nvmem/layouts/onie-tlv.c                                            |    9 
 drivers/nvmem/sprd-efuse.c                                                  |   17 
 drivers/parisc/eisa.c                                                       |    2 
 drivers/pci/controller/dwc/pcie-dw-rockchip.c                               |   24 
 drivers/pci/pci-sysfs.c                                                     |   10 
 drivers/pci/quirks.c                                                        |    1 
 drivers/phy/broadcom/phy-bcm-ns2-usbdrd.c                                   |    5 
 drivers/phy/freescale/phy-fsl-imx8-mipi-dphy.c                              |    5 
 drivers/phy/marvell/phy-mvebu-a3700-comphy.c                                |    4 
 drivers/phy/rockchip/phy-rockchip-inno-hdmi.c                               |    8 
 drivers/phy/samsung/phy-exynos5-usbdrd.c                                    |   17 
 drivers/pinctrl/mediatek/pinctrl-mtk-common-v2.c                            |    4 
 drivers/pinctrl/pinctrl-ingenic.c                                           |   37 
 drivers/pinctrl/pinctrl-ocelot.c                                            |    4 
 drivers/pinctrl/pinctrl-scmi.c                                              |    5 
 drivers/pinctrl/qcom/pinctrl-kaanapali.c                                    |    1 
 drivers/pinctrl/qcom/pinctrl-msm.c                                          |   17 
 drivers/pinctrl/qcom/pinctrl-sc8180x.c                                      |    1 
 drivers/pinctrl/qcom/pinctrl-spmi-gpio.c                                    |   11 
 drivers/pinctrl/realtek/pinctrl-rtd.c                                       |    2 
 drivers/pinctrl/tegra/pinctrl-tegra186.c                                    |  102 -
 drivers/platform/raspberrypi/vchiq-interface/vchiq_arm.c                    |    2 
 drivers/pmdomain/core.c                                                     |    8 
 drivers/pmdomain/imx/gpc.c                                                  |   28 
 drivers/pmdomain/imx/gpcv2.c                                                |    2 
 drivers/pmdomain/imx/imx8m-blk-ctrl.c                                       |    4 
 drivers/pmdomain/mediatek/mt8183-pm-domains.h                               |    9 
 drivers/pmdomain/mediatek/mtk-pm-domains.c                                  |   59 
 drivers/pmdomain/renesas/rcar-sysc.c                                        |    7 
 drivers/pmdomain/rockchip/pm-domains.c                                      |   97 +
 drivers/pmdomain/samsung/exynos-pm-domains.c                                |    1 
 drivers/power/supply/max77759_charger.c                                     |    4 
 drivers/power/supply/mt6360_charger.c                                       |    2 
 drivers/power/supply/power_supply_core.c                                    |   12 
 drivers/regulator/axp20x-regulator.c                                        |   12 
 drivers/regulator/mt6363-regulator.c                                        |   53 
 drivers/regulator/tps65132-regulator.c                                      |    4 
 drivers/s390/char/sclp.h                                                    |   22 
 drivers/s390/char/sclp_ocf.c                                                |    4 
 drivers/s390/char/sclp_tty.c                                                |   21 
 drivers/scsi/device_handler/scsi_dh_alua.c                                  |    9 
 drivers/scsi/leapraid/leapraid_os.c                                         |   10 
 drivers/scsi/leapraid/leapraid_transport.c                                  |    9 
 drivers/scsi/libfc/fc_rport.c                                               |    9 
 drivers/scsi/mpt3sas/mpt3sas_base.c                                         |   16 
 drivers/scsi/mpt3sas/mpt3sas_ctl.c                                          |   18 
 drivers/scsi/qla2xxx/qla_dbg.c                                              |    2 
 drivers/scsi/qla2xxx/qla_fw.h                                               |    5 
 drivers/scsi/qla2xxx/qla_os.c                                               |   75 +
 drivers/scsi/scsi_bsg.c                                                     |   10 
 drivers/scsi/scsi_ioctl.c                                                   |   16 
 drivers/scsi/scsi_lib.c                                                     |    7 
 drivers/slimbus/messaging.c                                                 |   10 
 drivers/slimbus/qcom-ngd-ctrl.c                                             |   12 
 drivers/soc/tegra/pmc.c                                                     |   23 
 drivers/spi/spi-fsl-lpspi.c                                                 |    4 
 drivers/spi/spi-geni-qcom.c                                                 |   91 -
 drivers/spi/spi-omap2-mcspi.c                                               |    7 
 drivers/spi/spi-virtio.c                                                    |   29 
 drivers/spi/spi-zynqmp-gqspi.c                                              |    3 
 drivers/target/iscsi/iscsi_target_nego.c                                    |    4 
 drivers/target/target_core_alua.c                                           |    8 
 drivers/target/target_core_fabric_lib.c                                     |    9 
 drivers/target/target_core_pr.c                                             |   50 
 drivers/target/target_core_pr.h                                             |    1 
 drivers/target/target_core_pscsi.c                                          |    5 
 drivers/target/target_core_sbc.c                                            |    8 
 drivers/target/target_core_spc.c                                            |   34 
 drivers/target/target_core_transport.c                                      |    2 
 drivers/target/target_core_user.c                                           |    7 
 drivers/target/target_core_xcopy.c                                          |    4 
 drivers/tee/optee/notif.c                                                   |    2 
 drivers/tee/qcomtee/user_obj.c                                              |    4 
 drivers/tee/tee_core.c                                                      |    8 
 drivers/tee/tee_shm.c                                                       |    8 
 drivers/thermal/intel/int340x_thermal/int3400_thermal.c                     |    3 
 drivers/thermal/intel/intel_hfi.c                                           |   27 
 drivers/thermal/thermal_sysfs.c                                             |   16 
 drivers/thunderbolt/tb.h                                                    |    2 
 drivers/thunderbolt/usb4_port.c                                             |   12 
 drivers/thunderbolt/xdomain.c                                               |   12 
 drivers/tty/serial/rp2.c                                                    |    4 
 drivers/tty/serial/sh-sci.c                                                 |    6 
 drivers/tty/tty_io.c                                                        |    2 
 drivers/ufs/core/ufs-mcq.c                                                  |   34 
 drivers/ufs/core/ufs-rpmb.c                                                 |    5 
 drivers/ufs/core/ufshcd.c                                                   |   24 
 drivers/ufs/host/ufs-qcom.c                                                 |   12 
 drivers/ufs/host/ufs-qcom.h                                                 |    2 
 drivers/ufs/host/ufs-sprd.c                                                 |    8 
 drivers/ufs/host/ufshcd-pci.c                                               |    4 
 drivers/usb/class/cdc-acm.c                                                 |    6 
 drivers/usb/core/hcd.c                                                      |   17 
 drivers/usb/core/quirks.c                                                   |   43 
 drivers/usb/gadget/configfs.c                                               |    3 
 drivers/usb/gadget/function/f_ecm.c                                         |    8 
 drivers/usb/gadget/function/f_fs.c                                          |   34 
 drivers/usb/gadget/function/f_hid.c                                         |   34 
 drivers/usb/gadget/function/f_loopback.c                                    |    7 
 drivers/usb/gadget/function/f_midi2.c                                       |   57 
 drivers/usb/gadget/function/f_ncm.c                                         |   38 
 drivers/usb/gadget/function/f_phonet.c                                      |    5 
 drivers/usb/gadget/function/f_printer.c                                     |   14 
 drivers/usb/gadget/function/f_tcm.c                                         |    9 
 drivers/usb/gadget/function/f_uac2.c                                        |    6 
 drivers/usb/gadget/function/u_audio.c                                       |   17 
 drivers/usb/gadget/function/uvc_configfs.c                                  |   19 
 drivers/usb/gadget/function/uvc_v4l2.c                                      |    5 
 drivers/usb/gadget/function/uvc_video.c                                     |    4 
 drivers/usb/gadget/udc/aspeed-vhub/core.c                                   |    4 
 drivers/usb/gadget/udc/aspeed_udc.c                                         |    4 
 drivers/usb/gadget/udc/atmel_usba_udc.c                                     |    5 
 drivers/usb/gadget/udc/core.c                                               |   10 
 drivers/usb/gadget/udc/m66592-udc.c                                         |   10 
 drivers/usb/gadget/udc/pch_udc.c                                            |    8 
 drivers/usb/gadget/udc/r8a66597-udc.c                                       |   24 
 drivers/usb/gadget/udc/r8a66597-udc.h                                       |    1 
 drivers/usb/gadget/udc/renesas_usbf.c                                       |    8 
 drivers/usb/gadget/udc/snps_udc_plat.c                                      |    4 
 drivers/usb/gadget/udc/tegra-xudc.c                                         |   14 
 drivers/usb/host/pci-quirks.c                                               |   22 
 drivers/usb/host/xhci-ring.c                                                |    7 
 drivers/usb/host/xhci-sideband.c                                            |  151 +-
 drivers/usb/host/xhci-tegra.c                                               |    2 
 drivers/usb/host/xhci.c                                                     |   87 -
 drivers/usb/host/xhci.h                                                     |    2 
 drivers/usb/misc/onboard_usb_dev.c                                          |    1 
 drivers/usb/misc/onboard_usb_dev.h                                          |    1 
 drivers/usb/mtu3/mtu3_core.c                                                |    5 
 drivers/usb/mtu3/mtu3_dr.c                                                  |    2 
 drivers/usb/musb/musb_core.c                                                |   31 
 drivers/usb/musb/musb_dsps.c                                                |   11 
 drivers/usb/phy/phy-gpio-vbus-usb.c                                         |    8 
 drivers/usb/serial/f81232.c                                                 |    3 
 drivers/usb/serial/mct_u232.c                                               |    2 
 drivers/usb/storage/unusual_devs.h                                          |   19 
 drivers/usb/typec/ucsi/ucsi.c                                               |    3 
 drivers/usb/typec/ucsi/ucsi_acpi.c                                          |    7 
 drivers/watchdog/aspeed_wdt.c                                               |    9 
 drivers/watchdog/da9063_wdt.c                                               |   13 
 drivers/watchdog/dw_wdt.c                                                   |    1 
 drivers/watchdog/imx2_wdt.c                                                 |   13 
 drivers/watchdog/sbsa_gwdt.c                                                |    9 
 fs/btrfs/direct-io.c                                                        |   13 
 fs/btrfs/disk-io.c                                                          |   18 
 fs/btrfs/file.c                                                             |    9 
 fs/btrfs/reflink.c                                                          |    8 
 fs/btrfs/transaction.c                                                      |   15 
 fs/btrfs/tree-log.c                                                         |   11 
 fs/btrfs/zoned.c                                                            |   10 
 fs/efivarfs/vars.c                                                          |    2 
 fs/erofs/dir.c                                                              |    5 
 fs/erofs/super.c                                                            |   41 
 fs/erofs/zdata.c                                                            |    8 
 fs/ext4/dir.c                                                               |    2 
 fs/ext4/ext4.h                                                              |   22 
 fs/ext4/ext4_extents.h                                                      |    3 
 fs/ext4/extents-test.c                                                      |    8 
 fs/ext4/extents.c                                                           |  182 +-
 fs/ext4/extents_status.c                                                    |   32 
 fs/ext4/fast_commit.c                                                       |   73 -
 fs/ext4/file.c                                                              |   17 
 fs/ext4/ialloc.c                                                            |    7 
 fs/ext4/indirect.c                                                          |    2 
 fs/ext4/inline.c                                                            |   22 
 fs/ext4/inode.c                                                             |  103 +
 fs/ext4/ioctl.c                                                             |   10 
 fs/ext4/mballoc.c                                                           |    2 
 fs/ext4/migrate.c                                                           |   40 
 fs/ext4/orphan.c                                                            |    8 
 fs/ext4/page-io.c                                                           |   12 
 fs/ext4/super.c                                                             |   14 
 fs/ext4/xattr.c                                                             |   26 
 fs/fuse/backing.c                                                           |    6 
 fs/fuse/dax.c                                                               |   49 
 fs/fuse/file.c                                                              |   41 
 fs/fuse/fuse_i.h                                                            |    4 
 fs/fuse/iomode.c                                                            |   75 -
 fs/fuse/passthrough.c                                                       |   19 
 fs/fuse/readdir.c                                                           |   64 
 fs/fuse/virtio_fs.c                                                         |   71 -
 fs/iomap/buffered-io.c                                                      |   34 
 fs/jbd2/checkpoint.c                                                        |   10 
 fs/jbd2/commit.c                                                            |   13 
 fs/jbd2/journal.c                                                           |   25 
 fs/smb/client/cifs_unicode.c                                                |    6 
 fs/smb/client/cifsacl.c                                                     |    5 
 fs/smb/client/cifsglob.h                                                    |    3 
 fs/smb/client/cifssmb.c                                                     |    6 
 fs/smb/client/connect.c                                                     |   18 
 fs/smb/client/dfs.c                                                         |   32 
 fs/smb/client/dfs_cache.c                                                   |   31 
 fs/smb/client/dfs_cache.h                                                   |    1 
 fs/smb/client/dir.c                                                         |   37 
 fs/smb/client/file.c                                                        |   12 
 fs/smb/client/misc.c                                                        |   13 
 fs/smb/client/sess.c                                                        |    2 
 fs/smb/client/smb1debug.c                                                   |    5 
 fs/smb/client/smb1misc.c                                                    |    5 
 fs/smb/client/smb2ops.c                                                     |  114 +
 fs/smb/client/smb2pdu.c                                                     |   19 
 fs/smb/client/smb2transport.c                                               |    7 
 fs/smb/client/smbdirect.c                                                   |  184 ++
 fs/smb/client/smbdirect.h                                                   |   11 
 fs/smb/client/transport.c                                                   |    2 
 fs/smb/common/compress/lz77.c                                               |    6 
 fs/smb/server/misc.c                                                        |    3 
 fs/smb/server/smb2pdu.c                                                     |   79 -
 fs/smb/server/vfs.c                                                         |    5 
 fs/smb/smbdirect/accept.c                                                   |   90 -
 fs/smb/smbdirect/connect.c                                                  |   74 -
 fs/smb/smbdirect/connection.c                                               |  217 ++-
 fs/smb/smbdirect/internal.h                                                 |   12 
 fs/smb/smbdirect/listen.c                                                   |   66 
 fs/smb/smbdirect/mr.c                                                       |  296 ++++
 fs/smb/smbdirect/socket.c                                                   |  382 ++++-
 fs/smb/smbdirect/socket.h                                                   |   62 
 fs/zonefs/super.c                                                           |    6 
 include/drm/ttm/ttm_bo.h                                                    |   15 
 include/linux/bpf.h                                                         |    1 
 include/linux/can/core.h                                                    |    2 
 include/linux/cgroup.h                                                      |    5 
 include/linux/dma-fence.h                                                   |   21 
 include/linux/fprobe.h                                                      |    4 
 include/linux/gpio/driver.h                                                 |    2 
 include/linux/lsm_audit.h                                                   |    2 
 include/linux/mlx5/mlx5_ifc.h                                               |    4 
 include/linux/mm_inline.h                                                   |    6 
 include/linux/mm_types.h                                                    |    3 
 include/linux/netdevice.h                                                   |   20 
 include/linux/perf_event.h                                                  |    2 
 include/linux/power_supply.h                                                |    2 
 include/linux/rpmb.h                                                        |    3 
 include/linux/rwlock.h                                                      |    8 
 include/linux/sched/isolation.h                                             |    6 
 include/linux/skmsg.h                                                       |   19 
 include/linux/smbdirect.h                                                   |    8 
 include/linux/swap.h                                                        |    2 
 include/linux/usb/xhci-sideband.h                                           |    4 
 include/linux/vmalloc.h                                                     |    1 
 include/media/videobuf2-core.h                                              |    8 
 include/net/amt.h                                                           |   32 
 include/net/bluetooth/hci_core.h                                            |    1 
 include/net/ip.h                                                            |   12 
 include/net/tcp.h                                                           |   20 
 include/sound/cs35l56.h                                                     |    2 
 include/trace/stages/init.h                                                 |    4 
 include/uapi/linux/landlock.h                                               |   17 
 io_uring/bpf-ops.c                                                          |    9 
 io_uring/bpf-ops.h                                                          |    4 
 io_uring/kbuf.h                                                             |   12 
 io_uring/net.c                                                              |    2 
 io_uring/rsrc.c                                                             |   10 
 io_uring/sqpoll.c                                                           |    6 
 ipc/msg.c                                                                   |   14 
 kernel/bpf/bpf_lsm.c                                                        |    2 
 kernel/bpf/core.c                                                           |   20 
 kernel/bpf/trampoline.c                                                     |    2 
 kernel/cgroup/cgroup.c                                                      |   56 
 kernel/cgroup/cpuset.c                                                      |   12 
 kernel/cgroup/freezer.c                                                     |   76 -
 kernel/dma/pool.c                                                           |   48 
 kernel/events/core.c                                                        |  191 +-
 kernel/events/uprobes.c                                                     |   52 
 kernel/fork.c                                                               |    2 
 kernel/kprobes.c                                                            |  526 ++++++-
 kernel/sched/core.c                                                         |   75 -
 kernel/sched/ext/ext.c                                                      |  462 ++++--
 kernel/sched/ext/internal.h                                                 |    4 
 kernel/sched/ext/sub.c                                                      |    6 
 kernel/sched/ext/types.h                                                    |    1 
 kernel/sched/fair.c                                                         |  115 -
 kernel/sched/idle.c                                                         |    7 
 kernel/sched/isolation.c                                                    |   23 
 kernel/sched/pelt.c                                                         |    4 
 kernel/sched/sched.h                                                        |   22 
 kernel/time/jiffies.c                                                       |   21 
 kernel/trace/fprobe.c                                                       |  116 -
 kernel/trace/ftrace.c                                                       |   10 
 kernel/trace/ring_buffer.c                                                  |   96 +
 kernel/trace/trace.c                                                        |   36 
 kernel/trace/trace.h                                                        |    3 
 kernel/trace/trace_eprobe.c                                                 |    5 
 kernel/trace/trace_events_filter.c                                          |   55 
 kernel/trace/trace_fprobe.c                                                 |   24 
 kernel/trace/trace_hwlat.c                                                  |   41 
 kernel/trace/trace_kprobe.c                                                 |   21 
 kernel/trace/trace_probe.c                                                  |   11 
 kernel/trace/trace_probe.h                                                  |   12 
 kernel/trace/trace_snapshot.c                                               |   13 
 kernel/trace/tracing_map.c                                                  |    8 
 kernel/tracepoint.c                                                         |   77 +
 kernel/workqueue.c                                                          |   58 
 lib/crypto/Makefile                                                         |   58 
 lib/test_maple_tree.c                                                       |  197 ++
 lib/xarray.c                                                                |    3 
 mm/damon/core.c                                                             |   16 
 mm/damon/stat.c                                                             |   19 
 mm/execmem.c                                                                |  109 +
 mm/hmm.c                                                                    |    3 
 mm/memcontrol.c                                                             |   15 
 mm/mmap_lock.c                                                              |    2 
 mm/rmap.c                                                                   |   70 -
 mm/slab_common.c                                                            |   10 
 mm/swapfile.c                                                               |   25 
 mm/vmalloc.c                                                                |   94 -
 net/6lowpan/6lowpan_i.h                                                     |   13 
 net/6lowpan/core.c                                                          |    2 
 net/batman-adv/send.c                                                       |    1 
 net/bluetooth/6lowpan.c                                                     |   18 
 net/bluetooth/hci_conn.c                                                    |   11 
 net/bluetooth/hci_core.c                                                    |   24 
 net/bluetooth/hci_event.c                                                   |   42 
 net/bluetooth/hci_sync.c                                                    |  131 +
 net/bluetooth/l2cap_core.c                                                  |   63 
 net/bluetooth/l2cap_sock.c                                                  |    4 
 net/bluetooth/mgmt.c                                                        |   19 
 net/bluetooth/smp.c                                                         |   13 
 net/bridge/br_mdb.c                                                         |   29 
 net/bridge/br_private.h                                                     |    1 
 net/can/af_can.c                                                            |    6 
 net/can/af_can.h                                                            |    2 
 net/can/bcm.c                                                               |  128 +
 net/can/gw.c                                                                |    2 
 net/can/isotp.c                                                             |   85 -
 net/can/j1939/bus.c                                                         |   34 
 net/can/j1939/j1939-priv.h                                                  |    1 
 net/can/j1939/main.c                                                        |    2 
 net/can/j1939/transport.c                                                   |   14 
 net/can/proc.c                                                              |   26 
 net/can/raw.c                                                               |   45 
 net/core/dev.c                                                              |    5 
 net/core/dev.h                                                              |    6 
 net/core/filter.c                                                           |   39 
 net/core/net-sysfs.c                                                        |  134 +-
 net/core/netdev_work.c                                                      |    4 
 net/core/rtnetlink.c                                                        |   41 
 net/core/skbuff.c                                                           |    4 
 net/core/skmsg.c                                                            |   13 
 net/core/sock_map.c                                                         |    9 
 net/core/stream.c                                                           |    6 
 net/dcb/dcbnl.c                                                             |    7 
 net/devlink/netlink.c                                                       |    5 
 net/ieee802154/nl802154.c                                                   |    2 
 net/ipv4/fib_trie.c                                                         |    3 
 net/ipv4/fou_core.c                                                         |    9 
 net/ipv4/icmp.c                                                             |   12 
 net/ipv4/inet_hashtables.c                                                  |   10 
 net/ipv4/ip_gre.c                                                           |    1 
 net/ipv4/ip_output.c                                                        |    8 
 net/ipv4/tcp_bpf.c                                                          |   93 +
 net/ipv4/tcp_cong.c                                                         |    6 
 net/ipv4/tcp_fastopen.c                                                     |    2 
 net/ipv4/tcp_input.c                                                        |   21 
 net/ipv4/tcp_ipv4.c                                                         |   44 
 net/ipv4/tcp_output.c                                                       |    2 
 net/ipv4/udp.c                                                              |   45 
 net/ipv6/addrconf.c                                                         |    6 
 net/ipv6/exthdrs.c                                                          |   47 
 net/ipv6/icmp.c                                                             |   23 
 net/ipv6/ioam6_iptunnel.c                                                   |   16 
 net/ipv6/ip6_fib.c                                                          |    7 
 net/ipv6/ip6_gre.c                                                          |    6 
 net/ipv6/ip6_output.c                                                       |   14 
 net/ipv6/netfilter/nf_conntrack_reasm.c                                     |   28 
 net/ipv6/raw.c                                                              |    5 
 net/ipv6/seg6_local.c                                                       |    7 
 net/ipv6/tcp_ipv6.c                                                         |   37 
 net/ipv6/udp.c                                                              |    6 
 net/l2tp/l2tp_ip6.c                                                         |    5 
 net/mac80211/cfg.c                                                          |   20 
 net/mac80211/driver-ops.c                                                   |    1 
 net/mac80211/driver-ops.h                                                   |    2 
 net/mac80211/iface.c                                                        |   42 
 net/mac80211/parse.c                                                        |    9 
 net/mac80211/pm.c                                                           |    6 
 net/mac80211/tx.c                                                           |    7 
 net/mac80211/util.c                                                         |   28 
 net/mac802154/iface.c                                                       |    5 
 net/mac802154/rx.c                                                          |    4 
 net/mac802154/scan.c                                                        |   41 
 net/mptcp/pm_kernel.c                                                       |    8 
 net/mptcp/protocol.c                                                        |  151 +-
 net/mptcp/protocol.h                                                        |    2 
 net/netfilter/ipvs/ip_vs_core.c                                             |    3 
 net/netfilter/ipvs/ip_vs_proto_sctp.c                                       |    7 
 net/netfilter/ipvs/ip_vs_proto_tcp.c                                        |    7 
 net/netfilter/ipvs/ip_vs_proto_udp.c                                        |    6 
 net/netfilter/ipvs/ip_vs_sync.c                                             |    9 
 net/netfilter/nfnetlink_queue.c                                             |    8 
 net/packet/af_packet.c                                                      |   19 
 net/psp/psp_main.c                                                          |   21 
 net/rds/af_rds.c                                                            |    4 
 net/rds/tcp.h                                                               |    1 
 net/rds/tcp_recv.c                                                          |   66 
 net/sched/act_gate.c                                                        |   34 
 net/sctp/outqueue.c                                                         |    7 
 net/sctp/primitive.c                                                        |    3 
 net/sctp/sm_make_chunk.c                                                    |    8 
 net/sctp/sm_statefuns.c                                                     |    3 
 net/tipc/bcast.c                                                            |    3 
 net/tipc/monitor.c                                                          |   19 
 net/tipc/socket.c                                                           |    5 
 net/tls/tls_sw.c                                                            |   13 
 net/unix/af_unix.c                                                          |   59 
 net/vmw_vsock/af_vsock.c                                                    |   24 
 net/vmw_vsock/vsock_bpf.c                                                   |    1 
 net/wireless/nl80211.c                                                      |    3 
 net/wireless/scan.c                                                         |   14 
 net/wireless/util.c                                                         |    4 
 net/x25/af_x25.c                                                            |    2 
 net/xdp/xsk.c                                                               |   79 +
 net/xdp/xsk_buff_pool.c                                                     |    4 
 rust/bindgen_parameters                                                     |    6 
 security/keys/encrypted-keys/encrypted.c                                    |    1 
 security/keys/gc.c                                                          |   13 
 security/keys/internal.h                                                    |    2 
 security/keys/key.c                                                         |  160 +-
 security/keys/keyctl.c                                                      |    5 
 security/keys/process_keys.c                                                |   50 
 security/keys/trusted-keys/trusted_core.c                                   |    1 
 security/landlock/access.h                                                  |   11 
 security/lsm_audit.c                                                        |   72 -
 security/safesetid/lsm.c                                                    |    8 
 security/selinux/avc.c                                                      |   20 
 security/selinux/hooks.c                                                    |  173 +-
 security/selinux/include/conditional.h                                      |    2 
 security/selinux/selinuxfs.c                                                |   23 
 security/selinux/ss/services.c                                              |   29 
 sound/core/compress_offload.c                                               |    4 
 sound/core/memalloc.c                                                       |    8 
 sound/core/oss/pcm_oss.c                                                    |    4 
 sound/core/pcm_lib.c                                                        |    2 
 sound/core/pcm_memory.c                                                     |    5 
 sound/core/pcm_native.c                                                     |   18 
 sound/core/seq/seq_clientmgr.c                                              |    4 
 sound/core/seq/seq_queue.c                                                  |    8 
 sound/core/seq/seq_queue.h                                                  |    4 
 sound/hda/codecs/realtek/alc269.c                                           |   15 
 sound/pci/ctxfi/cttimer.c                                                   |    8 
 sound/soc/codecs/cs35l56-shared.c                                           |   38 
 sound/soc/codecs/cs35l56.c                                                  |  147 +-
 sound/soc/codecs/cs35l56.h                                                  |    1 
 sound/soc/codecs/tas2781-fmwlib.c                                           |    6 
 sound/soc/codecs/wcd934x.c                                                  |    6 
 sound/soc/mediatek/mt8195/mt8195-dai-etdm.c                                 |   30 
 sound/soc/meson/aiu-fifo-i2s.c                                              |   15 
 sound/soc/meson/aiu-fifo-spdif.c                                            |   14 
 sound/soc/meson/aiu-fifo.c                                                  |    3 
 sound/soc/meson/gx-formatter.c                                              |   22 
 sound/soc/meson/gx-formatter.h                                              |    4 
 sound/soc/meson/gx-interface.h                                              |    3 
 sound/soc/qcom/qdsp6/audioreach.c                                           |    8 
 sound/usb/misc/ua101.c                                                      |   30 
 sound/usb/mixer.c                                                           |   52 
 sound/usb/mixer.h                                                           |    4 
 sound/usb/mixer_quirks.c                                                    |    2 
 sound/usb/mixer_scarlett.c                                                  |   16 
 sound/usb/quirks.c                                                          |    4 
 sound/usb/usx2y/us144mkii_midi.c                                            |    2 
 sound/usb/usx2y/usbusx2y.h                                                  |    1 
 sound/usb/usx2y/usbusx2yaudio.c                                             |   11 
 tools/bootconfig/Makefile                                                   |    1 
 tools/bootconfig/main.c                                                     |    7 
 tools/bootconfig/test-bootconfig.sh                                         |   32 
 tools/gpio/gpio-watch.c                                                     |    2 
 tools/perf/arch/x86/util/intel-bts.c                                        |    1 
 tools/perf/arch/x86/util/intel-pt.c                                         |    1 
 tools/perf/builtin-record.c                                                 |    2 
 tools/perf/pmu-events/arch/arm64/ampere/ampereonex/memory.json              |    5 
 tools/perf/pmu-events/jevents.py                                            |    2 
 tools/perf/tests/shell/annotate.sh                                          |    1 
 tools/perf/tests/shell/base_probe/test_adding_kernel.sh                     |    1 
 tools/perf/tests/shell/diff.sh                                              |    1 
 tools/perf/tests/shell/inject_aslr.sh                                       |    1 
 tools/perf/tests/shell/jitdump-python.sh                                    |    1 
 tools/perf/tests/shell/lib/probe_vfs_getname.sh                             |   40 
 tools/perf/tests/shell/list.sh                                              |    1 
 tools/perf/tests/shell/pipe_test.sh                                         |    1 
 tools/perf/tests/shell/probe_vfs_getname.sh                                 |    5 
 tools/perf/tests/shell/python-use.sh                                        |    1 
 tools/perf/tests/shell/record+probe_libc_inet_pton.sh                       |    2 
 tools/perf/tests/shell/record+script_probe_vfs_getname.sh                   |   18 
 tools/perf/tests/shell/record.sh                                            |    2 
 tools/perf/tests/shell/record_weak_term.sh                                  |    1 
 tools/perf/tests/shell/script_dlfilter.sh                                   |    1 
 tools/perf/tests/shell/stat+csv_output.sh                                   |    1 
 tools/perf/tests/shell/stat+json_output.sh                                  |    1 
 tools/perf/tests/shell/stat+std_output.sh                                   |    1 
 tools/perf/tests/shell/stat_metrics_values.sh                               |    1 
 tools/perf/tests/shell/test_arm_callgraph_fp.sh                             |    1 
 tools/perf/tests/shell/test_brstack.sh                                      |    1 
 tools/perf/tests/shell/test_data_symbol.sh                                  |    1 
 tools/perf/tests/shell/test_intel_pt.sh                                     |    1 
 tools/perf/tests/shell/test_perf_data_converter_json.sh                     |    1 
 tools/perf/tests/shell/test_test_junit_output.sh                            |    1 
 tools/perf/tests/shell/test_uprobe_from_different_cu.sh                     |    1 
 tools/perf/tests/shell/trace+probe_vfs_getname.sh                           |    6 
 tools/perf/tests/shell/trace_btf_enum.sh                                    |    1 
 tools/perf/tests/shell/trace_btf_general.sh                                 |    1 
 tools/perf/tests/shell/trace_exit_race.sh                                   |    1 
 tools/perf/tests/shell/trace_record_replay.sh                               |    2 
 tools/perf/tests/shell/trace_summary.sh                                     |    1 
 tools/perf/util/hist.c                                                      |    2 
 tools/perf/util/kvm-stat-arch/kvm-stat-arm64.c                              |   14 
 tools/perf/util/mmap.c                                                      |    4 
 tools/testing/cxl/test/cxl.c                                                |   24 
 tools/testing/selftests/cgroup/config                                       |    4 
 tools/testing/selftests/cgroup/test_cpu.c                                   |   80 +
 tools/testing/selftests/filesystems/fuse/write_extend_eof_test.c            |  143 +-
 tools/testing/selftests/landlock/fs_test.c                                  |    7 
 tools/testing/selftests/lib.mk                                              |    6 
 tools/testing/selftests/powerpc/Makefile                                    |    3 
 tools/testing/selftests/powerpc/pmu/Makefile                                |    3 
 996 files changed, 14651 insertions(+), 5941 deletions(-)

Aaradhana Sahu (1):
      wifi: mac80211: Handle AP_VLAN in station link changes

Adrian Ambrozewicz (6):
      gpiolib: cdev: don't sleep in the SRCU read section in read()
      gpiolib: cdev: don't report a failed line read as an edge
      gpiolib: cdev: do not free line IRQs again after the chip is removed
      gpiolib: cdev: don't leak the IRQ name when the chip is removed
      gpiolib: let the character device free its IRQs first on chip removal
      gpiolib: remove the shared GPIO proxies before freeing the remaining IRQs

Adriana Kobylak (1):
      tools/bootconfig: Makefile: Create destination directory

Aibing Chen (1):
      Input: ili210x - widen the firmware address types

Akhil P Oommen (1):
      drm/msm/a6xx: Reset preemption records across suspend

Aldo Ariel Panzardo (3):
      usb: gadget: configfs: zero-terminate Unicode property data
      usb: gadget: ncm: validate the NDP chain before parsing
      usb: gadget: f_printer: use the active RX list in soft reset

Aleksei Berezin (1):
      usb: typec: ucsi: acpi: Add quirk for ASUS ROG Zephyrus Duo 16 GX650PI

Alex Deucher (6):
      drm/amdgpu/gfx11: don't enable gfx on pipe1 with tmz
      drm/amdgpu: add helper for determining removable devices (USB4, TB)
      drm/amdgpu: allow dispatch tunneling on GFX12
      drm/amdgpu: move tmz init into early_init()
      drm/amdkfd: move TBA/TMA back to system memory
      drm/amdgpu: allow dispatch tunneling on GFX12.1

Alex Kononov (1):
      usb: xhci: Demote isoch buffer overrun message to debug level

Alex Sierra (1):
      drm/amdgpu: disable XNACK replay for all VMIDs on GC 12.1.0 A0

Alexander Bendezu (1):
      usb: gadget: f_phonet: don't call gether_get_ifname() on a non-u_ether netdev

Alexander Egorenkov (3):
      s390/sclp: Bail out on invalid GDS entry
      s390/sclp_tty: Bail out on invalid GDS entry
      s390/sclp_ocf: Fix calculation GDS values length

Alexandre Ghiti (1):
      mm, swap: only prefer nonfull clusters on synchronous devices

Alexandre Mergnat (1):
      regulator: mt6363: Serialize BUCK_TOP key access

Alexei Starovoitov (7):
      bpf, sockmap: Don't let an SK_PASS verdict cover the next message
      bpf, sockmap: Subtract all dropped bytes from the return value
      net: Leave sk_stream_wait_memory() once the socket is dead
      bpf, sockmap: Clear the redirect target before the sk_msg prog runs
      bpf, sockmap: Check that the redirected message is the cork
      bpf, sockmap: Keep the rest of the cork after a redirect
      bpf, sockmap: Clear the end mark of elements added by push and pop

Alexey Charkov (2):
      net: via-rhine: Stop the NIC on platform device shutdown
      usb: gadget: udc: Clear a pending connection when starting the UDC

Alexis Bouzigues (1):
      iio: accel: adxl345: select IIO_BUFFER and IIO_KFIFO_BUF

Ali Tariq (2):
      net: spacemit: Fix TX timeout work deadlocking on itself
      net: spacemit: Hold RTNL lock in emac_resume() and emac_suspend()

Alice Ryhl (8):
      rust_binder: treat ESRCH as BR_DEAD_REPLY instead of BR_FAILED_REPLY
      rust_binder: report EINVAL for unknown handles
      rust_binder: validate handle in get_node_info_from_ref()
      rust_binder: read u64 pointer in BC_FREE_BUFFER
      rust_binder: clamp write_read buffer sizes to usize::MAX
      rust_binder: reject transaction sizes exceeding usize::MAX
      rust_binder: align scatter-gather buffers to u64
      rust_binder: use u64 for node and handle reference counts

Alison Schofield (2):
      cxl/region: Reject a repeat write of an endpoint decoder to targetN
      cxl/test: Free the decoder registry when cxl_test_init() fails

Amaan Cheval (2):
      gve: do not verify the XDP configuration on program or pool removal
      xsk: initialize the struct netdev_bpf passed to ndo_bpf

Amir Abudubai (1):
      Bluetooth: L2CAP: Fix size check for receive buffer space

Amir Goldstein (1):
      fuse: refuse kernel-internal files as passthrough backing files

Amir Hosseini (1):
      tcp: avoid table_perturb overflow on single node hosts

Amirreza Zarrabi (1):
      tee: optee: allocate a bitmap for all valid notification keys

Anand Moon (1):
      i2c: spacemit: Avoid sleeping during bus reset in atomic context

Anandu Krishnan E (2):
      misc: fastrpc: drop the DSP-response reference on channel removal
      misc: fastrpc: remove dead context drain in fastrpc_user_free()

Andrea Mayer (2):
      ipv6: rpl: fix skb->csum updates in ipv6_rpl_srh_rcv()
      ipv6: rpl: unclone the skb before modifying the packet

Andrea Parri (1):
      tracepoint: Defer static call switching for faultable tracepoints

Andrea Righi (1):
      sched_ext: Fix unbounded format string reads in the bstr kfuncs

Andrew Stellman (1):
      nvmet: accept ANA group ID NVMET_MAX_ANAGRPS in configfs

André Draszik (1):
      power: supply: core: fix use-after-free of supplier names

Andy Shevchenko (1):
      drm/i915/gem: Use simpler versions of min*()

Andy Taylor (1):
      Input: atkbd - skip deactivate on IdeaPad Slim 3 (14IWC11)

Anfernee Cao (1):
      pmdomain: core: clear states after freeing them

Anh Nguyen Hoang (2):
      devlink: fix bus name copy size in notify filter set
      smb: client: fix shift of SID authority[0] in sid_to_key_str()

Ankit Garg (1):
      gve: fix checksum state and gso_segs of HW-GRO packets

Ankit Gupta (1):
      nvme: limit Write Zeroes to 65536 logical blocks

Ankit Nautiyal (3):
      drm/i915/dsc: Fix QP table index calculation for bpp selection
      drm/i915/dsc: Fix the helper range_bpg_offset()
      drm/i915/bios: Add quirk to allow eDP joiner on ASUS ROG Strix SCAR 18

Antoine Tenart (1):
      tracing/probes: Fix race between probe execution and event file removal

Antoni Marzec (1):
      Input: xpad - add 8BitDo Ultimate 3-mode PID 201b

Anuj Bolewar (1):
      usb: gadget: uvc: fix use-after-free in uvcg_extension_drop

Ard Biesheuvel (5):
      arm64: Fix transient negative image size observed by the linker
      efi/zboot: arm64: Add missing barrier after cache maintenance
      efi: Don't destroy runtime workqueue on efisubsys_init() failure
      efi: efivars: Don't dereference NULL __efivars in efivar_lock()
      efi: pstore: Make pstore_disable parameter read-only again

Arina Kharlamova (2):
      ALSA: us144mkii: Do not submit a MIDI URB when there is no data
      hwmon: (da9052) Tie the tsiref regulator to the hwmon device

Arka Mondal (1):
      iio: dac: ad5758: Fix the 4 mA to 20 mA current range

Arnav Kapoor (3):
      iio: common: cros_ec_sensors: use sensor_scale union member for CALIBSCALE
      iio: adc: mcp3564: reject devices without match data
      ALSA: hda/realtek: Don't apply the Legion Slim 7 quirk to Lenovo V14 G2 ITL

Arnd Bergmann (1):
      mmc: sh_mmcif: rework sg_miter handling

Arpith Alexander (1):
      media: ivsc: csi: Add sensor node in bound callback

Artem Novak (1):
      mmc: bcm2835: restore scatterlist after DMA setup failure

Artem Utkin (1):
      ARM: dts: samsung: exynos4412-p4note: allow powering off the wifi card

Artur Kowalski (1):
      soc/tegra: pmc: Fix NULL pointer dereference in powergate debugfs file

Arun Iyengar (4):
      iommu/vsi: Don't use the identity domain as a paging domain
      iommu/vsi: Unlink the IOMMU from its old domain under that domain's lock
      gpio: sysfs: free the chip attribute group name on unexport
      drm/edid: Don't mark DisplayID Type VII YCbCr 4:2:0 timings preferred

Arvind Yadav (1):
      drm/xe/irq: Always free requested IRQs on uninstall

Aveline Noir (3):
      hwmon: (coretemp) Fix missing sensors with uneven core counts
      drm/amdkfd: preserve the byte address when removing retry faults
      mm/hmm: account for subpage offsets in device-private PMDs

Avi Weiss (3):
      uprobes: avoid postponing return-probe SRCU lease expiration
      nvme-tcp: wait for in-flight TLS handshake callback
      net: ena: avoid double-counting TX DMA mappings on failure

Baek Kyu, Kim (1):
      pinctrl: realtek: Write the encoded slew rate value

Baokun Li (1):
      ext4: skip eof zeroing when the zero range covers the eof block

Bart Van Assche (1):
      locking/rwlock: Pass rwlock to __acquire*() and __release*()

Bartosz Golaszewski (5):
      gpio: shared-proxy: propagate -ENOTSUPP from .set_config()
      gpiolib: use the of_xlate() result when hogging lines
      pinctrl: qcom: fix a use-after-free bug in system shutdown path
      pinctrl: qcom: spmi-gpio: don't cache new config until we know it's applied
      pinctrl: qcom: fix incorrect pull-up reporting

BeaCox (1):
      mmc: dw_mmc: drain bh_work on host removal

Ben Grisdale (2):
      regulator: tps65132: Fix incorrect bits for VNEG/VPOS discharge
      drm/mediatek: dsi: Fix handling of long packet reads

Benjamin Cheng (3):
      drm/amdgpu/gem: reserve fences on the VM root PD
      drm/amdkfd: reserve TTM move fences
      drm/amdgpu/vm: reserve TTM_NUM_MOVE_FENCES in amdgpu_vm_lock_pd

Benjamin Kelenyi (1):
      arm64: dts: qcom: agatti: Make the ADSP remote heap no-map

Beomseok Kim (1):
      drm/nouveau: Clear fence channel in no-signaling path

Bin Luo (1):
      tracing: Sync and disable fsnotify_work before removing trace instance

Björn Töpel (1):
      bnxt_en: Acknowledge the NQ before completing NAPI

Bo Cao (1):
      bpf, sockmap: Fix ring capacity invariant break in bpf_msg_push_data()

Bobby Eshleman (1):
      vsock: only undo SS_CONNECTING when connect() fails

Boris Burkov (1):
      btrfs: fix double release of data space on failed direct IO COW write

Boyan Liu (1):
      usb: gadget: f_ncm: Fix use-after-free in ncm_wrap_ntb()

Bram van den Heuvel (1):
      USB: quirks: add NO_LPM for Kingston DataTraveler Duo

Brandt, Oliver - Lenze (1):
      mmc: dw_mmc: Read clk-phase DT settings earlier

Brian Norris (1):
      tracing: Properly match strings that start with numbers

Caden Chien (1):
      drm/amdgpu/vpe: align with reg read permission

Carl Egbert (1):
      ALSA: hda/realtek: Fix mute LED regression on ThinkPad T440/T450 family

Carlos Song (1):
      spi: fsl-lpspi: expand FCR TWATER and RXWATER bit fields to 4 bits

Caspar Adriani (1):
      media: amd: isp4: fix self-deadlock in isp4sd_start_stream() error path

Cen Zhang (3):
      Bluetooth: hci_conn: Initialize the device before hash insertion
      Bluetooth: vhci: Flush suspend work after removing debugfs
      Bluetooth: vhci: Serialize packet reception with device creation

Chaitanya Kumar Borah (1):
      drm/i915/dip: Write the DIP header last

Chaithanya Lagisetty (1):
      usb: gadget: f_loopback: fix descriptor leak on unbind

Chandrashekar Devegowda (1):
      Bluetooth: btintel_pcie: Fix SCP DBGC base address

Changyul Lee (4):
      slimbus: messaging: hold lock until transaction is completed
      net/mlx5e: Hold sync_lock while resetting VXLAN ports
      drm/amdkfd: lock event_mutex while counting events for CRIU
      memstick: core: Remove the host ID after device_del()

Chaoyi Chen (1):
      accel/rocket: Fix the extra iommu_group_get call in rocket_job_handle_irq

Chen Yu (1):
      sched/fair: Expand SIS_UTIL scan depth for small LLC system

Cheng-Yang Chou (1):
      sched_ext: Don't request private stacks the JIT can't provide

Chengyu Liu (4):
      usb: phy: gpio-vbus: free the interrupt before cancelling the work
      usb: musb: cancel the delayed works after quiescing the interrupt
      usb: musb: dsps: free the VBUS interrupt before the child teardown
      usb: gadget: r8a66597: free the IRQ before deleting the timer

Chien Kun Niu (1):
      xhci: Give back URB under lock in xhci_urb_dequeue()

Chris Bannister (1):
      rtnetlink: look the device up under RTNL in full rtnl_getlink() requests

Chris Down (2):
      mm: memcontrol: don't lose track of exiting OOM victims
      selftests/cgroup: Test parsing of long fractions in cpu.uclamp.min

Chris Mason (15):
      bpf, sockmap: Give no progs to a TCP listener
      bpf, sockmap: Check the target of an egress redirect before each send
      bpf, sockmap: Check the TCP state in recvmsg()
      bpf, sockmap: Reset the copy position when corking
      bpf, sockmap: Don't copy 0 bytes into a full cork
      iomap: don't punch delalloc under a dirty EOF block
      tcp: don't let __tcp_set_rto() return 0
      tcp: clamp RTT samples in tcp_rtt_estimator()
      tcp: reject RTT samples from TSecr above 120 s
      tcp: clamp the samples in tcp_rcv_rtt_update()
      tcp: bound the rto_min of a route in tcp_rto_min()
      fprobe: Use unique IDs to tell fprobes apart
      mptcp: don't charge a shared page twice at accept()
      mptcp: don't charge the backlog twice at accept()
      mptcp: reclaim forward memory after coalescing skbs

Christian Aurich Zanettini Martins (1):
      ring-buffer: Do not WARN when trace_rb_cpu_prepare() fails to allocate

Christian Brauner (1):
      fuse: make readdir requests big enough for the largest dirent

Christian Göttsche (5):
      selinux: do not cache permissive grants after enabling enforcing mode
      selinux: keep pending boolean values across policy loads
      selinux: prevent stale AVC insertions after policy changes
      selinux: restore the context string on -ESTALE retry
      selinux: zero-initialize permission name array in masked av dump

Christian König (1):
      drm/amdgpu: switch vm->tlb_seq to dma_fence_chain handling v4

Christian Loehle (1):
      power: supply: max77759: initialize registration, configurations

Christian Zigotzky A-EON Open Source (1):
      powerpc/pasemi: Defer Nemo IRQ initialization

Christoph Berliner (2):
      drm/amdgpu/gfx9: deactivate all compute HQDs before MODE2 on APUs
      drm/amdgpu/gfx9: deactivate the KIQ before MODE2 on APUs

Christophe Kerello (3):
      mmc: mmci: stm32: release the delay block before enabling it
      mmc: mmci: stm32: reset and restore SDMMC state on system resume
      mmc: mmci: stm32: use the delay block above 100 MHz on stm32mp25 SoC

Chun-Yi Lee (1):
      Bluetooth: SMP: Fail if local and remote public key X coords match

Chuyi Zhou (1):
      sched/fair: Use the task's cfs_rq for PELT on delayed wakeup

Ciro Iriarte (1):
      scsi: target: core: Compare all six ISID bytes when identifying a nexus

Claudio Forain (1):
      drm/amd/display: Disallow idle on cursor update during ISM hysteresis

Clément Le Goffic (1):
      pinctrl: scmi: map the schmitt trigger enable to its SCMI type

Cong Nguyen (2):
      gpio: omap: do not unprepare the debounce clock twice on probe failure
      i2c: omap: do not deselect the mux-state twice in remove()

Cosmin Tanislav (3):
      tty: serial: sh-sci: set the RSCI RX FIFO trigger to half the FIFO on T2H
      tty: serial: sh-sci: set the RSCI RX FIFO trigger to half the FIFO on G3E
      tty: serial: sh-sci: set the RSCI RX FIFO trigger to half the FIFO on G3L

Cryolitia PukNgae (1):
      hwmon: (gpd-fan) Allow forcing the Duo board quirk

Cunhao Lu (2):
      usb: core: hcd: Skip PHY rollback on failed autoresume
      pmdomain: rockchip: Roll back power-on when leaving idle fails

Curtis McBurney (1):
      net: keep txq->trans_start on repeated netif_tx_stop_queue()

Daejun Park (4):
      jbd2: don't start a fast commit while the journal is marked empty
      ext4: skip holes when shrinking the extent tree in fast commit replay
      ext4: don't cache unzeroed blocks as written after a failed zeroout
      ext4: track zeroed out blocks of unwritten extents for fast commit

Dan Carpenter (1):
      drm/vmwgfx: Fix NULL vs error pointer bug in vmw_prime_import_sg_table()

Daniel Machon (3):
      net: sparx5/lan969x: don't report host FDB entries to the bridge
      net: sparx5: fix RX ring stall on frames from inactive ports
      net: lan969x: fix RX ring stall on frames from inactive ports

Daniel Quolke (1):
      USB: core: Add RESET_RESUME quirk for Keychron Ultra-Link 8K receiver

Daniel Schaefer (1):
      iio: light: hid-sensor-als: Don't read past the end of short fields

Daniel Vacek (1):
      btrfs: fix a livelock in wait_for_commit() on PREEMPT_RT

Daniel Wade (1):
      scsi: target: iscsi: Queue login_work under sk_callback_lock

Daniele Ceraolo Spurio (2):
      drm/i915/pxp: access the component data under lock when sending IO messages
      drm/i915/pxp: access the component data under lock when sending stream messages

Danny Zimmer (1):
      USB: quirks: add DEVICE_QUALIFIER quirk for Mobapad C2 Lite gamepad

Dario Binacchi (2):
      drm/stm: ltdc: create blend mode property
      pmdomain: imx8m-blk-ctrl: Remove the power notifier on probe failure

Dave Jiang (1):
      nvdimm/namespace: Nest mapping locks under the bus lock

David Carlier (4):
      iio: dac: mcp47feb02: reject out-of-range raw values
      tracing/filters: Fix MATCH_END_ONLY on dynamic char arrays
      tracing: Do not cache the event across trace_pipe splice calls
      mm/damon/stat: avoid 32-bit overflow in idle time milliseconds

David Francis (1):
      drm/amdkfd: Correctly handle multi-xcc mqd size in CRIU restore

David Hildenbrand (Arm) (1):
      mm/rmap: avoid reusing batched TLB flush generations

David Pieters (1):
      USB: quirks: add USB_QUIRK_NO_LPM for ELECOM DEFT Pro TrackBall

David Westen (1):
      net: wwan: iosm: return the callback result of synchronous tasks

Davidlohr Bueso (1):
      cxl/region: Restore a target's position from its slot after sorting

Dean Sellers (1):
      gpio: pca953x: restore output registers before direction on resume

Deepanshu Kartikey (1):
      ext4: add bounds check for e_value_offs in ext4_read_inline_data

Dickson Wu (1):
      tls: avoid recursion in tls_rx_rec_wait()

Dimitris Charisis (1):
      test_maple_tree: test maple_range_64 node in RCU mode

Dmitriy Chumachenko (1):
      drm/amd/display: guard NULL secondary pipe in dcn_validate_bandwidth()

Dmitry Torokhov (6):
      gpio: cros-ec: Fix firmware node reference count underflow
      gpio: twl6040: Fix firmware node reference count underflow
      gpio: tps6586x: Fix firmware node reference count underflow
      gpio: wm831x: Fix firmware node reference count underflow
      gpio: tps65910: Fix firmware node reference count underflow
      gpio: arizona: Fix firmware node reference count underflow

Dominik Maier (2):
      perf/core: Check perf_allow_kernel() in PERF_EVENT_IOC_SET_FILTER
      udp: only quit inuse scan early on identical SO_REUSEPORT sockets

Dongdong Hao (1):
      scsi: leapraid: Fix init_cmd_priv error handling

Dragos Tatulea (1):
      net/mlx5: Fix RoCE steering use-after-free on eswitch mode change

Drif Abdelmalek Mohamed Said (1):
      lsm: don't call d_path() when current->fs is NULL

Eason (1):
      Input: atkbd - skip deactivate for Xiaomi Redmi Book Pro 14 2026

Eduard Zateev (1):
      wifi: mac80211: use owner vif for AP VLAN station TXQs

Eduardo Mucelli Rezende Oliveira (2):
      tools/bootconfig: Preserve arrays starting with an empty value
      tools/bootconfig: Reject extra positional operands

Ekansh Gupta (1):
      arm64: dts: qcom: glymur: Fix fastrpc compute-cb reg values for cdsp

Elkin Cruz (3):
      pinctrl: tegra186: Fix register bank for AON drive pin groups
      wifi: nxpwifi: fix UAF after skb_realloc_headroom() in bridged RX
      smb: client: unlock reconnect_mutex before putting session on terminate

Emil Tsalapatis (1):
      bpf: Use dedicated workqueue for freeing BPF programs

Emmanuel Grumbach (2):
      wifi: iwlwifi: mvm: don't send LARI_CONFIG_CHANGE to old FW
      wifi: iwlwifi: mvm: fix VHT NSS reporting on pre-MQ devices

Enzo Matsumiya (1):
      smb: client: fix -EACCES when creating read-only file without O_EXCL

Eric Biggers (2):
      crypto: aes - Flush dcache in CBC-CTS and XTS linear fast paths
      lib/crypto: gf128hash: Link libgf128hash before libaes

Ethan Nelson-Moore (1):
      watchdog: it87_wdt: remove documentation references to removed module parameters

Fabrice Gasnier (1):
      usb: misc: onboard-hub: add support for Microchip USB2422

Fan Wu (1):
      ext4: fix discard work use-after-free on failed mount

Fang Xieyan (2):
      usb: gadget: r8a66597: fix NULL dereference for unmapped endpoints
      usb: gadget: f_printer: clamp GET_DEVICE_ID pnp_string to ep0 buffer

Felix Fietkau (4):
      wifi: mac80211: keep the monitor chanreq empty without a channel
      wifi: mac80211: release monitor channels on suspend
      wifi: mac80211: remove real monitors from the driver on suspend
      wifi: mac80211: reject a monitor channel without a running interface

Felix Hoffmann (1):
      can: j1939: avoid address-claim timer deadlock

Felix K. (2):
      wifi: ath9k: fix beacon slot selection once TSF exceeds 2^39 us
      wifi: ath9k_htc: fix beacon slot selection once TSF exceeds 2^42 us

Felix Kuehling (2):
      drm/amdkfd: Fix context ID cleanup after failures
      drm/amdkfd: Check ownership of device pages for DMA mapping

Fernand Sieber (2):
      sched/deadline: Don't charge core-sched forced idle to the DL servers
      sched/deadline: Clear stale rq->dl_server when core-sched replaces a pick

Fil Dunsky (2):
      Input: sx8654 - check SX8650 status read errors
      Input: sx8654 - use the SX8650 soft-reset register

Filipe Manana (1):
      btrfs: fix zeroing tail of copied inline extent when reflinking

Francesco Dolcini (2):
      arm64: dts: ti: k3-am69-aquila-dev: Keep DP_PWR always enabled
      arm64: dts: ti: k3-am69-aquila-clover: Keep DP_PWR always enabled

Francesco Valla (3):
      spi: virtio: fix DMA alignment
      spi: virtio: drop unused field from private data
      spi: virtio: fix mode bits propagation from device to driver

Frederick Lawler (1):
      ice: Fix page fault on XDP_PASS skb allocation failure

Frederik Schwan (1):
      drm/i915/dp: Fix source PHY updates for UHBR links with LTTPRs

Fredric Cover (2):
      smb: client: convert DFS prefix from cache charset on reconnect
      smb: client: convert DFS target node name from cache charset on mount

Frédéric Mahé (1):
      drm/nouveau/disp/nv50-: don't divide by zero when the DP link is not trained

Fuad Tabba (3):
      arm64: mm: Don't defer the barriers when installing a fixmap entry
      arm64: pi: Add an ISB after mapping the FDT in the initial ID map
      arm64: mm: Add an ISB after remapping the KPTI page-table slot

Gabor Juhos (1):
      mtd: spinand: set request type explicitly in spinand_{is,mark}bad() functions

Gal Pressman (1):
      net/mlx5e: Fix XSK pool corruption when switching channels

Gaurav Suman (1):
      ASoC: codecs: wcd934x: keep MCLK enabled so init writes reach the codec

Georgiy Osokin (1):
      tee: shm: don't warn on an oversized page array in register_shm_helper()

Gou Hao (1):
      erofs: reject turning inode_share on during remount

Greg Kroah-Hartman (1):
      Linux 7.3.10

Grzegorz Nitka (1):
      ice: remove redundant cross-timestamp PTP command

Gu Bin (2):
      perf hist: Fix branch_info index for sample weight
      tools: gpio: gpio-watch: do not clobber errno on read error

Guangshuo Li (6):
      zonefs: check multiplication overflow in zonefs_fname_to_fno()
      drm/amdgpu: Fix potential stale ACP domain on initialization failure
      phy: rockchip: inno-hdmi: Fix potential stale clock provider
      slimbus: qcom-ngd-ctrl: Fix potential DMA buffer leaks on teardown
      memstick: ms_block: Fix potential block buffer leak
      pmdomain: imx: gpc: remove all initialized power domains

Guenter Roeck (2):
      hwmon: (aquacomputer_d5next) Fix collection check for Aquaero devices
      watchdog: dw_wdt: Stop ping worker on system suspend

Guicai Ma (1):
      KEYS: Protect key instantiation and rejection against type removal

Guilherme Giacomo Simoes (1):
      nbd: Reclassify sockets in the reconnect path

Guixin Liu (6):
      nvme-fc: fix use-after-free in nvme_fc_match_disconn_ls()
      nvme-fcloop: initialize port structures before publishing them
      nvme-multipath: delete the ANATT timer after draining ana_work
      nvme: guard nvme_strlen() against all-space strings
      nvme: mask the status before checking for Host Identifier Inconsistent
      nvme: trace the Set Features Save bit from the right position

Guo Zihao (1):
      Input: xen-kbdfront - bound the backend-supplied keycode

Günther Noack (1):
      landlock: Clarify implicit handling of LANDLOCK_ACCESS_FS_REFER

H. Nikolaus Schaller (1):
      pinctrl: ingenic: Fix hardware dual-edge interrupts on X1600

Haipeng Lin (1):
      pinctrl: qcom: sc8180x: Add missing dual edge GPIO IRQ errata flag

Haishuang Yan (3):
      net: update RX queue kobjects during device unregistration
      fou: unclone skb before changing the outer header on receive
      virtio_net: Disable AF_XDP pools on queues above curr_queue_pairs

Hamza Mahfooz (1):
      ext4: validate inode block references during fast commit replay

Hang Zhengyang (2):
      sched_ext: Attach fair_server before tasks fall back to fair on disable
      sched_ext: Don't enable or disable a task being forked on class changes

Hangbin Liu (1):
      ipv6: ioam6: do not modify shared tuninfo eh.nexthdr

Hans de Goede (1):
      mmc: sdio: Set acpi_device.power.flags.ignore_parent flag on sdio_func companion

Hanson Wang (1):
      drm/i915/display: Refresh global state after non-atomic sanitization

Hanxiang Xu (1):
      ALSA: ctxfi: wait for a running system-timer callback in the free path

Hao Ge (1):
      ALSA: pcm: derive the audio timestamp for the DEFAULT type

Hao Tan (1):
      wifi: rtw89: coex: Disable pre-AGC for out-of-band links

Haocheng Yu (1):
      gpio: cdev: fix memory leak in lineinfo_changed_notify

Haoming Gao (1):
      accel/rocket: publish read fences for input buffers

Haowen Bai (1):
      usb: pci-quirks: abort xHCI handoff if MMIO is inaccessible

Haowen Tu (1):
      USB: serial: f81232: drain work on failed open

Harry VanZyllDeJong (1):
      drm/amd/display: Honor the Replay stream regeneration wait event

Harry Wentland (2):
      drm/amd/display: Add RGBA8888 surface pixel format support
      drm/amd/display: Fix DCE crossbar for RGBA8888 surface format

Heiko Carstens (1):
      s390/mm: Skip holes in identity mapping in set_memory()

Hengyu Liang (3):
      ext4: do not report inline conversion allocation failures as fs errors
      ext4: do not advance i_size on a buffered write that copied nothing
      ext4: do not accept rec_len 0 for block sizes below 64k

Henry Martin (1):
      bpf: Fix verifier model mismatch on __sk_buff.remote_port narrow read

Henry Zhang (2):
      drm/vc4: dsi: Register the PHY clock provider with devm
      drm/vc4: dsi: Set the transfer result before completing the transfer

Hex Lindqvist (1):
      Bluetooth: btintel: Don't log unsupported debug features as an error

Hiroki Nakajima (1):
      gpio: cadence: Restore irqsave locking for the generic chip lock

Ho Jie Feng (3):
      memstick: mspro_block: don't hand a finished request back to the host
      memstick: mspro_block: wait for running dispatches in mspro_block_stop()
      memstick: ms_block: don't erase the old block of an unmapped LBA

Hongyan Xu (2):
      tee: avoid accessing dma-buf shared memory after put
      drm/amdkfd: fix use-after-free in create_process() error path

Hongyu Guo (1):
      scsi: leapraid: Bound the phy index used to update card links

Hsiu-Hsien Lee (1):
      ext4: don't fail journal recovery on an incomplete fast commit

Hungyu Lin (1):
      ext4: preserve force-fsck requests across unmount

HyeongJun An (1):
      tee: qcomtee: user: check the parameter count from the supplicant

Hyunho Song (2):
      ipc/msg: keep expelled receivers from taking new messages
      ipc/msg: serialize receive permission checks with IPC_SET

Hyunjung Ko (1):
      phy: phy-bcm-ns2-usbdrd: cancel extcon work on unbind to avoid use-after-free

Ian Bridges (2):
      ksmbd: fix out-of-bounds read in expired-session LOCK check
      ksmbd: ignore the allocation size create context on a read-only share

Ian Forbes (2):
      drm/vmwgfx: Never destroy STDU zero's Screen Target
      drm/vmwgfx: Check whether CRTC is active when updating planes

Ian Rogers (7):
      wifi: mac80211: Return 0 from ieee80211_reconfig_nan_offload_de()
      wifi: mac80211: Return NEG_TTLM_RES_REJECT when sdata is not in driver
      perf test probe_vfs_getname: Also look for the probe line in do_getname()
      perf test probe_vfs_getname: Scope probe name to PID and make non-exclusive
      perf jevents: Don't encode MSRs with no value
      drm/amdgpu: initialize r in amdgpu_ttm_clear_buffer()
      drm/amdgpu: initialize r in amdgpu_vm_bo_update()

Ibrahim Elshahed (2):
      sched/core: Don't take the idle fast path while the core is forced idle
      sched/core: Clear a stale rq->core_pick after dequeue

Icenowy Zheng (4):
      drm/verisilicon: disable the output before enabling it
      drm/verisilicon: nuke planes' atomic_enable hooks
      drm/verisilicon: check old state CRTC in plane atomic_disable
      drm/verisilicon: nuke planes' atomic_disable hooks

Ido Schimmel (2):
      ipv6: Do not insert a route whose nexthop device left the netns
      bridge: mcast: Fix source list rollback on failure

Igor Paunovic (2):
      accel/rocket: release the shared device's devres on teardown
      accel/rocket: request the core clocks by name

Igor Sousa (1):
      Input: atkbd - skip deactivate for Lenovo IdeaPad Slim 3 15IWC11 (83WA)

Imre Kaloz (2):
      firewire: ohci: retry page batch allocation in ar_context_init()
      firewire: core: retry page batch allocation in fw_iso_buffer_alloc()

Ingo Rohloff (2):
      usb: gadget: f_fs: Fix mmgrab()/mmdrop() balance.
      usb: gadget: f_fs: register cancellation handler only after request queueing

Ismaïl Bahloul (1):
      ALSA: usb-audio: Babyface Pro: keep the mixer value out of the index bits

J Sangster (1):
      ALSA: usb-audio: Skip controls of UAC2/3 mixer units with short bitmap

Jacob Keller (1):
      ice: fix computation of ETF timestamps for E830

Jacob Moroni (6):
      RDMA/irdma: Fix FRWR logic for PAGE_SIZE > 4K
      RDMA/irdma: Fix paged PBLE and virtual AEQ for PAGE_SIZE > 4K
      RDMA/mlx4: Fix stale umem and MTT state after rereg_mr failures
      RDMA/irdma: Do not allow rereg_mr to revive defunct MRs
      RDMA/irdma: Check MR contiguity before PBLE alloc
      RDMA/irdma: Do not change mr->pd in driver during rereg_mr

JaeGwon Go (1):
      thunderbolt: Send header-only XDomain properties changed response

Jaewon Jung (1):
      tracing: Keep copying markers when one instance is stopped

Jaeyeong Lee (1):
      wifi: cfg80211: initialize BSS nodes after failed rehash

Jamal Hadi Salim (1):
      net/sched: act_gate: bound the cycle time and start time arithmetic

James Buck (2):
      hwmon: (scmi) Keep sensors the platform cannot configure
      watchdog: sbsa_gwdt: restore WOR on resume

James Clark (5):
      net: stmmac: xgmac: fix disabling flexible PPS output
      perf test: Remove redundant shellcheck source paths
      perf test probe_vfs_getname: Fix missing debuginfo detection
      net: phy: broadcom: fix two-step P2P timestamping
      net: phy: broadcom: fix one-step P2P timestamping

James Hilliard (2):
      nvmem: core: validate DT cell bits before allocating the name
      nvmem: layouts: onie-tlv: check both field header and value bounds

James Houghton (1):
      scsi: bsg: Don't copy sense data to user memory when canceled

James Sawyer (1):
      ipv4: do not trust ICMP-locked PMTU while forwarding

Jan Kara (1):
      ext4: Fix maximum orphan file size check

Jan Sebastian Götte (1):
      pmdomain: core: Wait for device link removals before dropping genpd->dev

Jarkko Sakkinen (2):
      KEYS: Return user session keyring on lookup
      KEYS: Reject keyring creation with overridden credentials

Jason Xing (2):
      xsk: fill in header offsets for TX checksum offload
      net: reset the mac header in __dev_direct_xmit()

Jay Hilton (1):
      perf/core: Use the elapsed period for frequency-mode period adjustment

Jens Axboe (3):
      io_uring/bpf-ops: only let the registering link unregister
      io_uring/sqpoll: report an RCU Tasks quiescent state from the SQPOLL loop
      io_uring/rsrc: don't coalesce folios that don't fit in a bvec

Jens Emil Schulz Østergaard (2):
      pinctrl: ocelot: use a raw spinlock for the GPIO regmap
      pinctrl: ocelot: do not use the chained irqchip behind a sleeping bus

Jeremy Dean Clifton (2):
      Bluetooth: hci_conn: Free the unset handle when adding a connection fails
      Bluetooth: hci_sync: Disable connection works before draining

Jernej Skrabec (2):
      regulator: axp20x: AXP313A: set ramp_delay
      mmc: sunxi: Report manual stop errors correctly

Jerome Mohm (1):
      vsock/bpf: do not count psock->ingress_skb as data to read

Jesse Zhang (3):
      drm/amdgpu: reject userptr BOs at address 0
      drm/amdgpu: unlink userptr bo_vas under the notifier_lock
      drm/amdkfd: return the memory violation data to the debugger

Jiaming Zhang (1):
      ext4: clear in-inode xattr space before adding the first xattr

Jianbo Liu (7):
      net/mlx5e: Initialize IPsec XArrays with XA_FLAGS_LOCK_BH
      net/mlx5e: Stop counting packets dropped by IPsec RX SA rules
      net/mlx5e: Fix IPsec SA modify/stats update race
      net/mlx5e: Drain pending hardware event work before freeing IPsec SA
      net/mlx5e: Copy back only replay_esn after an IPsec ESN update
      net/mlx5e: Serialize IPsec netevent MAC snapshots
      net/mlx5e: Create IPsec flow counters once per SA

Jianping Li (6):
      arm64: dts: qcom: talos: Make the ADSP remote heap no-map
      arm64: dts: qcom: kodiak: Make the ADSP remote heap no-map
      arm64: dts: qcom: glymur: Make the ADSP remote heap no-map
      arm64: dts: qcom: sm8250: Make the ADSP remote heap no-map
      arm64: dts: qcom: sm8750: Make the ADSP remote heap no-map
      misc: fastrpc: avoid duplicate DMA mappings in fastrpc_create_maps()

Jiawen Liu (1):
      gpio: omap: handle debounce clock preparation failure

Jiaxing Hu (4):
      accel/rocket: take the completion register writes under job_lock
      accel/rocket: wait for a running IRQ handler before resetting a core
      accel/rocket: let the core suspend after a reset
      pmdomain: rockchip: switch off the subdomains of a regulator domain at probe

Jiayi Zhang (1):
      selinux: read the inode SID once in selinux_inode_permission()

Jiayuan Chen (1):
      udp: fix auto-selected port colliding with an existing SO_REUSEPORT socket

Jie Zhang (4):
      drm/msm/devfreq: Record idle_time at GPU idle onset
      drm/msm/a6xx: Fix GMU shutdown idle check
      drm/msm/a6xx: Fix stale boot up BW vote
      drm/msm: Fix sched_prio inversion within a ring

Jingxuan Xie (1):
      af_packet: prepare the virtio header before reserving an RX frame

Jingyi Sun (2):
      sched/pelt: Avoid 32-bit overflow in accumulate_sum()
      perf: Avoid 32-bit truncation of pgoff_start in perf_mmap_aux()

Jinke Han (1):
      x86/kprobes: Fix boundary check in insn_jump_into_range()

Jiri Slaby (SUSE) (1):
      serial: rp2: remove ports on IRQ request failure in probe

Joas Antonio dos Santos (1):
      Bluetooth: L2CAP: validate MPS and MTU in ECRED connection response

Joe Damato (4):
      bnxt_en: return the RING_FREE status to callers
      bnxt_en: check HWRM response if completion never arrives
      bnxt_en: stop DMA before releasing rings the firmware did not free
      bnxt_en: refuse to open a device with stopped DMA

Joel Granados (1):
      sysctl: Do jiffy / ms conversion in ulong space

Joey Lu (1):
      drm/verisilicon: fix DC8200 primary plane disable clearing FB_EN

Johan Hovold (2):
      USB: serial: mct_u232: fix NULL-deref on open() failure
      tty: reset ldisc to N_TTY on reopen after hangup

Johannes Berg (1):
      wifi: mac80211: fix TPE in channel switch wrapper parsing

Johannes Thumshirn (1):
      btrfs: zoned: fix possible race for reserved_active_zones

John David Anglin (1):
      parisc: uaccess: Avoid double evaluation of ptr in __get_user()

John Garry (1):
      scsi: core: Clear cmd->flags for terminal queuing error

Jon Hunter (1):
      usb: xhci: tegra: Fix missing semi-colon

Jonathan Schmid (1):
      mmc: core: clear MQRQ_XFER_SINGLE_BLOCK for new requests

Joonas Lahtinen (1):
      drm/i915: Reject relocation writes to RO userptr

Joonhoe Kim (3):
      pinctrl: qcom: kaanapali: add the I2C strong pull-up bit
      scsi: ufs: qcom: Reprogram ESI after a host controller reset
      usb: typec: ucsi: Leave the mux to the altmode driver for alt mode partners

Jorge Ramirez-Ortiz (1):
      firmware: qcom: pas_tee: handle a NULL resource table

Josef Bacik (4):
      bpf, sockmap: Write sg.start when recvmsg() faults
      bpf, sockmap: Don't let an SK_DROP verdict stick
      bpf, sockmap: Clear the resume state of a stopped psock
      usb: gadget: uvc: fix oops on a premature STREAMON

Joseph Qi (1):
      btrfs: don't wait for ordered extents in nowait buffered writes

Jouni Högander (2):
      drm/i915/alpm: Track the configured transcoder lifetime
      drm/i915/psr: Adjust Xiaomi Book Pro 14 2026 psr2 disable quirk

Juan Agustin Niccolini (3):
      tap: clear the socket file pointer on release to fix a struct file UAF
      tun: clear the socket file pointer on release to fix a struct file UAF
      seg6: check segments_left in the pulled SRH to fix an out-of-bounds read

Julian Anastasov (2):
      ipvs: update flags and seqs in backup server under lock
      ipvs: do not create conns from packets with port 0

Julius Bairaktaris (1):
      net: make room for the tunnel header in skb_segment_list()

Jun Yang (1):
      sctp: preserve stream scheduler across outq teardown

Junyoung Jang (1):
      netfilter: nfnetlink_queue: drain cleanup work on netns exit

Jérémy Jean (1):
      ext4: save converted extent before merging

K Prateek Nayak (2):
      sched/fair: Avoid transient double accounting for delayed tasks
      sched/core: Use root cfs_rq to track zero_vruntime_fi for core-wide pick

Kaixuan Li (1):
      ext4: don't read past the UAPI struct in GROUP_ADD

Kalesh Singh (1):
      mm: swap: make swap_header badpages a flexible array

Kalpesh Solanki (2):
      bonding: reject IEEE 802.15.4 and 6LoWPAN devices in bond_enslave
      tun: disallow setting ARPHRD_MCTP link type via TUNSETLINK

Karl Mehltretter (2):
      powerpc32/bpf: return false from bpf_jit_supports_fsession() on ppc32
      ext4: return an error when a journal block is not mapped

Keegan Freyhof (2):
      bnxt_en: Map HWRM_ERR_CODE_PF_UNAVAILABLE to -ECOMM
      bnxt_en: Wait for the PF in bnxt_resume()

Kees Cook (1):
      mmc: mmc_test: Set "cnt" to the allocated size explicitly

Keisuke Tsukuda (2):
      usb: gadget: f_hid: keep GET_REPORT request across disable
      net: fec: fix TSO DMA mapping failure handling

Kent Russell (1):
      drm/amdgpu: Disable XNACK retry on GFX12.1

Kevin Wang (1):
      drm/amdgpu: preserve userqueue WPTR BO relative offset

Kiwoong Kim (2):
      scsi: ufs: core: Skip ABORT TASK for device management commands
      scsi: ufs: mcq: Poll OCS after sq cleanup for device management commands

Kory Maincent (AddSecure) (1):
      net: pse-pd: tps23881: Fix FOLDBACK register access width

Krzysztof Karas (2):
      drm/i915/gem: Free sg table on failure to acquire second folio
      drm/i915/gem: Count mapped pages in a folio

Krzysztof Kozlowski (3):
      memory: fsl_ifc: Clear fsl_ifc_ctrl_dev on probe failure and removal
      memory: atmel-ebi: Disable SMC clock on probe failure
      firmware: stratix10-svc: Use proper atomic to fix possible double free

Krzysztof Wilczyński (1):
      PCI/sysfs: Fix pci_write_legacy_io() lockdown checking

Kuba Piecuch (6):
      sched_ext: Don't allow unlocked kfuncs from ops.dump() and ops.init_cids()
      sched_ext: Don't route tasks to SCX before __scx_enabled is fully patched
      sched_ext: Enforce SCX_CAP_BASE in core-sched task selection
      sched_ext: Reject rq-lock-sensitive kfuncs from ops.sub_caps_updated()
      sched_ext: Factor out release_dispatching_and_lock_task_rq()
      sched_ext: Fix ops_state and ops.dequeue() locking races in dispatch

Kuniyuki Iwashima (11):
      tcp: Don't use inner IP TTL for IP_MINTTL in tcp_v4_err().
      tcp: Don't bypass GTSM check for reqsk in tcp_v[46]_err().
      tcp: Don't bypass GTSM check for reqsk in tcp_v[46]_rcv().
      tcp: Fix reqsk abort condition on ICMP errors.
      tcp: Check ip_sk_accept_pmtu() in tcp_v4_err().
      tcp: Pass inet_sdif() to __inet_lookup_established() in tcp_v4_err().
      tcp: Pass inet6_iif() to __inet6_lookup_established() in tcp_v6_err().
      tcp: Skip active TFO blackhole detection for passive sockets.
      tcp: Correct wscale mismatch in tcp_acceptable_seq().
      tcp: Don't queue skb to listener's backlog.
      net: Rename dev_isalive() to netif_is_alive().

Kwonyong Lee (Null2Root) (1):
      perf: Fix use-after-free read of ctx->task in event_function_call()

Kyle Farrell (2):
      usb: gadget: u_audio: don't exceed maxpacket when adding a residue frame
      usb: gadget: f_uac2: prevent invalid bInterval auto-selection

Kyle Zeng (1):
      tracing: Restrict perf filters that read kernel strings

Kyuwon Cho (8):
      wifi: cfg80211: unlink hidden SSID members of the merged BSS on CSA
      wifi: mac80211: clear the MBSSID options when starting an AP fails
      ip_gre: clear the optional GRE fields in ipgre_header()
      ip6_gre: clear the optional GRE fields in ip6gre_header()
      ip6_gre: return the full header length from ip6gre_header()
      gtp: don't account echo responses to the ingress device
      tipc: check the monitor record length before reading it
      sctp: use GFP_ATOMIC for ASCONF primitives

Lad Prabhakar (1):
      sched/fair: Fix h_nr_runnable leak in dequeue_hierarchy()

Laurence Oberman (1):
      scsi: scsi_dh_alua: Set handler_data before alua_initialize()

Lee Jones (18):
      thermal: int3400: Clean up ODVP attributes after unregistering thermal zone
      thermal: intel: hfi: Pass byte size to alloc_pages_exact() and free_pages_exact()
      thermal: intel: hfi: Guard against uninitialised hfi_instance on allocation failure
      i2c: cgbc: Propagate hardware errors when polling read status
      i2c: imx-lpi2c: Clear rx_cmd_buf pointer after freeing in lpi2c_imx_dma_xfer()
      i2c: qcom-geni: Clear dma_buf pointer after releasing DMA buffer
      Input: applespi - disable touchpad registration work on removal
      Input: axp20x-pek - skip IRQ handling during sleep without input device
      Input: cyapa - validate firmware image size in cyapa_pip_check_fw()
      Input: matrix_keypad - only stop and start active device across sleep
      Input: mt6779-keypad - enable keypad clock before programming registers
      Input: pinephone-keyboard - request IRQ before registering input device
      Input: stinger - zero-initialise driver state in stinger_connect()
      Input: stmfts - fix i2c_smbus_read_i2c_block_data() check in status sysfs
      Input: synaptics-rmi4 - check for NULL drvdata in rmi_set_attn_data()
      Input: wacom_w8001 - use reinit_completion() in w8001_command()
      Input: xen-kbdfront - check info->ptr and info->kbd before dereferencing
      watchdog: da9063: Stop ping worker on system suspend

Lee Shawn C (1):
      drm/i915/alpm: Fix tCDS multiplier in AUX-less wake time

Lennard Kittner (1):
      usb: core: Add quirk for HyperX Cloud III S Wireless dongle

Leonard Lausen (1):
      pmdomain: rockchip: Manage the RK3576 GPU domain supply

Li RongQing (4):
      ice: Fix uninitialized ndlist in ice_lag_rebuild()
      perf kvm: Fix arm64 VM-exit duration accounting
      perf intel-pt: Free the old snapshot reference array after growing it
      perf intel-bts: Free the old snapshot reference array after growing it

Li Wang (1):
      virtiofs: fix potential unmount or device removal hang due to stuck FORGETs

Liam R. Howlett (Google) (1):
      maple_tree: test emptying tree while RCU reading

Lin Jiapeng (1):
      sctp: preserve the peer transport during INIT error cleanup

Lin Tzu Yang (2):
      gpio: virtuser: report the right dev_name before the device is live
      gpio: virtuser: fix one-byte overflow in lookup entry key show

Liu Chao (3):
      usb: gadget: uvc: reject zero interval in uvc_v4l2_s_parm()
      watchdog: aspeed: bound the pretimeout before scaling it
      watchdog: aspeed: bound the timeout before programming the reload value

Liyin Zhang (1):
      spi: spi-zynqmp-gqspi: Initialize padding in partial TX FIFO words

Logatharshan Thothiralingam (1):
      drm/amdgpu: wait for queued user submissions at suspend

Loic Poulain (1):
      iio: adc: qcom-spmi-adc5-gen3: Reuse IIO device ID for ADC_TM aux device

Lorenzo Bianconi (1):
      net: stmmac: re-base EST after PTP settime64

Lorenzo Golluscio (1):
      ASoC: qcom: audioreach: Fix payload_size in audioreach_shmem_set_media_format()

Louis Sautier (1):
      scsi: mpt3sas: Fix out-of-bounds cpu_msix_table read on CPU hotplug

Louis-Alexis Eyraud (1):
      ASoC: mediatek: mt8195: Fix ETDM3_OUT DAI startup error

Luca Leonardo Scorcia (1):
      Input: goodix - sync the irq controller while starting firmware

Luděk Habarta (1):
      drm/nouveau: fix 64-bit divisor truncation in DP SST calculation

Luigi Santivetti (1):
      drm/imagination: use appropriate poll function for non-iomem

Luiz Augusto von Dentz (1):
      Bluetooth: 6lowpan: Always consume the skb in chan_recv_cb

Lukas Czerner (2):
      ext4: fix failed migrate freeing extent tree blocks
      ext4: free fast commit replay state on failed mounts

Lukas Herbolt (1):
      scsi: target: core: Keep Block Limits VPD page 64 bytes without atomic writes

Luo Yifan (1):
      wifi: nxpwifi: validate TID in ADDBA and DELBA command responses

Lyude Paul (1):
      usb: core: Add quirk for Gigabyte Aorus Waterforce X II AIO coolers

MD Danish Anwar (1):
      arm64: dts: ti: k3-j722s-evm: Fix USB2.0_MUX_SEL hog polarity for Type-C

Maciek Machnikowski (1):
      ice: ptp: serialize E825 PHY timer start with PTP lock and incval

Mahdi Yari (1):
      usbnet: don't lose rx mode updates that arrive during set_rx_mode()

Mani Tofigh (4):
      btrfs: fix loss of fsynced file after link into new dir and unlink
      kprobes: Arm reused optprobe on cooling list
      kprobes: Disarm disabled optprobe on forced unoptimization
      kprobes: Do not disarm unhashed optprobe on dispatch

Manik Bajpai (1):
      media: intel/ipu6: serialize vma_list accesses in the DMA ops

Maoyi Xie (1):
      ieee802154: look up the wpan_phy dump ifindex in the caller's netns

Marc Kleine-Budde (1):
      can: gs_usb: gs_can_start_xmit(): don't leak uninitialized memory over USB

Marek Szyprowski (6):
      dma-pool: decrypt pages before creating the shared remap
      clk: samsung: exynos-audss: Propagate -EPROBE_DEFER from input clocks
      clk: samsung: exynos5-subcmu: Defer probe until power domains are available
      clk: samsung: exynos5-subcmu: Use pm_runtime_get_sync() during probe
      ARM: dts: samsung: exynos4210-universal_c210: fix BCM4330 Bluetooth GPIOs
      ARM: dts: samsung: exynos4210-trats: fix BCM4330 Bluetooth GPIOs

Marek Vasut (1):
      ALSA: doc: cs35l56: Point to kernel.org firmware repository

Mario Limonciello (6):
      drm/amd: Select the firmware signing scheme the PSP reports
      drm/radeon: Match VFCT using initial PCI bus number
      drm/amd: Apply the suspend state guard to dGPUs
      drm/amdgpu: Match VFCT using initial PCI bus number
      drm/amdgpu: run prepare-phase eviction for hibernation on APUs
      Revert "ata: ahci: force 32-bit DMA for JMicron JMB582/JMB585"

Mark Bundschuh (1):
      smb: client: handle zero DataOffset in CIFSSMBRead()

Markus Haberlander (2):
      hwmon: (cgbc-hwmon) Add module alias
      i2c: cgbc: Fetch the status of a write transfer

Markus Klotzbuecher (1):
      spi: omap2-mcspi: lock the DMA request bit updates

Martin Wetterwald (1):
      platform/raspberrypi: vchiq: register bus at subsys_initcall

Masami Hiramatsu (Google) (8):
      tracing/probes: Guard kprobe and fprobe dispatchers with tracepoint_srcu
      uprobes: Add missing read memory barrier in prepare_uprobe()
      uprobes: Skip remove_breakpoint() if UPROBE_COPY_INSN is not set
      kprobes: Make optprobe optimizer multi-generational and asynchronous
      kprobes: Cool optprobe when dequeuing from optimizing_list
      kprobes: Do not overwrite jump instruction when re-arming unoptimizing probe
      kprobes: Fix UAF and queue cooling probes on forced unoptimization
      kprobes: Re-optimize blocked sibling probe when cooling finishes

Masanori Suto (1):
      ALSA: ua101: clamp playback packet sizes instead of rejecting UA-1000

Massimo Toscanelli (2):
      usb: gadget: f_ecm: do not notify from ecm_set_alt()
      usb: gadget: f_ncm: do not notify from ncm_set_alt()

Mateusz Nowicki (1):
      mmc: mmci: do not count a data CRC error as a complete transfer

Mathias Nyman (5):
      xhci: check for halted host before accessing virt devices in xhci_check_args()
      xhci: fix NULL pointer dereference of rhub_port in xhci_urb_enqueue()
      xhci: fix use-after-free for errors mid TD on empty halted rings
      xhci: sideband: avoid use-after-free of stale virt device pointer
      xhci: sideband: check virt device under xhci lock when stopping endpoints

Matt Turner (5):
      parisc: align the boot wrapper's page-aligned BSS
      parisc: Don't enable interrupts in ipi_interrupt()
      parisc: Don't sleep with pdc_lock held when taking down a CPU
      parisc: unwind: Stop at interruptions from user space
      parisc: Use inc_irq_stat() for the FP assist and unaligned counters

Matthew Auld (3):
      drm/xe/migrate: fix pte_update_cmd_size() for non-4K PAGE_SIZE
      drm/xe/sa: allow callers to specify interruptible suballocator waits
      drm/xe/vm: restore userptr invalidations on VMA op unwind

Matthew Schwartz (1):
      mmc: sdhci-pci-gli: GL9767: Wait for UHS-II wakeup before LPM

Matthias Goergens (1):
      ext4: drop extra ea_inode ref in cached-block reuse path

Matthieu Baerts (NGI0) (5):
      mptcp: pm: kernel: c-flag: keep local_addr_used in sync
      mptcp: keep an orphan while it can send its data
      mptcp: limit an orphan probing a zero window
      mptcp: count orphans as TCP does
      mptcp: wake up blocked senders when no sf left

Maulik Shah (1):
      irqchip/qcom-pdc: Add purwa compatible for PDC secondary mode

Maxime Chevallier (1):
      net: stmmac: Clear DMA errors for multi-channel interrupts

Maxin B. John (1):
      gpiolib: fix kfree() of an error pointer in for_each_hwgpio_in_range()

Mehmet Ilhan Bayoglu (1):
      usb: quirks: add WINDOWS_CONFIG_REQ_SIZE for Razer BlackShark V3

Melissa Wen (1):
      drm/atomic: reject colorop property changes in async flips

Miao Li (1):
      usb: quirks: Add DELAY_INIT quirk for Kingston DataTraveler 3.0

Michael Haener (2):
      mmc: add ISSI IS22TF128G to fixed secure erase time quirk
      mmc: core: saturate erase timeout instead of overflowing

Michael McAllister (1):
      Bluetooth: hci_mrvl: Leave the serdev port lifetime to hci_serdev

Michael Strauss (1):
      drm/amd/display: Clear OTG_AUTO_FORCE_VSYNC_MODE on OTG disable

Michail Andreas Michalopoulos (1):
      smb: compress: fix LZ77 match length on big-endian

Michal Blaszczyk (1):
      sched: Lift cgroup update locking to core to prevent CFS/SCX divergence

Michal Pecio (2):
      usb: hcd: Cancel BH giveback works on removal
      usb: xhci: Fix ep0 maxpacket update on enabled slots

Mickaël Salaün (1):
      lsm: Preserve full ioctl commands in audit records

Mika Westerberg (1):
      thunderbolt: Return -ETIMEDOUT if XDomain peer returns ERROR_NOT_READY

Mike Rapoport (Microsoft) (3):
      s390/kdump: Write protect the crash kernel memory by its virtual address
      mm/execmem: handle potential allocation errors in the maple tree
      mm/execmem: make sure ROX cache always contains multiples of PMD_SIZE

Mikko Perttunen (3):
      arm64: tegra: Override ethernet FIFO sizes on Tegra194
      arm64: tegra: Make the NVDEC power domain a subdomain of NVJPG on Tegra210
      soc/tegra: pmc: Support nested PMC power domains

Miklos Szeredi (7):
      virtiofs: don't abort DAX removemapping on allocation failure
      virtiofs: retry request submission from the worker on -ENOMEM
      selftests/fuse: test post-EOF page zeroing on copy_file_range()
      virtiofs: zero the reply region of the argument buffer
      fuse: don't truncate under a shared inode lock in fuse_direct_IO()
      fuse: fix readdir cache size overflow on 32-bit
      fuse: add helpers for EIO return value with kernel message

Miroslav Cimerman (1):
      btrfs: zoned: skip missing devices when releasing active zone reservations

Mohammad Shahid (2):
      tcp: fix division by zero in tcp_cong_avoid_ai()
      powerpc/perf/vpa-dtl: use GFP_ATOMIC for DTL buffer allocation

Mukul Joshi (1):
      drm/amd: set CP_HQD_PQ_CONTROL.SCOPE for PM4 and KCQs on GFX 12.1

Myeonghun Pak (7):
      usb: mtu3: Prevent dr_work rearm during teardown
      usb: gadget: tegra-xudc: Unregister VBUS notifier
      usb: gadget: tegra-xudc: Disable reset delayed works
      usb: gadget: m66592-udc: Free the IRQ before unmapping registers
      usb: gadget: pch_udc: Disable VBUS work before removing the gadget
      memstick: r592: shut down the detect timer on removal
      memstick: rtsx_usb_ms: disable poll_card work on removal

Navon John Lukose (1):
      hwmon: (yogafan) Fix fan paths for Yoga Pro 7 14IAH10

Neill Kapron (1):
      usb: gadget: f_fs: Fix -Wformat-truncation in proxy endpoint names

Nguyen Cong Thanh (1):
      can: mcp251x: deliver the TX echo before RX frames of the same pass

Nguyen Le Duy (1):
      rust_binder: make work items of a deleted node a no-op

Nguyen Minh Tien (1):
      usb: musb: Disable the D+ pullup during system suspend

Nguyen Ngoc Thang (1):
      rds: free zerocopy cookies when the socket is destroyed

Nicholas Kazlauskas (1):
      drm/amd/display: Skip DSC padding borrow estimate for zero padding

Nickolai Zeldovich (2):
      riscv: mm: Define PAGE_KERNEL_RO
      xarray: clear the new head's parent before freeing the old head

Nikhil P. Rao (2):
      ionic: reject Tx ring sizes below the minimum
      ionic: limit TSO segments to the minimum Tx ring size

Niklas Cassel (3):
      scsi: scsi_ioctl: Require write access for the depopulation commands
      ata: libata-core: Quirk INTEL SSDSC2KB480G8 max_sectors
      PCI: dw-rockchip: Clear stale link down interrupt before unmasking it

Nikolaos Gkarlis (2):
      RDMA/nldev: Reply to RDMA_NLDEV_CMD_PORT_GET with its own command
      RDMA/nldev: Reply to RDMA_NLDEV_CMD_STAT_DEL with its own command

Nilesh Javali (1):
      scsi: qla2xxx: Take the port from ISP control/status

Nils Büchner (1):
      pmdomain: mediatek: mt8183: Fix silent audio from premature sync_state

Ojaswin Mujoo (1):
      ext4: return -EINVAL on hole in ext4_convert_unwritten_extents_atomic()

Oleksandr Natalenko (1):
      mm/swapfile: really fix integer overflow in swap_show() and swapon()

Oliver F. Brown (1):
      phy: freescale: phy-fsl-imx8-mipi-dphy: Fix hs_zero underflow

Oliver Hartkopp (8):
      can: isotp: use a private mutex instead of lock_sock()
      can: isotp: always start the rx timeout in ISOTP_WAIT_DATA state
      can: raw: use a private mutex instead of lock_sock()
      can: bcm: copy the CAN frames outside of lock_sock()
      can: bcm: use a private mutex instead of lock_sock()
      can: isotp: reject socket options while a transfer is active
      can: proc: remove pointers from CAN specific proc output
      can: bcm: do not remove the procfs entry in bcm_notify()

Omar Ramadan (6):
      amt: stop receiving before amt_dev_stop() tears down its state
      amt: fix use-after-free when a Membership Update re-arms a freed tunnel
      amt: reject a gateway Query or Data from 0.0.0.0 before a relay is learned
      amt: require an exact IPv4-sized IFLA_AMT_{LOCAL,DISCOVERY}_IP
      amt: make pre-query report drops visible
      amt: create relay tunnels only from authenticated Updates

Orgad Shaneh (1):
      mtd: cfi_cmdset_0002: also clamp the write buffer of an x16 part strapped to x8

Ovidiu Bunea (1):
      drm/amd/display: Add support for more PSP footer sizes

Pablo Neira Ayuso (2):
      netfilter: nf_conntrack_reasm: Implement limits on extension header parsing
      netfilter: nf_conntrack_reasm: do not set transport header to fragment header

Pan Chuang (1):
      usb: gadget: Remove redundant dev_err()

Pankaj Raghav (1):
      ext4: set awu_max_opt to awu_max

Patrick Delaunay (1):
      cpuidle: psci: Skip SET_SUSPEND_MODE when OSI is unsupported

Paul Cercueil (2):
      pinctrl: ingenic: Swap ID_X1600 and ID_X1830
      ARM: dts: samsung: exynos4210-*: Fix Bluetooth nodes

Paul Moses (2):
      perf record: Skip affinity for per-thread mmap buffers
      tcp: Skip congestion control updates for the same instance

Paulneja (1):
      wifi: nxpwifi: bound the pairwise-cipher OUI walk to the IE length

Peder Bergan (1):
      rust: bindgen: Preserve sched_statistics alignment

Pengfei Li (1):
      tracing: Wait for marker writers when copy_trace_marker is cleared

Pengfei Zhang (1):
      workqueue: Fix stall on pending pwq with no inactive work items

Pengpeng Hou (5):
      drm/stm: select REGMAP_MMIO
      hwmon: (xdp710) export the OF module alias
      hwmon: (vexpress) use IS_ENABLED() for CONFIG_REGULATOR_VEXPRESS
      hwmon: (lan966x) Select the MMIO regmap backend
      hwmon: (ltq-cputemp) depend on HWMON=y

Perry Yuan (4):
      drm/amdgpu: keep PTL disable requests across GPU reset and resume
      drm/amdkfd: fix units when unmapping a PROT_NONE VMA from GPUs
      drm/amdkfd: test copy_from_user() directly in kfd_criu_restore_svm()
      drm/amdkfd: Fix leaked PTL disable request on process exit

Peter Zijlstra (3):
      perf: Fix perf_remove_from_context() event scheduling
      perf/core: Cancel hrtimer on perf_pmu_unregister()
      perf/core: Fix perf_pmu_register() sysfs race

Petr Kracík (1):
      usb: cdc-acm: Restore CAP_BRK functionality to CH9102

Petr Oros (2):
      ice: fix DPLL registration on boards without the SMA clock mux
      ice: skip the SW pin description on boards with generic DPLL pins

Petr Vaganov (2):
      mac802154: fix uninit-value in ieee802154_header_create()
      selinux: fix uninit-value in selinux_socket_connect_helper()

Phat Dinh (1):
      perf/core: Fix UAF from remove_on_exec with perf_event_open()

Philipp Stanner (4):
      dma-buf/dma-fence: Prevent misordering for error checks
      dma-buf: dma-fence: Fix timestamp misordering
      drm/amdgpu: Fix timestamp misordering
      drm/sched: Prevent overwrite of non-existing timestamp

Pierpaolo Iannelli (1):
      net: dpaa2-eth: recycle the UMEM frame on XDP_PASS in zero-copy

Pierre-Eric Pelloux-Prayer (2):
      drm/amdgpu: fix NULL deref in error path
      drm/amdgpu: use a single clear entity on some chips

Piotr Piórkowski (2):
      drm/xe/guc: Don't send the multi-queue disable KLV to the media GT
      drm/xe/guc: Reset TLB invalidation state in submit fini

Piyus Kedia (2):
      Bluetooth: L2CAP: clear the SDU before the receive callback
      can: j1939: do not pass a NULL skb to the socket layer

Platon Miller (1):
      nvme-pci: merge duplicate 1d97:2263 entries in nvme_id_table

Pooyan Azad (1):
      Input: raydium_i2c_ts - validate report parameters

Praneeth Balasubramanian (1):
      hwmon: (it87) Lock the device while reading the temperature sensor type

Prasanna Kumar T S M (1):
      EDAC/versalnet: Fix device_register() error handling in init_one_mc()

Praveen Talari (1):
      spi: qcom-geni: Add shutdown callback to quiesce hardware on reboot

Prike Liang (1):
      drm/amdgpu/mes: keep the RS64 context slot bitmaps across MES re-init

Priya Hosur (1):
      drm/amd/pm: restore the forced performance level after a reset

Priyanka Mani (1):
      usb: gadget: uvc: fix dwFrameInterval array leak on frame removal

Przemek Kitszel (1):
      ice: lock VF config while changing its MSI-X vector count

Pufan Jin (1):
      drm/nouveau/intr: do not unmask hardware interrupts while unarmed

Qihang (1):
      virtiofs: fix lost wakeup on a full virtqueue

Qiliang Yuan (2):
      ext4: fix shrinker scan budget accounting in ext4_es_scan()
      jbd2: fix shrinker scan budget accounting in jbd2_journal_shrink_scan()

Qing Wang (1):
      perf/core: Preserve parent lost counts in inherited group reads

Ramesh Shanmugasundaram (2):
      i2c: riic: Fix the bus busy poll timeout units
      i2c: riic: Wait for bus free after bus recovery

Riana Tauro (1):
      drm/xe/ras: Treat non-fatal PCIe errors as recovered

Ricardo Ribalda (1):
      media: videobuf2: publish buffers in bufs_bitmap under mmap_lock

Richard Cheng (1):
      cxl/port: Fix endpoint RAS error unmasking

Richard Fitzgerald (2):
      ASoC: cs35l56: Only write ASP1TXn registers when widget is powered-up
      ASoC: cs35l56: Fix unwanted writes to ASP config registers

Ridong Chen (1):
      sched/isolation: Publish new HK_TYPE_DOMAIN cpumask under cpuset_mutex

Risto Pajula (1):
      drm/nouveau/fifo: use global nonstall event on legacy FIFO

Roman Gushchin (1):
      6lowpan: fix netdev_priv() type confusion in lowpan_event()

Roman Vivchar (1):
      drm/mediatek: mtk_dsi: do not enable HS clock in pre-enable for LPM panels

Rongguang Wei (1):
      tun: keep the socket filter on the device

Rosen Penev (8):
      gpio: mvebu: use a raw-locked regmap on Armada 7K/8K too
      gpio: mvebu: fix Armada XP per-CPU mask register save/restore
      gpio: mvebu: restore suspend-time irq masks under gc->lock
      gpio: mvebu: don't re-mask irqs unmasked during early resume
      gpio: mvebu: don't request the PWM GPIO under a spinlock
      gpio: mvebu: report the PWM line's own enable bit
      hwmon: (it87) Clamp limit values before converting them
      hwmon: (it87) Fix the pwm4 to pwm6 automatic fan control attributes

Rui Cao (1):
      power: supply: mt6360_charger: Set the input voltage limit in CHG_CTRL6

Rui Qi (1):
      arm64: module: Use text-poke for late PLT/veneer emission

Ruide Cao (3):
      ipv6: udp: revalidate flowlabel after ancillary data
      ipv6: raw: revalidate flowlabel after ancillary data
      l2tp: revalidate IPv6 flowlabel after ancillary data

Ruijing Dong (1):
      drm/amdgpu: keep the commit padding when re-emitting submissions

Runyu Xiao (1):
      memory: fsl_ifc: guard optional NAND IRQ cleanup

Ryan Brue (3):
      drm/imagination: Fix the value of ROGUE_COMPUTE_FLAG_PREVENT_ALL_OVERLAP
      usb: mtu3: don't run gadget completion callbacks with interrupts disabled
      pmdomain: mediatek: Don't power cycle domains on probe deferral

SJ Park (4):
      mm/internal: define mmdrop_async() out of CONFIG_MMU guard
      mm/damon/core: cleanup damos->walk_completed in damos_walk_cancel()
      mm/damon/core: make kdamond freezable
      mm/damon/core: do not update stat for core filter rejecting region

Saad Anjum (1):
      pinctrl: mediatek: common-v2: Fix of_iomap() error check

Samarth Narang (1):
      mmc: sh_mmcif: unmap DMA buffers only after the transfer has stopped

Sandeep Haemoon (1):
      net: ethernet: mtk_eth_soc: reset dma_addr for every RX

Sanman Pradhan (1):
      nvmem: sprd: fix out-of-bounds read in sprd_efuse_read()

Saravanan Vajravel (1):
      RDMA/bnxt_re: Drop RCFW completions for cookies with no outstanding command

Sasha Levin (2):
      selftests/powerpc: override EMIT_TESTS instead of the emit_tests rule
      memory: fsl_ifc: Do not dereference the unset global pointer in probe

Sean Christopherson (1):
      KVM: x86/mmu: Reload MMU on *every* page pre-fault attempt/iteration

Sean Rhodes (1):
      mmc: rtsx_usb_sdmmc: allow legacy SD init after CMD8 timeout

Seifelden Abdelmonem (1):
      media: amd: isp4: return capture buffers with V4L2_FIELD_NONE

Selvarasu Ganesan (1):
      phy: exynos5-usbdrd: Use dynamic phy_cfg size to prevent OOB access

Selvin Xavier (7):
      RDMA/bnxt_re: Clear stale RCFW resp pointer when wait ends
      RDMA/bnxt_re: Honor a completion that races with a wait timeout
      RDMA/bnxt_re: Do not treat CQ error notification as a command completion
      RDMA/bnxt_re: Reset cqe pointer each poll_cq iteration
      RDMA/bnxt_re: Remove shared page mmap entry on alloc_ucontext failure
      RDMA/bnxt_re: Bound FRMR page list by max_num_sg
      RDMA/uverbs: Zero the QP attrs in ib_uverbs_query_qp

Sergei Nizovtsev (1):
      bpf, lsm: Mark backing_file_alloc/free LSM hooks as untrusted

Sergio Melas (1):
      Documentation: hwmon: (yogafan) Update model reference table and contributors

Serhat Kumral (1):
      RDMA/mthca: Fix off-by-one in mthca_map_user_db()

Seyediman Seyedarab (1):
      ALSA: usb-audio: Add QUIRK_FLAG_GET_SAMPLE_RATE for Razer Kiyo X

Shakeel Butt (4):
      cgroup/freezer: test the freeze trap bit under siglock
      cgroup/freezer: check own tasks and descendants for the frozen state
      cgroup: don't lose a task in css_task_iter when a migration fails
      memcg: free the private ID of a memcg that never comes online

Shao Mingyin (3):
      ublk: validate all parameters for zoned devices
      nvme-fc: initialize I/O queues added during reconnect
      nvme: bound the reservation report retry loop

Shay Drory (3):
      RDMA/mlx5: Add missing error flow in mlx5_ib_set_vport_rep
      net/mlx5: IFC, enlarge active_port field to support 8 port LAG
      net/mlx5e: rep, Fix races between devcom PAIR event and uplink close

Shenghao Ding (1):
      ASoC: tas2781: Fix wrong config count used in fw header parsing

Shirong Zhao (2):
      hwmon: (tmp513) avoid divide by zero from rounded-down current LSB
      hwmon: (emc2305) fix division by zero for a small tach reading

Shiva kumar Martalu Gachanti (1):
      usb: core: quirks: add quirks for Kinesis Advantage keyboard and hub

Shiwu Zhang (1):
      drm/amdgpu: retire rb settings from gfx v12.1.0

Shuai Zhang (1):
      Bluetooth: hci_qca: Don't use the serdev port after a failed reopen

Shubhrajyoti Datta (2):
      EDAC/versalnet: Use designated initializer for rpmsg_channel_info
      EDAC/versalnet: Fix use-after-free in remove_one_mc()

Shukai Ni (1):
      tee: fix page count in register_shm_helper() error path

Shunsuke Nagashima (1):
      wifi: ath10k: fix status of bundled mgmt tx completions

Siddharth Chintamaneni (1):
      af_unix: Fix scm_stat.nr_fds leak in unix_dgram_disconnected().

Simon Schippers (2):
      veth: wake a stopped peer txq beyond real_num_tx_queues
      veth: wake the peer txq when deleting NAPI

Sinan Turunc (2):
      ALSA: usx2y: Count completions apart from the URB array length
      ALSA: usx2y: Account for every period a URB completes

Somesh Dey (1):
      spi: geni-qcom: Fix sub-byte transfer packing and length calculation

Sreeraj S Kurup (4):
      ALSA: compress: Set metadata_set only after successful callback
      nvmet: clean up DH group state on initialization failure
      nvmet: reject invalid write-protect feature values
      ALSA: memalloc: Fix DMA allocation retry cleanup

Stanley Jhu (3):
      scsi: ufs: ufs-pci: Check hba->vops in system PM callbacks
      scsi: rpmb: core: Guard frame requests and teardown with mutex
      scsi: ufs: rpmb: Drop the unregistered ufs_rpmb bus

Stefan Ghetu (1):
      nvmem: imx-ocotp-scu: assign nvmem_cell_info::raw_len

Stefan Metzmacher (28):
      smb: client: pass server to smbd_get_parameters()
      smb: client: pass server to smbd_register_mr()
      smb: client: return the real error from smbd_get_connection()
      smb: client: use a counter for the nonce of encrypted messages
      smb: client: change server->smbd_conn only under server->srv_lock
      smb: client: don't use server->smbd_conn without a reference or lock
      smb: client: don't use zero RDMA limits without a connection
      smb: smbdirect: add smbdirect_socket_get() and smbdirect_socket_put()
      smb: smbdirect: handle errors from smbdirect_iter_to_sgt()
      smb: smbdirect: give back the send credit if waiting for a recv credit fails
      smb: smbdirect: introduce smbdirect_connection_invalidate_rkey() and its logic
      smb: smbdirect: use separate cqes for MR registration and invalidation
      smb: smbdirect: use the socket argument in __SMBDIRECT_CHECK_STATUS_WARN()
      smb: smbdirect: wake up the credit waiters after a failed send
      smb: smbdirect: don't accept new connections on a listener being torn down
      smb: smbdirect: don't deregister an MR before its registration completed
      smb: smbdirect: don't expose DMA addresses as iova of our MRs
      smb: smbdirect: give back granted receive credits if a send fails
      smb: smbdirect: don't warn if a teardown races with the connection setup
      smb: smbdirect: don't register MRs on a torn-down connection
      smb: smbdirect: don't post sends on a torn-down connection
      smb: smbdirect: don't post a partial PDU after a send error
      smb: smbdirect: don't let INIT_[DELAYED_]WORK() undo a disable from the teardown
      smb: smbdirect: don't let MR work requests miss the QP drain
      smb: smbdirect: don't let the connection setup overwrite a teardown status
      smb: smbdirect: don't warn about a status changed by a concurrent teardown
      smb: smbdirect: set the listen backlog before calling rdma_listen()
      smb: smbdirect: don't let concurrent teardowns move the status backwards

Stephen Howell (1):
      i2c: rtl9300: set sda_num before registering adapters

Stephen Smalley (2):
      selinux: do not include the creator sid as part of the superblock context comparison
      selinux: check FILE__MAP when rechecking remapped backing files

Sun Yuechi (1):
      PCI: Ignore Immediate Readiness on Samsung PM9D3a NVMe

Sung Byeongchan (1):
      safesetid: use real GID for GID policy lookup

Sungwoo Kim (1):
      ALSA: hda/realtek: Fix incorrect fixup definitions in alc269

Suraj Kandpal (2):
      drm/i915/backlight: Convert GOP PWM level to nits for VESA luminance
      drm/i915/pps: Reject eDP ports whose PPS is already in use

Suresh Guttula (2):
      drm/amdgpu: bypass IMU ucode loading for GC 11 APU
      drm/amd/amdgpu: Enable IMU_I/DRAM FW_LOAD CMD

Suyuan Wang (4):
      i2c: sh_mobile: Disable runtime PM on probe failure
      drm/imagination: Destroy the common FW object when HWRT data setup fails
      drm/imagination: Don't truncate the layer count in max_rts
      thunderbolt: Keep the USB4 port when component_add() fails

Sven Eckelmann (1):
      batman-adv: clear skbuff timestamp on send

TAKANO Mitsuhiro (1):
      perf vendor events arm64 AmpereOneX: Deprecate BPU_FLUSH_MEM_FAULT

Takashi Iwai (7):
      ASoC: tas2781: Avoid possible zero-division
      ALSA: usb-audio: Fix missing 64bit conversions for 64 channel enhancement
      ALSA: pcm: Reject hw_params with buffer size changes while mmapped
      ALSA: pcm: Prohibit linking from/to OSS substream
      ALSA: pcm: Prohibit buffer (re-)allocation/free during mmap
      ALSA: pcm: Avoid forcibly changing to OPEN state at hw_params errors
      ALSA: core: seq: Fix race at SNDRV_SEQ_IOCTL_SET_QUEUE_TIMER ioctl

Tal Zussman (5):
      ext4: complete dropbehind writeback in task context
      ext4: reject atomic writes on inodes that can't do direct I/O
      ext4: never fall back to buffered I/O for atomic direct writes
      ext4: don't advertise atomic writes for DAX inodes
      fuse: convert fuse_add_dirent_to_cache() to use folios

Tanmay Jagdale (1):
      i2c: octeon: Fix infinite loop in clock divisor calculation

Tao Cui (1):
      sched/core: Pass ENQUEUE_RQ_SELECTED on initial enqueue

Tao Zou (1):
      scsi: target: tcmu: Fix inode use-after-free in global data block pool

Tariq Toukan (2):
      net/mlx5e: RX, Drop ICOSQ padding NOPs on UMR allocation failure
      net/mlx5e: Fix channel stall after NAPI moves to another CPU

Tejun Heo (1):
      workqueue: Fix drain_workqueue() missing work items chained across pwqs

ThangNN99 (1):
      ext4: avoid buffer/folio lock inversion in __ext4_get_inode_loc()

Thomas Fourier (1):
      memstick: ms_block: fix double free in msb_ftl_initialize() error path

Thomas Hellström (2):
      drm/ttm: Destroy the ttm_tt in ttm_bo_move_null() when it's no longer needed
      drm/xe/vf: Free preempt fences on rebind worker retry

Thomas Touhey (1):
      usb: storage: add quirks for CASIO calculators

Thomas Weißschuh (1):
      x86/rust: avoid duplication of RETPOLINE_RUSTFLAGS in recursive kbuild

Thomas Zimmermann (1):
      drm/ast: Add an option to disable Write-Combine

Thorsten Blum (1):
      thermal: sysfs: Fix indentation in create_s32_tzp_attr()

Tian Xuechen (1):
      gpio: mxs: Fix potential stale handler on probe failure

Todd Freed (7):
      ipv6: icmpv6: don't quote decrypted payload in icmpv6 errors
      ipv6: don't send redirects for decrypted skbs
      ipv4: icmp: don't quote decrypted payload in icmp errors
      psp: don't encapsulate ipv6 packets with extension headers
      net/mlx5e: psp: tso: replace only the length in checksum seed
      net/mlx5e: ring the tx doorbell when an accel offload drops a packet
      net: don't fragment decrypted skbs

Tomasz Figa (2):
      media: videobuf2: Attach deduplicated DMA-buf using maximum plane length
      media: videobuf2: Fix dma_buf reference leak on __prepare_dmabuf() error path

Tomasz Lis (1):
      drm/xe: Delay preempt fence retries during VF migration recovery

Tomeu Vizoso (1):
      accel/rocket: Fix up sched array handling on open and close

Tomás Senart (1):
      io_uring/net: recheck buffer exhaustion after bundled receives

Triet Hoang (2):
      accel/rocket: Check allocations before use
      accel/rocket: Keep scheduler allocation in rocket_file_priv

Tristan Madani (3):
      wifi: brcmfmac: zero-pad SDIO write to 4-byte boundary
      wifi: nxpwifi: validate command response size against buffer length
      wifi: nxpwifi: validate ext_scan buf_size against event buffer length

Tung Nguyen (3):
      tipc: fix memory leak on error path in tipc_mcast_xmit()
      tipc: reject implicit connection using service-range sent from connection-oriented socket
      tipc: reject SYN sent from a connection-oriented socket to a datagram server

Tvrtko Ursulin (3):
      drm/etnaviv: Release context id on failure
      drm/etnaviv: Check drm_sched_entity_init() return value
      drm/msm: Check drm_sched_entity_init() return value

Tyler Baker (1):
      tee: shm: sync DMA memory for the device before it is lent

Tzung-Bi Shih (2):
      Bluetooth: btrtl: Return -ENOMEM if bt_skb_alloc() fails
      Bluetooth: btrtl: Propagate errors if btrtl_vendor_read_reg16() fails

Uladzislau Rezki (Sony) (1):
      mm/vmalloc: use dedicated unbound workqueues for vmap drain

Umesh Nerlige Ramappa (7):
      drm/i915/guc: Use a delayed wakeref put in guc_engine_busyness()
      drm/i915/pmu: Use a delayed wakeref put in get_rc6()
      drm/i915/guc: Range check GuC-provided engine class and instance
      drm/i915/guc: Reject unsolicited deregister-done G2H
      drm/xe/oa: Ignore a HW tail pointer outside the OA buffer
      drm/xe/oa: Use the drm device address_space for the OA stream fd
      drm/xe: Reject vm_ops->access on BO mappings of an unplugged device

Uri Dar (1):
      net/mlx5: Enter error state on surprise removal

Usama Arif (2):
      perf/core: Don't let BPF programs read an uninitialized sample address
      perf/core: Fix perf_sample_data reuse across software events

Uwe Kleine-König (The Capable Hub) (1):
      can: flexcan: Fix probing for m68k/coldfire

Valerii Sokolov (2):
      media: intel/ipu6: move busy check to ipu6_isys_vidioc_s_fmt_vid_cap()
      media: intel/ipu6: clamp crop top offset in ipu6_isys_csi2_set_sel()

Valerio Setti (2):
      ASoC: meson: aiu-fifo: prevent sleeping when spinlock is held
      ASoC: meson: gx-formatter: change stream lock from mutex to spinlock

Viktor Korsnes (2):
      wifi: nxpwifi: fix hex parsing in nxpwifi_parse_cal_cfg()
      wifi: nxpwifi: add missing header to HOST_CMD_CFG_DATA

Vinayak Katoch (1):
      misc: fastrpc: fix NULL rpdev dereference when session alloc fails

Vincent Donnefort (5):
      tracing: Mark TRACE_SYSTEM_STRING as __maybe_unused
      ring-buffer: Add missing cnt increment for remote ring buffers
      ring-buffer: Use irqsave for the reader lock in ring_buffer_poll_remote
      ring-buffer: Avoid reader_lock deadlock during panic
      ring-buffer: Let the reader spin on head page update

Vincent Jardin (1):
      ipv6: check the scope of the best source address candidate in a VRF

Vincent Larkin (1):
      ALSA: usb-audio: Add quirk flags for NexiGo HelloCam Lite webcam

Vishal Gupta (1):
      wifi: nxpwifi: fix race on scan_processing in nxpwifi_scan_networks()

Vitor Soares (1):
      wifi: brcmfmac: skip bus_reset cancel when the work was never initialized

Wajeeh Atrash (1):
      net: ena: set admin device pointer before queue allocations

Walter Weber (1):
      ALSA: usb-audio: Fix Scarlett 8i6 Gen 1 router source numbering

Wang Guangke (1):
      mm/damon/stat: avoid overflow in estimated_memory_bandwidth calculation

Wang Haoran (1):
      IB/usnic: fix wild pointer dereference in usnic_ib_qp_grp_dump_rows()

Wang Zhan (2):
      net: sysfs: factor out link settings read
      net: sysfs: use ops lock for speed and duplex

Weibin Liu (1):
      scsi: mpt3sas: Validate data_out size before SMP link-reset check

Weidong Wang (2):
      scsi: libfc: Fix rport kref leak in fc_rport_enter_ready()
      net/rds: tcp: bound the memory held for an incoming message

Weihong Guan (6):
      Bluetooth: hci_sync: Set random address on the set's handle
      Bluetooth: hci_sync: Remove an advertising set by its handle
      Bluetooth: hci_core: Add hci_free_adv_instance()
      Bluetooth: hci_event: Find the owner of a terminated adv set
      Bluetooth: hci_sync: Drop the command's sk reference
      USB: cdc-acm: Add MISSING_CAP_BRK quirk for the CH347F

Weiming Shi (1):
      perf: Robustify perf_ctx_{dis,en}able() vs EVENT_FLAGS

Weiqin Zhu (1):
      usb: core: quirks: Skip device qualifier for BEITONG BTP-PG01A

Wenbo Sun (2):
      net: dcb: flush rewrite table on device unregister
      team: validate the length of U32 and S32 option data

Wentao Liang (2):
      net/x25: release the route on a nonblocking connect
      Input: pinephone-keyboard - fix firmware node reference leak

Wenwu Hou (1):
      tracing/hwlat: Do the latency calculations in nanoseconds

William A. Kennington III (1):
      hwmon: (pmbus/max34440): Do not treat ASCII MFR_REVISION as MAX34451ETNA6+

Xiang Mei (3):
      udp: unlink GSO segments before per-segment receive
      wifi: cfg80211: don't parse the SNAP header of a too-short A-MSDU subframe
      wifi: nl80211: reject ADD_LINK for an already valid link ID

Xiangwu Lai (1):
      scsi: ufs: ufs-sprd: Fix vdd-mphy regulator leak on probe failure and remove

Xiaogang Chen (2):
      drm/amdkfd: Fix a race issue at svm_migrate_copy_to_ram() error path
      drm/amdkfd: Swap order of svm_range_dma_unmap_dev and migrate_vma_finalize

Xiaolei Wang (2):
      drm/v3d: Fix double free of query arrays on parse failure
      mmc: core: use GFP_NOIO for SD cache flush buffers

Xin Long (1):
      sctp: validate SACK pull length against chunk length, not skb length

Xinsheng Zhu (1):
      usb: gadget: f_ncm: prevent double-free of OS descriptor table

Xu Rao (1):
      usb: gadget: f_printer: Fix fsync waiting for active transfers

Xuanqiang Luo (1):
      mac802154: avoid extra skb references in RX queues

Yadong Qi (1):
      arm64: fixmap: fix missing break-before-make in __set_fixmap()

YanXin Li (1):
      erofs: validate fsoffset alignment and fix metadata reads

Yaohan Li (3):
      scsi: ufs: core: Disable exception work before removing hwmon
      drm/amdkfd: invalidate destroyed events and track all active waiters
      usb: gadget: u_audio: call period elapsed under the stream lock

Yehyeong Lee (1):
      usb: gadget: f_tcm: put the overlapped command's request back on ep_cmd

Yichong Chen (6):
      ext4: clear journal restart indication after inserting extent
      ext4: don't clobber the migration error in ext4_ext_migrate()
      ext4: cap migration extent length at EXT_INIT_MAX_LEN
      ext4: don't free the tmp_inode tree after a partial migration swap
      ext4: drop tmp inode ownership before migration cleanup
      ext4: fix the logical block counter overflow in indirect migration

Yifan Feng (3):
      erofs: keep the current mount options on remount
      ftrace: Reject "!!" in front of a set_ftrace_filter command
      mm/damon/core: do not overwrite wmarks.activated in damos_commit()

Yifan Zhang (2):
      drm/amdgpu: skip PCI slot reset and resume if the device was not prepared
      mac802154: validate pinned interface before beacon transmission

Yifei Sun (1):
      ipv4: keep scanning the leaf when a nexthop object is unusable

Yige Jiang (3):
      drm/exynos: hdmi: put bridge reference on probe failure
      drm/mediatek: Keep the mutex node reference across deferred binds
      pmdomain: imx: gpcv2: Take a reference to each PGC node

Yingjie Wang (1):
      usb: gadget: midi2: copy configfs strings for live functions

Youssef Samir (1):
      accel/qaic: Harden checks in BO execute and wait IOCTLs

Yu Zhang (3):
      usb: gadget: f_hid: avoid copy_from_user() under get_report_spinlock
      usb: gadget: f_printer: fix pnp_string use-after-free on reconfigure
      thermal: sysfs: take the zone lock in the tzp attribute handlers

YuanZhe Liu (2):
      gpio: mpsse: return -ENODEV when the USB interface is gone
      wifi: mac80211: handle failure to re-add interface on address change

Yuanfu Xie (1):
      watchdog: imx2_wdt: request the pretimeout IRQ with the clock enabled

Yuho Choi (2):
      nvme-pci: shut down the controller if disabling the HMB fails on suspend
      pmdomain: renesas: rcar-sysc: Fix CPG/MSTP node reference leak

Yuwei Chen (1):
      pmdomain: samsung: fix device node leak in exynos_pd_probe()

Zakaria Belkadi (1):
      scsi: target: core: Reject emulated data-in commands with a data-out buffer

Zhan Xusheng (3):
      ext4: fix readdir position truncation on 32-bit kernels
      mm/slab: don't queue the page cache work under krcp->lock
      mm/slab: restore the rcutree. prefix of the kvfree_rcu parameters

Zhang Heng (1):
      ALSA: hda/realtek: Fix mute LEDs on ThinkPad X1 Carbon 6th

Zhang Jiao (1):
      parisc: fix incorrect resource flags assignment in eisa_probe()

Zhang Yi (2):
      ext4: fix extent status cache clearing when truncating inline data
      ext4: add inode to orphan list before extent conversion

ZhangGuoDong (2):
      smb: client: fix little-endian values in diagnostic messages
      smb: client: fix file name conversion on big-endian systems

Zhao Li (8):
      Bluetooth: MGMT: Retain the selected legacy advertising schedule ID
      wifi: mac80211: parse wrapper TPE elements without an extension offset
      wifi: nxpwifi: cancel channel switch work on teardown
      wifi: nxpwifi: stop AP TX after preparing channel switch
      wifi: nxpwifi: own beacon data used by channel switch work
      wifi: nxpwifi: stop AP when delayed channel switch fails
      Bluetooth: hci_serdev: serialize flush with transmit work
      Bluetooth: hci_serdev: stop write_work before closing the port

ZhaoJinming (1):
      Bluetooth: hci_serdev: Fix use-after-free in hci_uart_unregister_device()

Zhengping Zhang (1):
      nvmem: airoha-smc-efuses: Fix the SMC function ID for eFuse read

Zhenwen Liang (5):
      tracing: Order var_set against the variable value in tracing_map
      KEYS: encrypted: Wait for RCU callbacks before module unload
      KEYS: trusted: Wait for RCU callbacks before module unload
      nvme-tcp: avoid overflow in the R2T length check
      smb: client: use clear_and_wake_up_bit() for the inode flag bits

Zhigang Luo (1):
      drm/amdgpu: align the sysvm GART start to 8GB

Zhiguo Niu (1):
      erofs: print error code in erofs_err() of erofs_readdir

Zhikai Zhai (1):
      drm/amd/display: Power up eDP when detect link

Zhiqi Zhang (1):
      cgroup: Preserve sign for fractional input

Zhu Ling (4):
      can: netlink: fix CAN XL PWM attribute sizing
      can: netlink: fix IFLA_CAN_BITRATE_MAX attribute sizing
      can: netlink: fix static FD-NON-ISO mode validation
      mmc: core: Mark the end of a truncated scatterlist

Zhu Lingshan (1):
      drm/amdkfd: don't give a GPU access to SVM ranges when no VM

Ziheng Wei (1):
      firewire: core: defer old_rom assignment until kmemdup() succeeds

Zinan Zhou (1):
      drm/meson: constrain the DW-HDMI regmap range

Ziyang Guo (1):
      selinux: recheck backing files on remap_file_pages()

Zxyan Zhu (1):
      net: stmmac: remove STMMAC_DOWN

chong li (1):
      drm/amdgpu: post the ASIC after the reset done at init time

guohongyu (1):
      wifi: nxpwifi: validate tid in the RX reorder-table lookup

guolingxing (9):
      ext4: report unwritten extent conversion failures as writeback errors
      jbd2: check return value of blkdev_issue_flush() when checkpointing
      ext4: fix folio reference leak in mpage_submit_partial_folio()
      ext4: record writeback error when discarding pages on failed delalloc
      ext4: fix buffer_head leak in ext4_ind_map_blocks() error path
      ext4: check return value of blkdev_issue_flush() when initializing inode tables
      ext4: check return value of blkdev_issue_flush() when starting a fast commit
      jbd2: check return value of blkdev_issue_flush() when committing
      jbd2: check return value of blkdev_issue_flush() for async commits

koraynilay (3):
      ksmbd: fix timestamp corruption on special values
      ksmbd: set create_time to btime in ksmbd_vfs_fill_dentry_attrs()
      ksmbd: fix negative timestamps being saved to disk

lty (4):
      ext4: propagate errors from fast commit create replay
      ext4: propagate errors from fast commit bitmap rebuild
      ext4: propagate errors from fast commit i_blocks replay
      ext4: propagate errors from fast commit block cleanup

shuo chen (1):
      ext4: fix WARNING in ext4_journalled_invalidate_folio

wangqing (1):
      perf/core: Drop css refcount on perf_cgroup_ensure_storage() failure

zhangchujun (1):
      efivarfs: fix off-by-one in efivar_validate() variable name matching

Štěpán Dalecký (1):
      phy: marvell: a3700-comphy: Guard missing polarity argument

