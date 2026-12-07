Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634467;
	b=PXuzpBF5Mvze68M4pYO3rd19PfemFt9vEdmf0M2odBslRjk5NUuete1y0NSQ6ZMTzIaa
	 omXiBXw1j6qbSqf1g75EmjPxLWnlEVDrBBdbXgUANPVBWxobDb81NWHorgYRpe/OF+6ls
	 v9w9z6kyPKxwkzZwSnLsJsxQRk6Rnym+OBO4QwXKnvIiBVPAeLPElTd0nN9ljz8f/D1m3
	 /hKV7gkCYWv0XW+m9Flpd+I+6M7Ax0YuxbJXzJ2m5PoRhuVs7EBL6kNROaoBKbWjgEbkI
	 OMa/jueZJ/F/wley+XjerEkSItOm12CmxIndAuP4Fm4a26mbBosEdkXds4aN2LBCIYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634467;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=CeTLfNU3BIgA8ERHlcNjwTTvn8k1MGD//pQXG+CkmZk=;
	b=fhs9RF01qMxlA1/d3hNqYm0FiLR+4J9h2xfRbySG8PrcX7Vo5jq4/suofSJnZ/ZTELSb
	 7N07UMjZPnLOJRfoAHQtU88opbJzySQdasJ9+jKPsJcZ86E03kpbWyC89Tc/5/VHJaIoS
	 NrkPBK/tc3EkltPSVi5cq/uvjn0pJaP9tY+tijWj8CNi9rBtEGuHr3+gZYhDnu8/UtyD/
	 zBuhr9SmDuPvv0rbwzXVvmlBSoH82UqP0+mMPSgqzPDruys4vlYmMiunXzMzpRN/I8xy0
	 BvmNGsAqD64PebtRCaWD00EZ1ahitH91CQ92nhiic3Hgk/3/TmPNEFe+4+WBzaxt/oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=packett.cool;
	spf=pass smtp.mailfrom=packett.cool;
	dkim=pass header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=WZEDnjyQ;
	arc=none smtp.remote-ip=91.218.175.218
Received: from mta0.migadu.com (out-218.mta0.migadu.com [91.218.175.218])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 937D9606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 09:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 937D9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=packett.cool
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=packett.cool
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=WZEDnjyQ
X-Envelope-To: linux-arm-msm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=uYiRfW969UugaEjhackmLDjtmAwk68qZ6QxMQbBMZGo=;
 c=simple/simple; d=packett.cool;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796634464; v=1; x=1797239264;
 b=WZEDnjyQ5ExyyeNQxXwkcdlb5NXPwqJPogbP+rilkRV48xa+p571bSt2QGDWaVugAFlTUYsP
 XUYQm07l+qo7h5zaxGd4Qkbb6esHFENmgCUozcaEUQj1BTD/I+Edm66PNoiBSonSdAaYhnwrIsZ
 3Tp27GbhEQ1asihrandVN+hAgIZXJpQqq7CarEIQIg7xbKzlyFMgvBqvrPR2Rr5SLIH5kKxNGZa
 kFmHtcodiIXCzqpsx2w2At7T3l3jgHIpWZZZUJJ7JUydZppuwNun5+dcd1EkaIElYmT3NrQVOro
 xuGiERx+4zh19t34HmdLgk9ZKvLO2HHETODuaiwuhSdew==
X-Envelope-To: linux-arm-msm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8faee4047bb2473b;
	Mon, 07 Dec 2026 09:07:44 +0000
X-Mizu-Trace-ID: 8faee4047bb2473b
X-Migadu-Flow: FLOW_OUT
From: Val Packett <val@packett.cool>
To: 
Cc: Val Packett <val@packett.cool>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Georgi Djakov <djakov@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH 0/3] Add BWMON nodes for SM8150/SC8180X
Date: Mon,  7 Dec 2026 06:06:49 -0300
Message-ID: <20261207090656.158494-1-val@packett.cool>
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

Prompted by noticing https://patchwork.kernel.org/series/1233922/ :)

This series adds bwmons for sm8150 and sc8180x, based on downstream
sm8150/sdmshrike tables. Tested with tracepoints on sc8180x.

Couldn't find Windows reference for this, but hey it works..

Thanks,
~val

Val Packett (3):
  dt-bindings: interconnect: qcom,msm8998-bwmon: Document SM8150/SC8180X
    BWMON compatibles
  arm64: dts: qcom: sm8150: Add BWMON nodes
  arm64: dts: qcom: sc8180x: Add BWMON nodes

 .../interconnect/qcom,msm8998-bwmon.yaml      |   4 +
 arch/arm64/boot/dts/qcom/sc8180x.dtsi         | 100 ++++++++++++++++++
 arch/arm64/boot/dts/qcom/sm8150.dtsi          | 100 ++++++++++++++++++
 3 files changed, 204 insertions(+)

-- 
2.56.1

