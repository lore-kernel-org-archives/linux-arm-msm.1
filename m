Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046691;
	b=HoAdlli53NeEvIoInc4KRvYf4Pha71v/nQDg+va2O8LpL4hxneaNGCfL0oaRO4XbQ7ru
	 8+mW7QU2fMxQEXvWvZrPNBDi5ZXnrOBv8MdZQX6RiSTAkQTdixdKixZiw+dWuR60vTJB1
	 vdfA1s/wbssmzh3p3L5mLhmyhbVQ9CKVpBq6n4MJpTZgzksseJjIMLEb8vdLhwvDhmTBf
	 fXYrj2h6moIsUwQzA4LSDS3dWyMTZbvBPJlj40VF2BAGzvKmMGT3ic0U/SBNzChcyqCf/
	 lZah2lgItLVvyCRPD7Lo8s9A6CbktooENIl3nlq2tEu79HKnpUEF53mWwJjZLDJvH+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0UAidEsAtGq12xdThsnoTPWbWug3VU47zLcpNZeA3wU=;
	b=EafVhNYCCv05Wo+3OA+zDUyRjuozorFuJuA9iXleoU9G1/4QHu51bBwQcorUoYL2pw2n
	 X4pVffHF2ZGrKTlnt/ZqueQsQkdJnggvs5F4VWUhSJ2+QkoT7npMg7OEWPz2/y6hpgShV
	 /p3hRy+vkTMI+GI4+HccxxL57FTyDDUnmIX7S7kGKFPlfUH35oBYdNg1YUHxrnScGZs0C
	 5iTWZO0MKBJ+UPRp7a++JVXieLVuA7hHxfDL7/M5GRcdWmYGzHUaDHip92UjHkuo+sU1H
	 VAXzyKFCbF4A4G7kQABicXycdi0m5IiN39E0wickCr1LZNW27AKh6APVK4bVB8Ch1lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nCrwrNUO;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F9C606A329
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 03:38:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32F9C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nCrwrNUO
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc1c1fd5bfso13803935e9.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 19:38:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797046690; x=1797651490; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0UAidEsAtGq12xdThsnoTPWbWug3VU47zLcpNZeA3wU=;
        b=nCrwrNUOaxT+ASauAij59Fh7QzRrrbv1wEsKW3/Ssq9GS/rJlAGkUOdR31Sgn1K+ie
         GkLvE7pMjF81uDUx+NEd/emTfOw+aQlVGM5GvUr9zgaIV5JF9DJP1VgdvX70riofiLZU
         RKLJ53wPGGs8iN/e0RAIgvceLcUPELrYC06lPN3ApOrZMme1ip9XbLIbm6JZR6H2Gp9e
         vYH+ZUw/vyYXZzYaTgfDXGRtbOZEMDYsfu2+vxvBAqG++ZjifZ9pD3WKTuSERl9KaSpl
         w9/b776QOdhHuHWY5fRN/AkFFKz+jGT16HFr4xsprabATgmlHdJGXp4rtZEpRzbNBjJT
         YQhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797046690; x=1797651490;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0UAidEsAtGq12xdThsnoTPWbWug3VU47zLcpNZeA3wU=;
        b=DENz+xOYsb3nfU5vDz5evsY4K4hLqiGImGkMRpdY5GqH3Dm1nmB4yL244EBscEU/iz
         IIf7k/WcKxnkjPwNkdRNF51IrXRHY3wStSiLBSX8a4G9q15C85J2tO9pCRhQX3J/fAgg
         rL5m90KQ5JZOMwmcDMl1vPewcGYQBp1dYiAWRT+nQtI1WIjen4YXY6GgGJBfTaZ1YAme
         btZ9R3u+fjC/cUInJ4bcB4Pmp+0CXsbFaYtq+oHPGIG4HgqEokq9s+nrS4igVYbPATft
         9rgNfgL8zmLOSWQkcInUnYL4oJq/xz7dlOopDpc0oG/3UbtvbgKqb+Yi75pqXamqQOfV
         XWyA==
X-Gm-Message-State: APuU4Z8d/yXiHmgBkGqd0WaThXgJBtDEytvm5WpUfW7YvfSfxgC1grlD
	Bo9RRDsCEgVkm6HDHEJYh4YWJui5bjl+eHoRU8cHAh6S8T2PNpT9aUpiiYLY35hB
X-Gm-Gg: AZFdTZcMQJsxGpxwsBS+L5krK+RiGpH6soAycxhKi03VZ1mmqcW0FLZcQz0c/Uvs59A
	tZhyawcLZymHodm5hu04aqmHCUnKRKf+PriyVKKUiDVV8g7q71JovRFQEEuOeAO484Z0Yi+OcKE
	ET2z0XVkhz6OjPj4BYEKDLLGTIkaVYMkZjDw9P1grUaVFT5KAKjgM4cKJ0M0senV5djx4ElEJTj
	wBbqImN3Mmng/b2d97LkuSaKyZn3Xv0Qswmim6FxEkEV3hcu1Srs35N9bcmQE2UqwBNUcKc7LoF
	EhA52oeeNTRRzCIRz+HFbvfKKXFteAQjg0riW2h1ppPOo/br4nGX6HToD3Q+W/W6PRf9nyoqA+w
	vtZ6J3V1jIcOdAlqPuQqG9le5ESHI9ssUB19rtR1H1mpXWpMJhIwiLkGR8SckxGXiNVSjaN919F
	vxmbBIDoHg1AMjhC9C7Au42Lmn3LGkRlB/Y49XDoFtMX4qRcYFD3ggB7IMW7p4Y6omWoeI56SOE
	8Jw3Jg+GpbS0UAylIMBrpBzv3GgTphGFON/qnw9nMLFpmTL8zh/1eQNZcaYOIwa6bUsF0ZhbJLV
	kiNc7NvRczee7L066LMNPdy4pA7Dh7sgD9DInShegk9wojeALL7BKHI0keTfxvSN4ytZJHcYchV
	GASvDy5SEACD3BXpTYMOxhBkFAA==
X-Received: by 2002:a05:600c:4e56:b0:4bc:3200:f773 with SMTP id 5b1f17b1804b1-4bc3200f8f3mr24529195e9.10.1797046689421;
        Fri, 11 Dec 2026 19:38:09 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (91-83-111-125.pool.digikabel.hu. [91.83.111.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b1c383sm71347855e9.3.2026.12.11.19.38.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:38:09 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abdur Rofik <rofikcoga@gmail.com>
Subject: [PATCH v7 0/6] arm64: dts: qcom: add LG V60 ThinQ 5G (timelm) support
Date: Sat, 12 Dec 2026 04:38:01 +0100
Message-Id: <20261212033807.32422-1-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series adds initial mainline device tree and driver support for the
Qualcomm SM8250-based LG V60 ThinQ 5G (timelm / LM-V600) smartphone.

Hardware features supported in this stage:
- Base board devicetree (sm8250-lg-timelm.dts)
- PM8150, PM8150B, PM8150L, and PM8009 PMICs and regulators
- UFS 3.0 storage and MicroSD card slot
- GPIO keys (Volume Down, Assistant) and PON keys (Power, Volume Up)
- Simple framebuffer (continuous splash handed off from bootloader)
- Adreno 650 GPU with GMU and zap shader
- LG SW43103 1080x2460 DSI command mode AMOLED panel with DSC
- LG SW42902 I2C touchscreen controller
- PM8150B USB Type-C controller in dual-role mode with USB-PD and
  orientation switch
- QCA6390 Bluetooth HCI controller on UART6

Changes in v7:
- Rebase onto v7.4-rc6.
- Pick up Reviewed-by tags from Rob Herring on the two new bindings.
- Panel and touchscreen bindings, drivers: no functional change.
- Base board DTS, per Konrad Dybcio's review:
  - Type-C: use dual-role for both power and data, enable the PM8150B VBUS
    regulator, and switch the DWC3 controller to OTG with role switching so
    source mode is actually usable.
  - Touchscreen: move pinctrl-0 ahead of pinctrl-names, keep status last.
  - QCA6390 PMU: match the property order used by glymur-crd.dtsi.
  - Bluetooth and WLAN enable pinctrl states: drop output-low, the PMU
    driver drives those lines itself.

Changes in v6:
- Series structure & DTS:
  - Squash all board DTS additions (base board, panel, touchscreen,
    USB Type-C, Bluetooth) into a single commit per review feedback.
  - Reorder series so DT bindings and drivers precede the board DTS.
  - Sort root and &tlmm child nodes alphabetically in sm8250-lg-timelm.dts.
- Board binding (Documentation/devicetree/bindings/arm/qcom.yaml):
  - Collect Acked-by from Krzysztof Kozlowski.
- MAINTAINERS:
  - Drop the individual board entry for LG V60 ThinQ 5G (timelm).
  - Rename the touchscreen entry to LG SW42902 TOUCHSCREEN DRIVER and
    order entries alphabetically.
- Panel binding & driver (lg,sw43103):
  - Drop redundant literal block indicator '|' from description in
    lg,sw43103.yaml.
  - Clarify vendor as LG only: drop boe,sw43103 compatible and "LG / BOE"
    wording across binding, driver, and Kconfig.
- Touchscreen binding & driver (lg,sw42902):
  - Rename schema title, description, Kconfig text, input device name,
    and MODULE_DESCRIPTION from Silicon Works SW42902 to LG SW42902 for
    vendor consistency.
  - Drop redundant literal block indicator '|' from description in
    lg,sw42902.yaml.

Link: https://lore.kernel.org/r/20261125032802.8460-1-rofikcoga@gmail.com

Abdur Rofik (6):
  dt-bindings: arm: qcom: add LG V60 ThinQ 5G (timelm)
  dt-bindings: display: panel: add LG SW43103
  drm/panel: add LG SW43103 panel driver
  dt-bindings: input: touchscreen: add LG SW42902
  Input: touchscreen: add LG SW42902 support
  arm64: dts: qcom: add LG V60 ThinQ 5G (timelm) support

 .../devicetree/bindings/arm/qcom.yaml         |   1 +
 .../bindings/display/panel/lg,sw43103.yaml    |  67 ++
 .../input/touchscreen/lg,sw42902.yaml         |  72 ++
 MAINTAINERS                                   |  13 +
 arch/arm64/boot/dts/qcom/Makefile             |   1 +
 arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts | 829 ++++++++++++++++++
 drivers/gpu/drm/panel/Kconfig                 |  13 +
 drivers/gpu/drm/panel/Makefile                |   1 +
 drivers/gpu/drm/panel/panel-lg-sw43103.c      | 586 +++++++++++++
 drivers/input/touchscreen/Kconfig             |  13 +
 drivers/input/touchscreen/Makefile            |   1 +
 drivers/input/touchscreen/sw42902.c           | 360 ++++++++
 12 files changed, 1957 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
 create mode 100644 Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml
 create mode 100644 arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
 create mode 100644 drivers/gpu/drm/panel/panel-lg-sw43103.c
 create mode 100644 drivers/input/touchscreen/sw42902.c

-- 
2.39.5

