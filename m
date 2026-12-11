Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960361;
	b=dFDC5VVN6PpPOKTQ4QXksxUgW1r5eTXBryRRhkCyY58Mq2Kan7YGBFTSLrEro7lpm1HH
	 GtTDreME48JNRs+CukyTLQJt/ZfrfeFqIHrKzNQO65qZHvd2ewj27UNrUw0vtTlR7D/C9
	 fNOa4MzvjoLLapBaE5AR87Wi0wfghfBL3RUF0qdpiChEQtTZ6+jTyMOdHCiiddKuPyhef
	 8bwBRBy9+uNQ/Xa4tIax0ejxeLx5qC8tyP0tbyNiOv6+xGm3IgaE4HByXeqrhfhflmwSH
	 u/AScBnzWKgcaIXj/nt3WnGARGwLBQ5sgqVsjZPXO4L/ynqN0L64dZqYcWcO3z6IwUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960361;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qTMUrPNd8wCpllof4l/rt5/rZgOlEpFqdsaxc/K3DVY=;
	b=HKBCuxeOHAk1d4Gylyv/qqxPN1NQ6NwQbcJFN5iaASN0xu/f385poezC+mTCEte5+wqa
	 btmDpHwXXUmqL3584fI3udGgCd4R/XqkNtQOqihLkrnxK2eOptysAzT5N2is58YCLXcqf
	 VO08+t4hB2HpxsOeTzYmhXSvZXlkAYZgsuUgeW/8NFmp9nrcwIAu/BnlXMqhxn3Dm/9KW
	 +koI7SjY4Zvkt+i+qiSBh+mkP7AndjjVTluTIlQ+BxjYNJCyf8KA3c/x9AE9inILzqxIi
	 q0US4QipKohCJUQl0cr7NHPOGGS8kIrEy9GImN6sBn/fxMIpULr7bYKA+numHuSaJSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mpa0z3CW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C72606A325
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 03:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mpa0z3CW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9A261F0093B;
	Fri, 11 Dec 2026 03:39:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796960361;
	bh=qTMUrPNd8wCpllof4l/rt5/rZgOlEpFqdsaxc/K3DVY=;
	h=From:To:Cc:Subject:Date;
	b=Mpa0z3CWOvQlKFL0FbfwErBVUXPboDi81ghiPSId0nN3Udi+nFq/cX1aAE4kc7cep
	 j2VKlV9poZN2epXdQRs0z5d1NNz+UpOK/kvk1HNHG3fxu8BWn163EswDBMEgonMyIz
	 mTTRp3qgsphIArjMfdP8iTS1vvgpNX3vC+KBvZ9KrVG7zjcqSMiyTx0T2VyNwqn/kF
	 ep+oPYiMdwOc2STuLvQrf/tsiYkEepypO+RYM7zcS6Vet8Y1m492JnhIjvLQBojjxx
	 Ml7guwM+Lx009St2KKx8Xi0i5SfSQffXfUC7YaUE5Ydwzb1tNzx8U30cwd0cTp4MDU
	 wVnsaF9E4P3Lw==
From: Bjorn Andersson <andersson@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [GIT PULL] One more Arm64 DeviceTree fix for 7.4
Date: Thu, 10 Dec 2026 21:39:17 -0600
Message-ID: <20261211033918.825137-1-andersson@kernel.org>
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


The following changes since commit 67b58fac77db8d2653e53266f62964cba96397fb:

  arm64: dts: qcom: ipq6018: Drop undocumented 'qcom,ipq6018-wcss-pil' (2026-11-07 18:49:24 -0600)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-arm64-fixes-for-7.4-2

for you to fetch changes up to c9ce314711bc587963f3a2d90400df95eb4e4cf0:

  arm64: dts: qcom: lemans: fix iommus SID mask for ethernet nodes (2026-12-02 16:16:27 -0600)

----------------------------------------------------------------
One more Arm64 DeviceTree fix for 7.4

Fix the incorrect SMMU stream ID for the two Ethernet nodes on Lemans
which are rejected by the hypervisor and results in the platform failing
to boot.

----------------------------------------------------------------
Bartosz Golaszewski (1):
      arm64: dts: qcom: lemans: fix iommus SID mask for ethernet nodes

 arch/arm64/boot/dts/qcom/lemans.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
