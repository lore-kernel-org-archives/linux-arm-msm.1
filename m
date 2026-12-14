Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287154;
	b=0g62RLLsLAowaxVbZR7ejktvIpYDjfBGMmiPsQ7aSVVQJXyyHajlqQN6EozimhlBn+G6
	 ao4WdkKixchB7JwdIHysBtEnPQ+bxtwxP9HosoQWP/5DMqJ+OEQ5ni/nCKaBQdtc2byOx
	 MbDuhSZDAXwcE6mawzjyXQF+Wk6E1pTGz8LbHUnVh+id2DMkFtzUrKpQwwfcE7d7XvBzE
	 jPVnAdDvsoQjKWHTx+dIwm6zzEXz69a4VSob1nnmK2zXwnc2MIVZLBn4FlxIT5zmGHlQU
	 RlH2eB4q1KUNyp4RiJeCqmkksaRSXQaHl3mrHiP4vdiLhlvoYeVta9L7SOE2xjsi42Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287154;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XdmDua7tLw1OWGcRvZplwRUsMlDGzNM6qlWnfbJRAaA=;
	b=faP1hspd5AJcdRoESt88nCXmmnVsLPLF1YshWXd/zit3gCRbLzjDLtCwqEXGZECaZ5/j
	 +LOBLi9ISdKmghyfn+4aK9stFAGXTkn2gN893tKBmAVXeDcYlIjjK8Q/xopEOWgZbDLaq
	 +auzsHQL7ALjodNJG3PC10pPZZc+ak+D9/vAodxfsSV5/I3/UYnAHkcJv2ORhuAQb55xA
	 zzcTuCj3ANarnYBc7IvJ/ZXRK5fiHV4b5h2oamnCna2dKf0tceDlFXvZQyheEl71uT859
	 D3MkJ/kwu4iJwZPw3YRFT4OPciu5nLl5Xu6uFyb1r0Kkwc6u110KqjwsJsxK7uG3Daw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qfur8Epi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E08D6606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 22:25:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qfur8Epi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B22401F00936;
	Mon, 14 Dec 2026 22:25:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797287153;
	bh=XdmDua7tLw1OWGcRvZplwRUsMlDGzNM6qlWnfbJRAaA=;
	h=From:To:Cc:Subject:Date;
	b=Qfur8Epi2R+06QFEiJxjwtDf54bswJB/Z+nqc35ItKd5HYOEkJmlIoBLAl9Cxr6CC
	 4jDmEVxklH7YBoL7tddTaeYjmiKASO4Yq4KR+/eGeZ+wfSqE6ueb7VOAE2lNM6gM/y
	 WcU8LL6hznf4/9Px2eu1r55uLPCHbsIV96rXfbohywAxyssp8/3uQKXFQvw3pz2IGg
	 YNQNHtnnrzXOLhuG0Ea67YMiu2krAYpLxLd4PyCXQAQArb3ze8Uuc2gCNLBX/bvdSC
	 1Sn6RFmaViE/8YyekJ35jZQSyyf6e24x3ZyeGuAHvsEmol+8C8HOiwPPRYhLAOpw9a
	 yfrpbZLmV02TQ==
From: Bjorn Andersson <andersson@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Lorenzo Golluscio <gollusciolorenzo@gmail.com>,
	Shawn Guo <shengchao.guo@oss.qualcomm.com>,
	Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>,
	Sreeshankar K <sreeshankar0910@gmail.com>,
	Xilin Wu <sophon@radxa.com>
Subject: [GIT PULL] More Qualcomm driver updates for v7.5
Date: Mon, 14 Dec 2026 16:25:49 -0600
Message-ID: <20261214222550.1458062-1-andersson@kernel.org>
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


The following changes since commit 584226828529dcf48627161c0f89d170fbb33c37:

  soc: qcom: pd-mapper: Add support for Qualcomm Maili pd-mapper (2026-12-09 12:48:52 -0600)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-drivers-for-7.5-3

for you to fetch changes up to 6a303ed5f5d03d367491956d2c0cc996df75ef0a:

  dt-bindings: firmware: qcom,scm: Document SM7250 SCM (2026-12-13 21:48:46 -0600)

----------------------------------------------------------------
More Qualcomm driver updates for v7.5

Recognize the Nord-based IQ10800MD used on the Dragonwing IQ10 RRD
board, and distinguish the Nord SA8797P from the QAM8797P and QAM8397P
Snapdragon Ride modules in socinfo.

Enable EFI variable access through QSEECOM on the Radxa Dragon Q6A.
Preserve VMIDs 32 and above in the SCM memory ownership bitmap so
memory assigned to those VMs can be assigned back. Let PAS callers
initialize a context in caller-provided storage without allocating it.

Install the GPR receive callback before client probe so synchronous
commands issued during probe can receive their replies. Drain APR/GPR
receive work on device removal to prevent callbacks from accessing
freed device state.

Document the SM7250 SCM compatible in the DeviceTree binding.

----------------------------------------------------------------
Lorenzo Golluscio (2):
      soc: qcom: apr: Install GPR callback before client probe
      soc: qcom: apr: Flush RX workqueue on device removal

Mukesh Ojha (1):
      firmware: qcom: pas: add qcom_pas_context_init() for pre-allocated context

Ramon Jesus Miranda (1):
      firmware: qcom: scm: Keep VMIDs >= 32 in qcom_scm_assign_mem()

Shawn Guo (2):
      soc: qcom: socinfo: Correct SoC ID for Nord SA8797P
      soc: qcom: socinfo: Add SoC ID for IQ10800MD

Sreeshankar K (1):
      dt-bindings: firmware: qcom,scm: Document SM7250 SCM

Xilin Wu (1):
      firmware: qcom: scm: Allow QSEECOM for Radxa Dragon Q6A

 .../devicetree/bindings/firmware/qcom,scm.yaml     |  1 +
 drivers/firmware/qcom/qcom_pas.c                   | 26 +++++++++++++++++----
 drivers/firmware/qcom/qcom_scm.c                   |  7 +++---
 drivers/soc/qcom/apr.c                             | 27 +++++++++++++++++-----
 drivers/soc/qcom/mdt_loader.c                      |  4 ++--
 drivers/soc/qcom/socinfo.c                         |  4 +++-
 include/linux/firmware/qcom/qcom_pas.h             |  2 ++
 include/linux/soc/qcom/socinfo.h                   |  4 +++-
 8 files changed, 58 insertions(+), 17 deletions(-)
