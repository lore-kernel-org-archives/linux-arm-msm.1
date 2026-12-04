Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393473;
	b=MMCktWLrTk49LdenCwcygLAC7LEoBoZcgmo2gdp/+0HX11J32epzvwuL6bJreGHlC4dV
	 gjhUrAT+elzIVsfLUjtx/xQ/V/0k5Gsz4IgvkfD3I/PhJ9H/4iwMDkcz/v8pc+e3oySSS
	 FGw1hcr4RwJMWGPBhEnQEGnyM0Zrn8lc1m5sBsWO24pTqpkb/DZJlMke1HDlkb8lpRSmV
	 +HKBTcGX6FzReLE19fVqoLERskyZUk/SXuJ27T4/bPfrTOa5+QPMFVKJ1d86c9FF0V9So
	 fZvqQte1dzc4icPqvfPTM1o7rVzF6XEns4rPdSePrkvL0ir0ecc0MnMSfExnAwwuRPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9DA8KW2Tu25Ab0mjLpIzfkUtUkYEp5dOfrHfODkhw+I=;
	b=sEjAGWmNZnxOMdSf68NBhA0vUKuOXaUfaEB2QSfWicN1DONyf/600crnO4i8c4MJ5RSP
	 aHqpee1iwODvoyqTeMHRMD4zd4VrlFilQK8GxOMdWy7wkeyqEcg4OCJn9iohOvIg4N7r7
	 +SoSL1ULRsvbBv8XA3Tpi1CN29mSY90oizRgt824AHgniK1uo4T3PKkRJKSpOsBSv84j4
	 zq+SCyzXGhOBa402ABfg0UjKpblfMaF3T18/vCeLfN6yl+8gxErmikeS+QlkIlHUG7Pzy
	 GaJ5aNC0sPenHK0bMwctIif3ZjVyKC4mxZ6tAglec8Y+iuWvxM7Z7iFaEu0gs/APK6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lrQYxttQ;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79E8E606A322
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 14:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79E8E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lrQYxttQ
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so5886985e9.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 06:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796393472; x=1796998272; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9DA8KW2Tu25Ab0mjLpIzfkUtUkYEp5dOfrHfODkhw+I=;
        b=lrQYxttQ+QeDYcaa5HKniI8B7yKIKOBK4KneBTK4U1oStt50ST9Ab0QQTadVmKkkuY
         4XO9AIFY2hvtk7C2MglNzsd2b0Uez2unSeOMbgBd0ie3+APzA0fPOCHlC4CEBPkkI+5z
         E6XYK6r7BzONfwvU84IpFeWqHRg/AEZZ9460b0npIAkb9V1qpPPKxRtB2Mj6IQirBmbd
         KUyKWJQQftzWgLh+RynPxJkWzaU5R4jp9lZFLx3yCrYByBQP0/4rHTiMOOCAlVBId5im
         iwiiHdl+UiE36a0H0caO8KdwDmaL69oa6XMMeAWG4w26t6AeW1IUiQywCHvXbzcLHohL
         iavQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796393472; x=1796998272;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9DA8KW2Tu25Ab0mjLpIzfkUtUkYEp5dOfrHfODkhw+I=;
        b=BSmNFWpyd9RZKlKtNGs2YxYAQe1/grkGpW09VPjDkP6ilc9vqyX4SiexbYhKZXI6/o
         gudpEI1ozCJWBmrIHjg62M3AyPmQ759SQIxIAfnLyDAxYRZiBwOFGNWLmUcEzB9KHSP7
         kRY3aju5oDqwD4jfPH09bPUH25WjU+jf3x541loYgY9hMuA3xyNMnOzCzTX4x15hivU4
         Dywzm7oJ8uIT7LUJ7PLERGO312QSwPaeDFldDIbLxkyCec7LO24aOht6uFOXdFMt4SUq
         0cxc1UQJzJha9X0HRgyLdK/xJgkS9fjqMLf3HnLVAMi7ruYvQEDoqNuP6fm4nosSi8vU
         xmwQ==
X-Gm-Message-State: APuU4Z9vZmxQGvlPIMn/nQ94oDQKxyfmNW7stHrnfHgPzJhG8S8Z6TPZ
	HCIYVGhmCT3b6QKwqH74+A2xy4hC9lvbY73YqDovdHabhH65sbSBvQSqvWFttg==
X-Gm-Gg: AZFdTZcXXyRyboL5sJkaP04MsB9OzswstzY5bqL0DREivI9VNjXMalBxdTSxWtiPGAl
	h2+Zgl16G1VJGotJjxkkfLdyd4inplpXUflu9+Ql8m7JVfhennZgnGiNEOTOBeFPV4kHQPhM8a/
	GwKSjS8V+RcEZgIcIv4KsEoTMIkWtuxIeIhznKFfFRlyQmWYhRhnl1s00RG41yQFp30ra8sNXv1
	7fhglGMJK990f98OZEjUl7akAeJBsYMfGhlWvcbLAqgSPdoGHJwwLfElM1dv+lcu1wN3bHKgET5
	Wv6Y+TseK8IGTX8MDp3xRbo9B8zdC2PZpqEz/gWneTBQO2peQCJWqouaxaDa260yAfIpjCWxMcK
	83OE9GrsoAP+Lr4rcXLbD12tYhdAqzJiUQPEk+/5c5khSEfwXuQSwv551RZvYjf1bCWZMMd2pF2
	g8fKwxK/MHSdi7nKeDmS18hUy609loD59KHMNbu/CMy8/6Wfq1gvWOai/AN10YZOQIVUxSfAiTE
	3Ax4Z00ifcdRZOInLZj/Kdx8LsG2lTboBYcRZWLUOnKBw6d5t6b3UoeK9JATcvdopsLaFq32dVe
	VrgNdCfNffZ8LsVWYQn6wsxofQ7kSNJNh9dEv58u7LH0qiOO7v57AQLq5mTpeh8CKv7KMNor1/X
	TjaLBzD1whA==
X-Received: by 2002:a05:600d:82f2:b0:4bb:6a5a:7834 with SMTP id 5b1f17b1804b1-4bbeb8ae149mr43950465e9.20.1796393471777;
        Fri, 04 Dec 2026 06:11:11 -0800 (PST)
Received: from x230 (gw1.ms-free.net. [185.243.124.10])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2acc6esm61607845e9.14.2026.12.04.06.11.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:11:11 -0800 (PST)
From: Petr Vorel <petr.vorel@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: Petr Vorel <petr.vorel@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	linux-gpio@vger.kernel.org,
	Sreeshankar K <sreeshankar0910@gmail.com>
Subject: [PATCH 0/2] SM7250 pinctrl driver
Date: Fri,  4 Dec 2026 15:10:57 +0100
Message-ID: <20261204141059.90918-1-petr.vorel@gmail.com>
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

Petr Vorel (2):
  dt-bindings: pinctrl: qcom: Add SM7250 TLMM
  pinctrl: qcom: Add SM7250 pinctrl driver

 .../bindings/pinctrl/qcom,sm7250-tlmm.yaml    |  134 ++
 drivers/pinctrl/qcom/Kconfig.msm              |    9 +
 drivers/pinctrl/qcom/Makefile                 |    1 +
 drivers/pinctrl/qcom/pinctrl-sm7250.c         | 1375 +++++++++++++++++
 4 files changed, 1519 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pinctrl/qcom,sm7250-tlmm.yaml
 create mode 100644 drivers/pinctrl/qcom/pinctrl-sm7250.c

-- 
2.56.1

