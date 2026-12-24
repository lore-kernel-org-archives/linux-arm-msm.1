Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.77.101.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119853;
	b=LI+700mP3aGN8w+rZqNhCnwN5xITN90HGeXH3GIH3XFzAGA8WVliBM6ngtpiPzz03R0q
	 lMJTNvgmTIc2Oz76jIWC5NB+l/ccr/801GPfl+39D5NIz/TBroWjpu4d24HPZNQ7UVXxi
	 XiHqkTl5/ttYbg/JThI1ySS+DqpvYRvQsCVMJiNvP8tbjPQ0tt8z0BD5YkHeRF0dtrIU4
	 oJdzBMP1gdJr/7ttGi5y1pxT02zFbUUZOz2APJvWbkbG7c+Klc6eAX3cgPDkgsWEzU6kT
	 RdIDXQoFR8J1M/bHrFT/LZjzCVogImcas7HE1VSfLekMOQ4TMnQ7WbD2/DP8meC9Sog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119853;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-WP-MailID:X-WP-AV:X-WP-SPAM;
	bh=7dRy9qhqNTPY/SjSbZnJT5Q8H6fAbfBEUYKh2QLH/U8=;
	b=2/R1P55rWwrpycdhQZPj07sTb3m2QIn7Py+7WrY93zx/6Hp7c82fgF1+Umcv5cwFmukh
	 +rjZUZWfN1YbiX1PvQ6BMZyYC4SKwpRuBBpUu9Cea3yTEvrMfG9DA92Qi2wfJ1SbcU+UC
	 k201QwxpY3zFw5Or6b8xFjfuBD6HfMvCtwxqDkGghPwGp3VhQGnCfpEMw59/m+Lj/nfDq
	 ofL73f+BGx4J+9MnPCdpDMrPmJ1mRpE+S+0ig3BB7TWG+ltFj1BieYPzYbJOy7Hu7ia2C
	 DHFYGbSov/Uce/B7WGlpvQJeEsDVn007XJyS4vT7nKqMm1alh0aGU5kMrLb/aguMovw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wp.pl;
	spf=pass smtp.mailfrom=wp.pl;
	dkim=pass header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=piMSfYOQ;
	arc=none smtp.remote-ip=212.77.101.10
Received: from mx3.wp.pl (mx3.wp.pl [212.77.101.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C36C606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 13:44:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C36C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wp.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wp.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=piMSfYOQ
Received: (wp-smtpd smtp.wp.pl 17565 invoked from network); 24 Dec 2026 14:44:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1798119844; bh=7dRy9qhqNTPY/SjSbZnJT5Q8H6fAbfBEUYKh2QLH/U8=;
          h=From:To:Cc:Subject;
          b=piMSfYOQeoAEfgHK/uUw/NiNsubHVaGPbnp0Ld+hEHprXXpaVgP3cqDo7i/u4DvtP
           /WR0IyWfn2E5s97iZQtTU3N4UoLLEX+rN4yzdIv/G/FRB6vQrIJaFtWr4eEtYn9UsD
           6O0GmQ7Ge113zkrgftgs32WhtT1hbTvaVD6RAaT6oewY3ezYBuXY+BVZBxZPsukuSs
           DDKDO3oqvq40pAcKJx2rVJDjJ+yJoTivPB52+MBOk3w+98vrOPaYmJlpqwCkhsQG5Q
           l72rFaasQWJNoPyBbDGKraMQC9S0aoW57ZWKxiGNRCNPliA/zoiKjfY9ezzl2hyWIY
           JhoIqhln+Bwxw==
Received: from D5441 (pub-142.188.multiplay.pl [178.219.142.188])
          (envelope-sender <adamszyma@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP; 24 Dec 2026 14:44:03 +0100
From: Adam Szyma <adamszyma@wp.pl>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: konrad.dybcio@oss.qualcomm.com,
	val@packett.cool,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] arm64: dts: qcom: Add Dell Inspiron 14 Plus 5441
Date: Thu, 24 Dec 2026 14:43:52 +0100
Message-ID: <20261224134354.37472-1-adamszyma@wp.pl>
X-Mailer: git-send-email 2.53.0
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
X-WP-MailID: 992867eb2afea4e0081de9508ae978cf
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 000000D [MbOE]                               

Add the Dell Inspiron 14 Plus 5441 (Snapdragon X Plus, X1P64100).

Tested by booting the DTB built from this series on Ubuntu's
7.2.0-18-qcom-x1e kernel (not on a mainline kernel):
- backlight control, including the brightness keys
- speakers, headphone jack and built-in microphones
- display and audio over DisplayPort on both USB Type-C ports
  (audio checked directly with ALSA)
- suspend and resume (lid)

The headset microphone was not tested. Audio also needs userspace
changes outside this series: an AudioReach topology under the new card
name (tested with a link to the ThinkPad T14s one) and an ALSA UCM
profile for this machine.

Changes in v3:
- add the missing dt-bindings compatible (new patch 1)
- delete the two non-existent speaker nodes, relabel the remaining ones
  and disable swr3 (Konrad)
- add the PWM backlight
- add DisplayPort audio DAI links
- fix the Makefile ordering and whitespace

v2: https://lore.kernel.org/r/20260508050828.7442-1-adamszyma@wp.pl

Adam Szyma (2):
  dt-bindings: arm: qcom: Add Dell Inspiron 14 Plus 5441
  arm64: dts: qcom: Add support for Dell Inspiron 14 Plus 5441

 .../devicetree/bindings/arm/qcom.yaml         |   6 +
 arch/arm64/boot/dts/qcom/Makefile             |   2 +
 .../x1p64100-dell-inspiron-14-plus-5441.dts   | 138 ++++++++++++++++++
 3 files changed, 146 insertions(+)
 create mode 100644 arch/arm64/boot/dts/qcom/x1p64100-dell-inspiron-14-plus-5441.dts

-- 
2.43.0

