Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798718998;
	b=o/25A9433ipsrhSfBOLjx+H+fajUGP15aXVIpc6XzYW9jK6PaPIFIIYCfj9ff3AhdjQ9
	 ZhOoW0AtKVfvYDJV86v7EYdlRqtgOQBAqOZe/O5gL0bAuA+yGqJFO+TXf58Vosu4HhJGA
	 N3dE+qz+DskdG2yx8hC7cR1UgxM9Y+KK7dF774Q9r9TlPp7F9pOFpkUdVMV53SSXIFi3M
	 ScLNtjZObj8VwWk9yD3NHeWCX+hpXwscw3PZafVZQmTB1dHbu9femymhLmy9Zv6ExLRjH
	 pvkd5dZHlm56RXMI4rqEyKSeQiC/i4TYIpEqWN0Pdm4n+voS9l2Ma0ZgkZqwp3xluVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798718998;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=IXS+K9tyCAAXX74yhFDzsIu4HJCJviywNK1mJOtilGU=;
	b=SLQEoa3KHRj5qnc3De/JVrgPsKmYUBVdFCT7xTKd2hIq6zvYmQHn0Y2j4+iMkLfrKpLX
	 jjcyzFit+8mSFsZI3YHZ7W8Ag51rziQjUprmfgeLaOtVzOXjM2qBJgWuTe7TTcFZFmDs4
	 QVsF14O1BFt6JkxOeRbLyuEGtlov7TFmMd+ho+pvUuZgHYjS56D6dGeRyXVIFRGFzxBax
	 jI/24mWQQj7TdE0PWSNNPUT0sQ1+qIPZ6ILSWXDl9f9BDbWWqLk4i9iD8lCa/lU8vFHiS
	 aIjHa1+THsToem1sarIMVKJnD4Rd21eQPRdD02RxT+6BgabOUN18Mg6pXn7N7IT0x2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=POoZ4pkA;
	arc=none smtp.remote-ip=91.218.175.134
Received: from out-134.mta0.migadu.com (out-134.mta0.migadu.com [91.218.175.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B6E606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 12:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16B6E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=POoZ4pkA
X-Envelope-To: linux-arm-msm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BUSGsktgUEeN8+zpaPiAVXOmEnri34asNKKBDahwIH4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798718994; v=1; x=1799323794;
 b=POoZ4pkAix4StA+LpwWmfyFyJH6U4qvstgi7L+aXEvXf/BOM4YPKAwZ2Om3rSlFBNBxV4GFs
 6GUvOW4L1p7ghQecP+c+qkEMgAQBvVhQbfi4GEtyqq1CQc3YXMgpQSCmOyMSeIb3IkvSfsTJ/5E
 7sefOGdZb7r/xg8NA+vwAXg8=
X-Envelope-To: linux-arm-msm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e1763583943c035e;
	Thu, 31 Dec 2026 12:09:53 +0000
X-Mizu-Trace-ID: e1763583943c035e
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Stephen Boyd <sboyd@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Collins <david.collins@oss.qualcomm.com>,
	Trijal Saha <trijalsaha2012@gmail.com>
Cc: Luka Gejak <luka.gejak@linux.dev>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v2 0/4] spmi: Add a GPIO bus controller
Date: Thu, 31 Dec 2026 13:09:27 +0100
Message-ID: <20261231120937.36072-1-luka.gejak@linux.dev>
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

On the Google Pixel 8 and Pixel 9, the host can only reach the clock
buffer of the modem over an SPMI bus wired to GPIOs. This series adds
a controller for that bus.

The modem uses the same bus once it starts running. Since the controller
cannot detect other masters, the caller has to keep the modem in reset
during a transfer.

Trijal sent v1 and I am picking up v2.

Changes in v2:
- Allow SPMI controllers without registers in a separate patch and use
  the common binding for the GPIO controller.
- Sample data on the falling clock edge, as we already do for the ACK.
- Hold SDATA low before releasing it during arbitration and before the
  sequence start condition.
- Stop clocking the bus on the first GPIO error and still try to
  release both lines.

Link to v1:
https://lore.kernel.org/all/20261231021325.365078-1-trijalsaha2012@gmail.com/

Luka Gejak (1):
  dt-bindings: spmi: Allow controllers without registers

Trijal Saha (3):
  dt-bindings: spmi: Describe an SPMI bus on GPIOs
  spmi: Add a GPIO bus controller
  MAINTAINERS: Add an entry for the SPMI GPIO bus driver

 .../spmi/qcom,glymur-spmi-pmic-arb.yaml       |   3 +
 .../bindings/spmi/qcom,spmi-pmic-arb.yaml     |   1 +
 .../spmi/qcom,x1e80100-spmi-pmic-arb.yaml     |   3 +
 .../devicetree/bindings/spmi/spmi-gpio.yaml   |  61 +++
 .../devicetree/bindings/spmi/spmi.yaml        |   5 +-
 MAINTAINERS                                   |   8 +
 drivers/spmi/Kconfig                          |  16 +
 drivers/spmi/Makefile                         |   1 +
 drivers/spmi/spmi-gpio.c                      | 364 ++++++++++++++++++
 9 files changed, 459 insertions(+), 3 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/spmi/spmi-gpio.yaml
 create mode 100644 drivers/spmi/spmi-gpio.c


base-commit: 82b2a2eebcde98efd5791b269cb9b037b57da4f9
-- 
2.56.1

