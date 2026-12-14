Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287078;
	b=cZ238UviLLpD6MSNa7AzVm28ZTmX6FJ5fRu8fj8Nj3PRCqrl5kS+sq3UhuLemRfRBcDb
	 DbmjZVg9bMCoVQCLOfsbOTXepmd4/lCb31GCRNUn7WMkqb26ND3HR6ogeRnEQwMz7STkn
	 j6AbDu/0h96J4NlOB2BC+RiNYT1RX45Jo1SxMY7h8cvZBLHcAOmv4GITZyJtAjDIfZJ9h
	 7yc8p4kw7icU79czVi2+NZhfCyDeV5Aw1yg2bmjLVG0TO/3Z4os7k1owGNyRlGlachXp5
	 QAIp7oglpOu/owusVIFGinMFT7RSW7MKVHazluBEFsAWaQon47ZFyxEQSajlDHte4nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287078;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uJfdGRtsSKee0iKG6IdUinGHWBaPBqBrLCzkusX/iuE=;
	b=t6mbzvxBbgd9MxQijmvltEMtw98QzEzmS1BlTe3awdfG6Xslgtp4rYZNwMHhgiUY9+Ok
	 G6ISYGHIIKwryFeXpJ5if5SlcIlAVsb1pLarv6Vwph3kqkpizDz5sUKw+5n8MIzzUJ1rc
	 uAkFv5ok8lG/3SV66YTfPrgZWQKk2lCze5Wff1w6RuZ6EXxE9lDLksaTOR02hQPPynaQw
	 AHl5pdvoRNIlBGsfwfrQBs9l/IHrWTF0gGNZ3JkrBqK/OATzOfFHEPCharAQYql37rLax
	 2n+jWjSlfWRZpt7xMl6EaAoPlrQJJPUlcPzxFJeybhQn7JZ2sEFim1scTVEeulFyckA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQhCCfCB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A0F6606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 22:24:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQhCCfCB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F75F1F00936;
	Mon, 14 Dec 2026 22:24:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797287077;
	bh=uJfdGRtsSKee0iKG6IdUinGHWBaPBqBrLCzkusX/iuE=;
	h=From:To:Cc:Subject:Date;
	b=dQhCCfCBq4G82ezM6z5OPEi+wcuuTOgEX+aURg7NQLAK4cx+8QQ1cimo2algKICx3
	 PiD+f1EFhtSvLQylqDBLutoQTgY0d9VJCKIQAFj+YNFHX4zaa+n6hldVjXNCZresN6
	 OUtB7saL3CN2PpqsTErhQ7cPfa4frLGun8odBA1IIqCUKhqFet2jtroQfRfSLwcbOY
	 3fHZJFfgoTjuRwltaM7a2liA+k47JimP9+bPsRZJBkbZiNnu/qRKxjVumAQOaiiBDz
	 SfyhcUawKWjXvWFDcD0BOqMrzjhKM9xOZEpdK14C0Xyd1fVrGayOtsbytEXaKVkC1o
	 pmiRB3wmIgjnw==
From: Bjorn Andersson <andersson@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	David Heidelberg <david@ixit.cz>
Subject: [GIT PULL] More Qualcomm Arm64 defconfig updates for v7.5
Date: Mon, 14 Dec 2026 16:24:34 -0600
Message-ID: <20261214222435.1457879-1-andersson@kernel.org>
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


The following changes since commit 0b7588cf614726a2e1ec445975d63813e34daab7:

  arm64: defconfig: Enable PCM1681 and ADAU1977-I2C drivers (2026-12-09 12:47:46 -0600)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-arm64-defconfig-for-7.5-3

for you to fetch changes up to 03074d04ddebcff4b0f2a78f8b135dbfbcc54bcf:

  arm64: defconfig: Add modules for Qualcomm charger and RRADC (2026-12-13 10:16:54 -0600)

----------------------------------------------------------------
More Qualcomm Arm64 defconfig updates for v7.5

Enable the Maxim MAX17201/MAX17205 fuel-gauge driver as a module for the
Google Pixel 3 and Pixel 3 XL.

Switch the TI bq27xxx fuel-gauge driver from built-in to modular and
enable the Qualcomm SMB2 charger and SPMI round-robin ADC (RRADC)
drivers as modules. These changes prepare for linking the fuel gauge
to the charger on the OnePlus 6 and 6T.

----------------------------------------------------------------
David Heidelberg (3):
      arm64: defconfig: Enable Maxim MAX1720x fuel gauge
      arm64: defconfig: Move bq27xxx into a module
      arm64: defconfig: Add modules for Qualcomm charger and RRADC

 arch/arm64/configs/defconfig | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)
