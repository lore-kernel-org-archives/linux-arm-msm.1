Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929497;
	b=QvFs0lOa4mQc/wPQ9AMjycbt/LCtCHV4uSNto3HxfbaAHvLLq0n+Jcw2Am+iyGNtDAYT
	 bXVd/PT2LGDD1oCY7i0obARQBNfA3NEVx2YWgrps9/745DMwftWTcqaJLaSp0TfKuPVcP
	 IeRQFuOhSlvXKNjq2lyEs0WQZUkhzHqSiHtnW5z37NaX+HczTiG0L5PyX/EQq7cWNsob0
	 p19dcWmwBFtyV4WwXSMDn6TzH7bjUiaCtet44BsYHfHhoEbqKZyFrNmBCsDZ0duhwfP8C
	 nYGFAHNCMbD5VOsHzadnIyMElhRe1tz1w/dwipE1zvubxFk4vLY12izWKbOy07zmP1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929497;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=o56aHiupDlaQMCWJC0rWqRf1WjlrZaVGcCjZ7G4rc90=;
	b=iHLsVJm317rVHAFzUqPL+cKN4eHXlKh8vRYYoRWZzv5LX/BymYt8Dwp1jbGybG9E81JQ
	 VWxlCt0pJYN4ARzJMPklcIaYF/GEYXJMuy8kvSc/N3OW9hWRaDp4Fg+Uug3uaua/cDESu
	 wren36PBCyl4gO+7m3CMXd+2sv+UXTjW/VUO04FrMHOcSgGgD/4fy7yBM6wh7lvvQ7byJ
	 7Jxo7k+6yH8fxDijZrtsL6fu+nqBFZ3/Mwys3XLKQvzdDBj4vIjSf1uCS89iK39JZQJGh
	 M+AFsij1kkxK+b8thA6z+EYjb3rJvflmQHZ1qPN99yeqko2bHs5LVVlOTOQwsaR47JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j5R6yqe1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q7XeGaUX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B199606A333
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 08:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B199606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j5R6yqe1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q7XeGaUX
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5V4nP2818387
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 08:51:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	o56aHiupDlaQMCWJC0rWqRf1WjlrZaVGcCjZ7G4rc90=; b=j5R6yqe1CaspUmWT
	KTW1wt8iNHUFkSM/7KEBj/5ZbFuaan5FutY9TD98sqosPRSUTATqILPCnmRgvApn
	MXruLYbxKJqFn95X2ONks+R3VUsiEQm4J3Q3DQccK+8rrCel0n7M3RoOPesf8uGB
	z3/M95SoIk+ZFFC0C1IbOSOId35LAyOVIVYSTM53x3URTj+O9/80cjrRjSj5isbZ
	DC4clU7sntQuhoX4wUOTs7Tc7rwEFmW9W5iXNhQBjxCuiuOeZ4+6PPXRxubItKfd
	eByzX0Uj/CG87Ca1THomUQ+MGxY8xIewkGo6ng5No/Pq3JKl14ZlMZmbiDwyqlFm
	XyDOrQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3gec4c6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 08:51:35 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b60129a46eso783605b3a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 00:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797929494; x=1798534294; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o56aHiupDlaQMCWJC0rWqRf1WjlrZaVGcCjZ7G4rc90=;
        b=Q7XeGaUXXA/TAAGC8Ya2ZzlJuMa5QeLiWOwg4AWgaJDKUUYw0Rnv5OADTy2t4I2bpK
         gSkuNKiB5GfkWgGHmP5bjLQ2FY9ceyHppckGZkdig9D/wKwGPpxmi4OjsvYFSexDV/j6
         TlwIbx1UguirYXpDSMlbr9OQ1i9noVOqYRLUK+Xvga6nZQE/+CXozRJCBW6Shhsn7Ovv
         RnLP06/DzD4DTbSvs1RsTtCZ6gzX5SMq5Rj5AaFUJeiF7Fw/YDBR+es7w9a11dly0M3e
         mPA4hIcVd1vRdOjyYfTzC6Qe31EDzG403Tzkw2bWuZvHyb8CENhF3SM/gdT88ojKCC+7
         NXKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929494; x=1798534294;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o56aHiupDlaQMCWJC0rWqRf1WjlrZaVGcCjZ7G4rc90=;
        b=y3l+f5uyZxGZ1wXbF3EOjIObpu2TfHfQz044UbtgsMn2nZAtFGvt2NB7/j8UVNK6o/
         RZFNBbm5Wx7F99Of0FmehvVyC3rtqznMe4TR57AExhnzUhSrAR1chLP/B60F7RyCfsLJ
         DdAUVR05ju7Nyfmtrz96w19+qU3w06gbr2wcEpL6Y/6AZBp7H5hguy/QWaA29AH6vFg+
         MlQISsYzKrL9gHyJk0Q9WR29Ra6EqZdMQ1hB5XUDttg9ovxRiYSh37AwzJktMa17YnVF
         WKftIwXWY3F8+h2DoIUsrJTlSgWjsiSnFe5a6O076yyE49s2F1kB21/9mUYYOGKJQad2
         L3HA==
X-Gm-Message-State: AB4q+uF/w5rjbegK63On7O3OD6qaAqDCl6N8mVkZWqb95UAgFb1hFE4H
	C3327cFokBNn4VkgzNG31CJxJCbkbftj9vripKzsTlV86z5LoLl8e77thWmY5KSLChOPn+kzgGK
	KIrNynC0+CdRpvld8otvY2UwUj5N9ATNPl/9ERjH3U/eYIDquNG9P85HZxt/8LbpeQwc5VvvfO2
	js
X-Gm-Gg: AZFdTZcaF7b1blqNgVkuGeqT5p4U6gx1usef6WW7OWBOAEuyLBo1angtymZbjQui4cI
	S4Hkxf3XBgWQGb4h1y8YMH1nQy5a8Dx+TbrIu0RCpoV8fnRhEhatdFo6v4daZJuLhWvsg/+/NAx
	afqKTrtzgxSVsPHHfzTsHLFGdAsSfNymqyF/wzNhbQjIOcosg/PzXt00ffWKiaKC/QyCPC2Uycb
	2oTwFfl6nP3RohRId5X6Jxq/ogoZKNA3xIe/8KbR5I32MraDCpSkF1UGlL1weKYyOE2AQun0eKc
	9g/DYNwOur+ZhFsSSU3DKNg/QSh/K/eH2aLa5bBsUzJ654+iyxkPynGHOPSfYCoPk2JKq4OQBew
	SQlr/ns0JWAJItdTNUgRNziavCQ9rz+z/ecoX1jnc+1+cxOTEm4fwbIK8XpN7EVfwgdI7G2eo2J
	bRJKVsgt+rFEyhfcZexCl7Hljg
X-Received: by 2002:a05:6a00:f97:b0:8f2:458c:4995 with SMTP id d2e1a72fcca58-8f274e39607mr1373409b3a.52.1797929494442;
        Tue, 22 Dec 2026 00:51:34 -0800 (PST)
X-Received: by 2002:a05:6a00:f97:b0:8f2:458c:4995 with SMTP id d2e1a72fcca58-8f274e39607mr1373384b3a.52.1797929493991;
        Tue, 22 Dec 2026 00:51:33 -0800 (PST)
Received: from hu-hsreedha-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm7938876b3a.35.2026.12.22.00.51.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:51:33 -0800 (PST)
From: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 14:21:18 +0530
Subject: [PATCH 2/3] phy: qcom: qmp-pcie-multiphy: Add vdda-qref supply on
 Nord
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
Message-Id: <20261222-nord-pcie-vdda-qref-v1-2-3c60d7d560c5@oss.qualcomm.com>
References: <20261222-nord-pcie-vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com>
In-Reply-To: <20261222-nord-pcie-vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797929479; l=2009;
 i=hariharan.sreedhar@oss.qualcomm.com; s=20261127; h=from:subject:message-id;
 bh=E/syu4Vv5X4xkqpB8di4O4GhQTaWKJurqoOmiFP+928=;
 b=mquSfkM54ALIB1xhCAsXtt6nAOS+k+MGyFoIiGiIDEa3/tBVAQjP09WGWTlmMtHl1bF/D1pqD
 MtW/OwuCRi3Bxa6ofgvPBxOgC2W7JxiaxK2XfiajV1HYn+8iKHxGIlW
X-Developer-Key: i=hariharan.sreedhar@oss.qualcomm.com; a=ed25519;
 pk=IQIpQ+cgN/94LwyXI6ZP0PWPyUZmrnRMQYkbY4j7yhs=
X-Proofpoint-ORIG-GUID: HQtCeQvKuPCyFZhSP_lC5URRywoKfHxy
X-Proofpoint-GUID: HQtCeQvKuPCyFZhSP_lC5URRywoKfHxy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX+HLZ6tRT6eeU
 xhf5cSKg9uH0rrsvS6qP7IVX6CcV41y/2H7bBRwiHgEpKDLYE54syiOdc2md78abplxa5An054X
 yJKJ2sqwvlNX8o3MJhtNPVF98deaDWq/gpA97OJiMeUK62kzP0okDYhyS6Gzbclg0L2aMm9Hh2X
 LYDcv5FtMDDbi8KzcMMv7H2ogC9acMty0vJlQMUzR0miWVf+CW8vEXEMrGFcU21pjz7JqNHGXQX
 aUsjv36S6jrJOEOjlhbRXKuHF/Ad3g/A67JpzTVXrDYNfUY6T/K29UxakTIFmETwT8S2VPEHovv
 nCrpfo9dzou5qnYWL+JR3qWEibHlVMfU0Bx0sKZ1ik8+EFS1wl3+Anv7lcBqRJNa6Qo1i6zsBAB
 1gBQsK/5T8tpYVIFhucSMDe/NnWoe5jHd+XmNY5/Lq5dUYXqYEApCoX36+U2YHXDjaghu7ud7wk
 3MA/KzvuDFz3hdAE4HQ==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b2a3a17 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=sbxl5yTq4FlzGBm-19QA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX3vtP3e/reVNB
 noYvnUaLHsO7IGaErRpK501lx++UOY00nBB5EujbGoIj5P4s5QriTw6SrlpBvaoLme8cKtDlGw6
 WtHlcsXu/PnH1U+WuqXX2XHiD+OEc7E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220018

The reference clock of every Nord PCIe port is routed through the shared
QREF (refgen) block. This block must be powered for the refclk to reach
a port, even if only one port, such as PCIe0, is in use.

Add vdda-qref to the regulator list of every Nord port configuration so
that the supply is voted for whichever port is brought up and the refclk
is generated for all of them.

Signed-off-by: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c b/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c
index ccdb7748a9e1..0bbc02459074 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c
@@ -277,32 +277,39 @@ static const struct qmp_pcie_match_data glymur_qmp_gen5x8_match_data = {
 
 static const char * const nord_pciephy_port_a_vreg_l[] = {
 	"vdda-phy-a", "vdda-pll-a",
+	"vdda-qref",
 };
 
 static const char * const nord_pciephy_port_b_vreg_l[] = {
 	"vdda-phy-b", "vdda-pll-b",
+	"vdda-qref",
 };
 
 static const char * const nord_pciephy_port_c_vreg_l[] = {
 	"vdda-phy-c", "vdda-pll-c",
+	"vdda-qref",
 };
 
 static const char * const nord_pciephy_port_d_vreg_l[] = {
 	"vdda-phy-d", "vdda-pll-d",
+	"vdda-qref",
 };
 
 static const char * const nord_pciephy_port_cd_vreg_l[] = {
 	"vdda-phy-c", "vdda-pll-c", "vdda-phy-d", "vdda-pll-d",
+	"vdda-qref",
 };
 
 static const char * const nord_pciephy_port_bcd_vreg_l[] = {
 	"vdda-phy-b", "vdda-pll-b", "vdda-phy-c", "vdda-pll-c",
 	"vdda-phy-d", "vdda-pll-d",
+	"vdda-qref",
 };
 
 static const char * const nord_pciephy_port_abcd_vreg_l[] = {
 	"vdda-phy-a", "vdda-pll-a", "vdda-phy-b", "vdda-pll-b",
 	"vdda-phy-c", "vdda-pll-c", "vdda-phy-d", "vdda-pll-d",
+	"vdda-qref",
 };
 
 static const struct qmp_pcie_offsets nord_pcie_offsets_v6_40 = {

-- 
2.34.1

