Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392224;
	b=iXacmDXGEAfEZKik3Kz74KYNN+Rrn3/RFrq9ruPLFw/bfDc7MFB19bKlq6TdhU0nu9W6
	 sJMvlf5EDNEkqF/RSR0FGwP7UUFDtJPBGViLpDBqQKMrzgfDTQzJD1IlZg3ji9hLWE6gP
	 71SR69LcNeIZb2MxlHt6NwPZB9dk38VxbnvrH/CDLwW0cDKwncZtjyuhFisgyLEHYE97o
	 kV4sSSZjuvZt2pL9iJ7b6ZCyjvkOZ1Ncv9UAvTb7pL2IPPVu8h1kPJIaUaX0e9dmQDlR/
	 99fc8jloMhOQQLS0uS4QaCd362Eyxd3JzSig56qnq1bx/6/tINA5pY45JEXmyR/qf8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7LYhrgWg5Uvrfd1BPhTtnO5rtsHm3Mjc9XbrCznNXDg=;
	b=pKFaesMhmSmz+iU6xUeQHh+BtA5Yj75QQOda3TZSQ4l7bUH+vuFY5Kli0/g4AW1v4V2H
	 LRo13/ru+6mCtIOPBroSkDot49Q0BFYyGipKkhFr4hudFIvcjE6LciYmbnF2rkXqtMqzJ
	 /w2RlE1V3ff+JjILhQv18TSjKHcE1WxlEzeqWFBznAfY9K6/HIhwkP43dqjAD0hWFxt4J
	 4Hr3BcjNwX2NIgacivp/vAWBKSLdfx2cLVasRLa1OrztFaEI2mLNq5vkYla8gmX20vyMW
	 +hBCKu+tDsaVPcKv812tWDWnsMw+Z6ZxWfBwPSMjMruhmBwRhydo0CD13K4Rkfg84hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGLBy0K+;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 906DA606A687
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 13:50:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 906DA606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGLBy0K+
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b5489c6b26so608393a91.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 05:50:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796392224; x=1796997024; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7LYhrgWg5Uvrfd1BPhTtnO5rtsHm3Mjc9XbrCznNXDg=;
        b=GGLBy0K+sLUDRo9mRHXffL7WupoSqL74XBDYUi/SGiW2iHzDGzYAMZpP9IsMw3ECA0
         1e2nz30oA0P6pJohMDK9s9fVHLApMLAN1ZSi69bJfC6wYqa4lHB168p5LObtnhi4v+Un
         e/nAMbmaVvCpKM3kGdTQhmIYcEcg8xUP7Yx7ExRHGOv6FaGZ0iZvN9Coi5gKD0M/DoTM
         K+UnEobvy3O4pe60nsJG8FKSztSqelGxx7RQaayRrcJVtkQec+MZq26ZfiVi6wby10kg
         7zAY1SXZovQF8ZJnFqxfMoA8MOHqlzFbR/cPaiyVRRvbNXCgKvZ+Siu6ftcYxgLp7OTZ
         k0eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392224; x=1796997024;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7LYhrgWg5Uvrfd1BPhTtnO5rtsHm3Mjc9XbrCznNXDg=;
        b=WthnYnVEwgXhnJCyeDAQeFmgHsfJ9hpUurH4j1hJvC8uCF1+dvpRiLx7wKhoUlMmkv
         ufdGvFDQpXGJ/YZVAnfyJXt9+/BvLrCFGXHS9UIOtDNC6NHl1fXB5w8g0hrnUgRQ9cKU
         dd7xyL98Gmf6cBWsq4b/jvlOETcvv7Q/dsmblWCkxTgsgn0W4SssEU59X4yW1XUBrrQx
         XLD5ad+omNBZ6ahNd7Dh0ibAWL4bcr2k/WskApa/8UMm7ELuqNO/l+YzjTfqSJihs50L
         ApaQObGL7Xs7FDellUaVEwIm2cexoUbKGl4DIVFjxujjaCi7R2evJQjefGJ+xVx7cWBq
         SgnQ==
X-Forwarded-Encrypted: i=1; AL+hErEbLU62T/HSf0HkiJL0zVXyi4m6VGpJl6feHKsSF9mSrPv8HULXSF0AF+nhZbUHGuo8MUVuNMlX5dBNIc9J@vger.kernel.org
X-Gm-Message-State: AB4q+uE3bYlepZWfwpYn9vat4iaCwRVT/zRNXyNnNQK7o0WM8LoDKaCD
	PhwKGL6qC9WjNm8rMslXu0uBc3WxVjQKxVWmIY7OfaxtJslfFRmhtajM
X-Gm-Gg: AZFdTZcL9WEd/X3WGD51eZvvpvRZ6VuRn6mt7vBxBeBiWzB6MpcB/NnGM+GBCA30ouQ
	EaSd3HnYpPrED1NvBRdwkw5lIjG0j+R5dtbYDM3GizCXPfl+Sur9JYLc5JADkp2wcMKVFBBkV4T
	OoNMLM+H354x9ZJlMP5uC5TcLzf9Q6hdBU1IdLJ1F2xEbz74o01ADvMfVh22BQZnbbeG6KoBc6r
	0seaUj8gurkaezc2F7+hfsUkte8dzGnYa2PvmmKkSarnsiG2uBzBYD2kWtw1ssy9UBt4Gd4Vv9E
	vdUfBs631MzNjrIXN05HdrGe1Lgz956L0G8Socd6oR2JEHVKWpA+qnwp74yYk8a9pH3ixlXeZl7
	QZuC0xNMT6CviQfTaZXvbssMzbKGr5d0M8Z6ulnJMExaVLMBh4khkXWpSKG8iGSo40/7dK7/Lkc
	YIOLzZb5aQFIC7xnFmHb5fh6IW6/7MlJBuDvs7z//C0H6v66ar4DVczOXrE+Ke0Kf83udbq4xSQ
	hZr+8p2/z8d2WZAgkY+UVU65R0/n2vQXqEB7Pbx4FEKy4/f6vTxRYBIPzEqEoXl+aD/EkoEJbVr
	5jp6fypv/F2cZKSp8Hay8TCOYqn6kNeuNqlX1RqsTMgp54NjLUTjFBA=
X-Received: by 2002:a17:90b:3990:b0:3b3:b858:cc92 with SMTP id 98e67ed59e1d1-3b5e0687e3cmr1783297a91.63.1796392223731;
        Fri, 04 Dec 2026 05:50:23 -0800 (PST)
Received: from [127.0.1.1] ([2404:c0:aa07:ccec:f361:9a05:2119:fd16])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de134963easm1588796b3a.48.2026.12.04.05.50.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:50:23 -0800 (PST)
From: Hikmah Gumelar <hikmahgumelar@gmail.com>
Date: Fri, 04 Dec 2026 20:49:53 +0700
Subject: [PATCH v6 1/3] clk: qcom: gcc-msm8953: fix csi_phytimer_clk_src
 100MHz parent
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-xiaomi-tissot-lkml-v6-v6-1-385bf76f42d5@gmail.com>
References: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
In-Reply-To: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>, 
 Tuan Kiet Huynh <huynhtuankiet33@gmail.com>, linux-arm-msm@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 Hikmah Gumelar <hikmahgumelar@gmail.com>
X-Mailer: b4 0.14.2

The 100 MHz entry in ftbl_csi_phytimer_clk_src selects P_GPLL0_DIV2
with a divider of 4, leaving gcc_camss_csi0phytimer_clk stuck off on
MSM8953 platforms.

Switch the 100 MHz parent to P_GPLL0 with a divider of 8 (800 MHz / 8 =
100 MHz), matching the downstream MSM8953 GCC clock table and verified
on MSM8953 hardware with CAMSS CSIPHY enabled.

Fixes: 9bb6cfc3c77e ("clk: qcom: Add Global Clock Controller driver for MSM8953")
Signed-off-by: Hikmah Gumelar <hikmahgumelar@gmail.com>
---
 drivers/clk/qcom/gcc-msm8953.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/gcc-msm8953.c b/drivers/clk/qcom/gcc-msm8953.c
index 8fe1d3e421440c42e50fdee1ccfc8cc91794707e..8aec5600e8375752a7882f15fb978bad5309da28 100644
--- a/drivers/clk/qcom/gcc-msm8953.c
+++ b/drivers/clk/qcom/gcc-msm8953.c
@@ -964,7 +964,7 @@ static struct clk_rcg2 csi2p_clk_src = {
 };
 
 static const struct freq_tbl ftbl_csi_phytimer_clk_src[] = {
-	F(100000000, P_GPLL0_DIV2, 4, 0, 0),
+	F(100000000, P_GPLL0, 8, 0, 0),
 	F(200000000, P_GPLL0, 4, 0, 0),
 	F(266670000, P_GPLL0, 3, 0, 0),
 	{ }

-- 
2.47.3

