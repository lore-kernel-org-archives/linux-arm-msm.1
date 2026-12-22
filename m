Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975006;
	b=N+fVEhjKAmS6M994OvjIvUEH+LaQfbrwPpaRix+Aar+Ork8BQqS1CArWZpzTmSOtNQle
	 n1JX3WlC8Vfie1eLMMA6LxAcgxWdYhdAnCGSidmmH11+GYDqP/FP5QSVulhxJ3yZEUIfz
	 wONtGro/Wb7HpJPkV5RrP7R66l2THcVWwbgG4WzUw6woGBGE6D9TQBGEM22kB+YINR6hm
	 9vZh1bVifI0KhCaNjbQgHFb3AgRzN7f5DsNwib6dihBOF1lVItCFcJEaUBgwOfdidmDVN
	 oJB4TNDbU9JWQr+u1moqbx214T+XTFNfQ3cJe2TSYSjBGrwjAj2N/0NneIKnDCGoCUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uwSkUvnW8DCqSl5KUlHPbkOgDrcUozj0eJGV4v4Id9Y=;
	b=lsnga7pUE9iwTyRzkB68Dx9BuyjgIaQSp799t/sPuuswZ3N9ZLboBJp6osnivBbPkjkc
	 LOk5Md2cF2Xw0axBu2FaaAIyH+cg09ey9FqwATyNR0Uu5Za3qtk79LpLtjfDZu0XhfNSh
	 aykP/XcMN+fE4pOrnGffZzspsPDOMBkeo+hTxYucx7rTTFNl/qMoVqkEvTDPFDdjrPvbi
	 50XfhyPwAwZ8LaB1eZEQmI+FQPWu8pbmyZVePJBibP5Usri06Wxyfk6/7og1c0F7qqmub
	 0dkO2jOmt4wa3nBDQ19LBek88iD6HJY+7y2mRD3UKPfrPO6Ru+ESMMPayG1OLBqT1Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="f73C/+ev";
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F305E606A338
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 21:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F305E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=f73C/+ev
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so1490363a12.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 13:30:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797975004; x=1798579804; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uwSkUvnW8DCqSl5KUlHPbkOgDrcUozj0eJGV4v4Id9Y=;
        b=f73C/+evJMzKAVm9tbKrMIj9yF9xjxoSlznP51/2kD/fEANH3wLdRCDhj4Dt67TNMr
         3QUfF3Agp0v5MFNkoyfk0oizjoMmrMBGSGm81YPUiZ/pxHHz8jCO+KUr40ShcSkje2jW
         yLKeC0c6nSPGztrkHIQI0C6TqiUVbA5Q/WvEVRq3a3srbzP0HMI5fyqDORtfEAO7kS/E
         KitQpX0yuwJviMh2FoDGs+9dozi/C83Sx47obv88RRUfWNRGPpdb5BlNR24or+QbwH1H
         xQBbgkQhq8s6p6zbQCUZzSLeTa8V86uq+L7ggFsz1nQNCRqHPpMwDs0xaIwufJ2r4NdF
         ZLgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975004; x=1798579804;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uwSkUvnW8DCqSl5KUlHPbkOgDrcUozj0eJGV4v4Id9Y=;
        b=PoSchUeXtwggmVVyPzyjgRhI/cZFZfDXte8ykzyOWzvQSnGfihQeEHR+fkeZTZV++2
         RXp3gLQ+F1549p3ZlIz6Jy7Tcwf5E+bF6AC9GDAxsd0v8b0h5kwmkVCdstfmiSGS3v59
         xAVFlSxMe7L58LivB9NFB+r+PY/T8IA/5pcuMqvIRYK/UURdRmMI3b8ZW4LKxp8IamhU
         7851QTAc9GT0rKOXdmkAYNCwfdMO89d3u7GLWxsb76Z0mR/UPcwkBSjC7kpPWdK0LEVB
         JiMr32M/ikgsO3gbVMP1DOfNmZCyXMXsIltBp+r4ToSHIUbRz38k4DZhI1Y8mLA1FNts
         A0UQ==
X-Forwarded-Encrypted: i=1; AL+hErFIIxTViYbTSnMBn6EjVSS39XuG49XvWtiKvVHFlzQphj3fKvfQ9MMkzYZamjK9CwjjtgNruMj5eBbK4SJK@vger.kernel.org
X-Gm-Message-State: AB4q+uHJBQhE5NiNeS+mzI9iMFqX1nWZADjWyiID5/coXIF7TqYY0yUP
	xGTvaTmNteRdlFhUwsKrtZJVp6idU29ji+KtGSSynI850ICi9kgMHO3K/QnluzXErQ==
X-Gm-Gg: AZFdTZdpE8BTHJ8HuZ7enmUTJRcpqhrewb5XhCJgY4NQbnbkCdJmkypKbS468i3wkQM
	nY6AzqERXurJlXVeX5KWx02zonORU4NEk8J/oUTayTMd5VsNJzPy+5V7HluQUm/uIxwjoDguOcv
	wTH1ZdWZcjQgvkLs49YIFTPrkbR3vxnLt2AxADmfVZ810y2B4pJyLDm5cCJM1f3ltnlhpsSr8CN
	vOCPDsHluOeS6AUZ9OET9xkkeED8inDtr+gmrMUGW4SKrg4MJe48m2nvx+H0uUQ/oXunKh6ROZf
	R4zJGi0vFxC20N8rrUXknsER84Rya6d9ZmJ+zxvm7udJlA72AmNUbTwEJIncGw04mwClqm5iMVy
	Q5LRJkzlyspKEk7Zy3qM0CK7vINUHjw12cBoeKRF/8AiBzlhXLvZa/Y+RWddml6utDlu6JXY7QL
	SXo7UIzE1W8zTKe1lO4r+Tfu+rv5Yo1eLQPLdN1j6vsK6dRC9q1u/gFBS9B/bh2DCvZv50jeJuz
	GG9PuN+Q90ah7RAabyIIjAd693uHggfGLPNn6F0tXz0EmyTX4OpCCA9lkqNMvVVb/6npz3IUUm+
	2/yi73XTVwUu5JIeUXp33tqbOO1nHcZgB2wHOq4W2v3rWSb83UcLnlCIkEJxVKV1UxCOqmeAUdt
	Ai0oXDf1pycwp28l2IbjZ2JWfD3amukkzD3nDVzDueJNCXl890uYvUMIADko0SO6+thNyOgRZcW
	b3+iLpvMIJrBAr+5wgvGNCVvDL2tQT/qITZeZrMc2HJMu5jBdSTCpQAV75xZJnjapc14KmWOcDg
	uRhH8GOE/jDeyctftMDE1sMRcWlHD6c5u7ZgcGvF3Xu6ygwRZHGWca0v6uiPRxwC3B1TBl/xafT
	ZchdKBMirVCS9zGRNTZ9QM6lspytfhE=
X-Received: by 2002:a05:6402:cd8c:10b0:6d1:c8a5:cadf with SMTP id 4fb4d7f45d1cf-6d2ffda18d9mr1461082a12.37.1797975003966;
        Tue, 22 Dec 2026 13:30:03 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d077ef6f15sm2202864a12.26.2026.12.22.13.30.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:30:03 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Taniya Das <taniya.das@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Marko <robimarko@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] clk: qcom: gcc-ipq8074: pass the USB3 PHY PIPE clocks through DT
Date: Tue, 22 Dec 2026 22:29:58 +0100
Message-ID: <20261222213001.1600696-1-julius@bairaktaris.de>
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

The two QMP USB3 PHYs of the IPQ8074 feed their PIPE clocks into GCC. The
binding does not list them, and GCC finds them only by their global names.
The PIPE clocks of the PCIe PHYs are inputs already. Do the same for USB3.

GCC falls back to the global names, so existing device trees keep working
and the patches can go through the clock and the DT branch separately.

Tested on a Xiaomi AX3600 with kernel 7.3.10 and both controllers enabled:
clk_summary shows the PHY clocks as parents of usb0_pipe_clk_src and
usb1_pipe_clk_src, and the first xHCI controller registers. The second one
stops earlier, because its USB2 PHY gets no PLL lock on this board, which
has no USB port.

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (3):
  dt-bindings: clock: qcom,gcc-ipq8074: Allow the USB3 PHY PIPE clocks
  clk: qcom: gcc-ipq8074: Align the USB3 PIPE inputs with the binding
  arm64: dts: qcom: ipq8074: Pass the USB3 PHY PIPE clocks to GCC

 .../devicetree/bindings/clock/qcom,gcc-ipq8074.yaml       | 4 ++++
 arch/arm64/boot/dts/qcom/ipq8074.dtsi                     | 8 ++++++--
 drivers/clk/qcom/gcc-ipq8074.c                            | 4 ++--
 3 files changed, 12 insertions(+), 4 deletions(-)


base-commit: fe13a9e3e62e03e2d6daa2754c77a6377b1b12da
-- 
2.53.0

