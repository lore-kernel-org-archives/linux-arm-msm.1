Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795910357;
	b=nbrLLasVAbcsiwy1PJFV2+UrKp2abfdX7RCNCN1C/qO30ybge8aBmsAkMteOcgwl+Onl
	 OAEzqtSxzxqaYs5a6ntksLzZaw1AbNx+IxbxjjFzfGhlmMtbx/I1bHcl8MApv7DYT+DTT
	 LSbTq04tEkkEeijg/DZGUewTpuGjLnuKDVlnx+cp8YYK0Rf9LhPBwOP220LI1ZOtXLhGN
	 /RxdZ01p9RvjcM5028r5cnvIduiAN/fRG9nxA/qX7Y93HoJVJMnkV6/F2iCFfLH0P8cMC
	 uhv59TDO9lzVtvclCw94+K1KmjTXlrWdaFMnphcMHrnhQvrDL39omQX0MNmNqOKCBsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795910357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xiopjBhBEjczwhgsWUQuOdGd2q2kcbCnBsFfB0xZoB0=;
	b=Yth/ZZaEOIrOf7QVPdXcozMtSc9XAnRaRO9MbAYdOilRckZf2Ca3gEwK/SDAunNtxvB0
	 YaV9h1qLHiiUWXhwpjeNKonfHt78f6+i7DnEC9iyqF06hjWIIg5Qgvk+7k1fPnwfwC1Ft
	 bvEH7aQYmsI0SMUxLJ1oDkh6wU31vQKXBBICVDEWrwhEhUi6B9HMZKLz9O/0KBnNxNTFY
	 CcPs1/TiUMEX/povEROqk9yIOYKCCUvcii32tqxZajiA9a77rCPQBt2alPOa4CjyGQO/U
	 Wq3XybckKc8V4Cme/VilxYypCsSYxkOLRP7VItSXmUxdH/3wLdi6ibsMwvKr00TEWHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lucveq9j;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8314606A339
	for <linux-arm-msm@vger.kernel.org>; Sat, 28 Nov 2026 23:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8314606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lucveq9j
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-491971ac844so8101047f8f.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 28 Nov 2026 15:59:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795910355; x=1796515155; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xiopjBhBEjczwhgsWUQuOdGd2q2kcbCnBsFfB0xZoB0=;
        b=lucveq9jGrk5ELEL5AQrr2ZcrVIBeYN7Crwr1vT8yp4B9Z1V0VKX75vl4NBZVTcD3a
         9ZV9C8DvFMdnw5Yei5VREQN1oQixSVQ2HKo6j63hVDAOKdYJ0p8vEyn0kyDT2S3bDTl/
         AgGEoMhbh/sr+NqGx0hJaESHArVr66xCAgk6ZdZekDE5UEQcUrnu7IJQdr9TiPQaYBtq
         dC1DE/BdowLBuHX3XbRMAUIiXhOIkmo1GXCuahMTo/bVpXopvLjXbGdN4e2knnXk2LEU
         NtZrqBKL12GDKggLdUOEx0hj2JC/dYK4vJauqXimkco08xEWzHMzEq4BXPfF2u52f9PD
         p5Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795910355; x=1796515155;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xiopjBhBEjczwhgsWUQuOdGd2q2kcbCnBsFfB0xZoB0=;
        b=GDOzGXMOcSuDHEy+o9hknUS2xmGbnAxUE1rrMsih9n/reQ1/6ZZ2Ec1KRxrRv++CXL
         NwdSLI4L8L/AaEObcSrizf1p+YSkz3P8V1qjz/D++wX9v/f9+sixjcJM8wfGofnzct6Y
         5WECFddzmrDUf/iAN3AOfFvYr0YF+PObYlGxAONa2H28GVvyOSxOi45JSuM8xlTQdYYy
         SETVOzvLaXIM9kLQ2jz/NU0He0ukwDSBwd7ddhcJtg1AswHRSgEAeh4fmWPJfSQ/qvbD
         XhZ69FAOvf7yGNyV9Mui7J22AQyTwkaOZ/KcgDH+TxZrSQF9ziy/9Q7+U51uAey28/B+
         9LUg==
X-Forwarded-Encrypted: i=1; AL+hErGjVDUqJC9MtxFf+HFq/FI4ZpH5SM9Pk48wkTgOjPM8qJMaRUK8N1QoeCmRii3HenqV2RW+vrDMtJTPfa7R@vger.kernel.org
X-Gm-Message-State: APuU4Z9T9XJXJ71JG3wH5Oub4q3UUD4t4AmRrIwG9Pa3fIBNcU81DMU/
	LXgdeolvvUmLJvZacAkM+MHYLj85VDJVhPhmw4QJ3bvrxFXUDzNhNAdF
X-Gm-Gg: AZFdTZcBoX2ENYGT66mFlqwx0c707RZW4TaLFSi995yyYxDjcWEgvkdTqq+aWc6EfeQ
	I67Z+MWSsDlszsHhTQKxp4YlZ65H8ycszvOPe0+K5XbBfvpmiwTSwQx5cmJLa0BFCMSY2we0iP2
	roZGHawhHeoTlh+EOW1o77ZDHq6us3ChWErSDZSGPdFqImZiGjotXqW1JGXzO1w7Gg73hepiHJs
	N0mKnd3ogklKuiXKAmhhEjVxCJru0qY2KkxTUJumJILRZARmyxVhdtzIwx9j2meeUTBAKpkGrvE
	LqgcAproqV6Hw9ODNnhUEZtxuXVdui4BNPj7+NCLoYByxZJDYkMahriSPIwzLpmU0oHI0Jhi7DV
	P1RK1HNIC9aMlQhtGM7CkfKGxXI8A2tp7ghu+DlbuWaq/UJz5UFu71zcqkWjzjRW8tLjHZYMJ5z
	0lvpl5cIPBs8QSMRRixEAbWn4ozhihF1U6FSuot02ddt38LHxb8tFkc69NtvMN+4hR7VlvRHlDf
	+fm0kyd+p+iqorsA98EfmbtSF2B+Ss2M7j60bwKpGOa2VKKh956cLiY6ObYAHPjARWGYN4c/BQH
	QKeh9gZRFXxY8C2c7nDbOz/K+SCXwBY0XO2iyVYAdb+qpox3TftrhGLba4QT1w4bS8p4/6DXIbc
	=
X-Received: by 2002:a05:600c:5487:b0:4bb:5de1:e92c with SMTP id 5b1f17b1804b1-4bb88813157mr579695665e9.26.1795910354943;
        Sat, 28 Nov 2026 15:59:14 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b2437sm1125648955e9.13.2026.11.28.15.59.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:59:14 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH] arm64: dts: qcom: msm8916: Add mdp0-mem interconnect to mdss_mdp
Date: Sun, 29 Nov 2026 02:59:12 +0300
Message-ID: <20261128235912.978710-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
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

MSM8916 already defines the bimc/snoc interconnect providers and the
qnoc-msm8916 driver is enabled by default on arm64, but the mdss_mdp node
is missing the mdp0-mem interconnect path.

Without it, mdp5 logs "No interconnect support may cause display
underflows!" on boot and does not vote for memory bus bandwidth, leading
to display interface underruns (MDP5_IRQ_INTF1_UNDER_RUN), vblank
timeouts, and subsequent IOMMU context faults under memory/I/O load.

Wire up the mdp0-mem interconnect path from SNOC MASTER_MDP_PORT0 to BIMC
SLAVE_EBI_CH0 as documented in the qcom,mdp5 binding. Tested on Samsung
Galaxy A3 (SM-A300F).

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 arch/arm64/boot/dts/qcom/msm8916.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8916.dtsi b/arch/arm64/boot/dts/qcom/msm8916.dtsi
index e39743e22..c15d13f4b 100644
--- a/arch/arm64/boot/dts/qcom/msm8916.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8916.dtsi
@@ -1588,6 +1588,9 @@
 					      "core",
 					      "vsync";
 
+				interconnects = <&snoc MASTER_MDP_PORT0 &bimc SLAVE_EBI_CH0>;
+				interconnect-names = "mdp0-mem";
+
 				iommus = <&apps_iommu 4>;
 
 				ports {

base-commit: dde0308a2f8867806a444df1fdd7e685b1c56d5b
-- 
2.43.0

