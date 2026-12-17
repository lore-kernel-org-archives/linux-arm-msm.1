Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514550;
	b=ALTsyp9BIDFH41TuwsUKdx7ItOOAVLSui4ufbd0RLT0qVovxNfqpzPO6SB8vPgGx25n1
	 ufoyQ6RWoWPOw5D8E0/NzsL7JCxq7SkHGD1o4HWxj8X6Ag1zBlH6Otx0wlWQ+LMUmKoql
	 KXknp7xDIPRi1Lq1Lo2e8vYKXdNDabnwyP3alIkQlXTa4LgQZ27Z531KunjV/iJAcmOQd
	 Ao7S3xTiN22fw/ogUMWsjVzhfYINLNFVZYkwT0CZJP4TJp0p4UDHsxFRky2KNcFu4mruL
	 goPnllhXaIwHhKFjp9pdeoMb0EJlSlLgtX9neET7X4X2bZ/xFcPcSBmkf81wK4FNeDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514550;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JoC+h8sZUmI+qgmFTfGl71061sLVazHf6cXF3Z44POw=;
	b=nRGpetgKi9yzTO3aARL+q2PdZ5b/WlSpz4MCy6zo2oTss5sw7YlHFy2/bmCLFEottqs4
	 TXuvw/iz2KguMBh4wpPoplchm8qUgUgE5OP4EdUjx5lrcbwE844i+Yc63cMwQp6BNHxVs
	 nLPeGoZSgZRypfTJ46SzACEitZVOjDcbu2xtH9RUmopEWnUPknamJiRW/APH4Pq6rPFCm
	 IbieQ1mwCXLkL9u8AMqhZOYf8rQbOC0A+grAltz9Th/FUUUTar1PCuXsb/u85kLVJm/KM
	 GbOPrcxalEE4hBgc9aZf2C201Wlcq68TgYrnllQWpzeIG9KGuxOqAqZ4bM/76M7cZDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e6S+xoUC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FLXrFLIS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8802D606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8802D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e6S+xoUC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FLXrFLIS
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQbMP453565
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:35:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=JoC+h8sZUmI+qgmFTfGl71
	061sLVazHf6cXF3Z44POw=; b=e6S+xoUCfEjYmGVhMTg/G7+jr4d3OFoX/pS7J8
	jf8ZVr3VHktHf+YIbx8dknwYYaqF7HDsqZ8wmnM80+J9SSqE+jChZAvPwzyn0t2Q
	pfIj3oLOj7gc//DsrIpuje8hZpwxHzJKBkbggBRXjQ01oSD3ytBh/CWS8F576BUa
	xkXyHfGcsDRkIEGLJc0yvhIT0E5QJz/SavRvtyu4ADdQjWMbZufnG7uMwCYo2v2s
	35caOlmgc9ffT8VbVSByAlNFiF9LSuayWw4jde8wqGfJ/D/seKSlhpIb5lxCmGAc
	nNTGMby6HAcgQSLhOVzMqE8WZM1GwI7dApy+Bs5k84QkjWxg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2sc8w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:35:48 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a7d3639f5so135397585a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 05:35:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514547; x=1798119347; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JoC+h8sZUmI+qgmFTfGl71061sLVazHf6cXF3Z44POw=;
        b=FLXrFLISGUoVjmw5U+2FBA+fT0aPX6E9hMOoL7sSggbzGiX5Cxevbh7sJhoNR+W7W9
         pK1JDrHUa3ac6b3IJupWLLgCe0MTwQ75qxV6NYR9v9sAnH778cNrxBtcwZfdwc1d4lch
         +1Kpe5GlruOp9MLmnX22b8qSz9pYiBCveN99jTW10gABkD6k4BWbbyiALzX/HRiNfCpj
         bzM2u96K94wb9RzUxxpQxCeocs4jWX7Ziq6Anh5N8T+vDywZVP8H7Kbwl1WcyZgLBxwN
         xmUqz7v2mFGGGAhcdd4zgf1CckWMZkygFs23u5c5gUMdpaFXoOaCp2XvwxW2o/fi9Ume
         HACQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514547; x=1798119347;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JoC+h8sZUmI+qgmFTfGl71061sLVazHf6cXF3Z44POw=;
        b=gMDayttaQFjl1uBO3eLqYZJ4XTlB+11flWaLpk7KlMJNwUIrALg3gtBEcBnUBeUDqS
         SsWWSbog8J+SpJy8BdC2wGmMTT9/S4vV+sDD1rnV4UtZf/uMbh/uw6tBxGPhXu+ECkGi
         fjsQVPL1TbZt9lyU33bcU5IppV5IntI9Tf8OzHb/kvcz/GxbhdQGH1HaI2kbEOR57D05
         Q89yLOHmPQruWZflL83UiRXm0+312tl8qkbYEdmIKCOq3vaOmYOBhUAPmfSPUtfdvS58
         GK/pGfFG+M/KkV35RhCxyyBH/0FqMUy0VfZvRw9eApIMpFMbg0EiwJr4j+s4jAm+tmXU
         uJxg==
X-Gm-Message-State: AB4q+uFYAp/VTLTjgGiYqmYo+5EHJ1BMIgMuWAfpn4xEHn4vmPK1hLZZ
	sTbafFioGXt2mq52BjhSNCfYM/EP/bhMqfexXhwozeEdwyVj7Nd08gPcxU7BtC/iAWR9DVdRXgo
	mnWXZ5RBdkvkzGye6Cgba5QrGfW5/jngbIkKU+K1d1fIvKuTmvmA9ligwkHdfiqVsMSYF
X-Gm-Gg: AZFdTZc3/tsZZw2YbA1v4ck26jhQjZCLXaHuKwfeRQ9WvKnPE1V8+t6of7+TryBzUe7
	5BNc1ESSDiEwX4vWV5KyVqctfS/vcvLUXrB+zoi8My1tJ50s7UdJakLp+6OYvkgk07SkIpqfm1+
	FFLoNPK/LDWmqgowLU1car493o30y+SKAy1DOsRFks6imX74adx+7LwyOHotV/xc6z23fUn97x9
	jlrszmweeX2cTYUXYoyjawaFETUdaT9K19KVFH4qoW0XiniWBLbhdATT4uP8Ue1G2rOVn5Base7
	MpW/m2rRZsL7Oe96KGRUvYTetQrUcOcG8LA6kmPU8r9EteqKn4reFH0els/2Abslg9fa9DCHIcT
	+hufFEpWnGweJjCX5QZphrbwTr1GQGvMxxpi8eXbx7tKVENXowTuEtLZLvlhCuKSUsXMMhPy+OT
	SLdlnjAN1AsUr5eSr+nZM89U9VbIhOFA1DFS9z6lU7Oz4EowgAAemIBxWKPB86OaikjsQ5lOiI
X-Received: by 2002:a05:620a:280d:b0:944:941:c060 with SMTP id af79cd13be357-94f10f57675mr302037185a.15.1797514547352;
        Thu, 17 Dec 2026 05:35:47 -0800 (PST)
X-Received: by 2002:a05:620a:280d:b0:944:941:c060 with SMTP id af79cd13be357-94f10f57675mr302027185a.15.1797514546743;
        Thu, 17 Dec 2026 05:35:46 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f22eesm1788357e87.27.2026.12.17.05.35.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:35:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/7] arm64: qcom: msm8996: vote CX for the video codec
Date: Thu, 17 Dec 2026 15:35:21 +0200
Message-Id: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIABrlI2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nz3bTMCl0LS0sz3bLUvNJiXeNky6S0VMskg+Q0UyWgpoKiVKAKsIH
 RsRB+cWlSVmpyCcgUpdpaAMhSARRyAAAA
X-Change-ID: 20261217-fix-8996-venus-3c9bfe9b0cf5
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2221;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=zK2OJd8tFy+RAdQSozIdf1slXEnoe3axMBXhD4sKX8E=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI+Uq72DSOigNqT3KygfAUIWp2S/sbBV15WeSd
 BAjMbH7hqyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayPlKgAKCRCLPIo+Aiko
 1QogCAChn3fWQuNaS387340Fnsk9+tWTBic/5X6PyVOL5MbIcMJStzOne9qsGj9tUNIjsuVPuNr
 byDkyxictwZi04zzy9X5sBSTlQ4/6iCQfdbOZxZ03MPd0toNwiDE3aOB/L1VFwvX2/3K7yJxkyj
 +9F2tDIqThAiEhkjJ2vOqllxTAvnx66CFIrST6wIatnnVRCDVmCmPoXzqd8ch060nnHJu7CM0NW
 CoQxGMK0qz71LUIryJfercjaYAwHUw3VE986iGC0iZt0gH9FjcnGmYt47hLtcfrdyXe08zNCy+X
 oA1saUwZ+29+JJ/VcEhY95iRcSvRSIy/1mdcBMu4UtBcK1EO
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: 2U-S5dWSmZN_s1SH0bfselzwO-cRAuZs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MyBTYWx0ZWRfX5La5sbgFEJNk
 u7yAH4eKKAy5cJTjIg83VWHPjMV3jOPIfaVl332qQV+uKBqAa2oAnQ/cILtuGItzMUEBaXEedXS
 +TJUyC3UqHfoxpqfXGYNVWtVxMS9fEg=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b23e534 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=r2oJ_kvHqXNe0mP_Cy0A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MyBTYWx0ZWRfX3gu3OOon4EOJ
 JA27+MApGk+Ret6lO1nafvL6rrmVP8+7Mo5FJmPFmaaZ4Xmy4iKzlfWWCGbbMJQbVtZjVBisV5z
 10zGSh5NfiUYHA+Osq7uACh1ogrxhXb0L1oAstbNTNeOxyGu3MdbUh091j71I9ZkAO9H2cLiNq+
 Y+VfckeQNcFwTXmXqQd8INYw45aE8Ys7+qL8AxQ3om86d9K+FVzoIfCLloslbtRNqdqe/9uEWuU
 5vtsYVLxPnHOLkwl5mURLTuSEaPljFYL6F7EvwK55gtZCUK4L2QbOfVFxgyEi7A1BCLNs6tgWGo
 dUtLW8YpH4d9dBoS4KckunMVhg0X3X6V3OL98mKkOyyi4D73izt8/390LnMMHIOpvsQTRHy/yIq
 fE1EBe0FbNfhvYE02yKtancC+8dSHDy3Hte3Z/4GzIy/KqAsCDcgNcHfCNZNfFoTNCHx8nfyiea
 e26PENyAH45ipC2ARtA==
X-Proofpoint-GUID: 2U-S5dWSmZN_s1SH0bfselzwO-cRAuZs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170053

Nothing on MSM8996 votes a CX voltage corner for the video codec, even
though its core clock goes up to 520 MHz for 4K decoding. The clock does
not actually get there either: the device tree runs MMPLL3 at the rate
of the early v2 silicon, so the top video rate comes out at 490 MHz.

Let the MMSS clock controller use runtime PM and make it a consumer of
CX, so that performance states requested on its GDSCs reach the rail,
give venus an OPP table mapping its core clock rates to CX corners, and
run MMPLL3 at the 1040 MHz that the MMCC frequency table and the OPP
table both assume.

There are no build or runtime dependencies between the patches, so each
can go through its own tree in any order. Without the OPP table in the
device tree the venus driver finds no table and keeps setting the core
clock rate directly, as it does now; without the driver changes the new
device tree properties are not used. The CX corner is only voted once the
venus, mmcc and device tree changes are all in. The device tree change
needs the two dt-bindings patches to pass dtbs_check.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Dmitry Baryshkov (7):
      media: dt-bindings: qcom,msm8996-venus: allow an OPP table
      media: venus: add a bandwidth table for MSM8996
      media: venus: vote the CX corner from the venus OPP table
      dt-bindings: clock: qcom,mmcc: allow the CX power domain
      clk: qcom: mmcc-msm8996: enable runtime PM
      arm64: dts: qcom: msm8996: add CX voting for the video codec
      arm64: dts: qcom: msm8996: run MMPLL3 at 1040 MHz

 .../devicetree/bindings/clock/qcom,mmcc.yaml       |  8 ++++++
 .../bindings/media/qcom,msm8996-venus.yaml         |  4 +++
 arch/arm64/boot/dts/qcom/msm8996.dtsi              | 31 +++++++++++++++++++++-
 drivers/clk/qcom/mmcc-msm8996.c                    |  1 +
 drivers/media/platform/qcom/venus/core.c           |  9 +++++++
 drivers/media/platform/qcom/venus/pm_helpers.c     |  4 +++
 6 files changed, 56 insertions(+), 1 deletion(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261217-fix-8996-venus-3c9bfe9b0cf5

Best regards,
--  
With best wishes
Dmitry

