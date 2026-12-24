Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125115;
	b=fEnGtOnJPmINxvnxWZzcC7rSzYxE1w50hbXljCx/tMu6eZKdfUCjDIG2Rg+yXAQJon0e
	 zVPLI/WGKeC20iIdf87llXYbCMblXWkKLyXYuCulYFB+gpZVXsDld1LGYL2dW8wiQGJRA
	 AzG9UOXQXCGwFZRUIfOm8sj1AioWQsoOJC75mV8aE6PYDswqr1sEMSAyBNRS553ZlJFjX
	 29OmnlTLdL+Kq6cEVTdpT42wSxgIGrBVl3dHfn9vLIXV0V9HOJ8MItXaRXNs6g8LrR6Jd
	 5z9/5pMkQF8XGV84FZGH/Lu6dx23QmKb30ID1ThL3sBu3pRKs4P4Zw+lFxqUVqoBx5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=eelD0mov6ctDTaHVq2NGVyyNh0+0glBWT8ZE9R6ltW8=;
	b=Z9+pknP2YA3+O2soCfYidOp9pFpz/6ycqN1VjH5s1AEiQRXyaL5YMb4DCik68azzUz2p
	 wPfbn1DUxmAu5EWLpyMHub11km2yZkjHfZm828LOdSRl6LLk8xorgWLmgkvRwxHW1ZMAc
	 kNso5Iqe0EpdIZwXvgtMr+HdYt0YbRrIpGjimZsbt/xlTKFr/NT7i2nuVE6iH9tNf/G8Y
	 vnTFr9jAji9ekvd7ckE+JT8uMZfdIU/dJTtnE/NrAUD+7OBFuBcxyMDOSRjhRoaylvgIt
	 O5eXpH0TMWL0eW3ZUu+Qli+Ze1DSz77AsfkzpoTt6bakjVz/bYUL3OccrJVzbtv0Lhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="g8Spx/st";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E494606A6A7
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 15:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E494606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8Spx/st
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3282db206d3so2469912eec.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 07:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798125112; x=1798729912; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eelD0mov6ctDTaHVq2NGVyyNh0+0glBWT8ZE9R6ltW8=;
        b=g8Spx/stVnO//GC9h1QPJ+Bqa7pHbNGADXJSvAsfqRLH5Nhe9Ragy9Tp8zhE5so1qj
         wCGGT3lHsa16a2j0KRrO4MXd7sC1vrmInvrAC6AnrAqiSgUjaGzilBnLEevtAFujKczQ
         kxcSp7BW1bqAN7NiCKTgiC0ia9CBhvVQPAZipXWkiI6AgVfr7cIKIl9BiQnQBH4J6yo5
         zIxlm+hWUWFM5TTJr+4iaAuPZFk6EAdCvSNCWifkaz5/takMvXAb20q3RSq0xzMeYgow
         6zzs6F8zVFOo43+gCmtUHA/TzWJ9FeJFwIyaiwaNiB7nfW9nban50tVMcP4MYiTzaLFg
         tCQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798125112; x=1798729912;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eelD0mov6ctDTaHVq2NGVyyNh0+0glBWT8ZE9R6ltW8=;
        b=Zq2IxY9HNJOM2vk2Mqo6v+t4ZG0uVniNadMFePzb6XVNwnP/+dhxAduAWERgFNP1bt
         N8LTt1a9CDRf370+CgrFg9C4qEIZMmhbMetu8jY39oNcAQ/ztdjxoK+BbK0oI6/+wuw3
         Yf9f2z4ORsDnCvZ8rpEiBk8xsw+q7ODbMej+7xwvtBgiXCfTArG2rYk3VVGNImpolBqI
         GRCmqQKmoimXwU48f3GHeLdqq+yEGfzY1hZZcpRoY4DiigPqdNZQ6bSte2WI61ZGhWhW
         XRjyoAAuMnrbB/QuAdHMbnhscSSehzSo2M4ZbHYUbzwbyvIlF2531ZgzJMrd4DFvYh0j
         tQAw==
X-Forwarded-Encrypted: i=1; AL+hErFN+GxK5XHTswj37MXQxlh5Lj6ioX0KbtCoTz/i/a33VYo3CfLo4eZek+3osOS955CbYAKRNqRPZRzanghS@vger.kernel.org
X-Gm-Message-State: AB4q+uHG4Ihto2AxE4JNdEb97jFf9MHiBlKvQy48fxgbQf/AQ0j6skiF
	v7YP/mDH0SZUWVAPEPUyziNp+2Fobzv4fi8A+PGl1qyBZKD9HOPhHq0W
X-Gm-Gg: AZFdTZfJLRG9qP/Cty4BE0qbcYdwZAyA5KClMxtGzH2W0zadVRbetvELEh8NmoZhbZM
	NosnjtWgFln6/Xq4CaecVaTJOCIiZuXGw+DD+NlvDs51VCIrs+Q8npKhvu88t/OvniINxjxAKms
	7fPzjeeIfRngo18/GAJjcGHhfrouVE77hrMwDAdBUJh/I5m6M2mzGYTkPfd8yb5Hz8aOa9FMSgY
	g+M1gvIQT2VtPIoqqj7XtnNEOhG/jYRK4yvreYXMsMlcfVFOUB0vj0Nl/XmgZI6oy5kiDNnac7m
	87SEr+VMDDXV4UNZ/tzBnNectScNK1It4LhjtqXZSU9M4cs1HDTYY9FtB4HNM40ECwXBnFFLFSU
	+In/gZu+lH5FfzjBDiTOAI/63QdZziesbXytBNfuar6Ty1wFe2c+SsifjW2WhqgCbeiDq0Wz9b6
	I4KCuZhchVRSNPdb/D57SSn32/36rWaEbz0ZTMMYmpLe0Dh/3AqgIMoN5fznkxOH6P7aFoPUZWf
	fKnuK/ueuyNOEJqtTBdJcFpV0PTJMZ60NUGMXi0RH1WCP9mmCXWGdZNE05b3EJZiz5W9JAKsudl
	6tThYcSmAgC4qa+JooDCn1Vto9Ho/lRyz4TEF/gQchU79+u+Db5uHTVZeKJEKQ==
X-Received: by 2002:a05:7300:2302:b0:377:678:2309 with SMTP id 5a478bee46e88-38b2790fa5fmr12750371eec.15.1798125112328;
        Thu, 24 Dec 2026 07:11:52 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm52429379eec.18.2026.12.24.07.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:11:52 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Thu, 24 Dec 2026 12:11:38 -0300
Subject: [PATCH 2/2] arm64: dts: qcom: sdm630: Drop the bandwidth from the
 MDP OPP table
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
Message-Id: <20261224-sdm630-mdp-opp-bandwidth-v1-2-1784b7bd0b46@gmail.com>
References: <20261224-sdm630-mdp-opp-bandwidth-v1-0-1784b7bd0b46@gmail.com>
In-Reply-To: <20261224-sdm630-mdp-opp-bandwidth-v1-0-1784b7bd0b46@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, 
 Dang Huynh <dang.huynh@mainlining.org>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798125099; l=1840;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=3sNwPbs8GAnd73vnSf9wwDPLfsDbgebTcrnu0eOHI3Y=;
 b=t65qb47F97kaH9qotpre07uaGJjKqHMJISAxXaOmfQ71JsUuFOWxNva3+arzBAaro1pq/Wdgp
 TAMA/iioa7BCuQlGelQ3w/WJtemR5x/NJ1hKsKChnGJzGF3ED635WIf
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

mdp_opp_table ties a bandwidth on the MDP's three paths to each core
clock rate, which no other Qualcomm MDP or DPU OPP table does. The DPU
driver votes on the two memory paths itself, and the MDSS node now has
the third, to the registers, as cpu-cfg.

Since commit 811c38907eab ("drm/msm/dpu: Drop sneaky
dev_pm_opp_set_rate(0)") the table's votes are not dropped when the
display is off. A Motorola Moto X4 with the display off still requests
6400000 kBps on each memory path and 160000 kBps on the register path.

Drop opp-peak-kBps from the table.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 arch/arm64/boot/dts/qcom/sdm630.dtsi | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sdm630.dtsi b/arch/arm64/boot/dts/qcom/sdm630.dtsi
index 517462eb7489..e863d40142ef 100644
--- a/arch/arm64/boot/dts/qcom/sdm630.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm630.dtsi
@@ -1659,27 +1659,22 @@ mdp_opp_table: opp-table {
 
 					opp-150000000 {
 						opp-hz = /bits/ 64 <150000000>;
-						opp-peak-kBps = <320000 320000 76800>;
 						required-opps = <&rpmpd_opp_low_svs>;
 					};
 					opp-275000000 {
 						opp-hz = /bits/ 64 <275000000>;
-						opp-peak-kBps = <6400000 6400000 160000>;
 						required-opps = <&rpmpd_opp_svs>;
 					};
 					opp-300000000 {
 						opp-hz = /bits/ 64 <300000000>;
-						opp-peak-kBps = <6400000 6400000 190000>;
 						required-opps = <&rpmpd_opp_svs_plus>;
 					};
 					opp-330000000 {
 						opp-hz = /bits/ 64 <330000000>;
-						opp-peak-kBps = <6400000 6400000 240000>;
 						required-opps = <&rpmpd_opp_nom>;
 					};
 					opp-412500000 {
 						opp-hz = /bits/ 64 <412500000>;
-						opp-peak-kBps = <6400000 6400000 320000>;
 						required-opps = <&rpmpd_opp_turbo>;
 					};
 				};

-- 
2.56.1

