Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133112;
	b=mQA3bNhgtS0Lv5W5Y0ZQaTMurnebHaHBAh2VvAyHQR0+hTrPxqpwY8wVkvbOLGyb2qQh
	 q1y0iu+ezOVP0gvzw1dUO+7z3Yw+zDmPW5ef77vO+/BzyiLJdjBr3OpQ6I+RGSgve4tid
	 bcCn/uZfyiNhOON0q4GMZYfhkvO5jp3Nwu+YdcFM2d7tbrHCFNFZxfhnNLStqA7V7oLx6
	 WDWmuj4nrYM4spbmOlrdxHeMPZUUwuLjcss57ESniY2CRBBMjdTIyz7YYKj9dw2LZtEm6
	 ywXlx1GgH5D3jCPp9QRfWt/NQg1pmgT83TVFqr553ADsdpsnUU3FLJabXNP7aohfYFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=c1xbJZMDrKkTtOtLVsnH1N2rDPLg8A1T+6n9SaaWoe8=;
	b=luZudy6nwqSEpEAhipZd1upOYjs+oIAE1z118QiGtQbvWAqZkasAi4J+MijAccvnPq2c
	 cn6fDvNPGJh23Qneo4lnY5Gr9K3a70fBI3//XZshRdSBxQX+AkgYasTPnihbn8r6gnaoS
	 90bratBPyzxzVbwC2kp/+VlPeh4R2L2ouCozllW1LQzRSy7viA14DQ+wRoCZDN/+E/A5q
	 AGReCLLs4deaiXQZp7jU0wNo5/+iaVFg5dWheeHGCpzm+rkv0SFan247kXlLQYt/umso7
	 f0gsQJxPud5UPTBYCQlIFizzOz8h2da/cwekD9tQ/T9PwUE/6mXmSnvRlGB3sRZmOPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BIfZbs1m;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5FA5606A329
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 13:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5FA5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BIfZbs1m
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a2761c69fbso19821359c88.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 05:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796133111; x=1796737911; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=c1xbJZMDrKkTtOtLVsnH1N2rDPLg8A1T+6n9SaaWoe8=;
        b=BIfZbs1mvXAxPWqCPp7zHrQryChnHqpmXe7Z+qwQqyzJn7typrkYckspDTNsAOg1Hl
         Ndrb+KtYb7giYBl84xLUqtu866zrMU5bvvEI6OAvEQhJrpZ8gWf1/n4NGV2mDC1oMwRn
         F5Jk51A53LZmghmbI5IgHRGY+9uUtQItlfXaUSvOCXfQHV14U9zM4zw87FAIfU45km3P
         4fgwR2vuYHsjobg5oha853VBHTuAPTObyQPGt2aWqhA4JinvMV+goQGcR3RV8qAtUw/x
         C3JEjem/P1+3GsWm+WcGTou67UppupnwhttTaicUMJdYp0KKTlDIfhBYM0jF/VLGKy99
         PqOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133111; x=1796737911;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=c1xbJZMDrKkTtOtLVsnH1N2rDPLg8A1T+6n9SaaWoe8=;
        b=rXYI73lyJWgpHHcUyidxYiMwUefUQE0knlyKol3FBYfs9DNTLJsT5PlRW0VHGDOtqq
         e8E5XU/KHuyqG2uSgW6Wq9BOw1I4s25+/etJz2NCL+xTB3CNUt/tK00WKn6h3P6kLsZE
         7E6FCqQQDpI8AZETmRALHzj2CBOPLBX3iVm1/s7nwJz8E1L+dUsvPdlTKPgtnMp2aJNU
         rh8eHs8BmwIkub+pjeuWi73JK0s+rFS86BQOSiKyAvmG17sSOW6vdW0jmcQ0rkMST4FL
         nNCZWl6vqX7v0lU0Wx1RDVuBUbNXEn6hS7pqvbrOXWpqNRAmuogf7lsGtR1af78BOhhJ
         rf2g==
X-Gm-Message-State: APuU4Z9yXOzVE74/fsmjVN3hnWCXzYlJy/1G/JnsJOA9a935qR+j0elD
	KVb7cfp0M+vtNvE2mgIde/36u/eGuuE0caPbS+GQO4MfFczvmPf9Qn+0
X-Gm-Gg: AZFdTZfvatLAL0obOn1Z5AZJyJgjpXqp281xWHrzcxuKEld78I44EP6ImyN+2wUqBQC
	qBcJ0kCymOEQCjBXKO7vP+3ihbPYNYFlu7xUrglrDMk8S4TI9jklTjczquN9jXgiSCf5pk6amU9
	Z1WLehVQH84tQp/U91+4HNVs1TriXDaqAdADWh8rmmL3S9JpObEqzrQCrhFN7IV/sWb3Y0/bchZ
	u4akk+S5YinFMTXCwq+9IlLwhf8S2upR8tpAmqB3qyNFW999TFSp3YE8g9PK/kcRSALy3GAHu9F
	WhD4AvBVbCy+RWaPNOqMljIoibLrGWVIKcjXKjUN6+H5ylacZMWJQ27ihyRqa5Pclp8beCeNXHE
	ds50yEYpDYMksevMvB2z241k5o/x8wKRiadQgmFS4EFsZKmDXeDOrqjVyBC/GYzQDqkO6q0HJ6p
	bksnaWY9KMgyF/nVBya1uLAtfyRvqJxHtlNOGgXNGBy+m9pY3vOMpgjDrFpIov8wbySR69XWupI
	ZsFij9p7wWlI7YIjIZN+xPO+uPer51WgZCFr8giX6rzkiOGKaNUq0fIH8RV+XRy0jrvQS19jIDU
	C/hA8lrs3pv+lEPbL/VkIoFJrRSozHtcSvrRzszgn9clXA5UJn7rsmvuAkFWjCi+ob8IfIt3FG5
	cZl2AOHI=
X-Received: by 2002:a05:7300:8188:b0:382:61d0:f375 with SMTP id 5a478bee46e88-3856e63b050mr52865492eec.7.1796133110636;
        Tue, 01 Dec 2026 05:51:50 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm187307359eec.3.2026.12.01.05.51.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:51:50 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Subject: [PATCH v17 0/8] Add initial support for Qualcomm SM7250 SoC
Date: Tue, 01 Dec 2026 13:51:36 +0000
Message-Id: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAOjQDmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDM11FJSSM
 xLz0lN1M1OAAkpGBkZmhkYGhrrFueZGpga6JkZmqYZmyWZJaYYWSkDFBUWpaZkVYJOiY2trAfJ
 n+mdZAAAA
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Petr Vorel <pvorel@suse.cz>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796133099; l=8930;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=YkkCW1K8p0CACmCGdL4Eu6dYEGqjSFdArY3U79kl0uo=;
 b=bZ8Kll/IggIn4y5/cDmgR9zepWUxtvt7p3S8EH/MebhY0O2Dy3jwK4//gFkY3nMIEMKexrW6v
 obnYq+7WLx7C9vPxzQDe3KKZWcxDbgG02BF1kQjwrJvbP+O8SlgiaGe
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

This patchset introduces foundational upstream support for the Qualcomm SM7250
SoC (internally codenamed Lito).

SM7250 is an ARMv8.2-A platform manufactured on a 7nm process, featuring an
octa-core Kryo 475 CPU configuration (1x Prime Cortex-A76, 1x Gold Cortex-A76,
and 6x Silver Cortex-A55) and Adreno 620 GPU.

This patchset is organized as follows:
> Document relevant device tree bindings (SoC ID, Kryo 475 CPUs, SCM, PDC,
RPMh clocks/power domains, GCC and cpufreq hardware).
> Add driver support for SM7250 in socinfo, rpmh-clk, rpmhpd, and GCC.
> Add the base SoC DTSI (sm7250.dtsi) defining the cpus, PSCI,
interrupt controllers, clock providers, power domains, and reserved memory.

>-----------------------------------------------------------------------------<
Merged patches:
dt-bindings: arm: qcom,ids: Add SoC ID for SM7250
soc: qcom: socinfo: Add SM7250 SoC ID
dt-bindings: clock: qcom,rpmhcc: Document RPMHCC compatible
clk: qcom: rpmh: Add SM7250 rpmh clocks
dt-bindings: power: qcom,rpmhpd: Document RPMh power domain for SM7250
pmdomain: qcom: rpmhpd: Add RPMh power domains
dt-bindings: arm: cpus: Document Kryo 475 CPUs
dt-bindings: interrupt-controller: qcom,pdc: Document SM7250 PDC

Pending patches:
dt-bindings: clock: Add SM7250 global clock controller
clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
thermal/qcom/lmh: Switch to match data for SoC CPU-to-node mappings
dt-bindings: thermal: lmh: Document SM7250 LMh
thermal/qcom/lmh: Add support for Qualcomm SM7250
dt-bindings: firmware: qcom,scm: Document SM7250 SCM
dt-bindings: cpufreq: qcom-hw: Document SM7250 cpufreq hardware
arm64: dts: qcom: Add SM7250 devicetree file
>------------------------------------------------------------------------------<

Changelog [v17]:
[PATCH v17 3/8] dt-bindings: clock: Add SM7250 global clock controller
> Move dt-bindings definition to qcom,gcc-sm6350.yaml as per suggestion

https://lore.kernel.org/linux-arm-msm/20261201-sm7250-v16-0-ff2a373e16d3@gmail.com/T/#t
Changelog [v16]:
[PATCH v16 3/8] thermal/qcom/lmh: Switch to match data for SoC CPU-to-node mappings
> Make flags unsigned int
> Wrap the commit message lines to 72 characters
> Rename mapping arrays to cluster_cpu0x_map

Link [v15]: https://lore.kernel.org/linux-arm-msm/20261116-sm7250-v15-0-6acbb232fef8@gmail.com/t/#t
Changelog [v15]:
[PATCH v15 3/8] thermal/qcom/lmh: Switch to match data for SoC CPU-to-node mappings
> Update the patch to fix apply conflicts with Linux 7.4-rc3

Link [v14]: https://lore.kernel.org/linux-arm-msm/20261106-sm7250-v14-0-7d167e993f9c@gmail.com/t/#t
Changelog [v14]:
Fixed various issue found from Sashiko's review, Link: https://sashiko.dev/#/patchset/20261104-master-v13-0-355b65c6f764%40gmail.com

Link [v13]: https://lore.kernel.org/linux-arm-msm/20261104-master-v13-0-355b65c6f764@gmail.com/t/#t
Changelog [v13]:
Fixed various issue found from Sashiko's review, Link: https://sashiko.dev/#/patchset/20261104-master-v12-0-57fbe9eef978%40gmail.com
[PATCH v13 3/8] thermal/qcom/lmh: Switch to match data for SoC CPU-to-node mappings
> Switch to match data mapping instead of hardcoded 4-4 cpu configuration.
[PATCH v13 5/8] thermal/qcom/lmh: Add support for Qualcomm SM7250
> Add 6-2 cpu configuration LMh support for SM7250 SoC.
[PATCH v13 8/8] arm64: dts: qcom: Add SM7250 devicetree file
> Place the nodes in acesending order.

Link [v12]: https://lore.kernel.org/linux-arm-msm/20261104-master-v12-0-57fbe9eef978@gmail.com/T/#t
Changelog [v12]:
[PATCH v12 1/6] dt-bindings: clock: Add SM7250 global clock controller
> Move dt-binding definition to qcom,gcc-sm8250.yaml. The device tree
schema of SM7250 matches with SM8250 for clock-controller node.
[PATCH v12 5/6] dt-bindings: thermal: lmh: Document SM7250 LMh
> Add LMh compatible.
[PATCH v12 6/6] arm64: dts: qcom: Add SM7250 devicetree file
> Remove cluster wise sorting of cpus.
> Add LMh node.

Link [RESEND v11]: https://lore.kernel.org/linux-arm-msm/20261029-master-v11-0-2c29e382162c@gmail.com/T/#t
Link [v11]: https://lore.kernel.org/linux-arm-msm/20261016042432.824-1-sreeshankar0910@gmail.com/T/#t
Changelog [v11]:
[PATCH v11 2/5] clk: qcom: Add Global Clock Controller (GCC) driver
> Drop hw_ctl clock branches
> Populate default values for GDSCs

Link [v10]: https://lore.kernel.org/linux-arm-msm/20261015051926.13752-1-sreeshankar0910@gmail.com/T/#t
Changelog [v10]:
[PATCH v10 2/6] clk: qcom: Add Global Clock Controller (GCC) driver
> Update .halt_check and .ops are per the review.

Link [v9]: https://lore.kernel.org/linux-arm-msm/20260901092447.3028-1-sreeshankar0910@gmail.com/T/#t
Changelog [v9]:
[PATCH v9 04/13]: clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
> Make all clk_init_data instances const across the driver.

Link [v8]: https://lore.kernel.org/linux-arm-msm/20260901070717.20513-1-sreeshankar0910@gmail.com/T/#t
Changelog [v8]:
Same as v7. Resending the full patchset as v8 due to a transmission interruption during v7.

Link [v7]: https://lore.kernel.org/linux-arm-msm/20260901064357.20055-1-sreeshankar0910@gmail.com/T/#t
Changelog [v7]:
[PATCH v7 04/13]: clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
> Fixed missing (struct device *dev) in gcc_sm7250_clk_regs_configure

Link [v6]: https://lore.kernel.org/linux-arm-msm/20260824150156.1310-1-sreeshankar0910@gmail.com/T/#t
Changelog [v6]:
[PATCH v6 04/13]: clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
> Make all clk_init_data instances const across the driver.

Link [v5]: https://lore.kernel.org/linux-arm-msm/20260824130437.2771-1-sreeshankar0910@gmail.com/T/#t
Changelog [v5]:
[PATCH v5 13/13]: arm64: dts: qcom: Add SM7250 devicetree file
> Reformat multi-entry phandle lists (domain-idle-states) to '<&a>, <&b>'.
> Reformat multi-entry tuples and string lists (qcom,pdc-ranges, qcom,tcs-config, reg-names)
  to one item per line.
> Enable QUPv3 wrapper globally by dropping 'status = "disabled"'.
> Move compatible property to first.
> Remove clock-frequency property for timer.

Link [v4]: https://lore.kernel.org/linux-arm-msm/20260821154030.2514-1-sreeshankar0910@gmail.com/T/#t
Changelog [v4]:
[PATCH v4 04/13] clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
> Update .fw_name with .index
[PATCH v4 13/13] arm64: dts: qcom: Add SM7250 devicetree file
> Added missing capacity-dmips-mhz and dynamic-power-coefficient for cpu@300
> Added power-domains for cpus and apps_rsc

Link [v3]: https://lore.kernel.org/linux-arm-msm/20260821081125.4522-1-sreeshankar0910@gmail.com/T/#t
Changelog [v3]:
[PATCH v3 04/13] clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
> Updated the way of registering critical clocks.
> Made some more clock critical.
        GCC_VIDEO_XO_CLK
        GCC_CAMERA_XO_CLK
        GCC_DISP_XO_CLK
        GCC_NPU_CFG_AHB_CLK
        GCC_CPUSS_AHB_CLK
        GCC_NPU_BWMON_CFG_AHB_CLK
  These clocks are flagged as critical in gcc-lito.c

Link [v2]: https://lore.kernel.org/linux-arm-msm/20260819152545.3934-1-sreeshankar0910@gmail.com/T/#t
Changelog [v2]:
[PATCH v2 12/13] dt-bindings: cpufreq: qcom-hw: Document SM7250 cpufreq hardware
[PATCH v2 13/13] arm64: dts: qcom: Add SM7250 devicetree file
> Added SM7250 cpufreq hardware

Link [v1]: https://lore.kernel.org/linux-arm-msm/20260818080754.4362-1-sreeshankar0910@gmail.com/T/#t

Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
Sreeshankar K (8):
      dt-bindings: clock: Add SM7250 global clock controller
      clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
      thermal/qcom/lmh: Switch to match data for SoC CPU-to-node mappings
      dt-bindings: thermal: lmh: Document SM7250 LMh
      thermal/qcom/lmh: Add support for Qualcomm SM7250
      dt-bindings: firmware: qcom,scm: Document SM7250 SCM
      dt-bindings: cpufreq: qcom-hw: Document SM7250 cpufreq hardware
      arm64: dts: qcom: Add SM7250 devicetree file

 .../devicetree/bindings/clock/qcom,gcc-sm6350.yaml |   13 +-
 .../bindings/cpufreq/cpufreq-qcom-hw.yaml          |    2 +
 .../devicetree/bindings/firmware/qcom,scm.yaml     |    1 +
 .../devicetree/bindings/thermal/qcom-lmh.yaml      |    1 +
 arch/arm64/boot/dts/qcom/sm7250.dtsi               |  803 +++++++
 drivers/clk/qcom/Kconfig                           |   10 +
 drivers/clk/qcom/Makefile                          |    1 +
 drivers/clk/qcom/gcc-sm7250.c                      | 2278 ++++++++++++++++++++
 drivers/thermal/qcom/lmh.c                         |   74 +-
 include/dt-bindings/clock/qcom,gcc-sm7250.h        |  163 ++
 10 files changed, 3327 insertions(+), 19 deletions(-)
---
base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
change-id: 20261201-sm7250-426e16c6bf18

Best regards,
-- 
Sreeshankar K <sreeshankar0910@gmail.com>

