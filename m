Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133888;
	b=u7x3CzF1SdgKJb/J7Vu8cYcMaZLYd6s3GFln1ZRX5pXoOBolFKZZ4jr7IxvKw2JESPtu
	 TQC3krVIOIsRVd+XrJ2/MWXET9dXDTWAhf92m7ZHu7KG964AKe3iy0+htFaTSQ2X6EkHH
	 7nhSa8KLq0tgfA48m3U6hQP8IULTi/vbTtzfz1jbr1MFmBfBY4GWlZ4WIihFUFolElpmg
	 6TmscdpnnLC3DEQctZwI5mkgKj3tko80dTchOppKIDczseBjPjjvVdwSGy6NGXnyR3etI
	 HgWeYIZXyj1DWaY31tyiOQ71WdpPoKxvIgyTMedv4U+4CXEzweQfCE9E54LyieisgqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=xZBZpJOXrdkaHuOpn0w2zetzH5/HkJnAy7D1BBguuaY=;
	b=US8Rcpo4k6Il9bNohPuF7kL63cC9GUppJascVfDZqaLdUaNhS9kan24d8FwiY87/WoNZ
	 hzm7ghPhz3iqk+SUOHFrd9eKF+/e6Zw9Y9Rl6izHy6ovOslgfrkikQ4xrHNxOwZVxOx4j
	 ekL3ejsfEfG4Yvbbxk+UBIZZdR+kOXuJ4BIhgBfbct5IIM6Hc8NhSmrcbESi46y3U0Xnl
	 IXPWyX6Inl9AW0dfN3evEtedC1XHT1zknqgHPiFyP70Oe8XZrqFz6F256QANJuvrUVKP8
	 RYxtGqx51d9DvMdVFiH3D0J/+j0HfrvjpbZiCpYKurEPhpLQkKtO9ZYLtrmovXJoFEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tiDBAagz;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF84606A321
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 17:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AF84606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tiDBAagz
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1899917c88.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 09:38:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133887; x=1798738687; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xZBZpJOXrdkaHuOpn0w2zetzH5/HkJnAy7D1BBguuaY=;
        b=tiDBAagzstFHT4fK5txzMRnGVrU/uTMsYmkYCZs9yrtZnqN4Okl51pX6r1j8uKO8cU
         X7tV2j4OghCE6Wlp261R2HrixJTx4/x6w/1cFJ2+aP7CKC8H5CCGVAU7wevMat5ESVI1
         ZLBzTUvCkRXRML//PaSYPSjge5qGVX4erbto6lFfnnSp9VRV6d9zTI26winIsAnteDnl
         xXle3YB5Er9cDVpVvt3T1KCv3edJ7UTv/nJwzlmYpTg92R+GuOBanvpM9Hwewam69GlT
         2JdGZ03YpsCajw1nShg6sOMHfMIVMD4uoOrechC7HZWMIxLKngeU7Cg1IaKGNHxtHTcX
         Jvvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133887; x=1798738687;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xZBZpJOXrdkaHuOpn0w2zetzH5/HkJnAy7D1BBguuaY=;
        b=FPG3UWKCZRS7lO0DiD/vI9c1LAoyjC44EUbbzTw+SlF+Y8fhh2I9bRBYNl5xRQ/mx/
         3Y6msQNtAbuA9KHoaLUC6HT5xaGlgsPanklKO9m+aXaxj9qUzyep1e/f55m18S3eJc7Q
         HuPLu2E4b0j6eK0eHytY4afOpStPwD6rqPLQg3aL5z54KNB39DeaYZfW9EXq345H2vcH
         hw7iJ1YyHNbPlo798CV0SZVVJfEW+3aGjAq/YUNynX2Z3i0PwooxtbiQ5C8esMfY1r0q
         fIfSNOua6koHg/kRlS73iOlsI7A1Cz1EO/ANpth3isTqX5mU0GT8AMWiE7OiaUmlHeUN
         NI0A==
X-Forwarded-Encrypted: i=1; AL+hErFwYmH+V/diTiDqku38reYJmxXWo5tja41+jqF1y5CIDP34JaNKLqVBNJTQiKSiHtbI/3U5Yb4ovgU8n2Ac@vger.kernel.org
X-Gm-Message-State: AB4q+uGtMiF7MV+UDQ/lGkg/pSumty5XPT5t7JIdeegIW21HTTUhOj+w
	1K88A5GYWc1x091yeX6WO1Kx0NFQWBNMZKf88+71Dq8haI4GM38D5pf6
X-Gm-Gg: AZFdTZffQp46PynxHl6gN6EpB91BLflx50FP1bLjDRtJb4j39Kwl8fdKqmYaf6QcHrW
	10z4UGyiB97aVPox73Pn6esmyGYpXrAjeoZuMHK+b9XxD+jGwD/kXR/kVMHUiz8fXViEo/RwFJ1
	IXuDZaTktXOZAK4RpWS8soDUq1WgADiCZTLVZq5RVEGQL0jthPIT7tyVVMT9fP8GsOVxXvmv3o2
	gUNnLHfPc2RTzJCEEo4Ab1fgrrK2p5th6DjmsNwYRcg8AF73FesH/GXPjpvhMLO2JpYKBbjyIlL
	Yhv9rqWDpjt8fT8jeQJNjAPxsETXibxZbETQs77BkaXhj1z3mmG2XN2lGgc63WmCHYXJ5idVLsi
	TtdQnMfAE7OyMb8okZtIb3cRbkZoQBc49k1eQ3tBOYkOJsE7iDLAlRo3z/0oZjdZwaQepMOofWp
	xzgKgJPJBU6LdDPHXdnCOsXyPl4FvfxDyRtImbRkG1JKaJ3Jilbkpo81t/BK6CTkSCzuEjCHAoI
	PFuM8fX5m7Nje6E2+BumHOermWhoGF78qp0zicLONOgbnyspafLtvb0JpinqPfV4iYFPj09G514
	j2A9NuFzy4syXR3YL4YNh7Ie2oTAJlbK+zpKiFW5mab4nLRoHomJjuUJIRk5fs5dJBTF0Runm7j
	amtDccQ==
X-Received: by 2002:a05:701a:cc5c:10b0:1b5:8f22:9803 with SMTP id a92af1059eb24-1c9b3734a21mr8070641c88.1.1798133886452;
        Thu, 24 Dec 2026 09:38:06 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm49907083c88.12.2026.12.24.09.38.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:38:06 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Subject: [PATCH 0/4] iommu/arm-smmu-qcom: Vote for the MMSS SMMU's bus on
 SDM630
Date: Thu, 24 Dec 2026 14:37:55 -0300
Message-Id: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2Oy2rDMBBFf8Vo3QnWw4+YUvofJQt5NGpUKjnRy
 KEQ8u+V42wGDty599wFUw7EYmruItMtcFhSBfnWCDzb9E0QXGWhWtVLpQywi71uIUZm4BhXuNh
 yhmPbjtY6ZaTXov5eMvnw9+z9Ou3M6/xDWLayVyLTda2DZY+J2TIBLjGGMjWDUTN2s5colTNox
 96RdqbzqLUZhlFqrZzrzFYVidk+Tafm/SWqYTa7X0iFMi4p1XGoUnCTIMF67cirI444fC7Mh+t
 qf7fxQz0f4vR4/AP54RgvGwEAAA==
X-Change-ID: 20261224-sdm630-mmss-smmu-path-9008aad241f3
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, 
 Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798133881; l=2846;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=AeXPuIUC+fY4tXXz8rAJBNjrgoI1hm85judL70Oy7n0=;
 b=9GVtwNtOr0dsQUTxmkwJ+BasndeEF0VNl7Vk7DXfzdYakLkYxNwmeZuA1ZBqWaOFGJ0+FQzZj
 cHfpJ8Y5kC9CYXiC3rgkvyDckG1zLUu+Jl4hZzIWT8Kut7AINRMvngB
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

On SDM630 and SDM660 the MMSS SMMU sits behind the multimedia NoC and
needs that NoC's bus clock: the vendor kernel lists it,
MMSSNOC_AXI_CLK, among the SMMU's clocks [1]. In mainline the
interconnect driver manages that clock, and the SMMU has no path to
request it with.

With no other vote on that NoC, a Motorola Moto X4 (SDM630) hangs in
system resume when the SMMU's clocks are enabled again.

Give the SMMU its interconnect path, and vote on it with the helpers
the driver has for the Adreno SMMU-500. Patch 1 allows the property in
the binding, patch 2 renames the helpers, patch 3 uses them for
Qualcomm's non-Adreno SMMU-v2 and patch 4 adds the path.

Tested on the Moto X4, whose board file is not in mainline yet, on
sdm660-mainline's 7.3 kernel with the helpers backported. To leave the
NoC with no other vote, the test kernel releases the boot-time votes
and has no bandwidth in the MDP's OPP table. It resumes from 3 of 3
suspends; without patch 4 it does not come back from the first. No
other SMMU-v2 platform was tested; a node without the property gets no
path and no vote.

Relation to other patches:

- Mainline does not show the hang today: the SDM660 interconnect driver
  never releases the boot-time votes. [2] proposes to, with a floor kept
  on this NoC; the SMMU is the consumer that needs it.
- The series applies on top of [3], which moves two lines that patch 2
  changes. Without [3], patch 2 applies to the wrong struct with no
  error.

[1] https://github.com/LineageOS/android_kernel_motorola_msm8998/blob/ce9ea8f125c7302ae9b2fec84f23a69271e957c3/arch/arm/boot/dts/qcom/msm-arm-smmu-660.dtsi#L131
[2] https://lore.kernel.org/r/20261009-sdm660-icc-sync-state-v1-1-77b8d2501cb2@gmail.com
[3] https://lore.kernel.org/r/20261223-b4-smmu-interconnect-fix-v1-1-af3def29c8c7@oss.qualcomm.com

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
Fabricio Akio (4):
      dt-bindings: iommu: arm,smmu: Allow interconnects on non-Adreno SDM630 SMMUs
      iommu/arm-smmu-qcom: Rename the interconnect voting helpers
      iommu/arm-smmu-qcom: Vote for the interconnect path of SMMU-v2
      arm64: dts: qcom: sdm630: Add the MMSS SMMU's interconnect path

 .../devicetree/bindings/iommu/arm,smmu.yaml          | 20 +++++++++++++-------
 arch/arm64/boot/dts/qcom/sdm630.dtsi                 |  4 ++++
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c           | 15 +++++++++------
 3 files changed, 26 insertions(+), 13 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261224-sdm630-mmss-smmu-path-9008aad241f3
prerequisite-message-id: <20261223-b4-smmu-interconnect-fix-v1-1-af3def29c8c7@oss.qualcomm.com>
prerequisite-patch-id: 0396387d2b7662f98e51e6b6ab954be97a4c7717

Best regards,
--  
Fabricio Akio <fabricioakio@gmail.com>

