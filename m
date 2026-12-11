Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961741;
	b=M8E3v9aVcmgdqM/Okcul2UmLDV4YLLxLzIoGKWSDdYoMLmHHL0qwtinZ0U1/yl36R/kA
	 jsr/0xAoW89d68LhufcFURhhLokdvtB5td/1thE2tIOmbX/hyEk3ZcPDL0sP3qr73kdHs
	 pD3cRPcFcyb9sCA/681YR6Y5RkYQOjqZUVlY2rHMCgqt7gIKmGwgFald4aEO9LwBdhqC1
	 B9bs64w7vb94JUkSPzPGnei/Ol3tupcH+Q0gvGO2k7u21qAFyCm+NsPsZuhsx8zzUWB5Z
	 tskknhV3nNyh72TkF0q+djnL2YfprEDxar6e2JIs7AHrs5G8zRldn2MLccCH3MtWKXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961741;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EExVSsRLzPGEwpnFP6QibFZUHP0itqfedxPyLZyvcrk=;
	b=ndTglPknj7eB5N4Sw5wurtfUHCecXwtjpXHmr42NRaF1DuqUZ05595faJEHuAg+8F8kF
	 iv2NUvEOUOM+vO5S97FyhiJ50CAmIhw4tlczvAHgjPohvZbYcV47XK5R4Y/WOnR+5NDgx
	 CqxXBx+wH4FslABPYDo4MevzuzihGwsDHiL6tMGJTvVIIVwBIsWUF+qEwtRjT2+Mx7tvK
	 zeuN1jl2lSKGRzXld728fwPy0hjCj/WXDxfTPQy7m3qOPd+XHSuCBxS9g2/0FncA9yMNr
	 ClBxfgX1341v9Bbk3bxhumbls1FpGuREenN3v0arLJaVXXljnKO2DtHtjt9hVl+jpsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nB+fdzPj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B41B1606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 04:02:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nB+fdzPj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B488E1F0093B;
	Fri, 11 Dec 2026 04:02:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796961741;
	bh=EExVSsRLzPGEwpnFP6QibFZUHP0itqfedxPyLZyvcrk=;
	h=From:To:Cc:Subject:Date;
	b=nB+fdzPj0ih6hZemjwdBsv6fIKDc2/H/PIuFJkgXFnDYOgK2B5ui+SgQZxWNPJzEV
	 T1MnKHR3EFvLKXanB2m2ZAVLVrjxya2cSBfp1DDuhuX4ao2n7ebkvXEvIzIvTuUhYq
	 ieozV3QgdgcVyU9z30bwtchbIeeULDW1UF/u7effBl5QoxYV+Ai0n2PbG93PWDltMr
	 C+wV4ZMyXsrELHdUZWREK58x5w9K+57Ms+0F8ajIzBXQS4Qf0B333V1kk2E7fhuipy
	 ZulpKL2lieQTRFy0zQm3KCwRmEzFkE+IKxtA66k4mednDk31R+UzMLQEX/8x32HdzJ
	 15bCtKWOCNxfg==
From: Bjorn Andersson <andersson@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
	Shawn Guo <shengchao.guo@oss.qualcomm.com>,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [GIT PULL] More Qualcomm Arm64 defconfig updates for v7.5
Date: Thu, 10 Dec 2026 22:02:17 -0600
Message-ID: <20261211040219.828692-1-andersson@kernel.org>
X-Mailer: git-send-email 2.56.1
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


The following changes since commit 1ff72de9902a955b8446bba2c56942028c1425ea:

  arm64: defconfig: Enable Novatek NT37705 panel (2026-11-16 17:44:40 -0600)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-arm64-defconfig-for-7.5-2

for you to fetch changes up to 0b7588cf614726a2e1ec445975d63813e34daab7:

  arm64: defconfig: Enable PCM1681 and ADAU1977-I2C drivers (2026-12-09 12:47:46 -0600)

----------------------------------------------------------------
More Qualcomm Arm64 defconfig updates for v7.5

Enable the SCMI-managed SGMII/SerDes PHY driver for Ethernet on the
Qualcomm SA8255P Ride board and the onsemi FUSB15201 USB Type-C
controller driver for USB on the Qualcomm Nord Ride SX and RRD boards.

Enable the SDCA class driver and WCD9378 codec for headset audio on
Glymur systems, including the Qualcomm Glymur CRD, Lenovo ThinkPad
T14s Gen 7, and ASUS Zenbook A16. Enable the PCM1681 and ADAU1977 I2C
codec drivers for playback and capture on the Qualcomm Nord Ride and
RRD boards.

----------------------------------------------------------------
Bartosz Golaszewski (1):
      arm64: defconfig: enable the SerDes PHY for Qualcomm SA8255p

Mohammad Rafi Shaik (1):
      arm64: defconfig: Enable PCM1681 and ADAU1977-I2C drivers

Shawn Guo (1):
      arm64: defconfig: Enable FUSB15201 Type-C controller driver

Srinivas Kandagatla (1):
      arm64: defconfig: enable SDCA class driver and WCD9378 codec

 arch/arm64/configs/defconfig | 7 +++++++
 1 file changed, 7 insertions(+)
