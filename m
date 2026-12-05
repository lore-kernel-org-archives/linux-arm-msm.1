Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796510795;
	b=fxsoHBHCb+WHq/MSHeagLTKOkTzYpKbriLnk2QUrTtccJAS9p9Hp42Gf4TBDcdJLdVkv
	 6FH8iW0y7JMBOH5xbnBPXITXO1h6aIJhy7poGzlrYTM/zpb50o3J269brP7GK9kJm3zZl
	 ZxKVMDZocffwNbPHw1WFz43j3jM+H06+UAtAOa0oenftLsOk/dzrdb7fkvS9FmRzLsTM6
	 ZvWv4i71bS9xcTCB/w/1ik4PcANNH+b0Al7iwIZed68WVeCf+3HNlS7Ppu42NaTcO+CJZ
	 wj0hTZfVATvOsI/1b+0hpxSYnhZv9TEWN5K2n+E01FYkAMIwweIX6kAGW4H4qCe605A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796510795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1LJ5Mi+thd5YG2/LvsH47cqXiJI3udMEPkcE+D7vRYQ=;
	b=CaXUzRICdIolEA60ilVxPtyFO8TF0xvV04nbxFyNy7RrdDkbtZkI1p2Bnd9tDAbRrSh1
	 ubXm8ALyywRbCsmjavDyyHojbv25jSCaT2ZUMYsipHnYntQBKzvuZic1Tw1OeDeSD+zlB
	 Rn6/abwWV9nrXTc9iirs6DJGJFeKNhoKr1H+3eIUO4lVkzpv0OXPV759DIZLUh2K4XrLj
	 v27j3+jV7kNl4utyTo+d7NMfDuqF4toccJhVJF9HRYiKFdgNlyfWAi4sHFsxZmEPDtG8t
	 Lf53TM11rgGViCrfr8+HOYDPwusQW4dVmZwIVS3EQDMYdvTfb6K2gQomuWvr79tjWtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ki3w87kR;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B375606A334
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 22:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B375606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ki3w87kR
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so21518105e9.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 14:46:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796510792; x=1797115592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1LJ5Mi+thd5YG2/LvsH47cqXiJI3udMEPkcE+D7vRYQ=;
        b=Ki3w87kRaHiQQrDmU6vsVwq29xZ8czYSuJLF1zzSorMoEDgZaYpyzNUXaDBMzYS62h
         pn3h/BKDSK0v1anErSANWputBGz9w0m94/mvVlwwUB+7EHMrmDJt2YuJX1xj/FVTJeWg
         JuuqOXmxJZgDQrksFysnc5HYIxN84dvJT1qJ9t2VgLMk/FLNnb4X4VPDKbXEhIqIfNMd
         r7rdNw55dTHN56MLhHqFjC3NFnxdVQy52/eqsb50dcQ1EycVjVOA/YVufs2NuVbkysj0
         w1LQxYcncrwwS97/EU67wndgHnXPjV6S73HYDqHE88XD8/MQEuZCbZpAM1DpIW2VAa7/
         dSTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796510792; x=1797115592;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1LJ5Mi+thd5YG2/LvsH47cqXiJI3udMEPkcE+D7vRYQ=;
        b=ChiOYwvK8uU88HGBTswyE/OVJ7Oaj+D+AtZT6IBCXHy01elK+ls83re4bhHkmRu7GB
         bd5Eae4StFRi56wVBVnuKDVqjZpd/1pZ8OYIAFfCv3nFEH91i+aKhbbe3NSoC2U38hGR
         LxCZbWNHPIReDTzcqMvdvxywGDHYM9Xg1xu62Fg3Dd7+CVdhdoJzX9Fx6CNm3N2UN83L
         +lNllJQWhk4USBmN1U30bVHvNLqNTWtyy9iB3B2cCKQAQ20QLGoAKCrZcD3bm0wJQwhi
         r2sWWWhNb2JWmEKbfE/aWN9QCd5SFvbs00wb+bQIYN0YDDErdTwRlhcAuVFph71wXU0d
         t7Tg==
X-Gm-Message-State: APuU4Z87mZdE3z4PV0qkfZlB7adJQNjtnrOJztn8Kbx/LfzkDHox7RsI
	DVi9nEN/0dLUjzsFQ0Hmn8Lq+MS4NuBxN7tZQOuQmL//v5HUJg4dcTil
X-Gm-Gg: AZFdTZdf+KEQHxTiq9bbgaz2x6ypbNeXenCyHhNBigGeAM3ZkGW+TSzdCl5f2yX2jkk
	csn4bf0qiZU3MgXmDh3iXyzxMTqkpt34lkGUW6lOdE5Jvt4ECG2uqj9lMbBatInTxNGWJmF9aUN
	4okbDW0TH4B5lS37fEwDYfZRAX9aVwmn8Stlae+0BzQkB8p6kUrKYsUSPO8hRRwDrXnwT6Ema4E
	NO1RPHyOf6oOyq9IfXiAGJR1m+p7mc2uyoN3QvU/qFXgyGw2ucSp9ExeYBhvXPSH8eDn6VVaQDS
	ZL33j6iCudS+4kt3A/UXeWEh0rJOOLSYIKI/COoPMXZS44b1i4yonSNGpTI/xmsmh6QxGc/kVm7
	Y/uJV4RbNSkP3BAyvjAUawR2HwTxN9QeVlpraJpjmMiusx6VOpwyPlBO8eHg17ISUtYxqzTEanb
	XNwz3ceuWvYtkDopMeTP5a8tfaKDoslcdfGz840ULg0oe1U2d5v790jg/RkQmYUw/DWTAOeERI3
	9kaeCEoa4idLSw2i8MrnEWcdNfXE5cCGUBcrdVFhSePxLltdX7RZgaYtmB8BLlY/f0+jz2llLMj
	fwwBtD8ziDhyRScMRSVEdTTbtrx+gDTeVhiJ9Zlhc5MSj+otjNAt
X-Received: by 2002:a05:600c:4e0d:b0:4bb:e402:33b9 with SMTP id 5b1f17b1804b1-4bbeb898934mr107521985e9.12.1796510792287;
        Sat, 05 Dec 2026 14:46:32 -0800 (PST)
Received: from vivobook-s16.fritz.box ([2a02:908:e843:d680:368a:524:e2d9:f797])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8ab8sm13345587f8f.20.2026.12.05.14.46.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:46:31 -0800 (PST)
From: "Ingo A. Kubbilun" <ingo.kubbilun@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Ingo A. Kubbilun" <ingo.kubbilun@gmail.com>
Subject: [PATCH v3 0/2] arm64: dts: qcom: Add ASUS Vivobook S16 S3607QA
Date: Sat,  5 Dec 2026 23:45:52 +0100
Message-ID: <20261205224621.950012-1-ingo.kubbilun@gmail.com>
X-Mailer: git-send-email 2.47.3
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

This series adds support for the ASUS Vivobook S 16 S3607QA (LCD
variant), a 16" laptop based on the Snapdragon X X1-26-100 (X1P42100,
Purwa) with 16 GB RAM.

Working: eDP panel and backlight, GPU (Adreno X1-45), HDMI, USB-A,
USB-C incl. DisplayPort alt mode, NVMe, Wi-Fi/BT (WCN6855 NFA765),
keyboard, touchpad, lid switch, battery, speakers (2x WSA8845),
headphone jack (WCD9385), efivars/RTC via QSEECOM, CPU frequency
scaling.

Not enabled yet: video codec (iris) and the camera.

Dependency: Wi-Fi needs the NFA765 firmware, which is selected by ath11k
instead of the deprecated firmware-name property: "wifi: ath11k: use the
NFA765 firmware on the ASUS Vivobook S16 S3607QA", sent separately to
linux-wireless.

Tooling: an AI coding assistant (Anthropic Claude) helped prepare the
device tree; I reviewed, built (dtbs_check clean) and tested everything
on the device. v3 was tested on next-20261204.

EL2: the EL2 variant boots via slbounce (VHE, KVM available). At EL2
the ADSP/CDSP and QSEECOM don't come up (the SCM calls fail with -22),
so there is no audio, battery data or efivars there. With the default
EL1 boot, everything listed above works.

Changes in v3:
- New patch 1/2: add labels to the CPU thermal zones in hamoa.dtsi;
  the board DTS now references the zones by label (Konrad)
- Remove all ACPI reference comments (Konrad)
- Remove the topology comment; the topology is requested in
  audioreach-topology: <https://github.com/linux-msm/audioreach-topology/pull/98> (Konrad)
- Remove the EC comment; supporting this EC (same 0x5b/0x76 layout as
  asus-glymur-ec) is left for a separate series (Konrad)
- Remove the copied CRD comment about the WCN regulators. The Wi-Fi/BT
  module is an M.2 2230 key E card (Foxconn, subsystem 105b:e130); a
  first attempt with pcie-m2-e-connector made the NVMe disappear on this
  machine, so the conversion is left for later (Konrad)
- Sort the TLMM pin states by pin index, drop output-low/high (Konrad)
- Drop the dt-bindings patch (v2 1/2), applied by Bjorn as
  2d5554af81e0 ("dt-bindings: arm: qcom: add ASUS Vivobook S16 S3607QA")
- Link to v2: https://lore.kernel.org/r/20261120201127.90969-1-ingo.kubbilun@gmail.com
- Link to v1: https://lore.kernel.org/r/20261113214424.220241-1-ingo.kubbilun@gmail.com

Ingo A. Kubbilun (2):
  arm64: dts: qcom: hamoa: add labels to the CPU thermal zones
  arm64: dts: qcom: add ASUS Vivobook S16 S3607QA (X1P42100)

 arch/arm64/boot/dts/qcom/Makefile             |    2 +
 arch/arm64/boot/dts/qcom/hamoa.dtsi           |   40 +-
 .../dts/qcom/x1p42100-asus-vivobook-s16.dts   | 2079 +++++++++++++++++
 3 files changed, 2101 insertions(+), 20 deletions(-)
 create mode 100644 arch/arm64/boot/dts/qcom/x1p42100-asus-vivobook-s16.dts


base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
prerequisite-patch-id: 85373c0c0ff98ec4cda496c612feffd19f715d52
prerequisite-patch-id: aa1fc72125aaa0538f5aa28e027b614ab3006b7b
prerequisite-patch-id: 56220a324770319f2420a2b114db8fd8c0c6b7e9
-- 
2.47.3

