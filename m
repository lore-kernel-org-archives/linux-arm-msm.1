Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961853;
	b=1uFXY07SoruUYLbtgWmgFIw81wUsCM/j9YEs8G4UBavcBd3MujiIJ0Y1xGfUdw1XqPea
	 DdOKLdeqwbOvwJ9ONIu/V33gWSSVq8b5FCB35gV6qrsUC+vshyj/XwPodVYBAmWjkCUBA
	 MffjCs/6qEWtdbehKU9g3dx7XAf07Sa8eHMGYWNT5EIPfYFO7p4LElLoXQadROqOuNlai
	 x3Jpdl7HJ7gPEIb2zKdvlrz/OnxKpzKajWTL+GTM10heqqhikw44rRRsy8gzGeN9IZKRW
	 6C2Wxxle3mnNHLlrm2Jtu+NxiCnogOqWLXBCvwNeQzTRyQwJ/ZcJjBMGM7n2J2ykCcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961853;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r/4qBx3DIGWWBytDm0/dy2Dzf8lWttaMTy2FlWW8gBU=;
	b=BSkowALzdNLsbMtu6nYwrmRKgkfkj5Mhs4VhA4Yzwm6QbYLxoBFUJwT3eFJBoJ1/M+mP
	 039LNKU2s2VcnjBGsK1e15qAG389Zpas4b7q8DwiIJglqQoMXhhSvHi3wIJx9ngeJoFu9
	 3HwKcF3t1Fj7oR+QSusUhcX/N4OdPzIcEqYocOjyIsHP+QUinHjbNh5ZtXFUPFT40WiX8
	 wb56lo9BFUZHEiJWLC1VvwNrowwoP5gAN1DqkJqSZTBbCqPKIXOIkZ7kt9ZU7P9Mrpcpi
	 weMg1eOlhVXge0mSSGDt6sejmrGyjDHRmEEAS5SYuxJnLMC+Sh5PXpY5Xxj95fQ+p/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b482Vo6e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48FDE606A327
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 04:04:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b482Vo6e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CFD91F0093B;
	Fri, 11 Dec 2026 04:04:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796961852;
	bh=r/4qBx3DIGWWBytDm0/dy2Dzf8lWttaMTy2FlWW8gBU=;
	h=From:To:Cc:Subject:Date;
	b=b482Vo6ejb9lFQNetMEXWl22nQrmymINvx2j0Je37i4YKABbWZ+o89KLLpfFLL12v
	 ZIKb23jaePXyP+zAFE2PElnxCDPkY75CvWG1M98rdbfC+HK52r6QaOPtdx5j8qi/+F
	 ieBRL6PZglhP4Wh6KR76lfh5UAnsvoGAUEddfRIMWYq9W4bTqnx3lyH261QW1Ab9WU
	 qsIW3KCrlqUFEPY50XsqPgxdscGZO4l2m+orK+FA0rAD2kgB3d8MVgKERQ19Rz4UCc
	 cDir1VvCsyJKzsptfShrAe+gkkKOu1Zdwmu64RLprXHe2f2+LRO0m12l9/NtZr1+qW
	 h4nqZDGyrmdyw==
From: Bjorn Andersson <andersson@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Alexandre Rapaille <arapaille@atlr-engineering.com>,
	Hardeep Sharma <hardeep.sharma@oss.qualcomm.com>
Subject: [GIT PULL] More Qualcomm Arm32 DeviceTree fixes for v7.5
Date: Thu, 10 Dec 2026 22:04:08 -0600
Message-ID: <20261211040409.829149-1-andersson@kernel.org>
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


The following changes since commit ae2005cea2e4f84692268e54199bb03f5c6f4558:

  arm: dts: qcom: sdx65: Align multiple property data (2026-11-07 16:00:03 -0600)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-arm32-for-7.5-2

for you to fetch changes up to e610bb097b5d84dd4e988da2495753bfc67a77a7:

  ARM: dts: qcom: kuno: Add unit address to memory node (2026-12-02 21:34:32 -0600)

----------------------------------------------------------------
More Qualcomm Arm32 DeviceTree fixes for v7.5

Set the MSM8974 WCNSS Wi-Fi transmit and receive interrupts to
level-high so the driver can probe again after a WCNSS restart.

Add the missing unit address to the Kuno memory node to fix DeviceTree
compiler and schema diagnostics without changing the placeholder that
the bootloader fills in.

----------------------------------------------------------------
Alexandre Rapaille (1):
      ARM: dts: qcom: msm8974: Fix WCNSS wifi interrupt trigger type

Hardeep Sharma (1):
      ARM: dts: qcom: kuno: Add unit address to memory node

 arch/arm/boot/dts/qcom/qcom-kuno.dtsi    | 2 +-
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)
